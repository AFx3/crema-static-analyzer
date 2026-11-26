; ModuleID = '/tmp/project/target/debug/deps/for_cf_cargo-21299797e5b8eedb.ll'
source_filename = "vointqnorpmyvz6"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::marker::PhantomData<[u8]>" = type {}
%"alloc::alloc::Global" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::vec::Vec<&str>" = type { { ptr, i64 }, i64 }
%"core::marker::PhantomData<[&str]>" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<&str>" = type {}
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[&str]>" = type { [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h874e683409706153E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbcaedfa1da12f637E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf2bdcc25c937ab5dE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf2bdcc25c937ab5dE" }>, align 8, !dbg !0
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@alloc_bb87674feef76b6289d4aeb0026f33b6 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Beta" }>, align 1
@alloc_e97265e9d60ca1aef57d13a519698a25 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Gamma" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_7c77610fb6e4077978e559d39f2ad88c = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0C\00\00\00\13\00\00\00" }>, align 8
@alloc_b515dfa88d25392ccdd306c42f34936e = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"Alfa" }>, align 1
@alloc_46448fba14f8c80d890c1262c140d2e0 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"CString::new failed" }>, align 1
@alloc_5e225cc7687bc5648dd70710e29bec5a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\00)\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h218bfe71f8fc6acbE(ptr %f) unnamed_addr #0 !dbg !149 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !162, metadata !DIExpression()), !dbg !170
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !170
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !156, metadata !DIExpression()), !dbg !172
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !157, metadata !DIExpression()), !dbg !173
  call void @_ZN4core3ops8function6FnOnce9call_once17hffb3fb3ab3bd663aE(ptr %f), !dbg !174
  call void asm sideeffect "", "~{memory}"(), !dbg !175, !srcloc !176
  ret void, !dbg !177
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hf11ddfb25f98e61fE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !178 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf2bdcc25c937ab5dE"(ptr align 8 %_1) unnamed_addr #2 !dbg !200 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !206, metadata !DIExpression(DW_OP_deref)), !dbg !207
  %_4 = load ptr, ptr %_1, align 8, !dbg !208, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h218bfe71f8fc6acbE(ptr %_4), !dbg !209
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha6f2527b1be2933bE"(), !dbg !209
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !209
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !210, metadata !DIExpression()), !dbg !228
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !209
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !239
  %_0 = zext i8 %self to i32, !dbg !241
  ret i32 %_0, !dbg !242
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbcaedfa1da12f637E"(ptr %_1) unnamed_addr #2 !dbg !243 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !252, metadata !DIExpression()), !dbg !257
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !253, metadata !DIExpression()), !dbg !257
  %0 = load ptr, ptr %_1, align 8, !dbg !257, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb161391c75faf371E(ptr %0), !dbg !257
  ret i32 %_0, !dbg !257
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb161391c75faf371E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !258 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !262, metadata !DIExpression()), !dbg !264
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !263, metadata !DIExpression()), !dbg !264
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf2bdcc25c937ab5dE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !264

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !264, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !264
  %4 = load i32, ptr %3, align 8, !dbg !264, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !264
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !264
  resume { ptr, i32 } %6, !dbg !264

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
  ret i32 %_0, !dbg !264
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hffb3fb3ab3bd663aE(ptr %_1) unnamed_addr #2 !dbg !265 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !267, metadata !DIExpression()), !dbg !271
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !268, metadata !DIExpression()), !dbg !271
  call void %_1(), !dbg !271
  ret void, !dbg !271
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h4b30fc7fa76c8fdeE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !272 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !278, metadata !DIExpression()), !dbg !281
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h9f011f53c6a568b8E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !281

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h76d40a5430eb6b78E"(ptr align 8 %_1) #14
          to label %bb1 unwind label %terminate, !dbg !281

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h76d40a5430eb6b78E"(ptr align 8 %_1), !dbg !281
  ret void, !dbg !281

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !281
  unreachable, !dbg !281

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !281, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !281
  %11 = load i32, ptr %10, align 8, !dbg !281, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !281
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !281
  resume { ptr, i32 } %13, !dbg !281
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E"(ptr align 8 %_1) unnamed_addr #1 !dbg !282 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !287, metadata !DIExpression()), !dbg !290
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h4b30fc7fa76c8fdeE"(ptr align 8 %_1), !dbg !290
  ret void, !dbg !290
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !291 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !322, metadata !DIExpression()), !dbg !325
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3f3a325c35da8f8bE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !325

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE"(ptr align 8 %_1) #14
          to label %bb1 unwind label %terminate, !dbg !325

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE"(ptr align 8 %_1), !dbg !325
  ret void, !dbg !325

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !325
  unreachable, !dbg !325

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !325, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !325
  %11 = load i32, ptr %10, align 8, !dbg !325, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !325
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !325
  resume { ptr, i32 } %13, !dbg !325
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h76d40a5430eb6b78E"(ptr align 8 %_1) unnamed_addr #1 !dbg !326 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !331, metadata !DIExpression()), !dbg !334
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2eed270e19c9b782E"(ptr align 8 %_1), !dbg !334
  ret void, !dbg !334
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE"(ptr align 8 %_1) unnamed_addr #1 !dbg !335 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !340, metadata !DIExpression()), !dbg !343
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf0a4d9628b44aa8bE"(ptr align 8 %_1), !dbg !343
  ret void, !dbg !343
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h874e683409706153E"(ptr align 8 %_1) unnamed_addr #2 !dbg !344 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !348, metadata !DIExpression()), !dbg !351
  ret void, !dbg !351
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE"(ptr align 8 %self, ptr align 1 %msg.0, i64 %msg.1, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !352 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %msg.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !391, metadata !DIExpression()), !dbg !397
  %2 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 0
  store ptr %msg.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 1
  store i64 %msg.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %msg.dbg.spill, metadata !392, metadata !DIExpression()), !dbg !398
  call void @llvm.dbg.declare(metadata ptr %e, metadata !395, metadata !DIExpression()), !dbg !399
  %4 = load ptr, ptr %self, align 8, !dbg !400, !noundef !23
  %5 = ptrtoint ptr %4 to i64, !dbg !400
  %6 = icmp eq i64 %5, 0, !dbg !400
  %_3 = select i1 %6, i64 0, i64 1, !dbg !400
  %7 = icmp eq i64 %_3, 0, !dbg !401
  br i1 %7, label %bb3, label %bb1, !dbg !401

bb3:                                              ; preds = %start
  %8 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !402
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !402
  %t.0 = load ptr, ptr %9, align 8, !dbg !402, !nonnull !23, !align !403, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !402
  %t.1 = load i64, ptr %10, align 8, !dbg !402, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !402
  store ptr %t.0, ptr %11, align 8, !dbg !402
  %12 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !402
  store i64 %t.1, ptr %12, align 8, !dbg !402
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !393, metadata !DIExpression()), !dbg !404
  %13 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !405
  %14 = insertvalue { ptr, i64 } %13, i64 %t.1, 1, !dbg !405
  ret { ptr, i64 } %14, !dbg !405

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !406
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 %msg.0, i64 %msg.1, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #16
          to label %unreachable unwind label %cleanup, !dbg !407

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E"(ptr align 8 %e) #14
          to label %bb5 unwind label %terminate, !dbg !408

cleanup:                                          ; preds = %bb1
  %15 = landingpad { ptr, i32 }
          cleanup
  %16 = extractvalue { ptr, i32 } %15, 0
  %17 = extractvalue { ptr, i32 } %15, 1
  %18 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %16, ptr %18, align 8
  %19 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %17, ptr %19, align 8
  br label %bb4

unreachable:                                      ; preds = %bb1
  unreachable

terminate:                                        ; preds = %bb4
  %20 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %21 = extractvalue { ptr, i32 } %20, 0
  %22 = extractvalue { ptr, i32 } %20, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !409
  unreachable, !dbg !409

bb5:                                              ; preds = %bb4
  %23 = load ptr, ptr %1, align 8, !dbg !409, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !409
  %25 = load i32, ptr %24, align 8, !dbg !409, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !409
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !409
  resume { ptr, i32 } %27, !dbg !409

bb2:                                              ; No predecessors!
  unreachable, !dbg !400
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha6f2527b1be2933bE"() unnamed_addr #2 !dbg !410 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !415, metadata !DIExpression()), !dbg !417
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !416, metadata !DIExpression()), !dbg !417
  ret i8 0, !dbg !418
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !419 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !425, metadata !DIExpression()), !dbg !426
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !427
  ret void, !dbg !428
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !429 {
start:
  %reference.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill6 = alloca { ptr, i64 }, align 8
  %b.dbg.spill = alloca { ptr, i64 }, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8]>", align 1
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<[u8]>", align 1
  %self.ref0.dbg.spill2 = alloca ptr, align 8
  %src.ref0.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %leaked = alloca { ptr, i64 }, align 8
  %self = alloca { ptr, i64 }, align 8
  %this = alloca { ptr, i64 }, align 8
  %src.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill1 = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !437, metadata !DIExpression()), !dbg !468
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !476, metadata !DIExpression()), !dbg !487
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !489, metadata !DIExpression()), !dbg !498
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !498
  store ptr %self.0, ptr %0, align 8, !dbg !498
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !498
  store i64 %self.1, ptr %1, align 8, !dbg !498
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !436, metadata !DIExpression()), !dbg !500
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !501, metadata !DIExpression()), !dbg !515
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !517, metadata !DIExpression()), !dbg !524
  call void @llvm.dbg.declare(metadata ptr %this, metadata !507, metadata !DIExpression()), !dbg !526
  store ptr %this, ptr %self.ref0.dbg.spill, align 8, !dbg !498
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !527, metadata !DIExpression()), !dbg !536
  store ptr %this, ptr %src.ref0.dbg.spill, align 8, !dbg !498
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !538, metadata !DIExpression()), !dbg !547
  store ptr %self, ptr %self.ref0.dbg.spill2, align 8, !dbg !498
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !549, metadata !DIExpression()), !dbg !560
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !572, metadata !DIExpression()), !dbg !579
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !455, metadata !DIExpression()), !dbg !581
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !582, metadata !DIExpression()), !dbg !588
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !597, metadata !DIExpression()), !dbg !600
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !602, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !455, metadata !DIExpression()), !dbg !581
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !597, metadata !DIExpression()), !dbg !600
  %2 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !611
  store ptr %self.0, ptr %2, align 8, !dbg !611
  %3 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !611
  store i64 %self.1, ptr %3, align 8, !dbg !611
  %4 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !612
  %b.0 = load ptr, ptr %4, align 8, !dbg !612, !nonnull !23, !align !403, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !612
  %b.1 = load i64, ptr %5, align 8, !dbg !612, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0, !dbg !612
  store ptr %b.0, ptr %6, align 8, !dbg !612
  %7 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1, !dbg !612
  store i64 %b.1, ptr %7, align 8, !dbg !612
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !474, metadata !DIExpression()), !dbg !613
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !454, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !486, metadata !DIExpression()), !dbg !615
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !570, metadata !DIExpression()), !dbg !616
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !617, metadata !DIExpression()), !dbg !623
  %8 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !624
  store ptr %b.0, ptr %8, align 8, !dbg !624
  %9 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !624
  store i64 %b.1, ptr %9, align 8, !dbg !624
  %10 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !561
  %self.04 = load ptr, ptr %10, align 8, !dbg !561, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !561
  %self.15 = load i64, ptr %11, align 8, !dbg !561, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 0, !dbg !561
  store ptr %self.04, ptr %12, align 8, !dbg !561
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 1, !dbg !561
  store i64 %self.15, ptr %13, align 8, !dbg !561
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !572, metadata !DIExpression()), !dbg !579
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !625, metadata !DIExpression()), !dbg !628
  %14 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !630
  store ptr %self.04, ptr %14, align 8, !dbg !630
  %15 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !630
  store i64 %self.15, ptr %15, align 8, !dbg !630
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !595, metadata !DIExpression()), !dbg !631
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !632, metadata !DIExpression()), !dbg !638
  %16 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !640
  store ptr %self.04, ptr %16, align 8, !dbg !640
  %17 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !640
  store i64 %self.15, ptr %17, align 8, !dbg !640
  %18 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !641
  %_13.0 = load ptr, ptr %18, align 8, !dbg !641, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !641
  %_13.1 = load i64, ptr %19, align 8, !dbg !641, !noundef !23
  ret ptr %_13.0, !dbg !642
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h9ca0b3d0ea9d02b6E(i64 %size, i64 %align) unnamed_addr #2 !dbg !643 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !664
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !688, metadata !DIExpression()), !dbg !664
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !664
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !649, metadata !DIExpression()), !dbg !691
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !692, metadata !DIExpression()), !dbg !700
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !664
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !650, metadata !DIExpression()), !dbg !702
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !699, metadata !DIExpression()), !dbg !703
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !704, metadata !DIExpression()), !dbg !711
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !713, metadata !DIExpression()), !dbg !722
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !725, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !738, metadata !DIExpression()), !dbg !744
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !651, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !689, metadata !DIExpression()), !dbg !747
  call void @llvm.dbg.declare(metadata ptr %self, metadata !748, metadata !DIExpression()), !dbg !754
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !763
  store i64 %size, ptr %0, align 8, !dbg !763
  store i64 %align, ptr %layout, align 8, !dbg !763
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !764
  %2 = load i64, ptr %1, align 8, !dbg !764, !range !765, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !764
  %4 = load i64, ptr %3, align 8, !dbg !764, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !764
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !764
  %6 = load ptr, ptr %_4, align 8, !dbg !766, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !766
  %8 = icmp eq i64 %7, 0, !dbg !766
  %_5 = select i1 %8, i64 1, i64 0, !dbg !766
  %9 = icmp eq i64 %_5, 0, !dbg !767
  br i1 %9, label %bb3, label %bb1, !dbg !767

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !768
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !768, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !768
  %ptr.1 = load i64, ptr %11, align 8, !dbg !768, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !768
  store ptr %ptr.0, ptr %12, align 8, !dbg !768
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !768
  store i64 %ptr.1, ptr %13, align 8, !dbg !768
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !662, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !761, metadata !DIExpression()), !dbg !770
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !771, metadata !DIExpression()), !dbg !777
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !779, metadata !DIExpression()), !dbg !782
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !784
  store ptr %ptr.0, ptr %14, align 8, !dbg !784
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !784
  store i64 %ptr.1, ptr %15, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !785, metadata !DIExpression()), !dbg !793
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !795
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !796, metadata !DIExpression()), !dbg !802
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !804, metadata !DIExpression()), !dbg !812
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !815, metadata !DIExpression()), !dbg !821
  store ptr %ptr.0, ptr %self, align 8, !dbg !823
  %_16 = load ptr, ptr %self, align 8, !dbg !824, !noundef !23
  ret ptr %_16, !dbg !825

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !826
  %17 = load i64, ptr %16, align 8, !dbg !826, !range !765, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !826
  %19 = load i64, ptr %18, align 8, !dbg !826, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #16, !dbg !826
  unreachable, !dbg !826

bb2:                                              ; No predecessors!
  unreachable, !dbg !766
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !827 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !841, metadata !DIExpression()), !dbg !863
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !864
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !871, metadata !DIExpression()), !dbg !864
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !873
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !879, metadata !DIExpression()), !dbg !873
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !881
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !890, metadata !DIExpression()), !dbg !881
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !892
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !897, metadata !DIExpression()), !dbg !892
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !905, metadata !DIExpression()), !dbg !943
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !945, metadata !DIExpression()), !dbg !972
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !974, metadata !DIExpression()), !dbg !984
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !980, metadata !DIExpression()), !dbg !986
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !987, metadata !DIExpression()), !dbg !996
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !996
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !832, metadata !DIExpression()), !dbg !998
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !996
  store i64 %layout.0, ptr %1, align 8, !dbg !996
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !996
  store i64 %layout.1, ptr %2, align 8, !dbg !996
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !833, metadata !DIExpression()), !dbg !999
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !996
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1000, metadata !DIExpression()), !dbg !1008
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !996
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1010, metadata !DIExpression()), !dbg !1016
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !996
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !1018, metadata !DIExpression()), !dbg !1022
  %3 = zext i1 %zeroed to i8, !dbg !996
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !996
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !834, metadata !DIExpression()), !dbg !1024
  call void @llvm.dbg.declare(metadata ptr %data, metadata !870, metadata !DIExpression()), !dbg !1025
  call void @llvm.dbg.declare(metadata ptr %data, metadata !1026, metadata !DIExpression()), !dbg !1029
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !837, metadata !DIExpression()), !dbg !1031
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !969, metadata !DIExpression()), !dbg !1032
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !940, metadata !DIExpression()), !dbg !1033
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !1034
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !835, metadata !DIExpression()), !dbg !1035
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1036, metadata !DIExpression()), !dbg !1040
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1046
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1048, metadata !DIExpression()), !dbg !1052
  %4 = icmp eq i64 %layout.1, 0, !dbg !1054
  br i1 %4, label %bb2, label %bb1, !dbg !1054

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !1055
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1056, metadata !DIExpression()), !dbg !1062
  store i64 %layout.0, ptr %_18, align 8, !dbg !1064
  %_19 = load i64, ptr %_18, align 8, !dbg !1064, !range !765, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !1064
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !1064
  %_22 = and i1 %_20, %_21, !dbg !1064
  call void @llvm.assume(i1 %_22), !dbg !1064
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !1064
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !1065, metadata !DIExpression()), !dbg !1070
  %ptr = inttoptr i64 %_19 to ptr, !dbg !1072
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1073, metadata !DIExpression()), !dbg !1076
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1078, metadata !DIExpression()), !dbg !1082
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1085, metadata !DIExpression()), !dbg !1088
  store ptr %ptr, ptr %data, align 8, !dbg !1090
  %_27 = load ptr, ptr %data, align 8, !dbg !1091, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !1091
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !878, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1093, metadata !DIExpression()), !dbg !1100
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !1102
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !889, metadata !DIExpression()), !dbg !1103
  store ptr %_27, ptr %_30, align 8, !dbg !1104
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !1104
  store i64 0, ptr %5, align 8, !dbg !1104
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !1105
  %7 = load ptr, ptr %6, align 8, !dbg !1105, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !1105
  %9 = load i64, ptr %8, align 8, !dbg !1105, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !1105
  store ptr %7, ptr %10, align 8, !dbg !1105
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !1105
  store i64 %9, ptr %11, align 8, !dbg !1105
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !1105
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !1105, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !1105
  %ptr.1 = load i64, ptr %13, align 8, !dbg !1105, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !1105
  store ptr %ptr.0, ptr %14, align 8, !dbg !1105
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !1105
  store i64 %ptr.1, ptr %15, align 8, !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1106, metadata !DIExpression()), !dbg !1112
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1114, metadata !DIExpression()), !dbg !1120
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1123, metadata !DIExpression()), !dbg !1128
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !1130
  store ptr %ptr.0, ptr %16, align 8, !dbg !1130
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !1130
  store i64 %ptr.1, ptr %17, align 8, !dbg !1130
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !1131
  %19 = load ptr, ptr %18, align 8, !dbg !1131, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !1131
  %21 = load i64, ptr %20, align 8, !dbg !1131, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1131
  store ptr %19, ptr %22, align 8, !dbg !1131
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1131
  store i64 %21, ptr %23, align 8, !dbg !1131
  br label %bb10, !dbg !1132

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !1133

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1134
  %25 = load ptr, ptr %24, align 8, !dbg !1134, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1134
  %27 = load i64, ptr %26, align 8, !dbg !1134
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !1134
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !1134
  ret { ptr, i64 } %29, !dbg !1134

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !903, metadata !DIExpression()), !dbg !1136
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !1137, metadata !DIExpression()), !dbg !1140
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !1142, metadata !DIExpression()), !dbg !1145
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !903, metadata !DIExpression()), !dbg !1136
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !1137, metadata !DIExpression()), !dbg !1140
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !1135
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !1142, metadata !DIExpression()), !dbg !1145
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !1147, metadata !DIExpression()), !dbg !1150
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !1152
  store i8 %30, ptr %0, align 1, !dbg !1152
  %_40 = load i8, ptr %0, align 1, !dbg !1152, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !1153
  %_45 = load i64, ptr %_44, align 8, !dbg !1153, !range !765, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !1153
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !1153
  %_48 = and i1 %_46, %_47, !dbg !1153
  call void @llvm.assume(i1 %_48), !dbg !1153
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #17, !dbg !1154
  store ptr %31, ptr %raw_ptr, align 8, !dbg !1154
  br label %bb5, !dbg !1155

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !1157, metadata !DIExpression()), !dbg !1160
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !1162, metadata !DIExpression()), !dbg !1165
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !1167, metadata !DIExpression()), !dbg !1170
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !1157, metadata !DIExpression()), !dbg !1160
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !1162, metadata !DIExpression()), !dbg !1165
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !1156
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !1167, metadata !DIExpression()), !dbg !1170
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !1172, metadata !DIExpression()), !dbg !1175
  store i64 %layout.0, ptr %_35, align 8, !dbg !1177
  %_36 = load i64, ptr %_35, align 8, !dbg !1177, !range !765, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !1177
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !1177
  %_39 = and i1 %_37, %_38, !dbg !1177
  call void @llvm.assume(i1 %_39), !dbg !1177
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #17, !dbg !1178
  store ptr %32, ptr %raw_ptr, align 8, !dbg !1178
  br label %bb5, !dbg !1155

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !1179, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1180, metadata !DIExpression()), !dbg !1186
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1187, metadata !DIExpression()), !dbg !1190
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1192, metadata !DIExpression()), !dbg !1196
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1198, metadata !DIExpression()), !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1205, metadata !DIExpression()), !dbg !1208
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1210, metadata !DIExpression()), !dbg !1213
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1215, metadata !DIExpression()), !dbg !1219
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1222, metadata !DIExpression()), !dbg !1225
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !1227
  %_50 = icmp eq i64 %_52, 0, !dbg !1228
  %_49 = xor i1 %_50, true, !dbg !1229
  br i1 %_49, label %bb14, label %bb15, !dbg !1229

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !1230
  br label %bb16, !dbg !1231

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !1232
  %33 = load ptr, ptr %_51, align 8, !dbg !1233, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !1233
  br label %bb16, !dbg !1231

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !1234, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !1234
  %36 = icmp eq i64 %35, 0, !dbg !1234
  %_56 = select i1 %36, i64 0, i64 1, !dbg !1234
  %37 = icmp eq i64 %_56, 0, !dbg !1235
  br i1 %37, label %bb17, label %bb18, !dbg !1235

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !1236
  br label %bb19, !dbg !1237

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !1238, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !1238
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !941, metadata !DIExpression()), !dbg !1239
  store ptr %v, ptr %self6, align 8, !dbg !1240
  br label %bb19, !dbg !1241

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !1242, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !1242
  %40 = icmp eq i64 %39, 0, !dbg !1242
  %_58 = select i1 %40, i64 1, i64 0, !dbg !1242
  %41 = icmp eq i64 %_58, 0, !dbg !1243
  br i1 %41, label %bb21, label %bb20, !dbg !1243

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !1244, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !1244
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !970, metadata !DIExpression()), !dbg !1245
  store ptr %v24, ptr %_8, align 8, !dbg !1246
  br label %bb6, !dbg !1247

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !1248
  br label %bb6, !dbg !1249

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !973, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !973
  %44 = icmp eq i64 %43, 0, !dbg !973
  %_12 = select i1 %44, i64 1, i64 0, !dbg !973
  %45 = icmp eq i64 %_12, 0, !dbg !973
  br i1 %45, label %bb7, label %bb9, !dbg !973

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !973, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !973
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !839, metadata !DIExpression()), !dbg !1250
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !861, metadata !DIExpression()), !dbg !1251
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1039, metadata !DIExpression()), !dbg !1252
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1253, metadata !DIExpression()), !dbg !1256
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !1258
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1045, metadata !DIExpression()), !dbg !1259
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1260, metadata !DIExpression()), !dbg !1263
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !1265
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !1051, metadata !DIExpression()), !dbg !1266
  store ptr %ptr26, ptr %_65, align 8, !dbg !1267
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1267
  store i64 %layout.1, ptr %46, align 8, !dbg !1267
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !1268
  %48 = load ptr, ptr %47, align 8, !dbg !1268, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1268
  %50 = load i64, ptr %49, align 8, !dbg !1268, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1268
  store ptr %48, ptr %51, align 8, !dbg !1268
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1268
  store i64 %50, ptr %52, align 8, !dbg !1268
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1268
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !1268, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1268
  %ptr.131 = load i64, ptr %54, align 8, !dbg !1268, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !1268
  store ptr %ptr.030, ptr %55, align 8, !dbg !1268
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !1268
  store i64 %ptr.131, ptr %56, align 8, !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1269, metadata !DIExpression()), !dbg !1272
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1274, metadata !DIExpression()), !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1281, metadata !DIExpression()), !dbg !1284
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1286
  store ptr %ptr.030, ptr %57, align 8, !dbg !1286
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1286
  store i64 %ptr.131, ptr %58, align 8, !dbg !1286
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1287
  %60 = load ptr, ptr %59, align 8, !dbg !1287, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1287
  %62 = load i64, ptr %61, align 8, !dbg !1287, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1287
  store ptr %60, ptr %63, align 8, !dbg !1287
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1287
  store i64 %62, ptr %64, align 8, !dbg !1287
  br label %bb10, !dbg !1288

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !1289
  br label %bb10, !dbg !1134

bb8:                                              ; No predecessors!
  unreachable, !dbg !973
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8into_vec17hbaeb284cbb561694E"(ptr sret(%"alloc::vec::Vec<&str>") align 8 %_0, ptr align 8 %self.0, i64 %self.1) unnamed_addr #2 !dbg !1290 {
start:
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  store i64 %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1302, metadata !DIExpression()), !dbg !1303
  call void @_ZN5alloc5slice4hack8into_vec17h299600984cb6c106E(ptr sret(%"alloc::vec::Vec<&str>") align 8 %_0, ptr align 8 %self.0, i64 %self.1), !dbg !1304
  ret void, !dbg !1305
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc5slice4hack8into_vec17h299600984cb6c106E(ptr sret(%"alloc::vec::Vec<&str>") align 8 %_0, ptr align 8 %b.0, i64 %b.1) unnamed_addr #1 !dbg !1306 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %b.dbg.spill2 = alloca { ptr, i64 }, align 8
  %reference.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill1 = alloca { ptr, i64 }, align 8
  %len.dbg.spill = alloca i64, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[&str]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[&str]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca { ptr, i64 }, align 8
  %_19 = alloca ptr, align 8
  %_18 = alloca ptr, align 8
  %_17 = alloca { ptr, i64 }, align 8
  %leaked = alloca { ptr, i64 }, align 8
  %self = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0
  store ptr %b.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1
  store i64 %b.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1309, metadata !DIExpression()), !dbg !1319
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1320, metadata !DIExpression()), !dbg !1344
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1346, metadata !DIExpression()), !dbg !1357
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1359, metadata !DIExpression()), !dbg !1362
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1364, metadata !DIExpression()), !dbg !1373
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1375, metadata !DIExpression()), !dbg !1386
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1318, metadata !DIExpression()), !dbg !1388
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1343, metadata !DIExpression()), !dbg !1389
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1355, metadata !DIExpression()), !dbg !1390
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1391, metadata !DIExpression()), !dbg !1402
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1404, metadata !DIExpression()), !dbg !1413
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1415, metadata !DIExpression()), !dbg !1423
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1424, metadata !DIExpression()), !dbg !1430
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1329, metadata !DIExpression()), !dbg !1432
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1433, metadata !DIExpression()), !dbg !1438
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1446, metadata !DIExpression()), !dbg !1449
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1451, metadata !DIExpression()), !dbg !1457
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1329, metadata !DIExpression()), !dbg !1432
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1446, metadata !DIExpression()), !dbg !1449
  store i64 %b.1, ptr %len.dbg.spill, align 8, !dbg !1459
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1310, metadata !DIExpression()), !dbg !1460
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1400, metadata !DIExpression()), !dbg !1461
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1401, metadata !DIExpression()), !dbg !1462
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1412, metadata !DIExpression()), !dbg !1463
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1464
  store ptr %b.0, ptr %2, align 8, !dbg !1464
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1464
  store i64 %b.1, ptr %3, align 8, !dbg !1464
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1387
  %self.0 = load ptr, ptr %4, align 8, !dbg !1387, !nonnull !23, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1387
  %self.1 = load i64, ptr %5, align 8, !dbg !1387, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !1387
  store ptr %self.0, ptr %6, align 8, !dbg !1387
  %7 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !1387
  store i64 %self.1, ptr %7, align 8, !dbg !1387
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1424, metadata !DIExpression()), !dbg !1430
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1465, metadata !DIExpression()), !dbg !1468
  %8 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !1470
  store ptr %self.0, ptr %8, align 8, !dbg !1470
  %9 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !1470
  store i64 %self.1, ptr %9, align 8, !dbg !1470
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1444, metadata !DIExpression()), !dbg !1471
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1472, metadata !DIExpression()), !dbg !1477
  %10 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1479
  store ptr %self.0, ptr %10, align 8, !dbg !1479
  %11 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1479
  store i64 %self.1, ptr %11, align 8, !dbg !1479
  %12 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1480
  %_15.0 = load ptr, ptr %12, align 8, !dbg !1480, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1480
  %_15.1 = load i64, ptr %13, align 8, !dbg !1480, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill2, i32 0, i32 0, !dbg !1480
  store ptr %_15.0, ptr %14, align 8, !dbg !1480
  %15 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill2, i32 0, i32 1, !dbg !1480
  store i64 %_15.1, ptr %15, align 8, !dbg !1480
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill2, metadata !1312, metadata !DIExpression()), !dbg !1481
  store ptr %_15.0, ptr %ptr.dbg.spill, align 8, !dbg !1482
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1399, metadata !DIExpression()), !dbg !1483
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1411, metadata !DIExpression()), !dbg !1484
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1485, metadata !DIExpression()), !dbg !1491
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1493, metadata !DIExpression()), !dbg !1499
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1501, metadata !DIExpression()), !dbg !1507
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1510, metadata !DIExpression()), !dbg !1515
  store ptr %_15.0, ptr %_19, align 8, !dbg !1517
  %16 = load ptr, ptr %_19, align 8, !dbg !1518, !nonnull !23, !noundef !23
  store ptr %16, ptr %_18, align 8, !dbg !1518
  %17 = load ptr, ptr %_18, align 8, !dbg !1519, !nonnull !23, !noundef !23
  store ptr %17, ptr %_17, align 8, !dbg !1519
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_17, i32 0, i32 1, !dbg !1519
  store i64 %b.1, ptr %18, align 8, !dbg !1519
  %19 = getelementptr inbounds { ptr, i64 }, ptr %_17, i32 0, i32 0, !dbg !1520
  %20 = load ptr, ptr %19, align 8, !dbg !1520, !nonnull !23, !noundef !23
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_17, i32 0, i32 1, !dbg !1520
  %22 = load i64, ptr %21, align 8, !dbg !1520, !noundef !23
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1520
  store ptr %20, ptr %23, align 8, !dbg !1520
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1520
  store i64 %22, ptr %24, align 8, !dbg !1520
  %25 = getelementptr inbounds %"alloc::vec::Vec<&str>", ptr %_0, i32 0, i32 1, !dbg !1520
  store i64 %b.1, ptr %25, align 8, !dbg !1520
  ret void, !dbg !1521
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1522 {
start:
  %ptr.dbg.spill10 = alloca ptr, align 8
  %ptr.dbg.spill9 = alloca ptr, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill8 = alloca ptr, align 8
  %size.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %self.dbg.spill5 = alloca %"core::marker::PhantomData<&str>", align 1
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1545, metadata !DIExpression()), !dbg !1552
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1550, metadata !DIExpression()), !dbg !1553
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1554, metadata !DIExpression()), !dbg !1557
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1568, metadata !DIExpression()), !dbg !1577
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1579, metadata !DIExpression()), !dbg !1583
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1585, metadata !DIExpression()), !dbg !1591
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1593, metadata !DIExpression()), !dbg !1596
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1585, metadata !DIExpression()), !dbg !1591
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1568, metadata !DIExpression()), !dbg !1577
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1579, metadata !DIExpression()), !dbg !1583
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !1566, metadata !DIExpression()), !dbg !1598
  br i1 false, label %bb1, label %bb2, !dbg !1599

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1600
  %_4 = load i64, ptr %0, align 8, !dbg !1600, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !1600
  %1 = zext i1 %_3 to i8, !dbg !1599
  store i8 %1, ptr %_2, align 1, !dbg !1599
  br label %bb3, !dbg !1599

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !1599
  br label %bb3, !dbg !1599

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !1599, !range !1601, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !1599
  br i1 %3, label %bb4, label %bb5, !dbg !1599

bb5:                                              ; preds = %bb3
  store i64 8, ptr %align.dbg.spill, align 8, !dbg !1602
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1546, metadata !DIExpression()), !dbg !1608
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1609, metadata !DIExpression()), !dbg !1613
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1615, metadata !DIExpression()), !dbg !1618
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1620, metadata !DIExpression()), !dbg !1624
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1627, metadata !DIExpression()), !dbg !1631
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1633, metadata !DIExpression()), !dbg !1637
  store i64 16, ptr %self.dbg.spill6, align 8, !dbg !1639
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1642, metadata !DIExpression()), !dbg !1649
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1651
  %rhs = load i64, ptr %4, align 8, !dbg !1651, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1651
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1648, metadata !DIExpression()), !dbg !1649
  %size = mul nuw i64 16, %rhs, !dbg !1649
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1649
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1548, metadata !DIExpression()), !dbg !1652
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1612, metadata !DIExpression()), !dbg !1653
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1654
  store i64 %size, ptr %5, align 8, !dbg !1654
  store i64 8, ptr %layout, align 8, !dbg !1654
  %self7 = load ptr, ptr %self, align 8, !dbg !1655, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1655
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1566, metadata !DIExpression()), !dbg !1598
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1656, metadata !DIExpression()), !dbg !1662
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1664, metadata !DIExpression()), !dbg !1670
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1672
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1673, metadata !DIExpression()), !dbg !1676
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1678, metadata !DIExpression()), !dbg !1682
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1685, metadata !DIExpression()), !dbg !1688
  store ptr %self7, ptr %self1, align 8, !dbg !1690
  %_20 = load ptr, ptr %self1, align 8, !dbg !1691, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1691
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1692, metadata !DIExpression()), !dbg !1698
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1700, metadata !DIExpression()), !dbg !1703
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1705, metadata !DIExpression()), !dbg !1709
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1712, metadata !DIExpression()), !dbg !1715
  store ptr %_20, ptr %self2, align 8, !dbg !1717
  %_25 = load ptr, ptr %self2, align 8, !dbg !1718, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1718
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1719, metadata !DIExpression()), !dbg !1722
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1724, metadata !DIExpression()), !dbg !1728
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1731, metadata !DIExpression()), !dbg !1734
  store ptr %_25, ptr %_11, align 8, !dbg !1736
  %6 = load ptr, ptr %_11, align 8, !dbg !1737, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1737
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1737
  %8 = load i64, ptr %7, align 8, !dbg !1737, !range !765, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1737
  %10 = load i64, ptr %9, align 8, !dbg !1737, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1737
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1737
  store i64 %8, ptr %12, align 8, !dbg !1737
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1737
  store i64 %10, ptr %13, align 8, !dbg !1737
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1738
  br label %bb6, !dbg !1739

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1740
  store i64 0, ptr %14, align 8, !dbg !1740
  br label %bb6, !dbg !1739

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1741
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1742 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1748, metadata !DIExpression()), !dbg !1755
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1753, metadata !DIExpression()), !dbg !1756
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1757, metadata !DIExpression()), !dbg !1760
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1770, metadata !DIExpression()), !dbg !1773
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1775, metadata !DIExpression()), !dbg !1778
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1780, metadata !DIExpression()), !dbg !1783
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1785, metadata !DIExpression()), !dbg !1788
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1780, metadata !DIExpression()), !dbg !1783
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1770, metadata !DIExpression()), !dbg !1773
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1775, metadata !DIExpression()), !dbg !1778
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !1768, metadata !DIExpression()), !dbg !1790
  br i1 false, label %bb1, label %bb2, !dbg !1791

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1792
  %_4 = load i64, ptr %0, align 8, !dbg !1792, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !1792
  %1 = zext i1 %_3 to i8, !dbg !1791
  store i8 %1, ptr %_2, align 1, !dbg !1791
  br label %bb3, !dbg !1791

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !1791
  br label %bb3, !dbg !1791

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !1791, !range !1601, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !1791
  br i1 %3, label %bb4, label %bb5, !dbg !1791

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !1793
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1749, metadata !DIExpression()), !dbg !1796
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1797, metadata !DIExpression()), !dbg !1801
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1803, metadata !DIExpression()), !dbg !1806
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1808, metadata !DIExpression()), !dbg !1812
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1815, metadata !DIExpression()), !dbg !1819
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1821, metadata !DIExpression()), !dbg !1825
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !1827
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1830, metadata !DIExpression()), !dbg !1835
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1837
  %rhs = load i64, ptr %4, align 8, !dbg !1837, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1837
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1834, metadata !DIExpression()), !dbg !1835
  %size = mul nuw i64 1, %rhs, !dbg !1835
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1835
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1751, metadata !DIExpression()), !dbg !1838
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1800, metadata !DIExpression()), !dbg !1839
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1840
  store i64 %size, ptr %5, align 8, !dbg !1840
  store i64 1, ptr %layout, align 8, !dbg !1840
  %self7 = load ptr, ptr %self, align 8, !dbg !1841, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1841
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1768, metadata !DIExpression()), !dbg !1790
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1842, metadata !DIExpression()), !dbg !1848
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1850, metadata !DIExpression()), !dbg !1853
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1855
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1856, metadata !DIExpression()), !dbg !1859
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1861, metadata !DIExpression()), !dbg !1865
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1868, metadata !DIExpression()), !dbg !1871
  store ptr %self7, ptr %self1, align 8, !dbg !1873
  %_20 = load ptr, ptr %self1, align 8, !dbg !1874, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1874
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1875, metadata !DIExpression()), !dbg !1878
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1880, metadata !DIExpression()), !dbg !1883
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1885, metadata !DIExpression()), !dbg !1889
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1892, metadata !DIExpression()), !dbg !1895
  store ptr %_20, ptr %self2, align 8, !dbg !1897
  %_25 = load ptr, ptr %self2, align 8, !dbg !1898, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1898
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1899, metadata !DIExpression()), !dbg !1902
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1904, metadata !DIExpression()), !dbg !1908
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1911, metadata !DIExpression()), !dbg !1914
  store ptr %_25, ptr %_11, align 8, !dbg !1916
  %6 = load ptr, ptr %_11, align 8, !dbg !1917, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1917
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1917
  %8 = load i64, ptr %7, align 8, !dbg !1917, !range !765, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1917
  %10 = load i64, ptr %9, align 8, !dbg !1917, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1917
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1917
  store i64 %8, ptr %12, align 8, !dbg !1917
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1917
  store i64 %10, ptr %13, align 8, !dbg !1917
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1918
  br label %bb6, !dbg !1919

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1920
  store i64 0, ptr %14, align 8, !dbg !1920
  br label %bb6, !dbg !1919

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1921
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1922 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1926, metadata !DIExpression()), !dbg !1929
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1927, metadata !DIExpression()), !dbg !1930
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1931, metadata !DIExpression()), !dbg !1934
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1928, metadata !DIExpression()), !dbg !1936
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1937, metadata !DIExpression()), !dbg !1940
  %2 = icmp eq i64 %layout.1, 0, !dbg !1942
  br i1 %2, label %bb2, label %bb1, !dbg !1942

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1943

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1944
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1945, metadata !DIExpression()), !dbg !1951
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1950, metadata !DIExpression()), !dbg !1954
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1955, metadata !DIExpression()), !dbg !1958
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1960, metadata !DIExpression()), !dbg !1963
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1950, metadata !DIExpression()), !dbg !1954
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1955, metadata !DIExpression()), !dbg !1958
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1960, metadata !DIExpression()), !dbg !1963
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1965, metadata !DIExpression()), !dbg !1968
  store i64 %layout.0, ptr %_8, align 8, !dbg !1970
  %_9 = load i64, ptr %_8, align 8, !dbg !1970, !range !765, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1970
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1970
  %_12 = and i1 %_10, %_11, !dbg !1970
  call void @llvm.assume(i1 %_12), !dbg !1970
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #17, !dbg !1971
  br label %bb3, !dbg !1943

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1972
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3f3a325c35da8f8bE"(ptr align 8 %self) unnamed_addr #1 !dbg !1973 {
start:
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<&str>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_10 = alloca { ptr, i64 }, align 8
  %_9 = alloca %"core::ptr::metadata::PtrRepr<[&str]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1979, metadata !DIExpression()), !dbg !1980
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1981, metadata !DIExpression()), !dbg !1987
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !1989, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1990, metadata !DIExpression()), !dbg !1996
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1998, metadata !DIExpression()), !dbg !2004
  %self2 = load ptr, ptr %self, align 8, !dbg !2006, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2006
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1998, metadata !DIExpression()), !dbg !2004
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2007, metadata !DIExpression()), !dbg !2010
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2012
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2013, metadata !DIExpression()), !dbg !2019
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2021, metadata !DIExpression()), !dbg !2027
  %1 = getelementptr inbounds %"alloc::vec::Vec<&str>", ptr %self, i32 0, i32 1, !dbg !2029
  %len = load i64, ptr %1, align 8, !dbg !2029, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2029
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2018, metadata !DIExpression()), !dbg !2030
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2031, metadata !DIExpression()), !dbg !2037
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2039
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2036, metadata !DIExpression()), !dbg !2040
  store ptr %self2, ptr %_10, align 8, !dbg !2041
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2041
  store i64 %len, ptr %2, align 8, !dbg !2041
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2042
  %4 = load ptr, ptr %3, align 8, !dbg !2042, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2042
  %6 = load i64, ptr %5, align 8, !dbg !2042, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2042
  store ptr %4, ptr %7, align 8, !dbg !2042
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2042
  store i64 %6, ptr %8, align 8, !dbg !2042
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2042
  %_2.0 = load ptr, ptr %9, align 8, !dbg !2042, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2042
  %_2.1 = load i64, ptr %10, align 8, !dbg !2042, !noundef !23
  ret void, !dbg !2043
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h9f011f53c6a568b8E"(ptr align 8 %self) unnamed_addr #1 !dbg !2044 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2049, metadata !DIExpression()), !dbg !2050
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2051, metadata !DIExpression()), !dbg !2057
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !1989, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2059, metadata !DIExpression()), !dbg !2065
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !2067, metadata !DIExpression()), !dbg !2070
  %self2 = load ptr, ptr %self, align 8, !dbg !2072, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2072
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2067, metadata !DIExpression()), !dbg !2070
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2073, metadata !DIExpression()), !dbg !2076
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2078
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2079, metadata !DIExpression()), !dbg !2083
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2085, metadata !DIExpression()), !dbg !2088
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !2090
  %len = load i64, ptr %1, align 8, !dbg !2090, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2090
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2082, metadata !DIExpression()), !dbg !2091
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2092, metadata !DIExpression()), !dbg !2096
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2098
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2095, metadata !DIExpression()), !dbg !2099
  store ptr %self2, ptr %_10, align 8, !dbg !2100
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2100
  store i64 %len, ptr %2, align 8, !dbg !2100
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2101
  %4 = load ptr, ptr %3, align 8, !dbg !2101, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2101
  %6 = load i64, ptr %5, align 8, !dbg !2101, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2101
  store ptr %4, ptr %7, align 8, !dbg !2101
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2101
  store i64 %6, ptr %8, align 8, !dbg !2101
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2101
  %_2.0 = load ptr, ptr %9, align 8, !dbg !2101, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2101
  %_2.1 = load i64, ptr %10, align 8, !dbg !2101, !noundef !23
  ret void, !dbg !2102
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2eed270e19c9b782E"(ptr align 8 %self) unnamed_addr #1 !dbg !2103 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2109, metadata !DIExpression()), !dbg !2113
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !2114
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !2115
  %1 = load i64, ptr %0, align 8, !dbg !2115, !range !2116, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !2115
  %_4 = select i1 %2, i64 0, i64 1, !dbg !2115
  %3 = icmp eq i64 %_4, 1, !dbg !2115
  br i1 %3, label %bb2, label %bb4, !dbg !2115

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !2117, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !2117
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2110, metadata !DIExpression()), !dbg !2117
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !2118
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !2118
  %layout.0 = load i64, ptr %5, align 8, !dbg !2118, !range !765, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !2118
  %layout.1 = load i64, ptr %6, align 8, !dbg !2118, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !2118
  store i64 %layout.0, ptr %7, align 8, !dbg !2118
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !2118
  store i64 %layout.1, ptr %8, align 8, !dbg !2118
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2112, metadata !DIExpression()), !dbg !2118
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !2119
  br label %bb4, !dbg !2120

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !2121
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf0a4d9628b44aa8bE"(ptr align 8 %self) unnamed_addr #1 !dbg !2122 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2127, metadata !DIExpression()), !dbg !2131
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !2132
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !2133
  %1 = load i64, ptr %0, align 8, !dbg !2133, !range !2116, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !2133
  %_4 = select i1 %2, i64 0, i64 1, !dbg !2133
  %3 = icmp eq i64 %_4, 1, !dbg !2133
  br i1 %3, label %bb2, label %bb4, !dbg !2133

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !2134, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !2134
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2128, metadata !DIExpression()), !dbg !2134
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !2135
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !2135
  %layout.0 = load i64, ptr %5, align 8, !dbg !2135, !range !765, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !2135
  %layout.1 = load i64, ptr %6, align 8, !dbg !2135, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !2135
  store i64 %layout.0, ptr %7, align 8, !dbg !2135
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !2135
  store i64 %layout.1, ptr %8, align 8, !dbg !2135
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2130, metadata !DIExpression()), !dbg !2135
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !2136
  br label %bb4, !dbg !2137

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !2138
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @"_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h775fbe7f3f0a0803E"(ptr align 8 %self) unnamed_addr #2 !dbg !2139 {
start:
  %self.dbg.spill15 = alloca i64, align 8
  %len.dbg.spill13 = alloca ptr, align 8
  %self.dbg.spill12 = alloca ptr, align 8
  %self.dbg.spill10 = alloca ptr, align 8
  %self.dbg.spill9 = alloca ptr, align 8
  %self.ref0.dbg.spill7 = alloca ptr, align 8
  %old.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %self.dbg.spill6 = alloca ptr, align 8
  %self.dbg.spill4 = alloca ptr, align 8
  %other.ref0.dbg.spill = alloca ptr, align 8
  %end.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_24 = alloca ptr, align 8
  %_2 = alloca i8, align 1
  %_0 = alloca ptr, align 8
  %count.dbg.spill = alloca i64, align 8
  %delta.dbg.spill = alloca i64, align 8
  %rhs.dbg.spill = alloca i64, align 8
  %offset.dbg.spill = alloca i64, align 8
  store i64 1, ptr %offset.dbg.spill, align 8, !dbg !2173
  call void @llvm.dbg.declare(metadata ptr %offset.dbg.spill, metadata !2180, metadata !DIExpression()), !dbg !2173
  store i64 1, ptr %rhs.dbg.spill, align 8, !dbg !2190
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !2195, metadata !DIExpression()), !dbg !2190
  store i64 1, ptr %delta.dbg.spill, align 8, !dbg !2197
  call void @llvm.dbg.declare(metadata ptr %delta.dbg.spill, metadata !2204, metadata !DIExpression()), !dbg !2197
  store i64 1, ptr %count.dbg.spill, align 8, !dbg !2206
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !2215, metadata !DIExpression()), !dbg !2206
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !2206
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2168, metadata !DIExpression()), !dbg !2217
  %0 = load ptr, ptr %self.dbg.spill, align 8, !dbg !2206, !nonnull !23, !align !1989, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8, !dbg !2206
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2218, metadata !DIExpression()), !dbg !2226
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2179, metadata !DIExpression()), !dbg !2228
  br i1 false, label %bb1, label %bb2, !dbg !2229

bb2:                                              ; preds = %start
  %self1 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !2229
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !2229
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !2230, metadata !DIExpression()), !dbg !2240
  %end = load ptr, ptr %self1, align 8, !dbg !2229, !nonnull !23, !noundef !23
  store ptr %end, ptr %end.dbg.spill, align 8, !dbg !2229
  call void @llvm.dbg.declare(metadata ptr %end.dbg.spill, metadata !2171, metadata !DIExpression()), !dbg !2242
  store ptr %end.dbg.spill, ptr %other.ref0.dbg.spill, align 8, !dbg !2229
  call void @llvm.dbg.declare(metadata ptr %other.ref0.dbg.spill, metadata !2225, metadata !DIExpression()), !dbg !2243
  call void @llvm.dbg.declare(metadata ptr %end.dbg.spill, metadata !2244, metadata !DIExpression()), !dbg !2247
  %self3 = load ptr, ptr %self, align 8, !dbg !2249, !nonnull !23, !noundef !23
  store ptr %self3, ptr %self.dbg.spill4, align 8, !dbg !2249
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2250, metadata !DIExpression()), !dbg !2253
  %1 = icmp eq ptr %self3, %end, !dbg !2249
  %2 = zext i1 %1 to i8, !dbg !2249
  store i8 %2, ptr %_2, align 1, !dbg !2249
  br label %bb3, !dbg !2229

bb1:                                              ; preds = %start
  %3 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !2229
  %self5 = load ptr, ptr %3, align 8, !dbg !2229, !noundef !23
  store ptr %self5, ptr %self.dbg.spill6, align 8, !dbg !2229
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !2255, metadata !DIExpression()), !dbg !2260
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !2262, metadata !DIExpression()), !dbg !2267
  %len = ptrtoint ptr %self5 to i64, !dbg !2269
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2269
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2169, metadata !DIExpression()), !dbg !2270
  %4 = icmp eq i64 %len, 0, !dbg !2270
  %5 = zext i1 %4 to i8, !dbg !2270
  store i8 %5, ptr %_2, align 1, !dbg !2270
  br label %bb3, !dbg !2229

bb3:                                              ; preds = %bb1, %bb2
  %6 = load i8, ptr %_2, align 1, !dbg !2229, !range !1601, !noundef !23
  %7 = trunc i8 %6 to i1, !dbg !2229
  br i1 %7, label %bb4, label %bb5, !dbg !2229

bb5:                                              ; preds = %bb3
  %old = load ptr, ptr %self, align 8, !dbg !2271, !nonnull !23, !noundef !23
  store ptr %old, ptr %old.dbg.spill, align 8, !dbg !2271
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !2181, metadata !DIExpression()), !dbg !2272
  store ptr %old.dbg.spill, ptr %self.ref0.dbg.spill7, align 8, !dbg !2271
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !2273, metadata !DIExpression()), !dbg !2279
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !2281, metadata !DIExpression()), !dbg !2284
  br i1 false, label %bb7, label %bb8, !dbg !2286

bb4:                                              ; preds = %bb3
  store ptr null, ptr %_0, align 8, !dbg !2287
  br label %bb6, !dbg !2288

bb8:                                              ; preds = %bb5
  %self8 = load ptr, ptr %self, align 8, !dbg !2289, !nonnull !23, !noundef !23
  store ptr %self8, ptr %self.dbg.spill9, align 8, !dbg !2289
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill9, metadata !2203, metadata !DIExpression()), !dbg !2290
  store ptr %self8, ptr %self.dbg.spill10, align 8, !dbg !2291
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill10, metadata !2214, metadata !DIExpression()), !dbg !2292
  %_26 = getelementptr inbounds { ptr, i64 }, ptr %self8, i64 1, !dbg !2293
  store ptr %_26, ptr %_24, align 8, !dbg !2294
  %8 = load ptr, ptr %_24, align 8, !dbg !2295, !nonnull !23, !noundef !23
  store ptr %8, ptr %self, align 8, !dbg !2295
  br label %bb9, !dbg !2286

bb7:                                              ; preds = %bb5
  %self11 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !2286
  store ptr %self11, ptr %self.dbg.spill12, align 8, !dbg !2286
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill12, metadata !2296, metadata !DIExpression()), !dbg !2304
  store ptr %self11, ptr %len.dbg.spill13, align 8, !dbg !2306
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill13, metadata !2183, metadata !DIExpression()), !dbg !2307
  %self14 = load i64, ptr %self11, align 8, !dbg !2308, !noundef !23
  store i64 %self14, ptr %self.dbg.spill15, align 8, !dbg !2308
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill15, metadata !2194, metadata !DIExpression()), !dbg !2190
  %_20 = sub nuw i64 %self14, 1, !dbg !2190
  store i64 %_20, ptr %self11, align 8, !dbg !2309
  br label %bb9, !dbg !2286

bb9:                                              ; preds = %bb7, %bb8
  store ptr %old, ptr %_0, align 8, !dbg !2310
  br label %bb6, !dbg !2288

bb6:                                              ; preds = %bb9, %bb4
  %9 = load ptr, ptr %_0, align 8, !dbg !2311, !align !1989, !noundef !23
  ret ptr %9, !dbg !2311
}

; Function Attrs: nonlazybind uwtable
define internal { ptr, ptr } @"_ZN94_$LT$$RF$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h3ae6a6ed07fcbf14E"(ptr align 8 %self) unnamed_addr #1 !dbg !2312 {
start:
  %ptr.dbg.spill5 = alloca ptr, align 8
  %addr.dbg.spill = alloca i64, align 8
  %count.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill4 = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill3 = alloca ptr, align 8
  %self.dbg.spill1 = alloca %"core::marker::PhantomData<&str>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_17 = alloca ptr, align 8
  %end_or_len = alloca ptr, align 8
  %_11 = alloca { ptr, i64 }, align 8
  %_10 = alloca %"core::ptr::metadata::PtrRepr<[&str]>", align 8
  %_0 = alloca { ptr, ptr }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2318, metadata !DIExpression()), !dbg !2319
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2320, metadata !DIExpression()), !dbg !2330
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2332, metadata !DIExpression()), !dbg !2338
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !1989, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2340, metadata !DIExpression()), !dbg !2343
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !2345, metadata !DIExpression()), !dbg !2348
  call void @llvm.dbg.declare(metadata ptr %end_or_len, metadata !2350, metadata !DIExpression()), !dbg !2361
  %self2 = load ptr, ptr %self, align 8, !dbg !2369, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2369
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2345, metadata !DIExpression()), !dbg !2348
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2370, metadata !DIExpression()), !dbg !2373
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2375
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2376, metadata !DIExpression()), !dbg !2384
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2386, metadata !DIExpression()), !dbg !2392
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2394, metadata !DIExpression()), !dbg !2397
  %1 = getelementptr inbounds %"alloc::vec::Vec<&str>", ptr %self, i32 0, i32 1, !dbg !2399
  %len = load i64, ptr %1, align 8, !dbg !2399, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2399
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2383, metadata !DIExpression()), !dbg !2400
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2391, metadata !DIExpression()), !dbg !2401
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2402, metadata !DIExpression()), !dbg !2408
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2410
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2407, metadata !DIExpression()), !dbg !2411
  store ptr %self2, ptr %_11, align 8, !dbg !2412
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_11, i32 0, i32 1, !dbg !2412
  store i64 %len, ptr %2, align 8, !dbg !2412
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_11, i32 0, i32 0, !dbg !2413
  %4 = load ptr, ptr %3, align 8, !dbg !2413, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_11, i32 0, i32 1, !dbg !2413
  %6 = load i64, ptr %5, align 8, !dbg !2413, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2413
  store ptr %4, ptr %7, align 8, !dbg !2413
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2413
  store i64 %6, ptr %8, align 8, !dbg !2413
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2413
  %self.0 = load ptr, ptr %9, align 8, !dbg !2413, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2413
  %self.1 = load i64, ptr %10, align 8, !dbg !2413, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill4, i32 0, i32 0, !dbg !2413
  store ptr %self.0, ptr %11, align 8, !dbg !2413
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill4, i32 0, i32 1, !dbg !2413
  store i64 %self.1, ptr %12, align 8, !dbg !2413
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2367, metadata !DIExpression()), !dbg !2414
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2359, metadata !DIExpression()), !dbg !2415
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2416, metadata !DIExpression()), !dbg !2421
  store ptr %self.0, ptr %ptr.dbg.spill, align 8, !dbg !2423
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2360, metadata !DIExpression()), !dbg !2424
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2425, metadata !DIExpression()), !dbg !2429
  br i1 false, label %bb1, label %bb2, !dbg !2431

bb2:                                              ; preds = %start
  store i64 %self.1, ptr %count.dbg.spill, align 8, !dbg !2432
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !2428, metadata !DIExpression()), !dbg !2433
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.0, i64 %self.1, !dbg !2434
  store ptr %13, ptr %end_or_len, align 8, !dbg !2434
  br label %bb3, !dbg !2435

bb1:                                              ; preds = %start
  store i64 %self.1, ptr %addr.dbg.spill, align 8, !dbg !2436
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !2437, metadata !DIExpression()), !dbg !2442
  %14 = inttoptr i64 %self.1 to ptr, !dbg !2444
  store ptr %14, ptr %end_or_len, align 8, !dbg !2444
  br label %bb3, !dbg !2435

bb3:                                              ; preds = %bb1, %bb2
  store ptr %self.0, ptr %ptr.dbg.spill5, align 8, !dbg !2445
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2446, metadata !DIExpression()), !dbg !2449
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2451, metadata !DIExpression()), !dbg !2455
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2458, metadata !DIExpression()), !dbg !2461
  store ptr %self.0, ptr %_17, align 8, !dbg !2463
  %_19 = load ptr, ptr %end_or_len, align 8, !dbg !2464, !noundef !23
  %15 = load ptr, ptr %_17, align 8, !dbg !2465, !nonnull !23, !noundef !23
  store ptr %15, ptr %_0, align 8, !dbg !2465
  %16 = getelementptr inbounds { ptr, ptr }, ptr %_0, i32 0, i32 1, !dbg !2465
  store ptr %_19, ptr %16, align 8, !dbg !2465
  %17 = getelementptr inbounds { ptr, ptr }, ptr %_0, i32 0, i32 0, !dbg !2466
  %18 = load ptr, ptr %17, align 8, !dbg !2466, !nonnull !23, !noundef !23
  %19 = getelementptr inbounds { ptr, ptr }, ptr %_0, i32 0, i32 1, !dbg !2466
  %20 = load ptr, ptr %19, align 8, !dbg !2466, !noundef !23
  %21 = insertvalue { ptr, ptr } poison, ptr %18, 0, !dbg !2466
  %22 = insertvalue { ptr, ptr } %21, ptr %20, 1, !dbg !2466
  ret { ptr, ptr } %22, !dbg !2466
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN12for_cf_cargo4main17hd17a532910f64cacE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !2467 {
start:
  %raw_ptr.dbg.spill = alloca ptr, align 8
  %c_string.dbg.spill = alloca { ptr, i64 }, align 8
  %s.dbg.spill = alloca ptr, align 8
  %0 = alloca { ptr, i32 }, align 8
  %_17 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %_12 = alloca ptr, align 8
  %iter = alloca { ptr, ptr }, align 8
  %strings = alloca %"alloc::vec::Vec<&str>", align 8
  call void @llvm.dbg.declare(metadata ptr %strings, metadata !2471, metadata !DIExpression()), !dbg !2481
  call void @llvm.dbg.declare(metadata ptr %iter, metadata !2473, metadata !DIExpression()), !dbg !2482
  %_5 = call ptr @_ZN5alloc5alloc15exchange_malloc17h9ca0b3d0ea9d02b6E(i64 48, i64 8), !dbg !2483
  %_26 = ptrtoint ptr %_5 to i64, !dbg !2483
  %_29 = and i64 %_26, 7, !dbg !2483
  %_30 = icmp eq i64 %_29, 0, !dbg !2483
  %1 = call i1 @llvm.expect.i1(i1 %_30, i1 true), !dbg !2483
  br i1 %1, label %bb15, label %panic, !dbg !2483

bb15:                                             ; preds = %start
  %2 = getelementptr inbounds [3 x { ptr, i64 }], ptr %_5, i64 0, i64 0, !dbg !2483
  %3 = getelementptr inbounds { ptr, i64 }, ptr %2, i32 0, i32 0, !dbg !2483
  store ptr @alloc_b515dfa88d25392ccdd306c42f34936e, ptr %3, align 8, !dbg !2483
  %4 = getelementptr inbounds { ptr, i64 }, ptr %2, i32 0, i32 1, !dbg !2483
  store i64 4, ptr %4, align 8, !dbg !2483
  %5 = getelementptr inbounds [3 x { ptr, i64 }], ptr %_5, i64 0, i64 1, !dbg !2483
  %6 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0, !dbg !2483
  store ptr @alloc_bb87674feef76b6289d4aeb0026f33b6, ptr %6, align 8, !dbg !2483
  %7 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1, !dbg !2483
  store i64 4, ptr %7, align 8, !dbg !2483
  %8 = getelementptr inbounds [3 x { ptr, i64 }], ptr %_5, i64 0, i64 2, !dbg !2483
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !2483
  store ptr @alloc_e97265e9d60ca1aef57d13a519698a25, ptr %9, align 8, !dbg !2483
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !2483
  store i64 5, ptr %10, align 8, !dbg !2483
  call void @"_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8into_vec17hbaeb284cbb561694E"(ptr sret(%"alloc::vec::Vec<&str>") align 8 %strings, ptr align 8 %_5, i64 3), !dbg !2483
  %11 = invoke { ptr, ptr } @"_ZN94_$LT$$RF$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h3ae6a6ed07fcbf14E"(ptr align 8 %strings)
          to label %bb3 unwind label %cleanup, !dbg !2484

panic:                                            ; preds = %start
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 8, i64 %_26, ptr align 8 @alloc_7c77610fb6e4077978e559d39f2ad88c) #18, !dbg !2483
  unreachable, !dbg !2483

bb13:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E"(ptr align 8 %strings) #14
          to label %bb14 unwind label %terminate, !dbg !2485

cleanup:                                          ; preds = %bb11, %bb10, %bb9, %bb6, %bb4, %bb15
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  %15 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %13, ptr %15, align 8
  %16 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %14, ptr %16, align 8
  br label %bb13

bb3:                                              ; preds = %bb15
  %_9.0 = extractvalue { ptr, ptr } %11, 0, !dbg !2484
  %_9.1 = extractvalue { ptr, ptr } %11, 1, !dbg !2484
  %17 = getelementptr inbounds { ptr, ptr }, ptr %iter, i32 0, i32 0, !dbg !2484
  store ptr %_9.0, ptr %17, align 8, !dbg !2484
  %18 = getelementptr inbounds { ptr, ptr }, ptr %iter, i32 0, i32 1, !dbg !2484
  store ptr %_9.1, ptr %18, align 8, !dbg !2484
  br label %bb4, !dbg !2486

bb4:                                              ; preds = %bb16, %bb3
  %19 = invoke align 8 ptr @"_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h775fbe7f3f0a0803E"(ptr align 8 %iter)
          to label %bb5 unwind label %cleanup, !dbg !2482

bb5:                                              ; preds = %bb4
  store ptr %19, ptr %_12, align 8, !dbg !2482
  %20 = load ptr, ptr %_12, align 8, !dbg !2482, !noundef !23
  %21 = ptrtoint ptr %20 to i64, !dbg !2482
  %22 = icmp eq i64 %21, 0, !dbg !2482
  %_14 = select i1 %22, i64 0, i64 1, !dbg !2482
  %23 = icmp eq i64 %_14, 0, !dbg !2482
  br i1 %23, label %bb8, label %bb6, !dbg !2482

bb8:                                              ; preds = %bb5
  call void @"_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E"(ptr align 8 %strings), !dbg !2485
  ret void, !dbg !2487

bb6:                                              ; preds = %bb5
  %s = load ptr, ptr %_12, align 8, !dbg !2489, !nonnull !23, !align !1989, !noundef !23
  store ptr %s, ptr %s.dbg.spill, align 8, !dbg !2489
  call void @llvm.dbg.declare(metadata ptr %s.dbg.spill, metadata !2475, metadata !DIExpression()), !dbg !2490
  %24 = getelementptr inbounds { ptr, i64 }, ptr %s, i32 0, i32 0, !dbg !2491
  %_18.0 = load ptr, ptr %24, align 8, !dbg !2491, !nonnull !23, !align !403, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %s, i32 0, i32 1, !dbg !2491
  %_18.1 = load i64, ptr %25, align 8, !dbg !2491, !noundef !23
  invoke void @_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_17, ptr align 1 %_18.0, i64 %_18.1)
          to label %bb9 unwind label %cleanup, !dbg !2492

bb9:                                              ; preds = %bb6
  %26 = invoke { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE"(ptr align 8 %_17, ptr align 1 @alloc_46448fba14f8c80d890c1262c140d2e0, i64 19, ptr align 8 @alloc_5e225cc7687bc5648dd70710e29bec5a)
          to label %bb10 unwind label %cleanup, !dbg !2492

bb10:                                             ; preds = %bb9
  %c_string.0 = extractvalue { ptr, i64 } %26, 0, !dbg !2492
  %c_string.1 = extractvalue { ptr, i64 } %26, 1, !dbg !2492
  %27 = getelementptr inbounds { ptr, i64 }, ptr %c_string.dbg.spill, i32 0, i32 0, !dbg !2492
  store ptr %c_string.0, ptr %27, align 8, !dbg !2492
  %28 = getelementptr inbounds { ptr, i64 }, ptr %c_string.dbg.spill, i32 0, i32 1, !dbg !2492
  store i64 %c_string.1, ptr %28, align 8, !dbg !2492
  call void @llvm.dbg.declare(metadata ptr %c_string.dbg.spill, metadata !2477, metadata !DIExpression()), !dbg !2493
  %raw_ptr = invoke ptr @_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE(ptr align 1 %c_string.0, i64 %c_string.1)
          to label %bb11 unwind label %cleanup, !dbg !2494

bb11:                                             ; preds = %bb10
  store ptr %raw_ptr, ptr %raw_ptr.dbg.spill, align 8, !dbg !2494
  call void @llvm.dbg.declare(metadata ptr %raw_ptr.dbg.spill, metadata !2479, metadata !DIExpression()), !dbg !2495
  invoke void @print(ptr %raw_ptr)
          to label %bb16 unwind label %cleanup, !dbg !2496

bb16:                                             ; preds = %bb11
  br label %bb4, !dbg !2496

bb7:                                              ; No predecessors!
  unreachable, !dbg !2482

terminate:                                        ; preds = %bb13
  %29 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %30 = extractvalue { ptr, i32 } %29, 0
  %31 = extractvalue { ptr, i32 } %29, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !2497
  unreachable, !dbg !2497

bb14:                                             ; preds = %bb13
  %32 = load ptr, ptr %0, align 8, !dbg !2497, !noundef !23
  %33 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !2497
  %34 = load i32, ptr %33, align 8, !dbg !2497, !noundef !23
  %35 = insertvalue { ptr, i32 } poison, ptr %32, 0, !dbg !2497
  %36 = insertvalue { ptr, i32 } %35, i32 %34, 1, !dbg !2497
  resume { ptr, i32 } %36, !dbg !2497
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

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #7

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #8

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #9

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #10

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #11

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #12

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64, i64, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare void @print(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #13 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hf11ddfb25f98e61fE(ptr @_ZN12for_cf_cargo4main17hd17a532910f64cacE, i64 %3, ptr %1, i8 0)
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
attributes #7 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #9 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #13 = { nonlazybind "target-cpu"="x86-64" }
attributes #14 = { noinline }
attributes #15 = { noinline noreturn nounwind }
attributes #16 = { noreturn }
attributes #17 = { nounwind }
attributes #18 = { noreturn nounwind }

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
!78 = !DIFile(filename: "src/main.rs/@/vointqnorpmyvz6", directory: "/tmp/project")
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
!149 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h218bfe71f8fc6acbE", scope: !151, file: !150, line: 131, type: !153, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !159, retainedNodes: !155)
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
!163 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h8c7785508b8138beE", scope: !165, file: !164, line: 292, type: !166, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !169, retainedNodes: !168)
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
!176 = !{i32 2658310}
!177 = !DILocation(line: 141, column: 2, scope: !149)
!178 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hf11ddfb25f98e61fE", scope: !16, file: !179, line: 159, type: !180, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !169, retainedNodes: !184)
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
!200 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf2bdcc25c937ab5dE", scope: !15, file: !179, line: 166, type: !201, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !169, retainedNodes: !205)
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
!211 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he5652074ab436f61E", scope: !213, file: !212, line: 1888, type: !224, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !226, retainedNodes: !227)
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
!226 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he5652074ab436f61E", scope: !213, file: !212, line: 1888, type: !224, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!227 = !{!210}
!228 = !DILocation(line: 1888, column: 19, scope: !211, inlinedAt: !229)
!229 = !DILocation(line: 166, column: 92, scope: !200)
!230 = !DILocalVariable(name: "self", scope: !231, file: !232, line: 593, type: !238, align: 8)
!231 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hbf84519946f74c41E", scope: !217, file: !232, line: 593, type: !233, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !236, retainedNodes: !237)
!232 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!233 = !DISubroutineType(types: !234)
!234 = !{!203, !235}
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!236 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hbf84519946f74c41E", scope: !217, file: !232, line: 593, type: !233, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!237 = !{!230}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!239 = !DILocation(line: 593, column: 19, scope: !231, inlinedAt: !240)
!240 = !DILocation(line: 1889, column: 16, scope: !211, inlinedAt: !229)
!241 = !DILocation(line: 594, column: 9, scope: !231, inlinedAt: !240)
!242 = !DILocation(line: 166, column: 100, scope: !200)
!243 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hbcaedfa1da12f637E", scope: !245, file: !244, line: 250, type: !248, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !254, retainedNodes: !251)
!244 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!245 = !DINamespace(name: "FnOnce", scope: !246)
!246 = !DINamespace(name: "function", scope: !247)
!247 = !DINamespace(name: "ops", scope: !50)
!248 = !DISubroutineType(types: !249)
!249 = !{!203, !250}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!251 = !{!252, !253}
!252 = !DILocalVariable(arg: 1, scope: !243, file: !244, line: 250, type: !250)
!253 = !DILocalVariable(arg: 2, scope: !243, file: !244, line: 250, type: !7)
!254 = !{!255, !256}
!255 = !DITemplateTypeParameter(name: "Self", type: !14)
!256 = !DITemplateTypeParameter(name: "Args", type: !7)
!257 = !DILocation(line: 250, column: 5, scope: !243)
!258 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb161391c75faf371E", scope: !245, file: !244, line: 250, type: !259, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !254, retainedNodes: !261)
!259 = !DISubroutineType(types: !260)
!260 = !{!203, !14}
!261 = !{!262, !263}
!262 = !DILocalVariable(arg: 1, scope: !258, file: !244, line: 250, type: !14)
!263 = !DILocalVariable(arg: 2, scope: !258, file: !244, line: 250, type: !7)
!264 = !DILocation(line: 250, column: 5, scope: !258)
!265 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hffb3fb3ab3bd663aE", scope: !245, file: !244, line: 250, type: !153, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !269, retainedNodes: !266)
!266 = !{!267, !268}
!267 = !DILocalVariable(arg: 1, scope: !265, file: !244, line: 250, type: !20)
!268 = !DILocalVariable(arg: 2, scope: !265, file: !244, line: 250, type: !7)
!269 = !{!270, !256}
!270 = !DITemplateTypeParameter(name: "Self", type: !20)
!271 = !DILocation(line: 250, column: 5, scope: !265)
!272 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h4b30fc7fa76c8fdeE", scope: !49, file: !273, line: 497, type: !274, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !279, retainedNodes: !277)
!273 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!274 = !DISubroutineType(types: !275)
!275 = !{null, !276}
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!277 = !{!278}
!278 = !DILocalVariable(arg: 1, scope: !272, file: !273, line: 497, type: !276)
!279 = !{!280}
!280 = !DITemplateTypeParameter(name: "T", type: !39)
!281 = !DILocation(line: 497, column: 1, scope: !272)
!282 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E", scope: !49, file: !273, line: 497, type: !283, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !288, retainedNodes: !286)
!283 = !DISubroutineType(types: !284)
!284 = !{null, !285}
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!286 = !{!287}
!287 = !DILocalVariable(arg: 1, scope: !282, file: !273, line: 497, type: !285)
!288 = !{!289}
!289 = !DITemplateTypeParameter(name: "T", type: !32)
!290 = !DILocation(line: 497, column: 1, scope: !282)
!291 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<&str, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E", scope: !49, file: !273, line: 497, type: !292, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !321)
!292 = !DISubroutineType(types: !293)
!293 = !{null, !294}
!294 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<&str, alloc::alloc::Global>", baseType: !295, size: 64, align: 64, dwarfAddressSpace: 0)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<&str, alloc::alloc::Global>", scope: !40, file: !2, size: 192, align: 64, elements: !296, templateParams: !319, identifier: "a6fdae68412a91d1911e8737349c79fd")
!296 = !{!297, !320}
!297 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !295, file: !2, baseType: !298, size: 128, align: 64)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<&str, alloc::alloc::Global>", scope: !44, file: !2, size: 128, align: 64, elements: !299, templateParams: !319, identifier: "2c7a6045e44b604d6a6b9dd71e4cd421")
!299 = !{!300, !317, !318}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !298, file: !2, baseType: !301, size: 64, align: 64)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<&str>", scope: !48, file: !2, size: 64, align: 64, elements: !302, templateParams: !313, identifier: "bd60f520efd45a82defc73606328ef2")
!302 = !{!303, !315}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !301, file: !2, baseType: !304, size: 64, align: 64)
!304 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<&str>", scope: !54, file: !2, size: 64, align: 64, elements: !305, templateParams: !313, identifier: "146f85327dbfe8f7bda0544bcba2ddf1")
!305 = !{!306}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !304, file: !2, baseType: !307, size: 64, align: 64)
!307 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const &str", baseType: !308, size: 64, align: 64, dwarfAddressSpace: 0)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !309, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!309 = !{!310, !312}
!310 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !308, file: !2, baseType: !311, size: 64, align: 64)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !308, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!313 = !{!314}
!314 = !DITemplateTypeParameter(name: "T", type: !308)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !301, file: !2, baseType: !316, align: 8)
!316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<&str>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !313, identifier: "30d3bc669a7064b87b5932b1d26d6b5e")
!317 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !298, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !298, file: !2, baseType: !66, align: 8)
!319 = !{!314, !69}
!320 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !295, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!321 = !{!322}
!322 = !DILocalVariable(arg: 1, scope: !291, file: !273, line: 497, type: !294)
!323 = !{!324}
!324 = !DITemplateTypeParameter(name: "T", type: !295)
!325 = !DILocation(line: 497, column: 1, scope: !291)
!326 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h76d40a5430eb6b78E", scope: !49, file: !273, line: 497, type: !327, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !332, retainedNodes: !330)
!327 = !DISubroutineType(types: !328)
!328 = !{null, !329}
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!330 = !{!331}
!331 = !DILocalVariable(arg: 1, scope: !326, file: !273, line: 497, type: !329)
!332 = !{!333}
!333 = !DITemplateTypeParameter(name: "T", type: !43)
!334 = !DILocation(line: 497, column: 1, scope: !326)
!335 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<&str, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE", scope: !49, file: !273, line: 497, type: !336, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !341, retainedNodes: !339)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !338}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<&str, alloc::alloc::Global>", baseType: !298, size: 64, align: 64, dwarfAddressSpace: 0)
!339 = !{!340}
!340 = !DILocalVariable(arg: 1, scope: !335, file: !273, line: 497, type: !338)
!341 = !{!342}
!342 = !DITemplateTypeParameter(name: "T", type: !298)
!343 = !DILocation(line: 497, column: 1, scope: !335)
!344 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h874e683409706153E", scope: !49, file: !273, line: 497, type: !345, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !349, retainedNodes: !347)
!345 = !DISubroutineType(types: !346)
!346 = !{null, !250}
!347 = !{!348}
!348 = !DILocalVariable(arg: 1, scope: !344, file: !273, line: 497, type: !250)
!349 = !{!350}
!350 = !DITemplateTypeParameter(name: "T", type: !14)
!351 = !DILocation(line: 497, column: 1, scope: !344)
!352 = distinct !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE", scope: !354, file: !353, line: 1027, type: !378, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !370, declaration: !389, retainedNodes: !390)
!353 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!354 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !355, file: !2, size: 256, align: 64, elements: !356, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!355 = !DINamespace(name: "result", scope: !50)
!356 = !{!357}
!357 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !354, file: !2, size: 256, align: 64, elements: !358, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !377)
!358 = !{!359, !373}
!359 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !357, file: !2, baseType: !360, size: 256, align: 64, extraData: i128 0)
!360 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !354, file: !2, size: 256, align: 64, elements: !361, templateParams: !370, identifier: "2a877efd991d226819b8faa0f7fe0501")
!361 = !{!362}
!362 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !360, file: !2, baseType: !363, size: 128, align: 64, offset: 64)
!363 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !364, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!364 = !{!365}
!365 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !363, file: !2, baseType: !366, size: 128, align: 64)
!366 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !367, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!367 = !{!368, !369}
!368 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !366, file: !2, baseType: !311, size: 64, align: 64)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !366, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!370 = !{!371, !372}
!371 = !DITemplateTypeParameter(name: "T", type: !363)
!372 = !DITemplateTypeParameter(name: "E", type: !32)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !357, file: !2, baseType: !374, size: 256, align: 64)
!374 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !354, file: !2, size: 256, align: 64, elements: !375, templateParams: !370, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!375 = !{!376}
!376 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !374, file: !2, baseType: !32, size: 256, align: 64)
!377 = !DIDerivedType(tag: DW_TAG_member, scope: !354, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!378 = !DISubroutineType(types: !379)
!379 = !{!363, !354, !308, !380}
!380 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !381, size: 64, align: 64, dwarfAddressSpace: 0)
!381 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !382, file: !2, size: 192, align: 64, elements: !384, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!382 = !DINamespace(name: "location", scope: !383)
!383 = !DINamespace(name: "panic", scope: !50)
!384 = !{!385, !386, !388}
!385 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !381, file: !2, baseType: !308, size: 128, align: 64)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !381, file: !2, baseType: !387, size: 32, align: 32, offset: 128)
!387 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !381, file: !2, baseType: !387, size: 32, align: 32, offset: 160)
!389 = !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE", scope: !354, file: !353, line: 1027, type: !378, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !370)
!390 = !{!391, !392, !393, !395}
!391 = !DILocalVariable(name: "self", arg: 1, scope: !352, file: !353, line: 1027, type: !354)
!392 = !DILocalVariable(name: "msg", arg: 2, scope: !352, file: !353, line: 1027, type: !308)
!393 = !DILocalVariable(name: "t", scope: !394, file: !353, line: 1032, type: !363, align: 8)
!394 = distinct !DILexicalBlock(scope: !352, file: !353, line: 1032, column: 13)
!395 = !DILocalVariable(name: "e", scope: !396, file: !353, line: 1033, type: !32, align: 8)
!396 = distinct !DILexicalBlock(scope: !352, file: !353, line: 1033, column: 13)
!397 = !DILocation(line: 1027, column: 19, scope: !352)
!398 = !DILocation(line: 1027, column: 25, scope: !352)
!399 = !DILocation(line: 1033, column: 17, scope: !396)
!400 = !DILocation(line: 1031, column: 15, scope: !352)
!401 = !DILocation(line: 1031, column: 9, scope: !352)
!402 = !DILocation(line: 1032, column: 16, scope: !352)
!403 = !{i64 1}
!404 = !DILocation(line: 1032, column: 16, scope: !394)
!405 = !DILocation(line: 1035, column: 6, scope: !352)
!406 = !DILocation(line: 1033, column: 17, scope: !352)
!407 = !DILocation(line: 1033, column: 23, scope: !396)
!408 = !DILocation(line: 1033, column: 44, scope: !352)
!409 = !DILocation(line: 1027, column: 5, scope: !352)
!410 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha6f2527b1be2933bE", scope: !411, file: !212, line: 2252, type: !412, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !414)
!411 = !DINamespace(name: "{impl#53}", scope: !214)
!412 = !DISubroutineType(types: !413)
!413 = !{!213, !7}
!414 = !{!415, !416}
!415 = !DILocalVariable(name: "self", scope: !410, file: !212, line: 2252, type: !7, align: 1)
!416 = !DILocalVariable(arg: 1, scope: !410, file: !212, line: 2252, type: !7)
!417 = !DILocation(line: 2252, column: 15, scope: !410)
!418 = !DILocation(line: 2254, column: 6, scope: !410)
!419 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E", scope: !363, file: !420, line: 261, type: !421, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !423, retainedNodes: !424)
!420 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!421 = !DISubroutineType(types: !422)
!422 = !{!354, !308}
!423 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E", scope: !363, file: !420, line: 261, type: !421, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!424 = !{!425}
!425 = !DILocalVariable(name: "t", arg: 1, scope: !419, file: !420, line: 261, type: !308)
!426 = !DILocation(line: 261, column: 34, scope: !419)
!427 = !DILocation(line: 316, column: 9, scope: !419)
!428 = !DILocation(line: 317, column: 6, scope: !419)
!429 = distinct !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE", scope: !363, file: !420, line: 450, type: !430, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !434, retainedNodes: !435)
!430 = !DISubroutineType(types: !431)
!431 = !{!432, !363}
!432 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !433, size: 64, align: 64, dwarfAddressSpace: 0)
!433 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!434 = !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE", scope: !363, file: !420, line: 450, type: !430, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!435 = !{!436}
!436 = !DILocalVariable(name: "self", arg: 1, scope: !429, file: !420, line: 450, type: !363)
!437 = !DILocalVariable(name: "alloc", scope: !438, file: !439, line: 1104, type: !66, align: 1)
!438 = distinct !DILexicalBlock(scope: !440, file: !439, line: 1104, column: 9)
!439 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!440 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17haa9a86da4b43a229E", scope: !441, file: !439, line: 1103, type: !443, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !453)
!441 = !DINamespace(name: "{impl#7}", scope: !442)
!442 = !DINamespace(name: "boxed", scope: !35)
!443 = !DISubroutineType(types: !444)
!444 = !{!445, !366}
!445 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !446, templateParams: !23, identifier: "cc8ffaf098c71a7acbea01616406d416")
!446 = !{!447, !452}
!447 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !445, file: !2, baseType: !448, size: 128, align: 64)
!448 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !449, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!449 = !{!450, !451}
!450 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !448, file: !2, baseType: !311, size: 64, align: 64)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !448, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !445, file: !2, baseType: !66, align: 8, offset: 128)
!453 = !{!454, !455, !437}
!454 = !DILocalVariable(name: "b", arg: 1, scope: !440, file: !439, line: 1103, type: !366)
!455 = !DILocalVariable(name: "leaked", scope: !438, file: !439, line: 1104, type: !456, align: 8)
!456 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !457, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!457 = !{!458, !466}
!458 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !456, file: !2, baseType: !459, size: 128, align: 64)
!459 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !460, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!460 = !{!461}
!461 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !459, file: !2, baseType: !462, size: 128, align: 64)
!462 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !463, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!463 = !{!464, !465}
!464 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !462, file: !2, baseType: !311, size: 64, align: 64)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !462, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !456, file: !2, baseType: !467, align: 8)
!467 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!468 = !DILocation(line: 1104, column: 22, scope: !438, inlinedAt: !469)
!469 = !DILocation(line: 1052, column: 9, scope: !470, inlinedAt: !475)
!470 = distinct !DISubprogram(name: "into_raw<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h3a1009d2e898da53E", scope: !441, file: !439, line: 1051, type: !471, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !473)
!471 = !DISubroutineType(types: !472)
!472 = !{!448, !366}
!473 = !{!474}
!474 = !DILocalVariable(name: "b", arg: 1, scope: !470, file: !439, line: 1051, type: !366)
!475 = !DILocation(line: 451, column: 9, scope: !429)
!476 = !DILocalVariable(name: "alloc", scope: !477, file: !439, line: 1121, type: !66, align: 1)
!477 = distinct !DILexicalBlock(scope: !478, file: !439, line: 1121, column: 9)
!478 = distinct !DISubprogram(name: "into_unique<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h87ff710118bfb522E", scope: !441, file: !439, line: 1115, type: !479, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !485)
!479 = !DISubroutineType(types: !480)
!480 = !{!481, !366}
!481 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !482, templateParams: !23, identifier: "5c6a52449c877252da3b8bca76988aee")
!482 = !{!483, !484}
!483 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !481, file: !2, baseType: !456, size: 128, align: 64)
!484 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !481, file: !2, baseType: !66, align: 8, offset: 128)
!485 = !{!486, !476}
!486 = !DILocalVariable(name: "b", arg: 1, scope: !478, file: !439, line: 1115, type: !366)
!487 = !DILocation(line: 1121, column: 13, scope: !477, inlinedAt: !488)
!488 = !DILocation(line: 1104, column: 31, scope: !440, inlinedAt: !469)
!489 = !DILocalVariable(name: "src", scope: !490, file: !273, line: 1146, type: !497, align: 8)
!490 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hb3fec774e288ea76E", scope: !49, file: !273, line: 1146, type: !491, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !495, retainedNodes: !494)
!491 = !DISubroutineType(types: !492)
!492 = !{null, !493}
!493 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!494 = !{!489}
!495 = !{!496}
!496 = !DITemplateTypeParameter(name: "T", type: !66)
!497 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!498 = !DILocation(line: 1146, column: 29, scope: !490, inlinedAt: !499)
!499 = !DILocation(line: 1121, column: 30, scope: !478, inlinedAt: !488)
!500 = !DILocation(line: 450, column: 21, scope: !429)
!501 = !DILocalVariable(name: "self", arg: 1, scope: !502, file: !420, line: 604, type: !363)
!502 = distinct !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17hc70e5086e2e649afE", scope: !363, file: !420, line: 604, type: !503, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !505, retainedNodes: !506)
!503 = !DISubroutineType(types: !504)
!504 = !{!366, !363}
!505 = !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17hc70e5086e2e649afE", scope: !363, file: !420, line: 604, type: !503, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!506 = !{!501, !507}
!507 = !DILocalVariable(name: "this", scope: !508, file: !420, line: 609, type: !509, align: 8)
!508 = distinct !DILexicalBlock(scope: !502, file: !420, line: 609, column: 9)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::ffi::c_str::CString>", scope: !510, file: !2, size: 128, align: 64, elements: !512, templateParams: !514, identifier: "3ede710c11c23e03d3d6bc37900ec2c5")
!510 = !DINamespace(name: "manually_drop", scope: !511)
!511 = !DINamespace(name: "mem", scope: !50)
!512 = !{!513}
!513 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !509, file: !2, baseType: !363, size: 128, align: 64)
!514 = !{!371}
!515 = !DILocation(line: 604, column: 19, scope: !502, inlinedAt: !516)
!516 = !DILocation(line: 451, column: 28, scope: !429)
!517 = !DILocalVariable(name: "value", arg: 1, scope: !518, file: !519, line: 70, type: !363)
!518 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17he96d52751510c33fE", scope: !509, file: !519, line: 70, type: !520, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !514, declaration: !522, retainedNodes: !523)
!519 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!520 = !DISubroutineType(types: !521)
!521 = !{!509, !363}
!522 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17he96d52751510c33fE", scope: !509, file: !519, line: 70, type: !520, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !514)
!523 = !{!517}
!524 = !DILocation(line: 70, column: 22, scope: !518, inlinedAt: !525)
!525 = !DILocation(line: 609, column: 20, scope: !502, inlinedAt: !516)
!526 = !DILocation(line: 609, column: 13, scope: !508, inlinedAt: !516)
!527 = !DILocalVariable(name: "self", arg: 1, scope: !528, file: !519, line: 152, type: !535)
!528 = distinct !DISubprogram(name: "deref<alloc::ffi::c_str::CString>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h53ae1ec9719bd7b1E", scope: !529, file: !519, line: 152, type: !530, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !514, retainedNodes: !534)
!529 = !DINamespace(name: "{impl#2}", scope: !510)
!530 = !DISubroutineType(types: !531)
!531 = !{!532, !533}
!532 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !363, size: 64, align: 64, dwarfAddressSpace: 0)
!533 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !509, size: 64, align: 64, dwarfAddressSpace: 0)
!534 = !{!527}
!535 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !509, size: 64, align: 64, dwarfAddressSpace: 0)
!536 = !DILocation(line: 152, column: 14, scope: !528, inlinedAt: !537)
!537 = !DILocation(line: 610, column: 29, scope: !508, inlinedAt: !516)
!538 = !DILocalVariable(name: "src", scope: !539, file: !273, line: 1146, type: !546, align: 8)
!539 = distinct !DISubprogram(name: "read<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr4read17he5fcdcfd958ea0f3E", scope: !49, file: !273, line: 1146, type: !540, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !544, retainedNodes: !543)
!540 = !DISubroutineType(types: !541)
!541 = !{!366, !542}
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !366, size: 64, align: 64, dwarfAddressSpace: 0)
!543 = !{!538}
!544 = !{!545}
!545 = !DITemplateTypeParameter(name: "T", type: !366)
!546 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !366, size: 64, align: 64, dwarfAddressSpace: 0)
!547 = !DILocation(line: 1146, column: 29, scope: !539, inlinedAt: !548)
!548 = !DILocation(line: 610, column: 18, scope: !508, inlinedAt: !516)
!549 = !DILocalVariable(name: "self", arg: 1, scope: !550, file: !519, line: 152, type: !559)
!550 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hfa9af123a889ca6cE", scope: !529, file: !519, line: 152, type: !551, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !544, retainedNodes: !558)
!551 = !DISubroutineType(types: !552)
!552 = !{!553, !554}
!553 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !366, size: 64, align: 64, dwarfAddressSpace: 0)
!554 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !555, size: 64, align: 64, dwarfAddressSpace: 0)
!555 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", scope: !510, file: !2, size: 128, align: 64, elements: !556, templateParams: !544, identifier: "83d5423577e9bf6753c8ca84fb69a39")
!556 = !{!557}
!557 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !555, file: !2, baseType: !366, size: 128, align: 64)
!558 = !{!549}
!559 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !555, size: 64, align: 64, dwarfAddressSpace: 0)
!560 = !DILocation(line: 152, column: 14, scope: !550, inlinedAt: !561)
!561 = !DILocation(line: 1178, column: 24, scope: !562, inlinedAt: !571)
!562 = distinct !DISubprogram(name: "leak<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hc9a88a6dd6693eb9E", scope: !441, file: !439, line: 1174, type: !563, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !569)
!563 = !DISubroutineType(types: !564)
!564 = !{!565, !366}
!565 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !566, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!566 = !{!567, !568}
!567 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !565, file: !2, baseType: !311, size: 64, align: 64)
!568 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !565, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!569 = !{!570}
!570 = !DILocalVariable(name: "b", arg: 1, scope: !562, file: !439, line: 1174, type: !366)
!571 = !DILocation(line: 1122, column: 23, scope: !477, inlinedAt: !488)
!572 = !DILocalVariable(name: "self", scope: !573, file: !574, line: 106, type: !456, align: 8)
!573 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !456, file: !574, line: 106, type: !575, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !577, retainedNodes: !578)
!574 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!575 = !DISubroutineType(types: !576)
!576 = !{!448, !456}
!577 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !456, file: !574, line: 106, type: !575, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!578 = !{!572}
!579 = !DILocation(line: 106, column: 25, scope: !573, inlinedAt: !580)
!580 = !DILocation(line: 1178, column: 52, scope: !562, inlinedAt: !571)
!581 = !DILocation(line: 1104, column: 14, scope: !438, inlinedAt: !469)
!582 = !DILocalVariable(name: "pointer", arg: 1, scope: !583, file: !574, line: 194, type: !459)
!583 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hadf54c549069594eE", scope: !584, file: !574, line: 194, type: !585, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !587)
!584 = !DINamespace(name: "{impl#11}", scope: !48)
!585 = !DISubroutineType(types: !586)
!586 = !{!456, !459}
!587 = !{!582}
!588 = !DILocation(line: 194, column: 13, scope: !583, inlinedAt: !589)
!589 = !DILocation(line: 184, column: 9, scope: !590, inlinedAt: !596)
!590 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hee33199caa2d252dE", scope: !591, file: !574, line: 183, type: !592, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !594)
!591 = !DINamespace(name: "{impl#10}", scope: !48)
!592 = !DISubroutineType(types: !593)
!593 = !{!456, !565}
!594 = !{!595}
!595 = !DILocalVariable(name: "reference", arg: 1, scope: !590, file: !574, line: 183, type: !448)
!596 = !DILocation(line: 1122, column: 10, scope: !477, inlinedAt: !488)
!597 = !DILocalVariable(name: "self", scope: !598, file: !574, line: 106, type: !456, align: 8)
!598 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !456, file: !574, line: 106, type: !575, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !577, retainedNodes: !599)
!599 = !{!597}
!600 = !DILocation(line: 106, column: 25, scope: !598, inlinedAt: !601)
!601 = !DILocation(line: 1105, column: 17, scope: !438, inlinedAt: !469)
!602 = !DILocalVariable(name: "self", arg: 1, scope: !603, file: !604, line: 325, type: !459)
!603 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !459, file: !604, line: 325, type: !605, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !607, retainedNodes: !608)
!604 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!605 = !DISubroutineType(types: !606)
!606 = !{!448, !459}
!607 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !459, file: !604, line: 325, type: !605, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!608 = !{!602}
!609 = !DILocation(line: 325, column: 25, scope: !603, inlinedAt: !610)
!610 = !DILocation(line: 107, column: 22, scope: !598, inlinedAt: !601)
!611 = !DILocation(line: 71, column: 9, scope: !518, inlinedAt: !525)
!612 = !DILocation(line: 1179, column: 9, scope: !539, inlinedAt: !548)
!613 = !DILocation(line: 1051, column: 21, scope: !470, inlinedAt: !475)
!614 = !DILocation(line: 1103, column: 36, scope: !440, inlinedAt: !469)
!615 = !DILocation(line: 1115, column: 24, scope: !478, inlinedAt: !488)
!616 = !DILocation(line: 1174, column: 21, scope: !562, inlinedAt: !571)
!617 = !DILocalVariable(name: "value", arg: 1, scope: !618, file: !519, line: 70, type: !366)
!618 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hcfd7abdf1a703ca3E", scope: !555, file: !519, line: 70, type: !619, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !544, declaration: !621, retainedNodes: !622)
!619 = !DISubroutineType(types: !620)
!620 = !{!555, !366}
!621 = !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hcfd7abdf1a703ca3E", scope: !555, file: !519, line: 70, type: !619, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !544)
!622 = !{!617}
!623 = !DILocation(line: 70, column: 22, scope: !618, inlinedAt: !561)
!624 = !DILocation(line: 71, column: 9, scope: !618, inlinedAt: !561)
!625 = !DILocalVariable(name: "self", arg: 1, scope: !626, file: !604, line: 325, type: !459)
!626 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !459, file: !604, line: 325, type: !605, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !607, retainedNodes: !627)
!627 = !{!625}
!628 = !DILocation(line: 325, column: 25, scope: !626, inlinedAt: !629)
!629 = !DILocation(line: 107, column: 22, scope: !573, inlinedAt: !580)
!630 = !DILocation(line: 326, column: 9, scope: !626, inlinedAt: !629)
!631 = !DILocation(line: 183, column: 13, scope: !590, inlinedAt: !596)
!632 = !DILocalVariable(name: "reference", arg: 1, scope: !633, file: !604, line: 809, type: !448)
!633 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h9bc28e06e28668afE", scope: !634, file: !604, line: 809, type: !635, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !637)
!634 = !DINamespace(name: "{impl#17}", scope: !54)
!635 = !DISubroutineType(types: !636)
!636 = !{!459, !565}
!637 = !{!632}
!638 = !DILocation(line: 809, column: 13, scope: !633, inlinedAt: !639)
!639 = !DILocation(line: 184, column: 20, scope: !590, inlinedAt: !596)
!640 = !DILocation(line: 811, column: 18, scope: !633, inlinedAt: !639)
!641 = !DILocation(line: 326, column: 9, scope: !603, inlinedAt: !610)
!642 = !DILocation(line: 452, column: 6, scope: !429)
!643 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h9ca0b3d0ea9d02b6E", scope: !67, file: !644, line: 328, type: !645, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !648)
!644 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!645 = !DISubroutineType(types: !646)
!646 = !{!647, !9, !9}
!647 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!648 = !{!649, !650, !651, !662}
!649 = !DILocalVariable(name: "size", arg: 1, scope: !643, file: !644, line: 328, type: !9)
!650 = !DILocalVariable(name: "align", arg: 2, scope: !643, file: !644, line: 328, type: !9)
!651 = !DILocalVariable(name: "layout", scope: !652, file: !644, line: 329, type: !653, align: 8)
!652 = distinct !DILexicalBlock(scope: !643, file: !644, line: 329, column: 5)
!653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !654, file: !2, size: 128, align: 64, elements: !656, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!654 = !DINamespace(name: "layout", scope: !655)
!655 = !DINamespace(name: "alloc", scope: !50)
!656 = !{!657, !658}
!657 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !653, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !653, file: !2, baseType: !659, size: 64, align: 64)
!659 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !81, file: !2, size: 64, align: 64, elements: !660, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!660 = !{!661}
!661 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !659, file: !2, baseType: !80, size: 64, align: 64)
!662 = !DILocalVariable(name: "ptr", scope: !663, file: !644, line: 331, type: !459, align: 8)
!663 = distinct !DILexicalBlock(scope: !652, file: !644, line: 331, column: 9)
!664 = !DILocation(line: 240, column: 17, scope: !665, inlinedAt: !690)
!665 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h16dd5a1e3947ab2bE", scope: !666, file: !644, line: 240, type: !667, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !687)
!666 = !DINamespace(name: "{impl#1}", scope: !67)
!667 = !DISubroutineType(types: !668)
!668 = !{!669, !686, !653}
!669 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !355, file: !2, size: 128, align: 64, elements: !670, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!670 = !{!671}
!671 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !669, file: !2, size: 128, align: 64, elements: !672, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !685)
!672 = !{!673, !681}
!673 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !671, file: !2, baseType: !674, size: 128, align: 64)
!674 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !669, file: !2, size: 128, align: 64, elements: !675, templateParams: !677, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!675 = !{!676}
!676 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !674, file: !2, baseType: !459, size: 128, align: 64)
!677 = !{!678, !679}
!678 = !DITemplateTypeParameter(name: "T", type: !459)
!679 = !DITemplateTypeParameter(name: "E", type: !680)
!680 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !655, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!681 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !671, file: !2, baseType: !682, size: 128, align: 64, extraData: i128 0)
!682 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !669, file: !2, size: 128, align: 64, elements: !683, templateParams: !677, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!683 = !{!684}
!684 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !682, file: !2, baseType: !680, align: 8)
!685 = !DIDerivedType(tag: DW_TAG_member, scope: !669, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!686 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!687 = !{!688, !689}
!688 = !DILocalVariable(name: "self", scope: !665, file: !644, line: 240, type: !686, align: 8)
!689 = !DILocalVariable(name: "layout", arg: 2, scope: !665, file: !644, line: 240, type: !653)
!690 = !DILocation(line: 330, column: 18, scope: !652)
!691 = !DILocation(line: 328, column: 27, scope: !643)
!692 = !DILocalVariable(name: "size", arg: 1, scope: !693, file: !694, line: 118, type: !9)
!693 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !653, file: !694, line: 118, type: !695, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !697, retainedNodes: !698)
!694 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!695 = !DISubroutineType(types: !696)
!696 = !{!653, !9, !9}
!697 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !653, file: !694, line: 118, type: !695, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!698 = !{!692, !699}
!699 = !DILocalVariable(name: "align", arg: 2, scope: !693, file: !694, line: 118, type: !9)
!700 = !DILocation(line: 118, column: 51, scope: !693, inlinedAt: !701)
!701 = !DILocation(line: 329, column: 27, scope: !643)
!702 = !DILocation(line: 328, column: 40, scope: !643)
!703 = !DILocation(line: 118, column: 64, scope: !693, inlinedAt: !701)
!704 = !DILocalVariable(name: "align", arg: 1, scope: !705, file: !706, line: 77, type: !9)
!705 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !659, file: !706, line: 77, type: !707, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !709, retainedNodes: !710)
!706 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!707 = !DISubroutineType(types: !708)
!708 = !{!659, !9}
!709 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !659, file: !706, line: 77, type: !707, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!710 = !{!704}
!711 = !DILocation(line: 77, column: 39, scope: !705, inlinedAt: !712)
!712 = !DILocation(line: 120, column: 40, scope: !693, inlinedAt: !701)
!713 = !DILocalVariable(name: "align", arg: 1, scope: !714, file: !706, line: 80, type: !9)
!714 = !DILexicalBlockFile(scope: !715, file: !706, discriminator: 0)
!715 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !717, file: !716, line: 2507, type: !719, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !721)
!716 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!717 = !DINamespace(name: "new_unchecked", scope: !718)
!718 = !DINamespace(name: "{impl#0}", scope: !81)
!719 = !DISubroutineType(types: !720)
!720 = !{null, !9}
!721 = !{!713}
!722 = !DILocation(line: 80, column: 13, scope: !714, inlinedAt: !723)
!723 = !DILocation(line: 2519, column: 13, scope: !724, inlinedAt: !712)
!724 = !DILexicalBlockFile(scope: !705, file: !716, discriminator: 0)
!725 = !DILocalVariable(name: "self", arg: 1, scope: !726, file: !727, line: 1267, type: !9)
!726 = !DILexicalBlockFile(scope: !728, file: !727, discriminator: 0)
!727 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!728 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !730, file: !729, line: 2169, type: !732, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !735)
!729 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!730 = !DINamespace(name: "{impl#11}", scope: !731)
!731 = !DINamespace(name: "num", scope: !50)
!732 = !DISubroutineType(types: !733)
!733 = !{!734, !9}
!734 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!735 = !{!725}
!736 = !DILocation(line: 1267, column: 5, scope: !726, inlinedAt: !737)
!737 = !DILocation(line: 82, column: 41, scope: !714, inlinedAt: !723)
!738 = !DILocalVariable(name: "self", arg: 1, scope: !739, file: !727, line: 1267, type: !9)
!739 = !DILexicalBlockFile(scope: !740, file: !727, discriminator: 0)
!740 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !730, file: !729, line: 106, type: !741, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !743)
!741 = !DISubroutineType(types: !742)
!742 = !{!387, !9}
!743 = !{!738}
!744 = !DILocation(line: 1267, column: 5, scope: !739, inlinedAt: !745)
!745 = !DILocation(line: 2170, column: 18, scope: !728, inlinedAt: !737)
!746 = !DILocation(line: 329, column: 9, scope: !652)
!747 = !DILocation(line: 240, column: 24, scope: !665, inlinedAt: !690)
!748 = !DILocalVariable(name: "self", arg: 1, scope: !749, file: !604, line: 325, type: !53)
!749 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !753)
!750 = !DISubroutineType(types: !751)
!751 = !{!647, !53}
!752 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!753 = !{!748}
!754 = !DILocation(line: 325, column: 25, scope: !749, inlinedAt: !755)
!755 = !DILocation(line: 582, column: 32, scope: !756, inlinedAt: !762)
!756 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h4c2334ce42738ca8E", scope: !459, file: !604, line: 581, type: !757, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !759, retainedNodes: !760)
!757 = !DISubroutineType(types: !758)
!758 = !{!647, !459}
!759 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h4c2334ce42738ca8E", scope: !459, file: !604, line: 581, type: !757, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!760 = !{!761}
!761 = !DILocalVariable(name: "self", arg: 1, scope: !756, file: !604, line: 581, type: !459)
!762 = !DILocation(line: 331, column: 24, scope: !663)
!763 = !DILocation(line: 120, column: 18, scope: !693, inlinedAt: !701)
!764 = !DILocation(line: 241, column: 9, scope: !665, inlinedAt: !690)
!765 = !{i64 1, i64 -9223372036854775807}
!766 = !DILocation(line: 330, column: 11, scope: !652)
!767 = !DILocation(line: 330, column: 5, scope: !652)
!768 = !DILocation(line: 331, column: 12, scope: !652)
!769 = !DILocation(line: 331, column: 12, scope: !663)
!770 = !DILocation(line: 581, column: 29, scope: !756, inlinedAt: !762)
!771 = !DILocalVariable(name: "self", arg: 1, scope: !772, file: !604, line: 561, type: !459)
!772 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h2e222f7b044d6b2dE", scope: !459, file: !604, line: 561, type: !773, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !775, retainedNodes: !776)
!773 = !DISubroutineType(types: !774)
!774 = !{!53, !459}
!775 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h2e222f7b044d6b2dE", scope: !459, file: !604, line: 561, type: !773, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!776 = !{!771}
!777 = !DILocation(line: 561, column: 34, scope: !772, inlinedAt: !778)
!778 = !DILocation(line: 582, column: 14, scope: !756, inlinedAt: !762)
!779 = !DILocalVariable(name: "self", arg: 1, scope: !780, file: !604, line: 325, type: !459)
!780 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !459, file: !604, line: 325, type: !605, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !607, retainedNodes: !781)
!781 = !{!779}
!782 = !DILocation(line: 325, column: 25, scope: !780, inlinedAt: !783)
!783 = !DILocation(line: 563, column: 46, scope: !772, inlinedAt: !778)
!784 = !DILocation(line: 326, column: 9, scope: !780, inlinedAt: !783)
!785 = !DILocalVariable(name: "self", arg: 1, scope: !786, file: !787, line: 2015, type: !448)
!786 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h26e3e5182207c827E", scope: !788, file: !787, line: 2015, type: !790, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !792)
!787 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!788 = !DINamespace(name: "{impl#1}", scope: !789)
!789 = !DINamespace(name: "mut_ptr", scope: !49)
!790 = !DISubroutineType(types: !791)
!791 = !{!647, !448}
!792 = !{!785}
!793 = !DILocation(line: 2015, column: 29, scope: !786, inlinedAt: !794)
!794 = !DILocation(line: 563, column: 55, scope: !772, inlinedAt: !778)
!795 = !DILocation(line: 2016, column: 9, scope: !786, inlinedAt: !794)
!796 = !DILocalVariable(name: "ptr", arg: 1, scope: !797, file: !604, line: 197, type: !647)
!797 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !801)
!798 = !DISubroutineType(types: !799)
!799 = !{!53, !647}
!800 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!801 = !{!796}
!802 = !DILocation(line: 197, column: 39, scope: !797, inlinedAt: !803)
!803 = !DILocation(line: 563, column: 18, scope: !772, inlinedAt: !778)
!804 = !DILocalVariable(name: "ptr", arg: 1, scope: !805, file: !604, line: 200, type: !647)
!805 = !DILexicalBlockFile(scope: !806, file: !604, discriminator: 0)
!806 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !811)
!807 = !DINamespace(name: "new_unchecked", scope: !808)
!808 = !DINamespace(name: "{impl#3}", scope: !54)
!809 = !DISubroutineType(types: !810)
!810 = !{null, !647}
!811 = !{!804}
!812 = !DILocation(line: 200, column: 13, scope: !805, inlinedAt: !813)
!813 = !DILocation(line: 2519, column: 13, scope: !814, inlinedAt: !803)
!814 = !DILexicalBlockFile(scope: !797, file: !716, discriminator: 0)
!815 = !DILocalVariable(name: "self", arg: 1, scope: !816, file: !787, line: 34, type: !647)
!816 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !820)
!817 = !DINamespace(name: "{impl#0}", scope: !789)
!818 = !DISubroutineType(types: !819)
!819 = !{!734, !647}
!820 = !{!815}
!821 = !DILocation(line: 34, column: 26, scope: !816, inlinedAt: !822)
!822 = !DILocation(line: 200, column: 138, scope: !805, inlinedAt: !813)
!823 = !DILocation(line: 201, column: 13, scope: !797, inlinedAt: !803)
!824 = !DILocation(line: 326, column: 9, scope: !749, inlinedAt: !755)
!825 = !DILocation(line: 334, column: 2, scope: !643)
!826 = !DILocation(line: 332, column: 19, scope: !652)
!827 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE", scope: !66, file: !644, line: 176, type: !828, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !830, retainedNodes: !831)
!828 = !DISubroutineType(types: !829)
!829 = !{!669, !686, !653, !734}
!830 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE", scope: !66, file: !644, line: 176, type: !828, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!831 = !{!832, !833, !834, !835, !837, !839, !841, !861}
!832 = !DILocalVariable(name: "self", arg: 1, scope: !827, file: !644, line: 176, type: !686)
!833 = !DILocalVariable(name: "layout", arg: 2, scope: !827, file: !644, line: 176, type: !653)
!834 = !DILocalVariable(name: "zeroed", arg: 3, scope: !827, file: !644, line: 176, type: !734)
!835 = !DILocalVariable(name: "size", scope: !836, file: !644, line: 180, type: !9, align: 8)
!836 = distinct !DILexicalBlock(scope: !827, file: !644, line: 180, column: 13)
!837 = !DILocalVariable(name: "raw_ptr", scope: !838, file: !644, line: 181, type: !647, align: 8)
!838 = distinct !DILexicalBlock(scope: !836, file: !644, line: 181, column: 17)
!839 = !DILocalVariable(name: "ptr", scope: !840, file: !644, line: 182, type: !53, align: 8)
!840 = distinct !DILexicalBlock(scope: !838, file: !644, line: 182, column: 17)
!841 = !DILocalVariable(name: "residual", scope: !842, file: !644, line: 182, type: !843, align: 1)
!842 = distinct !DILexicalBlock(scope: !838, file: !644, line: 182, column: 66)
!843 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !355, file: !2, align: 8, elements: !844, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!844 = !{!845}
!845 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !843, file: !2, align: 8, elements: !846, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!846 = !{!847, !857}
!847 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !845, file: !2, baseType: !848, align: 8)
!848 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !843, file: !2, align: 8, elements: !849, templateParams: !855, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!849 = !{!850}
!850 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !848, file: !2, baseType: !851, align: 8)
!851 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !852, file: !2, align: 8, elements: !853, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!852 = !DINamespace(name: "convert", scope: !50)
!853 = !{!854}
!854 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !851, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!855 = !{!856, !679}
!856 = !DITemplateTypeParameter(name: "T", type: !851)
!857 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !845, file: !2, baseType: !858, align: 8)
!858 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !843, file: !2, align: 8, elements: !859, templateParams: !855, identifier: "2d78e01b790a412d9e5db3ec421de039")
!859 = !{!860}
!860 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !858, file: !2, baseType: !680, align: 8)
!861 = !DILocalVariable(name: "val", scope: !862, file: !644, line: 182, type: !53, align: 8)
!862 = distinct !DILexicalBlock(scope: !838, file: !644, line: 182, column: 27)
!863 = !DILocation(line: 182, column: 66, scope: !842)
!864 = !DILocation(line: 517, column: 57, scope: !865, inlinedAt: !872)
!865 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9279f3f7ade94980E", scope: !459, file: !604, line: 517, type: !866, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !868, retainedNodes: !869)
!866 = !DISubroutineType(types: !867)
!867 = !{!459, !53, !9}
!868 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9279f3f7ade94980E", scope: !459, file: !604, line: 517, type: !866, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!869 = !{!870, !871}
!870 = !DILocalVariable(name: "data", arg: 1, scope: !865, file: !604, line: 517, type: !53)
!871 = !DILocalVariable(name: "len", scope: !865, file: !604, line: 517, type: !9, align: 8)
!872 = !DILocation(line: 178, column: 21, scope: !827)
!873 = !DILocation(line: 773, column: 56, scope: !874, inlinedAt: !880)
!874 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0f4cb15803e0053eE", scope: !49, file: !273, line: 773, type: !875, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !877)
!875 = !DISubroutineType(types: !876)
!876 = !{!448, !647, !9}
!877 = !{!878, !879}
!878 = !DILocalVariable(name: "data", arg: 1, scope: !874, file: !273, line: 773, type: !647)
!879 = !DILocalVariable(name: "len", scope: !874, file: !273, line: 773, type: !9, align: 8)
!880 = !DILocation(line: 519, column: 38, scope: !865, inlinedAt: !872)
!881 = !DILocation(line: 130, column: 5, scope: !882, inlinedAt: !891)
!882 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb2ec3b258fd9169dE", scope: !884, file: !883, line: 128, type: !885, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !888)
!883 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!884 = !DINamespace(name: "metadata", scope: !49)
!885 = !DISubroutineType(types: !886)
!886 = !{!448, !887, !9}
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!888 = !{!889, !890}
!889 = !DILocalVariable(name: "data_address", arg: 1, scope: !882, file: !883, line: 129, type: !887)
!890 = !DILocalVariable(name: "metadata", scope: !882, file: !883, line: 130, type: !9, align: 8)
!891 = !DILocation(line: 774, column: 5, scope: !874, inlinedAt: !880)
!892 = !DILocation(line: 1536, column: 32, scope: !893, inlinedAt: !898)
!893 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h3e3dc4894d0808a0E", scope: !49, file: !273, line: 1536, type: !894, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !896)
!894 = !DISubroutineType(types: !895)
!895 = !{!58, !57}
!896 = !{!897}
!897 = !DILocalVariable(name: "src", scope: !893, file: !273, line: 1536, type: !57, align: 8)
!898 = !DILocation(line: 96, column: 9, scope: !899, inlinedAt: !904)
!899 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17he68280c3d8a09ddeE", scope: !67, file: !644, line: 92, type: !900, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !902)
!900 = !DISubroutineType(types: !901)
!901 = !{!647, !653}
!902 = !{!903}
!903 = !DILocalVariable(name: "layout", scope: !899, file: !644, line: 92, type: !653, align: 8)
!904 = !DILocation(line: 181, column: 73, scope: !836)
!905 = !DILocalVariable(name: "err", scope: !906, file: !907, line: 1207, type: !680, align: 1)
!906 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h827ef0a7c4b34a39E", scope: !908, file: !907, line: 1207, type: !922, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !932, declaration: !938, retainedNodes: !939)
!907 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!908 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !909, file: !2, size: 64, align: 64, elements: !910, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!909 = !DINamespace(name: "option", scope: !50)
!910 = !{!911}
!911 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !908, file: !2, size: 64, align: 64, elements: !912, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !921)
!912 = !{!913, !917}
!913 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !911, file: !2, baseType: !914, size: 64, align: 64, extraData: i128 0)
!914 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !908, file: !2, size: 64, align: 64, elements: !23, templateParams: !915, identifier: "153bcace1956b6211e8959704a624e41")
!915 = !{!916}
!916 = !DITemplateTypeParameter(name: "T", type: !53)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !911, file: !2, baseType: !918, size: 64, align: 64)
!918 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !908, file: !2, size: 64, align: 64, elements: !919, templateParams: !915, identifier: "7dd11dd161ed51293720a52a1a2243b")
!919 = !{!920}
!920 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !918, file: !2, baseType: !53, size: 64, align: 64)
!921 = !DIDerivedType(tag: DW_TAG_member, scope: !908, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!922 = !DISubroutineType(types: !923)
!923 = !{!924, !908, !680}
!924 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !355, file: !2, size: 64, align: 64, elements: !925, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!925 = !{!926}
!926 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !924, file: !2, size: 64, align: 64, elements: !927, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !937)
!927 = !{!928, !933}
!928 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !926, file: !2, baseType: !929, size: 64, align: 64)
!929 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !924, file: !2, size: 64, align: 64, elements: !930, templateParams: !932, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!930 = !{!931}
!931 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !929, file: !2, baseType: !53, size: 64, align: 64)
!932 = !{!916, !679}
!933 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !926, file: !2, baseType: !934, size: 64, align: 64, extraData: i128 0)
!934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !924, file: !2, size: 64, align: 64, elements: !935, templateParams: !932, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!935 = !{!936}
!936 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !934, file: !2, baseType: !680, align: 8)
!937 = !DIDerivedType(tag: DW_TAG_member, scope: !924, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!938 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h827ef0a7c4b34a39E", scope: !908, file: !907, line: 1207, type: !922, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !932)
!939 = !{!940, !905, !941}
!940 = !DILocalVariable(name: "self", arg: 1, scope: !906, file: !907, line: 1207, type: !908)
!941 = !DILocalVariable(name: "v", scope: !942, file: !907, line: 1209, type: !53, align: 8)
!942 = distinct !DILexicalBlock(scope: !906, file: !907, line: 1209, column: 13)
!943 = !DILocation(line: 1207, column: 27, scope: !906, inlinedAt: !944)
!944 = !DILocation(line: 182, column: 49, scope: !838)
!945 = !DILocalVariable(name: "e", scope: !946, file: !353, line: 1950, type: !680, align: 1)
!946 = distinct !DILexicalBlock(scope: !947, file: !353, line: 1950, column: 13)
!947 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h9c2b809253254597E", scope: !948, file: !353, line: 1947, type: !949, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !932, retainedNodes: !968)
!948 = !DINamespace(name: "{impl#26}", scope: !355)
!949 = !DISubroutineType(types: !950)
!950 = !{!951, !924}
!951 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !952, file: !2, size: 64, align: 64, elements: !953, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!952 = !DINamespace(name: "control_flow", scope: !247)
!953 = !{!954}
!954 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !951, file: !2, size: 64, align: 64, elements: !955, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !967)
!955 = !{!956, !963}
!956 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !954, file: !2, baseType: !957, size: 64, align: 64)
!957 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !951, file: !2, size: 64, align: 64, elements: !958, templateParams: !960, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!958 = !{!959}
!959 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !957, file: !2, baseType: !53, size: 64, align: 64)
!960 = !{!961, !962}
!961 = !DITemplateTypeParameter(name: "B", type: !843)
!962 = !DITemplateTypeParameter(name: "C", type: !53)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !954, file: !2, baseType: !964, size: 64, align: 64, extraData: i128 0)
!964 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !951, file: !2, size: 64, align: 64, elements: !965, templateParams: !960, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!965 = !{!966}
!966 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !964, file: !2, baseType: !843, align: 8)
!967 = !DIDerivedType(tag: DW_TAG_member, scope: !951, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!968 = !{!969, !970, !945}
!969 = !DILocalVariable(name: "self", arg: 1, scope: !947, file: !353, line: 1947, type: !924)
!970 = !DILocalVariable(name: "v", scope: !971, file: !353, line: 1949, type: !53, align: 8)
!971 = distinct !DILexicalBlock(scope: !947, file: !353, line: 1949, column: 13)
!972 = !DILocation(line: 1950, column: 17, scope: !946, inlinedAt: !973)
!973 = !DILocation(line: 182, column: 27, scope: !838)
!974 = !DILocalVariable(name: "residual", scope: !975, file: !353, line: 1959, type: !843, align: 1)
!975 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h7b06d1ee64d310ecE", scope: !976, file: !353, line: 1959, type: !977, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !982, retainedNodes: !979)
!976 = !DINamespace(name: "{impl#27}", scope: !355)
!977 = !DISubroutineType(types: !978)
!978 = !{!669, !843, !380}
!979 = !{!974, !980}
!980 = !DILocalVariable(name: "e", scope: !981, file: !353, line: 1961, type: !680, align: 1)
!981 = distinct !DILexicalBlock(scope: !975, file: !353, line: 1961, column: 13)
!982 = !{!678, !679, !983}
!983 = !DITemplateTypeParameter(name: "F", type: !680)
!984 = !DILocation(line: 1959, column: 22, scope: !975, inlinedAt: !985)
!985 = !DILocation(line: 182, column: 27, scope: !842)
!986 = !DILocation(line: 1961, column: 17, scope: !981, inlinedAt: !985)
!987 = !DILocalVariable(name: "t", scope: !988, file: !989, line: 725, type: !680, align: 1)
!988 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h4bd103502857f56bE", scope: !990, file: !989, line: 725, type: !991, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !994, retainedNodes: !993)
!989 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!990 = !DINamespace(name: "{impl#4}", scope: !852)
!991 = !DISubroutineType(types: !992)
!992 = !{null, !680}
!993 = !{!987}
!994 = !{!995}
!995 = !DITemplateTypeParameter(name: "T", type: !680)
!996 = !DILocation(line: 725, column: 13, scope: !988, inlinedAt: !997)
!997 = !DILocation(line: 1961, column: 27, scope: !981, inlinedAt: !985)
!998 = !DILocation(line: 176, column: 19, scope: !827)
!999 = !DILocation(line: 176, column: 26, scope: !827)
!1000 = !DILocalVariable(name: "self", arg: 1, scope: !1001, file: !694, line: 128, type: !1007)
!1001 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !653, file: !694, line: 128, type: !1002, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1005, retainedNodes: !1006)
!1002 = !DISubroutineType(types: !1003)
!1003 = !{!9, !1004}
!1004 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !653, size: 64, align: 64, dwarfAddressSpace: 0)
!1005 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !653, file: !694, line: 128, type: !1002, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1006 = !{!1000}
!1007 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !653, size: 64, align: 64, dwarfAddressSpace: 0)
!1008 = !DILocation(line: 128, column: 23, scope: !1001, inlinedAt: !1009)
!1009 = !DILocation(line: 177, column: 22, scope: !827)
!1010 = !DILocalVariable(name: "self", arg: 1, scope: !1011, file: !694, line: 214, type: !1007)
!1011 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17he190c6af8c330030E", scope: !653, file: !694, line: 214, type: !1012, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1014, retainedNodes: !1015)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{!53, !1004}
!1014 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17he190c6af8c330030E", scope: !653, file: !694, line: 214, type: !1012, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1015 = !{!1010}
!1016 = !DILocation(line: 214, column: 27, scope: !1011, inlinedAt: !1017)
!1017 = !DILocation(line: 178, column: 58, scope: !827)
!1018 = !DILocalVariable(name: "self", arg: 1, scope: !1019, file: !694, line: 139, type: !1007)
!1019 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !653, file: !694, line: 139, type: !1002, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1020, retainedNodes: !1021)
!1020 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !653, file: !694, line: 139, type: !1002, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1021 = !{!1018}
!1022 = !DILocation(line: 139, column: 24, scope: !1019, inlinedAt: !1023)
!1023 = !DILocation(line: 216, column: 76, scope: !1011, inlinedAt: !1017)
!1024 = !DILocation(line: 176, column: 42, scope: !827)
!1025 = !DILocation(line: 517, column: 39, scope: !865, inlinedAt: !872)
!1026 = !DILocalVariable(name: "self", arg: 1, scope: !1027, file: !604, line: 325, type: !53)
!1027 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1028)
!1028 = !{!1026}
!1029 = !DILocation(line: 325, column: 25, scope: !1027, inlinedAt: !1030)
!1030 = !DILocation(line: 519, column: 75, scope: !865, inlinedAt: !872)
!1031 = !DILocation(line: 181, column: 21, scope: !838)
!1032 = !DILocation(line: 1947, column: 15, scope: !947, inlinedAt: !973)
!1033 = !DILocation(line: 1207, column: 21, scope: !906, inlinedAt: !944)
!1034 = !DILocation(line: 129, column: 9, scope: !1001, inlinedAt: !1009)
!1035 = !DILocation(line: 180, column: 13, scope: !836)
!1036 = !DILocalVariable(name: "len", arg: 2, scope: !1037, file: !604, line: 517, type: !9)
!1037 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9279f3f7ade94980E", scope: !459, file: !604, line: 517, type: !866, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !868, retainedNodes: !1038)
!1038 = !{!1039, !1036}
!1039 = !DILocalVariable(name: "data", arg: 1, scope: !1037, file: !604, line: 517, type: !53)
!1040 = !DILocation(line: 517, column: 57, scope: !1037, inlinedAt: !1041)
!1041 = !DILocation(line: 183, column: 20, scope: !840)
!1042 = !DILocalVariable(name: "len", arg: 2, scope: !1043, file: !273, line: 773, type: !9)
!1043 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0f4cb15803e0053eE", scope: !49, file: !273, line: 773, type: !875, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1044)
!1044 = !{!1045, !1042}
!1045 = !DILocalVariable(name: "data", arg: 1, scope: !1043, file: !273, line: 773, type: !647)
!1046 = !DILocation(line: 773, column: 56, scope: !1043, inlinedAt: !1047)
!1047 = !DILocation(line: 519, column: 38, scope: !1037, inlinedAt: !1041)
!1048 = !DILocalVariable(name: "metadata", arg: 2, scope: !1049, file: !883, line: 130, type: !9)
!1049 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb2ec3b258fd9169dE", scope: !884, file: !883, line: 128, type: !885, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1050)
!1050 = !{!1051, !1048}
!1051 = !DILocalVariable(name: "data_address", arg: 1, scope: !1049, file: !883, line: 129, type: !887)
!1052 = !DILocation(line: 130, column: 5, scope: !1049, inlinedAt: !1053)
!1053 = !DILocation(line: 774, column: 5, scope: !1043, inlinedAt: !1047)
!1054 = !DILocation(line: 177, column: 9, scope: !827)
!1055 = !DILocation(line: 140, column: 9, scope: !1019, inlinedAt: !1023)
!1056 = !DILocalVariable(name: "self", arg: 1, scope: !1057, file: !706, line: 95, type: !659)
!1057 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !659, file: !706, line: 95, type: !1058, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1060, retainedNodes: !1061)
!1058 = !DISubroutineType(types: !1059)
!1059 = !{!9, !659}
!1060 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !659, file: !706, line: 95, type: !1058, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1061 = !{!1056}
!1062 = !DILocation(line: 95, column: 27, scope: !1057, inlinedAt: !1063)
!1063 = !DILocation(line: 140, column: 20, scope: !1019, inlinedAt: !1023)
!1064 = !DILocation(line: 96, column: 9, scope: !1057, inlinedAt: !1063)
!1065 = !DILocalVariable(name: "addr", arg: 1, scope: !1066, file: !273, line: 600, type: !9)
!1066 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hd432d2a22dc46757E", scope: !49, file: !273, line: 600, type: !1067, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1069)
!1067 = !DISubroutineType(types: !1068)
!1068 = !{!647, !9}
!1069 = !{!1065}
!1070 = !DILocation(line: 600, column: 29, scope: !1066, inlinedAt: !1071)
!1071 = !DILocation(line: 216, column: 41, scope: !1011, inlinedAt: !1017)
!1072 = !DILocation(line: 606, column: 14, scope: !1066, inlinedAt: !1071)
!1073 = !DILocalVariable(name: "ptr", arg: 1, scope: !1074, file: !604, line: 197, type: !647)
!1074 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1075)
!1075 = !{!1073}
!1076 = !DILocation(line: 197, column: 39, scope: !1074, inlinedAt: !1077)
!1077 = !DILocation(line: 216, column: 18, scope: !1011, inlinedAt: !1017)
!1078 = !DILocalVariable(name: "ptr", arg: 1, scope: !1079, file: !604, line: 200, type: !647)
!1079 = !DILexicalBlockFile(scope: !1080, file: !604, discriminator: 0)
!1080 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1081)
!1081 = !{!1078}
!1082 = !DILocation(line: 200, column: 13, scope: !1079, inlinedAt: !1083)
!1083 = !DILocation(line: 2519, column: 13, scope: !1084, inlinedAt: !1077)
!1084 = !DILexicalBlockFile(scope: !1074, file: !716, discriminator: 0)
!1085 = !DILocalVariable(name: "self", arg: 1, scope: !1086, file: !787, line: 34, type: !647)
!1086 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1087)
!1087 = !{!1085}
!1088 = !DILocation(line: 34, column: 26, scope: !1086, inlinedAt: !1089)
!1089 = !DILocation(line: 200, column: 138, scope: !1079, inlinedAt: !1083)
!1090 = !DILocation(line: 201, column: 13, scope: !1074, inlinedAt: !1077)
!1091 = !DILocation(line: 326, column: 9, scope: !1027, inlinedAt: !1030)
!1092 = !DILocation(line: 773, column: 42, scope: !874, inlinedAt: !880)
!1093 = !DILocalVariable(name: "self", arg: 1, scope: !1094, file: !787, line: 58, type: !647)
!1094 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !817, file: !787, line: 58, type: !1095, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1098, retainedNodes: !1097)
!1095 = !DISubroutineType(types: !1096)
!1096 = !{!887, !647}
!1097 = !{!1093}
!1098 = !{!60, !1099}
!1099 = !DITemplateTypeParameter(name: "U", type: !7)
!1100 = !DILocation(line: 58, column: 26, scope: !1094, inlinedAt: !1101)
!1101 = !DILocation(line: 774, column: 29, scope: !874, inlinedAt: !880)
!1102 = !DILocation(line: 59, column: 9, scope: !1094, inlinedAt: !1101)
!1103 = !DILocation(line: 129, column: 5, scope: !882, inlinedAt: !891)
!1104 = !DILocation(line: 135, column: 36, scope: !882, inlinedAt: !891)
!1105 = !DILocation(line: 135, column: 14, scope: !882, inlinedAt: !891)
!1106 = !DILocalVariable(name: "ptr", arg: 1, scope: !1107, file: !604, line: 197, type: !448)
!1107 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h18cee5c4157c87bbE", scope: !459, file: !604, line: 197, type: !1108, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1110, retainedNodes: !1111)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!459, !448}
!1110 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h18cee5c4157c87bbE", scope: !459, file: !604, line: 197, type: !1108, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1111 = !{!1106}
!1112 = !DILocation(line: 197, column: 39, scope: !1107, inlinedAt: !1113)
!1113 = !DILocation(line: 519, column: 18, scope: !865, inlinedAt: !872)
!1114 = !DILocalVariable(name: "ptr", arg: 1, scope: !1115, file: !604, line: 200, type: !448)
!1115 = !DILexicalBlockFile(scope: !1116, file: !604, discriminator: 0)
!1116 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h674756af3f44ab65E", scope: !807, file: !716, line: 2507, type: !1117, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1119)
!1117 = !DISubroutineType(types: !1118)
!1118 = !{null, !448}
!1119 = !{!1114}
!1120 = !DILocation(line: 200, column: 13, scope: !1115, inlinedAt: !1121)
!1121 = !DILocation(line: 2519, column: 13, scope: !1122, inlinedAt: !1113)
!1122 = !DILexicalBlockFile(scope: !1107, file: !716, discriminator: 0)
!1123 = !DILocalVariable(name: "self", arg: 1, scope: !1124, file: !787, line: 34, type: !448)
!1124 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf67df81c12e06bacE", scope: !817, file: !787, line: 34, type: !1125, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1127)
!1125 = !DISubroutineType(types: !1126)
!1126 = !{!734, !448}
!1127 = !{!1123}
!1128 = !DILocation(line: 34, column: 26, scope: !1124, inlinedAt: !1129)
!1129 = !DILocation(line: 200, column: 138, scope: !1115, inlinedAt: !1121)
!1130 = !DILocation(line: 201, column: 13, scope: !1107, inlinedAt: !1113)
!1131 = !DILocation(line: 178, column: 18, scope: !827)
!1132 = !DILocation(line: 178, column: 72, scope: !827)
!1133 = !DILocation(line: 181, column: 34, scope: !836)
!1134 = !DILocation(line: 186, column: 6, scope: !827)
!1135 = !DILocation(line: 181, column: 79, scope: !836)
!1136 = !DILocation(line: 92, column: 21, scope: !899, inlinedAt: !904)
!1137 = !DILocalVariable(name: "self", scope: !1138, file: !694, line: 128, type: !1007, align: 8)
!1138 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !653, file: !694, line: 128, type: !1002, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1005, retainedNodes: !1139)
!1139 = !{!1137}
!1140 = !DILocation(line: 128, column: 23, scope: !1138, inlinedAt: !1141)
!1141 = !DILocation(line: 98, column: 29, scope: !899, inlinedAt: !904)
!1142 = !DILocalVariable(name: "self", scope: !1143, file: !694, line: 139, type: !1007, align: 8)
!1143 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !653, file: !694, line: 139, type: !1002, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1020, retainedNodes: !1144)
!1144 = !{!1142}
!1145 = !DILocation(line: 139, column: 24, scope: !1143, inlinedAt: !1146)
!1146 = !DILocation(line: 98, column: 44, scope: !899, inlinedAt: !904)
!1147 = !DILocalVariable(name: "self", arg: 1, scope: !1148, file: !706, line: 95, type: !659)
!1148 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !659, file: !706, line: 95, type: !1058, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1060, retainedNodes: !1149)
!1149 = !{!1147}
!1150 = !DILocation(line: 95, column: 27, scope: !1148, inlinedAt: !1151)
!1151 = !DILocation(line: 140, column: 20, scope: !1143, inlinedAt: !1146)
!1152 = !DILocation(line: 1543, column: 9, scope: !893, inlinedAt: !898)
!1153 = !DILocation(line: 96, column: 9, scope: !1148, inlinedAt: !1151)
!1154 = !DILocation(line: 98, column: 9, scope: !899, inlinedAt: !904)
!1155 = !DILocation(line: 181, column: 31, scope: !836)
!1156 = !DILocation(line: 181, column: 56, scope: !836)
!1157 = !DILocalVariable(name: "layout", scope: !1158, file: !644, line: 169, type: !653, align: 8)
!1158 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h8cbdd51d9cc3ffdcE", scope: !67, file: !644, line: 169, type: !900, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1159)
!1159 = !{!1157}
!1160 = !DILocation(line: 169, column: 28, scope: !1158, inlinedAt: !1161)
!1161 = !DILocation(line: 181, column: 43, scope: !836)
!1162 = !DILocalVariable(name: "self", scope: !1163, file: !694, line: 128, type: !1007, align: 8)
!1163 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !653, file: !694, line: 128, type: !1002, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1005, retainedNodes: !1164)
!1164 = !{!1162}
!1165 = !DILocation(line: 128, column: 23, scope: !1163, inlinedAt: !1166)
!1166 = !DILocation(line: 170, column: 41, scope: !1158, inlinedAt: !1161)
!1167 = !DILocalVariable(name: "self", scope: !1168, file: !694, line: 139, type: !1007, align: 8)
!1168 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !653, file: !694, line: 139, type: !1002, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1020, retainedNodes: !1169)
!1169 = !{!1167}
!1170 = !DILocation(line: 139, column: 24, scope: !1168, inlinedAt: !1171)
!1171 = !DILocation(line: 170, column: 56, scope: !1158, inlinedAt: !1161)
!1172 = !DILocalVariable(name: "self", arg: 1, scope: !1173, file: !706, line: 95, type: !659)
!1173 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !659, file: !706, line: 95, type: !1058, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1060, retainedNodes: !1174)
!1174 = !{!1172}
!1175 = !DILocation(line: 95, column: 27, scope: !1173, inlinedAt: !1176)
!1176 = !DILocation(line: 140, column: 20, scope: !1168, inlinedAt: !1171)
!1177 = !DILocation(line: 96, column: 9, scope: !1173, inlinedAt: !1176)
!1178 = !DILocation(line: 170, column: 14, scope: !1158, inlinedAt: !1161)
!1179 = !DILocation(line: 182, column: 40, scope: !838)
!1180 = !DILocalVariable(name: "ptr", arg: 1, scope: !1181, file: !604, line: 222, type: !647)
!1181 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h06a6f50e65e60ed5E", scope: !53, file: !604, line: 222, type: !1182, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1184, retainedNodes: !1185)
!1182 = !DISubroutineType(types: !1183)
!1183 = !{!908, !647}
!1184 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h06a6f50e65e60ed5E", scope: !53, file: !604, line: 222, type: !1182, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1185 = !{!1180}
!1186 = !DILocation(line: 222, column: 22, scope: !1181, inlinedAt: !973)
!1187 = !DILocalVariable(name: "self", arg: 1, scope: !1188, file: !787, line: 34, type: !647)
!1188 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1189)
!1189 = !{!1187}
!1190 = !DILocation(line: 34, column: 26, scope: !1188, inlinedAt: !1191)
!1191 = !DILocation(line: 223, column: 17, scope: !1181, inlinedAt: !973)
!1192 = !DILocalVariable(name: "ptr", arg: 1, scope: !1193, file: !787, line: 36, type: !647)
!1193 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hebbea8be26bf1004E", scope: !1194, file: !787, line: 36, type: !818, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1195)
!1194 = !DINamespace(name: "is_null", scope: !817)
!1195 = !{!1192}
!1196 = !DILocation(line: 36, column: 25, scope: !1193, inlinedAt: !1197)
!1197 = !DILocation(line: 51, column: 18, scope: !1188, inlinedAt: !1191)
!1198 = !DILocalVariable(name: "self", arg: 1, scope: !1199, file: !787, line: 210, type: !647)
!1199 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h09047e945231e6c9E", scope: !817, file: !787, line: 210, type: !1200, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1202)
!1200 = !DISubroutineType(types: !1201)
!1201 = !{!9, !647}
!1202 = !{!1198}
!1203 = !DILocation(line: 210, column: 17, scope: !1199, inlinedAt: !1204)
!1204 = !DILocation(line: 37, column: 17, scope: !1193, inlinedAt: !1197)
!1205 = !DILocalVariable(name: "self", arg: 1, scope: !1206, file: !787, line: 58, type: !647)
!1206 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !817, file: !787, line: 58, type: !1095, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1098, retainedNodes: !1207)
!1207 = !{!1205}
!1208 = !DILocation(line: 58, column: 26, scope: !1206, inlinedAt: !1209)
!1209 = !DILocation(line: 214, column: 38, scope: !1199, inlinedAt: !1204)
!1210 = !DILocalVariable(name: "ptr", arg: 1, scope: !1211, file: !604, line: 197, type: !647)
!1211 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1212)
!1212 = !{!1210}
!1213 = !DILocation(line: 197, column: 39, scope: !1211, inlinedAt: !1214)
!1214 = !DILocation(line: 225, column: 27, scope: !1181, inlinedAt: !973)
!1215 = !DILocalVariable(name: "ptr", arg: 1, scope: !1216, file: !604, line: 200, type: !647)
!1216 = !DILexicalBlockFile(scope: !1217, file: !604, discriminator: 0)
!1217 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1218)
!1218 = !{!1215}
!1219 = !DILocation(line: 200, column: 13, scope: !1216, inlinedAt: !1220)
!1220 = !DILocation(line: 2519, column: 13, scope: !1221, inlinedAt: !1214)
!1221 = !DILexicalBlockFile(scope: !1211, file: !716, discriminator: 0)
!1222 = !DILocalVariable(name: "self", arg: 1, scope: !1223, file: !787, line: 34, type: !647)
!1223 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1224)
!1224 = !{!1222}
!1225 = !DILocation(line: 34, column: 26, scope: !1223, inlinedAt: !1226)
!1226 = !DILocation(line: 200, column: 138, scope: !1216, inlinedAt: !1220)
!1227 = !DILocation(line: 214, column: 18, scope: !1199, inlinedAt: !1204)
!1228 = !DILocation(line: 37, column: 13, scope: !1193, inlinedAt: !1197)
!1229 = !DILocation(line: 223, column: 12, scope: !1181, inlinedAt: !973)
!1230 = !DILocation(line: 227, column: 13, scope: !1181, inlinedAt: !973)
!1231 = !DILocation(line: 223, column: 9, scope: !1181, inlinedAt: !973)
!1232 = !DILocation(line: 201, column: 13, scope: !1211, inlinedAt: !1214)
!1233 = !DILocation(line: 225, column: 13, scope: !1181, inlinedAt: !973)
!1234 = !DILocation(line: 1208, column: 15, scope: !906, inlinedAt: !944)
!1235 = !DILocation(line: 1208, column: 9, scope: !906, inlinedAt: !944)
!1236 = !DILocation(line: 1210, column: 21, scope: !906, inlinedAt: !944)
!1237 = !DILocation(line: 1210, column: 28, scope: !906, inlinedAt: !944)
!1238 = !DILocation(line: 1209, column: 18, scope: !906, inlinedAt: !944)
!1239 = !DILocation(line: 1209, column: 18, scope: !942, inlinedAt: !944)
!1240 = !DILocation(line: 1209, column: 24, scope: !942, inlinedAt: !944)
!1241 = !DILocation(line: 1209, column: 28, scope: !906, inlinedAt: !944)
!1242 = !DILocation(line: 1948, column: 15, scope: !947, inlinedAt: !973)
!1243 = !DILocation(line: 1948, column: 9, scope: !947, inlinedAt: !973)
!1244 = !DILocation(line: 1949, column: 16, scope: !947, inlinedAt: !973)
!1245 = !DILocation(line: 1949, column: 16, scope: !971, inlinedAt: !973)
!1246 = !DILocation(line: 1949, column: 22, scope: !971, inlinedAt: !973)
!1247 = !DILocation(line: 1949, column: 45, scope: !947, inlinedAt: !973)
!1248 = !DILocation(line: 1950, column: 23, scope: !946, inlinedAt: !973)
!1249 = !DILocation(line: 1950, column: 48, scope: !947, inlinedAt: !973)
!1250 = !DILocation(line: 182, column: 21, scope: !840)
!1251 = !DILocation(line: 182, column: 27, scope: !862)
!1252 = !DILocation(line: 517, column: 39, scope: !1037, inlinedAt: !1041)
!1253 = !DILocalVariable(name: "self", arg: 1, scope: !1254, file: !604, line: 325, type: !53)
!1254 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1255)
!1255 = !{!1253}
!1256 = !DILocation(line: 325, column: 25, scope: !1254, inlinedAt: !1257)
!1257 = !DILocation(line: 519, column: 75, scope: !1037, inlinedAt: !1041)
!1258 = !DILocation(line: 326, column: 9, scope: !1254, inlinedAt: !1257)
!1259 = !DILocation(line: 773, column: 42, scope: !1043, inlinedAt: !1047)
!1260 = !DILocalVariable(name: "self", arg: 1, scope: !1261, file: !787, line: 58, type: !647)
!1261 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !817, file: !787, line: 58, type: !1095, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1098, retainedNodes: !1262)
!1262 = !{!1260}
!1263 = !DILocation(line: 58, column: 26, scope: !1261, inlinedAt: !1264)
!1264 = !DILocation(line: 774, column: 29, scope: !1043, inlinedAt: !1047)
!1265 = !DILocation(line: 59, column: 9, scope: !1261, inlinedAt: !1264)
!1266 = !DILocation(line: 129, column: 5, scope: !1049, inlinedAt: !1053)
!1267 = !DILocation(line: 135, column: 36, scope: !1049, inlinedAt: !1053)
!1268 = !DILocation(line: 135, column: 14, scope: !1049, inlinedAt: !1053)
!1269 = !DILocalVariable(name: "ptr", arg: 1, scope: !1270, file: !604, line: 197, type: !448)
!1270 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h18cee5c4157c87bbE", scope: !459, file: !604, line: 197, type: !1108, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1110, retainedNodes: !1271)
!1271 = !{!1269}
!1272 = !DILocation(line: 197, column: 39, scope: !1270, inlinedAt: !1273)
!1273 = !DILocation(line: 519, column: 18, scope: !1037, inlinedAt: !1041)
!1274 = !DILocalVariable(name: "ptr", arg: 1, scope: !1275, file: !604, line: 200, type: !448)
!1275 = !DILexicalBlockFile(scope: !1276, file: !604, discriminator: 0)
!1276 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h674756af3f44ab65E", scope: !807, file: !716, line: 2507, type: !1117, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1277)
!1277 = !{!1274}
!1278 = !DILocation(line: 200, column: 13, scope: !1275, inlinedAt: !1279)
!1279 = !DILocation(line: 2519, column: 13, scope: !1280, inlinedAt: !1273)
!1280 = !DILexicalBlockFile(scope: !1270, file: !716, discriminator: 0)
!1281 = !DILocalVariable(name: "self", arg: 1, scope: !1282, file: !787, line: 34, type: !448)
!1282 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf67df81c12e06bacE", scope: !817, file: !787, line: 34, type: !1125, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1283)
!1283 = !{!1281}
!1284 = !DILocation(line: 34, column: 26, scope: !1282, inlinedAt: !1285)
!1285 = !DILocation(line: 200, column: 138, scope: !1275, inlinedAt: !1279)
!1286 = !DILocation(line: 201, column: 13, scope: !1270, inlinedAt: !1273)
!1287 = !DILocation(line: 183, column: 17, scope: !840)
!1288 = !DILocation(line: 184, column: 13, scope: !827)
!1289 = !DILocation(line: 1961, column: 23, scope: !981, inlinedAt: !985)
!1290 = distinct !DISubprogram(name: "into_vec<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8into_vec17hbaeb284cbb561694E", scope: !1292, file: !1291, line: 461, type: !1294, scopeLine: 461, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !1301)
!1291 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/slice.rs", directory: "", checksumkind: CSK_MD5, checksum: "64e057bae5616bdde3ca3d90c2f7a63d")
!1292 = !DINamespace(name: "{impl#0}", scope: !1293)
!1293 = !DINamespace(name: "slice", scope: !35)
!1294 = !DISubroutineType(types: !1295)
!1295 = !{!295, !1296}
!1296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[&str], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !1297, templateParams: !23, identifier: "defec7b027d05daf380ef3d80761df7c")
!1297 = !{!1298, !1300}
!1298 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1296, file: !2, baseType: !1299, size: 64, align: 64)
!1299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !308, size: 64, align: 64, dwarfAddressSpace: 0)
!1300 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1296, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1301 = !{!1302}
!1302 = !DILocalVariable(name: "self", arg: 1, scope: !1290, file: !1291, line: 461, type: !1296)
!1303 = !DILocation(line: 461, column: 35, scope: !1290)
!1304 = !DILocation(line: 463, column: 9, scope: !1290)
!1305 = !DILocation(line: 464, column: 6, scope: !1290)
!1306 = distinct !DISubprogram(name: "into_vec<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc5slice4hack8into_vec17h299600984cb6c106E", scope: !1307, file: !1291, line: 100, type: !1294, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !1308)
!1307 = !DINamespace(name: "hack", scope: !1293)
!1308 = !{!1309, !1310, !1312, !1318}
!1309 = !DILocalVariable(name: "b", arg: 1, scope: !1306, file: !1291, line: 100, type: !1296)
!1310 = !DILocalVariable(name: "len", scope: !1311, file: !1291, line: 102, type: !9, align: 8)
!1311 = distinct !DILexicalBlock(scope: !1306, file: !1291, line: 102, column: 13)
!1312 = !DILocalVariable(name: "b", scope: !1313, file: !1291, line: 103, type: !1314, align: 8)
!1313 = distinct !DILexicalBlock(scope: !1311, file: !1291, line: 103, column: 13)
!1314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [&str]", file: !2, size: 128, align: 64, elements: !1315, templateParams: !23, identifier: "a410032790c9a2ab97f83368583dedf")
!1315 = !{!1316, !1317}
!1316 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1314, file: !2, baseType: !1299, size: 64, align: 64)
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1314, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1318 = !DILocalVariable(name: "alloc", scope: !1313, file: !1291, line: 103, type: !66, align: 1)
!1319 = !DILocation(line: 100, column: 38, scope: !1306)
!1320 = !DILocalVariable(name: "b", arg: 1, scope: !1321, file: !439, line: 1103, type: !1296)
!1321 = distinct !DISubprogram(name: "into_raw_with_allocator<[&str], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h7fa37c9e5bb6f934E", scope: !441, file: !439, line: 1103, type: !1322, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !1328)
!1322 = !DISubroutineType(types: !1323)
!1323 = !{!1324, !1296}
!1324 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [&str], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !1325, templateParams: !23, identifier: "76369e368caf7cb97d59228b6e6c6d00")
!1325 = !{!1326, !1327}
!1326 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1324, file: !2, baseType: !1314, size: 128, align: 64)
!1327 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1324, file: !2, baseType: !66, align: 8, offset: 128)
!1328 = !{!1320, !1329, !1343}
!1329 = !DILocalVariable(name: "leaked", scope: !1330, file: !439, line: 1104, type: !1331, align: 8)
!1330 = distinct !DILexicalBlock(scope: !1321, file: !439, line: 1104, column: 9)
!1331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[&str]>", scope: !48, file: !2, size: 128, align: 64, elements: !1332, templateParams: !313, identifier: "1f21f26b8a301906f4451af06b79a1e5")
!1332 = !{!1333, !1341}
!1333 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1331, file: !2, baseType: !1334, size: 128, align: 64)
!1334 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[&str]>", scope: !54, file: !2, size: 128, align: 64, elements: !1335, templateParams: !313, identifier: "dc2191fb5a4180cb99e9b560ff4d6e81")
!1335 = !{!1336}
!1336 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1334, file: !2, baseType: !1337, size: 128, align: 64)
!1337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [&str]", file: !2, size: 128, align: 64, elements: !1338, templateParams: !23, identifier: "856272d08ade3b42cb28f92506b00563")
!1338 = !{!1339, !1340}
!1339 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1337, file: !2, baseType: !1299, size: 64, align: 64)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1337, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1331, file: !2, baseType: !1342, align: 8)
!1342 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[&str]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !313, identifier: "20ba4a9663f4e1e62ff42ec0b1b8b88b")
!1343 = !DILocalVariable(name: "alloc", scope: !1330, file: !439, line: 1104, type: !66, align: 1)
!1344 = !DILocation(line: 1103, column: 36, scope: !1321, inlinedAt: !1345)
!1345 = !DILocation(line: 103, column: 30, scope: !1311)
!1346 = !DILocalVariable(name: "b", arg: 1, scope: !1347, file: !439, line: 1115, type: !1296)
!1347 = distinct !DISubprogram(name: "into_unique<[&str], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h9c7265bc98be3a43E", scope: !441, file: !439, line: 1115, type: !1348, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !1354)
!1348 = !DISubroutineType(types: !1349)
!1349 = !{!1350, !1296}
!1350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[&str]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !1351, templateParams: !23, identifier: "d6dd8183032fa5665b0919f2a74270df")
!1351 = !{!1352, !1353}
!1352 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1350, file: !2, baseType: !1331, size: 128, align: 64)
!1353 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1350, file: !2, baseType: !66, align: 8, offset: 128)
!1354 = !{!1346, !1355}
!1355 = !DILocalVariable(name: "alloc", scope: !1356, file: !439, line: 1121, type: !66, align: 1)
!1356 = distinct !DILexicalBlock(scope: !1347, file: !439, line: 1121, column: 9)
!1357 = !DILocation(line: 1115, column: 24, scope: !1347, inlinedAt: !1358)
!1358 = !DILocation(line: 1104, column: 31, scope: !1321, inlinedAt: !1345)
!1359 = !DILocalVariable(name: "src", scope: !1360, file: !273, line: 1146, type: !497, align: 8)
!1360 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hb3fec774e288ea76E", scope: !49, file: !273, line: 1146, type: !491, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !495, retainedNodes: !1361)
!1361 = !{!1359}
!1362 = !DILocation(line: 1146, column: 29, scope: !1360, inlinedAt: !1363)
!1363 = !DILocation(line: 1121, column: 30, scope: !1347, inlinedAt: !1358)
!1364 = !DILocalVariable(name: "b", arg: 1, scope: !1365, file: !439, line: 1174, type: !1296)
!1365 = distinct !DISubprogram(name: "leak<[&str], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hf0b14a50998167a8E", scope: !441, file: !439, line: 1174, type: !1366, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !1372)
!1366 = !DISubroutineType(types: !1367)
!1367 = !{!1368, !1296}
!1368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [&str]", file: !2, size: 128, align: 64, elements: !1369, templateParams: !23, identifier: "500d6d25897a969f1168d42069388f39")
!1369 = !{!1370, !1371}
!1370 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1368, file: !2, baseType: !1299, size: 64, align: 64)
!1371 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1368, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1372 = !{!1364}
!1373 = !DILocation(line: 1174, column: 21, scope: !1365, inlinedAt: !1374)
!1374 = !DILocation(line: 1122, column: 23, scope: !1356, inlinedAt: !1358)
!1375 = !DILocalVariable(name: "value", arg: 1, scope: !1376, file: !519, line: 70, type: !1296)
!1376 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[&str], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hca2197c55cc32523E", scope: !1377, file: !519, line: 70, type: !1382, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1380, declaration: !1384, retainedNodes: !1385)
!1377 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[&str], alloc::alloc::Global>>", scope: !510, file: !2, size: 128, align: 64, elements: !1378, templateParams: !1380, identifier: "b80a8a9a733640cd6c82124ff7180086")
!1378 = !{!1379}
!1379 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1377, file: !2, baseType: !1296, size: 128, align: 64)
!1380 = !{!1381}
!1381 = !DITemplateTypeParameter(name: "T", type: !1296)
!1382 = !DISubroutineType(types: !1383)
!1383 = !{!1377, !1296}
!1384 = !DISubprogram(name: "new<alloc::boxed::Box<[&str], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hca2197c55cc32523E", scope: !1377, file: !519, line: 70, type: !1382, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1380)
!1385 = !{!1375}
!1386 = !DILocation(line: 70, column: 22, scope: !1376, inlinedAt: !1387)
!1387 = !DILocation(line: 1178, column: 24, scope: !1365, inlinedAt: !1374)
!1388 = !DILocation(line: 103, column: 21, scope: !1313)
!1389 = !DILocation(line: 1104, column: 22, scope: !1330, inlinedAt: !1345)
!1390 = !DILocation(line: 1121, column: 13, scope: !1356, inlinedAt: !1358)
!1391 = !DILocalVariable(name: "alloc", arg: 4, scope: !1392, file: !1393, line: 783, type: !66)
!1392 = distinct !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hcf656e5a36ca2e64E", scope: !295, file: !1393, line: 783, type: !1394, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !1397, retainedNodes: !1398)
!1393 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!1394 = !DISubroutineType(types: !1395)
!1395 = !{!295, !1396, !9, !9, !66}
!1396 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut &str", baseType: !308, size: 64, align: 64, dwarfAddressSpace: 0)
!1397 = !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hcf656e5a36ca2e64E", scope: !295, file: !1393, line: 783, type: !1394, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !319)
!1398 = !{!1399, !1400, !1401, !1391}
!1399 = !DILocalVariable(name: "ptr", arg: 1, scope: !1392, file: !1393, line: 783, type: !1396)
!1400 = !DILocalVariable(name: "length", arg: 2, scope: !1392, file: !1393, line: 783, type: !9)
!1401 = !DILocalVariable(name: "capacity", arg: 3, scope: !1392, file: !1393, line: 783, type: !9)
!1402 = !DILocation(line: 783, column: 82, scope: !1392, inlinedAt: !1403)
!1403 = !DILocation(line: 104, column: 13, scope: !1313)
!1404 = !DILocalVariable(name: "alloc", arg: 3, scope: !1405, file: !1406, line: 214, type: !66)
!1405 = distinct !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h828f452d9fa06153E", scope: !298, file: !1406, line: 214, type: !1407, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !1409, retainedNodes: !1410)
!1406 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!1407 = !DISubroutineType(types: !1408)
!1408 = !{!298, !1396, !9, !66}
!1409 = !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h828f452d9fa06153E", scope: !298, file: !1406, line: 214, type: !1407, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !319)
!1410 = !{!1411, !1412, !1404}
!1411 = !DILocalVariable(name: "ptr", arg: 1, scope: !1405, file: !1406, line: 214, type: !1396)
!1412 = !DILocalVariable(name: "capacity", arg: 2, scope: !1405, file: !1406, line: 214, type: !9)
!1413 = !DILocation(line: 214, column: 67, scope: !1405, inlinedAt: !1414)
!1414 = !DILocation(line: 784, column: 29, scope: !1392, inlinedAt: !1403)
!1415 = !DILocalVariable(name: "self", arg: 1, scope: !1416, file: !519, line: 152, type: !1422)
!1416 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[&str], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h29f7be8194764a08E", scope: !529, file: !519, line: 152, type: !1417, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1380, retainedNodes: !1421)
!1417 = !DISubroutineType(types: !1418)
!1418 = !{!1419, !1420}
!1419 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[&str], alloc::alloc::Global>", baseType: !1296, size: 64, align: 64, dwarfAddressSpace: 0)
!1420 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[&str], alloc::alloc::Global>>", baseType: !1377, size: 64, align: 64, dwarfAddressSpace: 0)
!1421 = !{!1415}
!1422 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[&str], alloc::alloc::Global>>", baseType: !1377, size: 64, align: 64, dwarfAddressSpace: 0)
!1423 = !DILocation(line: 152, column: 14, scope: !1416, inlinedAt: !1387)
!1424 = !DILocalVariable(name: "self", scope: !1425, file: !574, line: 106, type: !1331, align: 8)
!1425 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbe9fe1ebedc604bbE", scope: !1331, file: !574, line: 106, type: !1426, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1428, retainedNodes: !1429)
!1426 = !DISubroutineType(types: !1427)
!1427 = !{!1314, !1331}
!1428 = !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbe9fe1ebedc604bbE", scope: !1331, file: !574, line: 106, type: !1426, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!1429 = !{!1424}
!1430 = !DILocation(line: 106, column: 25, scope: !1425, inlinedAt: !1431)
!1431 = !DILocation(line: 1178, column: 52, scope: !1365, inlinedAt: !1374)
!1432 = !DILocation(line: 1104, column: 14, scope: !1330, inlinedAt: !1345)
!1433 = !DILocalVariable(name: "pointer", arg: 1, scope: !1434, file: !574, line: 194, type: !1334)
!1434 = distinct !DISubprogram(name: "from<[&str]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h6fcc5acd66a8e391E", scope: !584, file: !574, line: 194, type: !1435, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !1437)
!1435 = !DISubroutineType(types: !1436)
!1436 = !{!1331, !1334}
!1437 = !{!1433}
!1438 = !DILocation(line: 194, column: 13, scope: !1434, inlinedAt: !1439)
!1439 = !DILocation(line: 184, column: 9, scope: !1440, inlinedAt: !1445)
!1440 = distinct !DISubprogram(name: "from<[&str]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h8201da55d6b2061fE", scope: !591, file: !574, line: 183, type: !1441, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !1443)
!1441 = !DISubroutineType(types: !1442)
!1442 = !{!1331, !1368}
!1443 = !{!1444}
!1444 = !DILocalVariable(name: "reference", arg: 1, scope: !1440, file: !574, line: 183, type: !1314)
!1445 = !DILocation(line: 1122, column: 10, scope: !1356, inlinedAt: !1358)
!1446 = !DILocalVariable(name: "self", scope: !1447, file: !574, line: 106, type: !1331, align: 8)
!1447 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbe9fe1ebedc604bbE", scope: !1331, file: !574, line: 106, type: !1426, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1428, retainedNodes: !1448)
!1448 = !{!1446}
!1449 = !DILocation(line: 106, column: 25, scope: !1447, inlinedAt: !1450)
!1450 = !DILocation(line: 1105, column: 17, scope: !1330, inlinedAt: !1345)
!1451 = !DILocalVariable(name: "self", arg: 1, scope: !1452, file: !604, line: 325, type: !1334)
!1452 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1d1816218fab1cd0E", scope: !1334, file: !604, line: 325, type: !1453, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1455, retainedNodes: !1456)
!1453 = !DISubroutineType(types: !1454)
!1454 = !{!1314, !1334}
!1455 = !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1d1816218fab1cd0E", scope: !1334, file: !604, line: 325, type: !1453, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!1456 = !{!1451}
!1457 = !DILocation(line: 325, column: 25, scope: !1452, inlinedAt: !1458)
!1458 = !DILocation(line: 107, column: 22, scope: !1447, inlinedAt: !1450)
!1459 = !DILocation(line: 102, column: 23, scope: !1306)
!1460 = !DILocation(line: 102, column: 17, scope: !1311)
!1461 = !DILocation(line: 783, column: 50, scope: !1392, inlinedAt: !1403)
!1462 = !DILocation(line: 783, column: 65, scope: !1392, inlinedAt: !1403)
!1463 = !DILocation(line: 214, column: 50, scope: !1405, inlinedAt: !1414)
!1464 = !DILocation(line: 71, column: 9, scope: !1376, inlinedAt: !1387)
!1465 = !DILocalVariable(name: "self", arg: 1, scope: !1466, file: !604, line: 325, type: !1334)
!1466 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1d1816218fab1cd0E", scope: !1334, file: !604, line: 325, type: !1453, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1455, retainedNodes: !1467)
!1467 = !{!1465}
!1468 = !DILocation(line: 325, column: 25, scope: !1466, inlinedAt: !1469)
!1469 = !DILocation(line: 107, column: 22, scope: !1425, inlinedAt: !1431)
!1470 = !DILocation(line: 326, column: 9, scope: !1466, inlinedAt: !1469)
!1471 = !DILocation(line: 183, column: 13, scope: !1440, inlinedAt: !1445)
!1472 = !DILocalVariable(name: "reference", arg: 1, scope: !1473, file: !604, line: 809, type: !1314)
!1473 = distinct !DISubprogram(name: "from<[&str]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h57989af3a01b2b95E", scope: !634, file: !604, line: 809, type: !1474, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !1476)
!1474 = !DISubroutineType(types: !1475)
!1475 = !{!1334, !1368}
!1476 = !{!1472}
!1477 = !DILocation(line: 809, column: 13, scope: !1473, inlinedAt: !1478)
!1478 = !DILocation(line: 184, column: 20, scope: !1440, inlinedAt: !1445)
!1479 = !DILocation(line: 811, column: 18, scope: !1473, inlinedAt: !1478)
!1480 = !DILocation(line: 326, column: 9, scope: !1452, inlinedAt: !1458)
!1481 = !DILocation(line: 103, column: 18, scope: !1313)
!1482 = !DILocation(line: 104, column: 36, scope: !1313)
!1483 = !DILocation(line: 783, column: 37, scope: !1392, inlinedAt: !1403)
!1484 = !DILocation(line: 214, column: 37, scope: !1405, inlinedAt: !1414)
!1485 = !DILocalVariable(name: "ptr", arg: 1, scope: !1486, file: !574, line: 88, type: !1396)
!1486 = distinct !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc426111a40c245fdE", scope: !301, file: !574, line: 88, type: !1487, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1489, retainedNodes: !1490)
!1487 = !DISubroutineType(types: !1488)
!1488 = !{!301, !1396}
!1489 = !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc426111a40c245fdE", scope: !301, file: !574, line: 88, type: !1487, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!1490 = !{!1485}
!1491 = !DILocation(line: 88, column: 39, scope: !1486, inlinedAt: !1492)
!1492 = !DILocation(line: 215, column: 30, scope: !1405, inlinedAt: !1414)
!1493 = !DILocalVariable(name: "ptr", arg: 1, scope: !1494, file: !604, line: 197, type: !1396)
!1494 = distinct !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a2db5bc2046519dE", scope: !304, file: !604, line: 197, type: !1495, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1497, retainedNodes: !1498)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!304, !1396}
!1497 = !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a2db5bc2046519dE", scope: !304, file: !604, line: 197, type: !1495, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!1498 = !{!1493}
!1499 = !DILocation(line: 197, column: 39, scope: !1494, inlinedAt: !1500)
!1500 = !DILocation(line: 90, column: 36, scope: !1486, inlinedAt: !1492)
!1501 = !DILocalVariable(name: "ptr", arg: 1, scope: !1502, file: !604, line: 200, type: !1396)
!1502 = !DILexicalBlockFile(scope: !1503, file: !604, discriminator: 0)
!1503 = distinct !DISubprogram(name: "runtime<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfc5e8f1b7fb073caE", scope: !807, file: !716, line: 2507, type: !1504, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !1506)
!1504 = !DISubroutineType(types: !1505)
!1505 = !{null, !1396}
!1506 = !{!1501}
!1507 = !DILocation(line: 200, column: 13, scope: !1502, inlinedAt: !1508)
!1508 = !DILocation(line: 2519, column: 13, scope: !1509, inlinedAt: !1500)
!1509 = !DILexicalBlockFile(scope: !1494, file: !716, discriminator: 0)
!1510 = !DILocalVariable(name: "self", arg: 1, scope: !1511, file: !787, line: 34, type: !1396)
!1511 = distinct !DISubprogram(name: "is_null<&str>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17had9b4b5e2ab9ce81E", scope: !817, file: !787, line: 34, type: !1512, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !1514)
!1512 = !DISubroutineType(types: !1513)
!1513 = !{!734, !1396}
!1514 = !{!1510}
!1515 = !DILocation(line: 34, column: 26, scope: !1511, inlinedAt: !1516)
!1516 = !DILocation(line: 200, column: 138, scope: !1502, inlinedAt: !1508)
!1517 = !DILocation(line: 201, column: 13, scope: !1494, inlinedAt: !1500)
!1518 = !DILocation(line: 90, column: 18, scope: !1486, inlinedAt: !1492)
!1519 = !DILocation(line: 215, column: 9, scope: !1405, inlinedAt: !1414)
!1520 = !DILocation(line: 784, column: 18, scope: !1392, inlinedAt: !1403)
!1521 = !DILocation(line: 106, column: 6, scope: !1306)
!1522 = distinct !DISubprogram(name: "current_memory<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE", scope: !298, file: !1406, line: 239, type: !1523, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !1543, retainedNodes: !1544)
!1523 = !DISubroutineType(types: !1524)
!1524 = !{!1525, !1542}
!1525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !909, file: !2, size: 192, align: 64, elements: !1526, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!1526 = !{!1527}
!1527 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1525, file: !2, size: 192, align: 64, elements: !1528, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !1541)
!1528 = !{!1529, !1537}
!1529 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !1527, file: !2, baseType: !1530, size: 192, align: 64, extraData: i128 0)
!1530 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !1525, file: !2, size: 192, align: 64, elements: !23, templateParams: !1531, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!1531 = !{!1532}
!1532 = !DITemplateTypeParameter(name: "T", type: !1533)
!1533 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !1534, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!1534 = !{!1535, !1536}
!1535 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1533, file: !2, baseType: !53, size: 64, align: 64)
!1536 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1533, file: !2, baseType: !653, size: 128, align: 64, offset: 64)
!1537 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !1527, file: !2, baseType: !1538, size: 192, align: 64)
!1538 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !1525, file: !2, size: 192, align: 64, elements: !1539, templateParams: !1531, identifier: "f170977a7efbc917ea4f74f876590a03")
!1539 = !{!1540}
!1540 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1538, file: !2, baseType: !1533, size: 192, align: 64)
!1541 = !DIDerivedType(tag: DW_TAG_member, scope: !1525, file: !2, baseType: !82, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!1542 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<&str, alloc::alloc::Global>", baseType: !298, size: 64, align: 64, dwarfAddressSpace: 0)
!1543 = !DISubprogram(name: "current_memory<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE", scope: !298, file: !1406, line: 239, type: !1523, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !319)
!1544 = !{!1545, !1546, !1548, !1550}
!1545 = !DILocalVariable(name: "self", arg: 1, scope: !1522, file: !1406, line: 239, type: !1542)
!1546 = !DILocalVariable(name: "align", scope: !1547, file: !1406, line: 249, type: !9, align: 8)
!1547 = distinct !DILexicalBlock(scope: !1522, file: !1406, line: 249, column: 17)
!1548 = !DILocalVariable(name: "size", scope: !1549, file: !1406, line: 250, type: !9, align: 8)
!1549 = distinct !DILexicalBlock(scope: !1547, file: !1406, line: 250, column: 17)
!1550 = !DILocalVariable(name: "layout", scope: !1551, file: !1406, line: 251, type: !653, align: 8)
!1551 = distinct !DILexicalBlock(scope: !1549, file: !1406, line: 251, column: 17)
!1552 = !DILocation(line: 239, column: 23, scope: !1522)
!1553 = !DILocation(line: 251, column: 21, scope: !1551)
!1554 = !DILocalVariable(name: "self", arg: 1, scope: !1555, file: !604, line: 325, type: !53)
!1555 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1556)
!1556 = !{!1554}
!1557 = !DILocation(line: 325, column: 25, scope: !1555, inlinedAt: !1558)
!1558 = !DILocation(line: 142, column: 60, scope: !1559, inlinedAt: !1567)
!1559 = distinct !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h450c69cb43a2d91aE", scope: !301, file: !574, line: 139, type: !1560, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1563, declaration: !1562, retainedNodes: !1565)
!1560 = !DISubroutineType(types: !1561)
!1561 = !{!47, !301}
!1562 = !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h450c69cb43a2d91aE", scope: !301, file: !574, line: 139, type: !1560, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1563)
!1563 = !{!314, !1564}
!1564 = !DITemplateTypeParameter(name: "U", type: !58)
!1565 = !{!1566}
!1566 = !DILocalVariable(name: "self", scope: !1559, file: !574, line: 139, type: !301, align: 8)
!1567 = !DILocation(line: 252, column: 32, scope: !1551)
!1568 = !DILocalVariable(name: "self", scope: !1569, file: !989, line: 715, type: !47, align: 8)
!1569 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17hf14d707d6a8432e0E", scope: !1570, file: !989, line: 715, type: !1571, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1574, retainedNodes: !1573)
!1570 = !DINamespace(name: "{impl#3}", scope: !852)
!1571 = !DISubroutineType(types: !1572)
!1572 = !{!53, !47}
!1573 = !{!1568}
!1574 = !{!1575, !1576}
!1575 = !DITemplateTypeParameter(name: "T", type: !47)
!1576 = !DITemplateTypeParameter(name: "U", type: !53)
!1577 = !DILocation(line: 715, column: 13, scope: !1569, inlinedAt: !1578)
!1578 = !DILocation(line: 252, column: 39, scope: !1551)
!1579 = !DILocalVariable(name: "unique", scope: !1580, file: !604, line: 796, type: !47, align: 8)
!1580 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0f9b04ee05d6b80bE", scope: !1581, file: !604, line: 796, type: !1571, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1582)
!1581 = !DINamespace(name: "{impl#16}", scope: !54)
!1582 = !{!1579}
!1583 = !DILocation(line: 796, column: 13, scope: !1580, inlinedAt: !1584)
!1584 = !DILocation(line: 716, column: 9, scope: !1569, inlinedAt: !1578)
!1585 = !DILocalVariable(name: "self", scope: !1586, file: !574, line: 106, type: !47, align: 8)
!1586 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !574, line: 106, type: !1587, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1589, retainedNodes: !1590)
!1587 = !DISubroutineType(types: !1588)
!1588 = !{!647, !47}
!1589 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !574, line: 106, type: !1587, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1590 = !{!1585}
!1591 = !DILocation(line: 106, column: 25, scope: !1586, inlinedAt: !1592)
!1592 = !DILocation(line: 799, column: 48, scope: !1580, inlinedAt: !1584)
!1593 = !DILocalVariable(name: "self", arg: 1, scope: !1594, file: !604, line: 325, type: !53)
!1594 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1595)
!1595 = !{!1593}
!1596 = !DILocation(line: 325, column: 25, scope: !1594, inlinedAt: !1597)
!1597 = !DILocation(line: 107, column: 22, scope: !1586, inlinedAt: !1592)
!1598 = !DILocation(line: 139, column: 26, scope: !1559, inlinedAt: !1567)
!1599 = !DILocation(line: 240, column: 12, scope: !1522)
!1600 = !DILocation(line: 240, column: 25, scope: !1522)
!1601 = !{i8 0, i8 2}
!1602 = !DILocation(line: 466, column: 5, scope: !1603, inlinedAt: !1607)
!1603 = distinct !DISubprogram(name: "align_of<&str>", linkageName: "_ZN4core3mem8align_of17h751cd181c002f308E", scope: !511, file: !1604, line: 465, type: !1605, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !23)
!1604 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1605 = !DISubroutineType(types: !1606)
!1606 = !{!9}
!1607 = !DILocation(line: 249, column: 29, scope: !1522)
!1608 = !DILocation(line: 249, column: 21, scope: !1547)
!1609 = !DILocalVariable(name: "align", arg: 2, scope: !1610, file: !694, line: 118, type: !9)
!1610 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !653, file: !694, line: 118, type: !695, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !697, retainedNodes: !1611)
!1611 = !{!1612, !1609}
!1612 = !DILocalVariable(name: "size", arg: 1, scope: !1610, file: !694, line: 118, type: !9)
!1613 = !DILocation(line: 118, column: 64, scope: !1610, inlinedAt: !1614)
!1614 = !DILocation(line: 251, column: 30, scope: !1549)
!1615 = !DILocalVariable(name: "align", arg: 1, scope: !1616, file: !706, line: 77, type: !9)
!1616 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !659, file: !706, line: 77, type: !707, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !709, retainedNodes: !1617)
!1617 = !{!1615}
!1618 = !DILocation(line: 77, column: 39, scope: !1616, inlinedAt: !1619)
!1619 = !DILocation(line: 120, column: 40, scope: !1610, inlinedAt: !1614)
!1620 = !DILocalVariable(name: "align", arg: 1, scope: !1621, file: !706, line: 80, type: !9)
!1621 = !DILexicalBlockFile(scope: !1622, file: !706, discriminator: 0)
!1622 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !717, file: !716, line: 2507, type: !719, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1623)
!1623 = !{!1620}
!1624 = !DILocation(line: 80, column: 13, scope: !1621, inlinedAt: !1625)
!1625 = !DILocation(line: 2519, column: 13, scope: !1626, inlinedAt: !1619)
!1626 = !DILexicalBlockFile(scope: !1616, file: !716, discriminator: 0)
!1627 = !DILocalVariable(name: "self", arg: 1, scope: !1628, file: !727, line: 1267, type: !9)
!1628 = !DILexicalBlockFile(scope: !1629, file: !727, discriminator: 0)
!1629 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !730, file: !729, line: 2169, type: !732, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1630)
!1630 = !{!1627}
!1631 = !DILocation(line: 1267, column: 5, scope: !1628, inlinedAt: !1632)
!1632 = !DILocation(line: 82, column: 41, scope: !1621, inlinedAt: !1625)
!1633 = !DILocalVariable(name: "self", arg: 1, scope: !1634, file: !727, line: 1267, type: !9)
!1634 = !DILexicalBlockFile(scope: !1635, file: !727, discriminator: 0)
!1635 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !730, file: !729, line: 106, type: !741, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1636)
!1636 = !{!1633}
!1637 = !DILocation(line: 1267, column: 5, scope: !1634, inlinedAt: !1638)
!1638 = !DILocation(line: 2170, column: 18, scope: !1629, inlinedAt: !1632)
!1639 = !DILocation(line: 313, column: 5, scope: !1640, inlinedAt: !1641)
!1640 = distinct !DISubprogram(name: "size_of<&str>", linkageName: "_ZN4core3mem7size_of17h95e942d2c5e07902E", scope: !511, file: !1604, line: 312, type: !1605, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !23)
!1641 = !DILocation(line: 250, column: 28, scope: !1547)
!1642 = !DILocalVariable(name: "self", arg: 1, scope: !1643, file: !727, line: 1267, type: !9)
!1643 = !DILexicalBlockFile(scope: !1644, file: !727, discriminator: 0)
!1644 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !730, file: !729, line: 601, type: !1645, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1647)
!1645 = !DISubroutineType(types: !1646)
!1646 = !{!9, !9, !9}
!1647 = !{!1642, !1648}
!1648 = !DILocalVariable(name: "rhs", arg: 2, scope: !1643, file: !727, line: 1267, type: !9)
!1649 = !DILocation(line: 1267, column: 5, scope: !1643, inlinedAt: !1650)
!1650 = !DILocation(line: 250, column: 48, scope: !1547)
!1651 = !DILocation(line: 250, column: 62, scope: !1547)
!1652 = !DILocation(line: 250, column: 21, scope: !1549)
!1653 = !DILocation(line: 118, column: 51, scope: !1610, inlinedAt: !1614)
!1654 = !DILocation(line: 120, column: 18, scope: !1610, inlinedAt: !1614)
!1655 = !DILocation(line: 252, column: 23, scope: !1551)
!1656 = !DILocalVariable(name: "self", arg: 1, scope: !1657, file: !604, line: 448, type: !304)
!1657 = distinct !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h67fdc93d2ad9d9f8E", scope: !304, file: !604, line: 448, type: !1658, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1563, declaration: !1660, retainedNodes: !1661)
!1658 = !DISubroutineType(types: !1659)
!1659 = !{!53, !304}
!1660 = !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h67fdc93d2ad9d9f8E", scope: !304, file: !604, line: 448, type: !1658, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1563)
!1661 = !{!1656}
!1662 = !DILocation(line: 448, column: 26, scope: !1657, inlinedAt: !1663)
!1663 = !DILocation(line: 142, column: 53, scope: !1559, inlinedAt: !1567)
!1664 = !DILocalVariable(name: "self", arg: 1, scope: !1665, file: !604, line: 325, type: !304)
!1665 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1668, retainedNodes: !1669)
!1666 = !DISubroutineType(types: !1667)
!1667 = !{!1396, !304}
!1668 = !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!1669 = !{!1664}
!1670 = !DILocation(line: 325, column: 25, scope: !1665, inlinedAt: !1671)
!1671 = !DILocation(line: 450, column: 46, scope: !1657, inlinedAt: !1663)
!1672 = !DILocation(line: 450, column: 41, scope: !1657, inlinedAt: !1663)
!1673 = !DILocalVariable(name: "ptr", arg: 1, scope: !1674, file: !604, line: 197, type: !647)
!1674 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1675)
!1675 = !{!1673}
!1676 = !DILocation(line: 197, column: 39, scope: !1674, inlinedAt: !1677)
!1677 = !DILocation(line: 450, column: 18, scope: !1657, inlinedAt: !1663)
!1678 = !DILocalVariable(name: "ptr", arg: 1, scope: !1679, file: !604, line: 200, type: !647)
!1679 = !DILexicalBlockFile(scope: !1680, file: !604, discriminator: 0)
!1680 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1681)
!1681 = !{!1678}
!1682 = !DILocation(line: 200, column: 13, scope: !1679, inlinedAt: !1683)
!1683 = !DILocation(line: 2519, column: 13, scope: !1684, inlinedAt: !1677)
!1684 = !DILexicalBlockFile(scope: !1674, file: !716, discriminator: 0)
!1685 = !DILocalVariable(name: "self", arg: 1, scope: !1686, file: !787, line: 34, type: !647)
!1686 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1687)
!1687 = !{!1685}
!1688 = !DILocation(line: 34, column: 26, scope: !1686, inlinedAt: !1689)
!1689 = !DILocation(line: 200, column: 138, scope: !1679, inlinedAt: !1683)
!1690 = !DILocation(line: 201, column: 13, scope: !1674, inlinedAt: !1677)
!1691 = !DILocation(line: 326, column: 9, scope: !1555, inlinedAt: !1558)
!1692 = !DILocalVariable(name: "ptr", arg: 1, scope: !1693, file: !574, line: 88, type: !647)
!1693 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !574, line: 88, type: !1694, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1696, retainedNodes: !1697)
!1694 = !DISubroutineType(types: !1695)
!1695 = !{!47, !647}
!1696 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !574, line: 88, type: !1694, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1697 = !{!1692}
!1698 = !DILocation(line: 88, column: 39, scope: !1693, inlinedAt: !1699)
!1699 = !DILocation(line: 142, column: 18, scope: !1559, inlinedAt: !1567)
!1700 = !DILocalVariable(name: "ptr", arg: 1, scope: !1701, file: !604, line: 197, type: !647)
!1701 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1702)
!1702 = !{!1700}
!1703 = !DILocation(line: 197, column: 39, scope: !1701, inlinedAt: !1704)
!1704 = !DILocation(line: 90, column: 36, scope: !1693, inlinedAt: !1699)
!1705 = !DILocalVariable(name: "ptr", arg: 1, scope: !1706, file: !604, line: 200, type: !647)
!1706 = !DILexicalBlockFile(scope: !1707, file: !604, discriminator: 0)
!1707 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1708)
!1708 = !{!1705}
!1709 = !DILocation(line: 200, column: 13, scope: !1706, inlinedAt: !1710)
!1710 = !DILocation(line: 2519, column: 13, scope: !1711, inlinedAt: !1704)
!1711 = !DILexicalBlockFile(scope: !1701, file: !716, discriminator: 0)
!1712 = !DILocalVariable(name: "self", arg: 1, scope: !1713, file: !787, line: 34, type: !647)
!1713 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1714)
!1714 = !{!1712}
!1715 = !DILocation(line: 34, column: 26, scope: !1713, inlinedAt: !1716)
!1716 = !DILocation(line: 200, column: 138, scope: !1706, inlinedAt: !1710)
!1717 = !DILocation(line: 201, column: 13, scope: !1701, inlinedAt: !1704)
!1718 = !DILocation(line: 326, column: 9, scope: !1594, inlinedAt: !1597)
!1719 = !DILocalVariable(name: "ptr", arg: 1, scope: !1720, file: !604, line: 197, type: !647)
!1720 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1721)
!1721 = !{!1719}
!1722 = !DILocation(line: 197, column: 39, scope: !1720, inlinedAt: !1723)
!1723 = !DILocation(line: 799, column: 18, scope: !1580, inlinedAt: !1584)
!1724 = !DILocalVariable(name: "ptr", arg: 1, scope: !1725, file: !604, line: 200, type: !647)
!1725 = !DILexicalBlockFile(scope: !1726, file: !604, discriminator: 0)
!1726 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1727)
!1727 = !{!1724}
!1728 = !DILocation(line: 200, column: 13, scope: !1725, inlinedAt: !1729)
!1729 = !DILocation(line: 2519, column: 13, scope: !1730, inlinedAt: !1723)
!1730 = !DILexicalBlockFile(scope: !1720, file: !716, discriminator: 0)
!1731 = !DILocalVariable(name: "self", arg: 1, scope: !1732, file: !787, line: 34, type: !647)
!1732 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1733)
!1733 = !{!1731}
!1734 = !DILocation(line: 34, column: 26, scope: !1732, inlinedAt: !1735)
!1735 = !DILocation(line: 200, column: 138, scope: !1725, inlinedAt: !1729)
!1736 = !DILocation(line: 201, column: 13, scope: !1720, inlinedAt: !1723)
!1737 = !DILocation(line: 252, column: 22, scope: !1551)
!1738 = !DILocation(line: 252, column: 17, scope: !1551)
!1739 = !DILocation(line: 240, column: 9, scope: !1522)
!1740 = !DILocation(line: 241, column: 13, scope: !1522)
!1741 = !DILocation(line: 255, column: 6, scope: !1522)
!1742 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E", scope: !43, file: !1406, line: 239, type: !1743, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1746, retainedNodes: !1747)
!1743 = !DISubroutineType(types: !1744)
!1744 = !{!1525, !1745}
!1745 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1746 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E", scope: !43, file: !1406, line: 239, type: !1743, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1747 = !{!1748, !1749, !1751, !1753}
!1748 = !DILocalVariable(name: "self", arg: 1, scope: !1742, file: !1406, line: 239, type: !1745)
!1749 = !DILocalVariable(name: "align", scope: !1750, file: !1406, line: 249, type: !9, align: 8)
!1750 = distinct !DILexicalBlock(scope: !1742, file: !1406, line: 249, column: 17)
!1751 = !DILocalVariable(name: "size", scope: !1752, file: !1406, line: 250, type: !9, align: 8)
!1752 = distinct !DILexicalBlock(scope: !1750, file: !1406, line: 250, column: 17)
!1753 = !DILocalVariable(name: "layout", scope: !1754, file: !1406, line: 251, type: !653, align: 8)
!1754 = distinct !DILexicalBlock(scope: !1752, file: !1406, line: 251, column: 17)
!1755 = !DILocation(line: 239, column: 23, scope: !1742)
!1756 = !DILocation(line: 251, column: 21, scope: !1754)
!1757 = !DILocalVariable(name: "self", arg: 1, scope: !1758, file: !604, line: 325, type: !53)
!1758 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1759)
!1759 = !{!1757}
!1760 = !DILocation(line: 325, column: 25, scope: !1758, inlinedAt: !1761)
!1761 = !DILocation(line: 142, column: 60, scope: !1762, inlinedAt: !1769)
!1762 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17heab517e2000892beE", scope: !47, file: !574, line: 139, type: !1763, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1766, declaration: !1765, retainedNodes: !1767)
!1763 = !DISubroutineType(types: !1764)
!1764 = !{!47, !47}
!1765 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17heab517e2000892beE", scope: !47, file: !574, line: 139, type: !1763, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1766)
!1766 = !{!60, !1564}
!1767 = !{!1768}
!1768 = !DILocalVariable(name: "self", scope: !1762, file: !574, line: 139, type: !47, align: 8)
!1769 = !DILocation(line: 252, column: 32, scope: !1754)
!1770 = !DILocalVariable(name: "self", scope: !1771, file: !989, line: 715, type: !47, align: 8)
!1771 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17hf14d707d6a8432e0E", scope: !1570, file: !989, line: 715, type: !1571, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1574, retainedNodes: !1772)
!1772 = !{!1770}
!1773 = !DILocation(line: 715, column: 13, scope: !1771, inlinedAt: !1774)
!1774 = !DILocation(line: 252, column: 39, scope: !1754)
!1775 = !DILocalVariable(name: "unique", scope: !1776, file: !604, line: 796, type: !47, align: 8)
!1776 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0f9b04ee05d6b80bE", scope: !1581, file: !604, line: 796, type: !1571, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1777)
!1777 = !{!1775}
!1778 = !DILocation(line: 796, column: 13, scope: !1776, inlinedAt: !1779)
!1779 = !DILocation(line: 716, column: 9, scope: !1771, inlinedAt: !1774)
!1780 = !DILocalVariable(name: "self", scope: !1781, file: !574, line: 106, type: !47, align: 8)
!1781 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !574, line: 106, type: !1587, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1589, retainedNodes: !1782)
!1782 = !{!1780}
!1783 = !DILocation(line: 106, column: 25, scope: !1781, inlinedAt: !1784)
!1784 = !DILocation(line: 799, column: 48, scope: !1776, inlinedAt: !1779)
!1785 = !DILocalVariable(name: "self", arg: 1, scope: !1786, file: !604, line: 325, type: !53)
!1786 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1787)
!1787 = !{!1785}
!1788 = !DILocation(line: 325, column: 25, scope: !1786, inlinedAt: !1789)
!1789 = !DILocation(line: 107, column: 22, scope: !1781, inlinedAt: !1784)
!1790 = !DILocation(line: 139, column: 26, scope: !1762, inlinedAt: !1769)
!1791 = !DILocation(line: 240, column: 12, scope: !1742)
!1792 = !DILocation(line: 240, column: 25, scope: !1742)
!1793 = !DILocation(line: 466, column: 5, scope: !1794, inlinedAt: !1795)
!1794 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h6eea04ada6b4202bE", scope: !511, file: !1604, line: 465, type: !1605, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1795 = !DILocation(line: 249, column: 29, scope: !1742)
!1796 = !DILocation(line: 249, column: 21, scope: !1750)
!1797 = !DILocalVariable(name: "align", arg: 2, scope: !1798, file: !694, line: 118, type: !9)
!1798 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !653, file: !694, line: 118, type: !695, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !697, retainedNodes: !1799)
!1799 = !{!1800, !1797}
!1800 = !DILocalVariable(name: "size", arg: 1, scope: !1798, file: !694, line: 118, type: !9)
!1801 = !DILocation(line: 118, column: 64, scope: !1798, inlinedAt: !1802)
!1802 = !DILocation(line: 251, column: 30, scope: !1752)
!1803 = !DILocalVariable(name: "align", arg: 1, scope: !1804, file: !706, line: 77, type: !9)
!1804 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !659, file: !706, line: 77, type: !707, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !709, retainedNodes: !1805)
!1805 = !{!1803}
!1806 = !DILocation(line: 77, column: 39, scope: !1804, inlinedAt: !1807)
!1807 = !DILocation(line: 120, column: 40, scope: !1798, inlinedAt: !1802)
!1808 = !DILocalVariable(name: "align", arg: 1, scope: !1809, file: !706, line: 80, type: !9)
!1809 = !DILexicalBlockFile(scope: !1810, file: !706, discriminator: 0)
!1810 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !717, file: !716, line: 2507, type: !719, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1811)
!1811 = !{!1808}
!1812 = !DILocation(line: 80, column: 13, scope: !1809, inlinedAt: !1813)
!1813 = !DILocation(line: 2519, column: 13, scope: !1814, inlinedAt: !1807)
!1814 = !DILexicalBlockFile(scope: !1804, file: !716, discriminator: 0)
!1815 = !DILocalVariable(name: "self", arg: 1, scope: !1816, file: !727, line: 1267, type: !9)
!1816 = !DILexicalBlockFile(scope: !1817, file: !727, discriminator: 0)
!1817 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !730, file: !729, line: 2169, type: !732, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1818)
!1818 = !{!1815}
!1819 = !DILocation(line: 1267, column: 5, scope: !1816, inlinedAt: !1820)
!1820 = !DILocation(line: 82, column: 41, scope: !1809, inlinedAt: !1813)
!1821 = !DILocalVariable(name: "self", arg: 1, scope: !1822, file: !727, line: 1267, type: !9)
!1822 = !DILexicalBlockFile(scope: !1823, file: !727, discriminator: 0)
!1823 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !730, file: !729, line: 106, type: !741, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1824)
!1824 = !{!1821}
!1825 = !DILocation(line: 1267, column: 5, scope: !1822, inlinedAt: !1826)
!1826 = !DILocation(line: 2170, column: 18, scope: !1817, inlinedAt: !1820)
!1827 = !DILocation(line: 313, column: 5, scope: !1828, inlinedAt: !1829)
!1828 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h3f9a1f63ee9f3dc4E", scope: !511, file: !1604, line: 312, type: !1605, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1829 = !DILocation(line: 250, column: 28, scope: !1750)
!1830 = !DILocalVariable(name: "self", arg: 1, scope: !1831, file: !727, line: 1267, type: !9)
!1831 = !DILexicalBlockFile(scope: !1832, file: !727, discriminator: 0)
!1832 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !730, file: !729, line: 601, type: !1645, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1833)
!1833 = !{!1830, !1834}
!1834 = !DILocalVariable(name: "rhs", arg: 2, scope: !1831, file: !727, line: 1267, type: !9)
!1835 = !DILocation(line: 1267, column: 5, scope: !1831, inlinedAt: !1836)
!1836 = !DILocation(line: 250, column: 48, scope: !1750)
!1837 = !DILocation(line: 250, column: 62, scope: !1750)
!1838 = !DILocation(line: 250, column: 21, scope: !1752)
!1839 = !DILocation(line: 118, column: 51, scope: !1798, inlinedAt: !1802)
!1840 = !DILocation(line: 120, column: 18, scope: !1798, inlinedAt: !1802)
!1841 = !DILocation(line: 252, column: 23, scope: !1754)
!1842 = !DILocalVariable(name: "self", arg: 1, scope: !1843, file: !604, line: 448, type: !53)
!1843 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h4be74e7e0f0d794dE", scope: !53, file: !604, line: 448, type: !1844, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1766, declaration: !1846, retainedNodes: !1847)
!1844 = !DISubroutineType(types: !1845)
!1845 = !{!53, !53}
!1846 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h4be74e7e0f0d794dE", scope: !53, file: !604, line: 448, type: !1844, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1766)
!1847 = !{!1842}
!1848 = !DILocation(line: 448, column: 26, scope: !1843, inlinedAt: !1849)
!1849 = !DILocation(line: 142, column: 53, scope: !1762, inlinedAt: !1769)
!1850 = !DILocalVariable(name: "self", arg: 1, scope: !1851, file: !604, line: 325, type: !53)
!1851 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1852)
!1852 = !{!1850}
!1853 = !DILocation(line: 325, column: 25, scope: !1851, inlinedAt: !1854)
!1854 = !DILocation(line: 450, column: 46, scope: !1843, inlinedAt: !1849)
!1855 = !DILocation(line: 450, column: 41, scope: !1843, inlinedAt: !1849)
!1856 = !DILocalVariable(name: "ptr", arg: 1, scope: !1857, file: !604, line: 197, type: !647)
!1857 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1858)
!1858 = !{!1856}
!1859 = !DILocation(line: 197, column: 39, scope: !1857, inlinedAt: !1860)
!1860 = !DILocation(line: 450, column: 18, scope: !1843, inlinedAt: !1849)
!1861 = !DILocalVariable(name: "ptr", arg: 1, scope: !1862, file: !604, line: 200, type: !647)
!1862 = !DILexicalBlockFile(scope: !1863, file: !604, discriminator: 0)
!1863 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1864)
!1864 = !{!1861}
!1865 = !DILocation(line: 200, column: 13, scope: !1862, inlinedAt: !1866)
!1866 = !DILocation(line: 2519, column: 13, scope: !1867, inlinedAt: !1860)
!1867 = !DILexicalBlockFile(scope: !1857, file: !716, discriminator: 0)
!1868 = !DILocalVariable(name: "self", arg: 1, scope: !1869, file: !787, line: 34, type: !647)
!1869 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1870)
!1870 = !{!1868}
!1871 = !DILocation(line: 34, column: 26, scope: !1869, inlinedAt: !1872)
!1872 = !DILocation(line: 200, column: 138, scope: !1862, inlinedAt: !1866)
!1873 = !DILocation(line: 201, column: 13, scope: !1857, inlinedAt: !1860)
!1874 = !DILocation(line: 326, column: 9, scope: !1758, inlinedAt: !1761)
!1875 = !DILocalVariable(name: "ptr", arg: 1, scope: !1876, file: !574, line: 88, type: !647)
!1876 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !574, line: 88, type: !1694, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1696, retainedNodes: !1877)
!1877 = !{!1875}
!1878 = !DILocation(line: 88, column: 39, scope: !1876, inlinedAt: !1879)
!1879 = !DILocation(line: 142, column: 18, scope: !1762, inlinedAt: !1769)
!1880 = !DILocalVariable(name: "ptr", arg: 1, scope: !1881, file: !604, line: 197, type: !647)
!1881 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1882)
!1882 = !{!1880}
!1883 = !DILocation(line: 197, column: 39, scope: !1881, inlinedAt: !1884)
!1884 = !DILocation(line: 90, column: 36, scope: !1876, inlinedAt: !1879)
!1885 = !DILocalVariable(name: "ptr", arg: 1, scope: !1886, file: !604, line: 200, type: !647)
!1886 = !DILexicalBlockFile(scope: !1887, file: !604, discriminator: 0)
!1887 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1888)
!1888 = !{!1885}
!1889 = !DILocation(line: 200, column: 13, scope: !1886, inlinedAt: !1890)
!1890 = !DILocation(line: 2519, column: 13, scope: !1891, inlinedAt: !1884)
!1891 = !DILexicalBlockFile(scope: !1881, file: !716, discriminator: 0)
!1892 = !DILocalVariable(name: "self", arg: 1, scope: !1893, file: !787, line: 34, type: !647)
!1893 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1894)
!1894 = !{!1892}
!1895 = !DILocation(line: 34, column: 26, scope: !1893, inlinedAt: !1896)
!1896 = !DILocation(line: 200, column: 138, scope: !1886, inlinedAt: !1890)
!1897 = !DILocation(line: 201, column: 13, scope: !1881, inlinedAt: !1884)
!1898 = !DILocation(line: 326, column: 9, scope: !1786, inlinedAt: !1789)
!1899 = !DILocalVariable(name: "ptr", arg: 1, scope: !1900, file: !604, line: 197, type: !647)
!1900 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !604, line: 197, type: !798, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !800, retainedNodes: !1901)
!1901 = !{!1899}
!1902 = !DILocation(line: 197, column: 39, scope: !1900, inlinedAt: !1903)
!1903 = !DILocation(line: 799, column: 18, scope: !1776, inlinedAt: !1779)
!1904 = !DILocalVariable(name: "ptr", arg: 1, scope: !1905, file: !604, line: 200, type: !647)
!1905 = !DILexicalBlockFile(scope: !1906, file: !604, discriminator: 0)
!1906 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !807, file: !716, line: 2507, type: !809, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1907)
!1907 = !{!1904}
!1908 = !DILocation(line: 200, column: 13, scope: !1905, inlinedAt: !1909)
!1909 = !DILocation(line: 2519, column: 13, scope: !1910, inlinedAt: !1903)
!1910 = !DILexicalBlockFile(scope: !1900, file: !716, discriminator: 0)
!1911 = !DILocalVariable(name: "self", arg: 1, scope: !1912, file: !787, line: 34, type: !647)
!1912 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !817, file: !787, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1913)
!1913 = !{!1911}
!1914 = !DILocation(line: 34, column: 26, scope: !1912, inlinedAt: !1915)
!1915 = !DILocation(line: 200, column: 138, scope: !1905, inlinedAt: !1909)
!1916 = !DILocation(line: 201, column: 13, scope: !1900, inlinedAt: !1903)
!1917 = !DILocation(line: 252, column: 22, scope: !1754)
!1918 = !DILocation(line: 252, column: 17, scope: !1754)
!1919 = !DILocation(line: 240, column: 9, scope: !1742)
!1920 = !DILocation(line: 241, column: 13, scope: !1742)
!1921 = !DILocation(line: 255, column: 6, scope: !1742)
!1922 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E", scope: !666, file: !644, line: 250, type: !1923, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1925)
!1923 = !DISubroutineType(types: !1924)
!1924 = !{null, !686, !53, !653}
!1925 = !{!1926, !1927, !1928}
!1926 = !DILocalVariable(name: "self", arg: 1, scope: !1922, file: !644, line: 250, type: !686)
!1927 = !DILocalVariable(name: "ptr", arg: 2, scope: !1922, file: !644, line: 250, type: !53)
!1928 = !DILocalVariable(name: "layout", arg: 3, scope: !1922, file: !644, line: 250, type: !653)
!1929 = !DILocation(line: 250, column: 26, scope: !1922)
!1930 = !DILocation(line: 250, column: 33, scope: !1922)
!1931 = !DILocalVariable(name: "self", arg: 1, scope: !1932, file: !604, line: 325, type: !53)
!1932 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !1933)
!1933 = !{!1931}
!1934 = !DILocation(line: 325, column: 25, scope: !1932, inlinedAt: !1935)
!1935 = !DILocation(line: 254, column: 34, scope: !1922)
!1936 = !DILocation(line: 250, column: 51, scope: !1922)
!1937 = !DILocalVariable(name: "self", arg: 1, scope: !1938, file: !694, line: 128, type: !1007)
!1938 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !653, file: !694, line: 128, type: !1002, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1005, retainedNodes: !1939)
!1939 = !{!1937}
!1940 = !DILocation(line: 128, column: 23, scope: !1938, inlinedAt: !1941)
!1941 = !DILocation(line: 251, column: 19, scope: !1922)
!1942 = !DILocation(line: 251, column: 12, scope: !1922)
!1943 = !DILocation(line: 251, column: 9, scope: !1922)
!1944 = !DILocation(line: 326, column: 9, scope: !1932, inlinedAt: !1935)
!1945 = !DILocalVariable(name: "ptr", arg: 1, scope: !1946, file: !644, line: 116, type: !647)
!1946 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hf2b971b92b824165E", scope: !67, file: !644, line: 116, type: !1947, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1949)
!1947 = !DISubroutineType(types: !1948)
!1948 = !{null, !647, !653}
!1949 = !{!1945, !1950}
!1950 = !DILocalVariable(name: "layout", scope: !1946, file: !644, line: 116, type: !653, align: 8)
!1951 = !DILocation(line: 116, column: 23, scope: !1946, inlinedAt: !1952)
!1952 = !DILocation(line: 254, column: 22, scope: !1922)
!1953 = !DILocation(line: 254, column: 44, scope: !1922)
!1954 = !DILocation(line: 116, column: 37, scope: !1946, inlinedAt: !1952)
!1955 = !DILocalVariable(name: "self", scope: !1956, file: !694, line: 128, type: !1007, align: 8)
!1956 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !653, file: !694, line: 128, type: !1002, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1005, retainedNodes: !1957)
!1957 = !{!1955}
!1958 = !DILocation(line: 128, column: 23, scope: !1956, inlinedAt: !1959)
!1959 = !DILocation(line: 117, column: 41, scope: !1946, inlinedAt: !1952)
!1960 = !DILocalVariable(name: "self", scope: !1961, file: !694, line: 139, type: !1007, align: 8)
!1961 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !653, file: !694, line: 139, type: !1002, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1020, retainedNodes: !1962)
!1962 = !{!1960}
!1963 = !DILocation(line: 139, column: 24, scope: !1961, inlinedAt: !1964)
!1964 = !DILocation(line: 117, column: 56, scope: !1946, inlinedAt: !1952)
!1965 = !DILocalVariable(name: "self", arg: 1, scope: !1966, file: !706, line: 95, type: !659)
!1966 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !659, file: !706, line: 95, type: !1058, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1060, retainedNodes: !1967)
!1967 = !{!1965}
!1968 = !DILocation(line: 95, column: 27, scope: !1966, inlinedAt: !1969)
!1969 = !DILocation(line: 140, column: 20, scope: !1961, inlinedAt: !1964)
!1970 = !DILocation(line: 96, column: 9, scope: !1966, inlinedAt: !1969)
!1971 = !DILocation(line: 117, column: 14, scope: !1946, inlinedAt: !1952)
!1972 = !DILocation(line: 256, column: 6, scope: !1922)
!1973 = distinct !DISubprogram(name: "drop<&str, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3f3a325c35da8f8bE", scope: !1974, file: !1393, line: 3008, type: !1975, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !1978)
!1974 = !DINamespace(name: "{impl#24}", scope: !40)
!1975 = !DISubroutineType(types: !1976)
!1976 = !{null, !1977}
!1977 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<&str, alloc::alloc::Global>", baseType: !295, size: 64, align: 64, dwarfAddressSpace: 0)
!1978 = !{!1979}
!1979 = !DILocalVariable(name: "self", arg: 1, scope: !1973, file: !1393, line: 3008, type: !1977)
!1980 = !DILocation(line: 3008, column: 13, scope: !1973)
!1981 = !DILocalVariable(name: "self", arg: 1, scope: !1982, file: !1393, line: 1270, type: !1977)
!1982 = distinct !DISubprogram(name: "as_mut_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h91bb5dda0870c3c9E", scope: !295, file: !1393, line: 1270, type: !1983, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !1985, retainedNodes: !1986)
!1983 = !DISubroutineType(types: !1984)
!1984 = !{!1396, !1977}
!1985 = !DISubprogram(name: "as_mut_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h91bb5dda0870c3c9E", scope: !295, file: !1393, line: 1270, type: !1983, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !319)
!1986 = !{!1981}
!1987 = !DILocation(line: 1270, column: 23, scope: !1982, inlinedAt: !1988)
!1988 = !DILocation(line: 3013, column: 67, scope: !1973)
!1989 = !{i64 8}
!1990 = !DILocalVariable(name: "self", scope: !1991, file: !1406, line: 222, type: !338, align: 8)
!1991 = distinct !DISubprogram(name: "ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h71ba78d141b21462E", scope: !298, file: !1406, line: 222, type: !1992, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !1994, retainedNodes: !1995)
!1992 = !DISubroutineType(types: !1993)
!1993 = !{!1396, !1542}
!1994 = !DISubprogram(name: "ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h71ba78d141b21462E", scope: !298, file: !1406, line: 222, type: !1992, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !319)
!1995 = !{!1990}
!1996 = !DILocation(line: 222, column: 16, scope: !1991, inlinedAt: !1997)
!1997 = !DILocation(line: 1273, column: 18, scope: !1982, inlinedAt: !1988)
!1998 = !DILocalVariable(name: "self", scope: !1999, file: !574, line: 106, type: !301, align: 8)
!1999 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6517f15e9c93d735E", scope: !301, file: !574, line: 106, type: !2000, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !2002, retainedNodes: !2003)
!2000 = !DISubroutineType(types: !2001)
!2001 = !{!1396, !301}
!2002 = !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6517f15e9c93d735E", scope: !301, file: !574, line: 106, type: !2000, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!2003 = !{!1998}
!2004 = !DILocation(line: 106, column: 25, scope: !1999, inlinedAt: !2005)
!2005 = !DILocation(line: 223, column: 18, scope: !1991, inlinedAt: !1997)
!2006 = !DILocation(line: 223, column: 9, scope: !1991, inlinedAt: !1997)
!2007 = !DILocalVariable(name: "self", arg: 1, scope: !2008, file: !604, line: 325, type: !304)
!2008 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1668, retainedNodes: !2009)
!2009 = !{!2007}
!2010 = !DILocation(line: 325, column: 25, scope: !2008, inlinedAt: !2011)
!2011 = !DILocation(line: 107, column: 22, scope: !1999, inlinedAt: !2005)
!2012 = !DILocation(line: 326, column: 9, scope: !2008, inlinedAt: !2011)
!2013 = !DILocalVariable(name: "data", arg: 1, scope: !2014, file: !273, line: 773, type: !1396)
!2014 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<&str>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h76ad84f6b161c870E", scope: !49, file: !273, line: 773, type: !2015, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2017)
!2015 = !DISubroutineType(types: !2016)
!2016 = !{!1314, !1396, !9}
!2017 = !{!2013, !2018}
!2018 = !DILocalVariable(name: "len", arg: 2, scope: !2014, file: !273, line: 773, type: !9)
!2019 = !DILocation(line: 773, column: 42, scope: !2014, inlinedAt: !2020)
!2020 = !DILocation(line: 3013, column: 32, scope: !1973)
!2021 = !DILocalVariable(name: "self", arg: 1, scope: !2022, file: !787, line: 58, type: !1396)
!2022 = distinct !DISubprogram(name: "cast<&str, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h551b993922e58f19E", scope: !817, file: !787, line: 58, type: !2023, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2026, retainedNodes: !2025)
!2023 = !DISubroutineType(types: !2024)
!2024 = !{!887, !1396}
!2025 = !{!2021}
!2026 = !{!314, !1099}
!2027 = !DILocation(line: 58, column: 26, scope: !2022, inlinedAt: !2028)
!2028 = !DILocation(line: 774, column: 29, scope: !2014, inlinedAt: !2020)
!2029 = !DILocation(line: 3013, column: 81, scope: !1973)
!2030 = !DILocation(line: 773, column: 56, scope: !2014, inlinedAt: !2020)
!2031 = !DILocalVariable(name: "metadata", arg: 2, scope: !2032, file: !883, line: 130, type: !9)
!2032 = distinct !DISubprogram(name: "from_raw_parts_mut<[&str]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h37b5208cdea1b8a2E", scope: !884, file: !883, line: 128, type: !2033, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2035)
!2033 = !DISubroutineType(types: !2034)
!2034 = !{!1314, !887, !9}
!2035 = !{!2036, !2031}
!2036 = !DILocalVariable(name: "data_address", arg: 1, scope: !2032, file: !883, line: 129, type: !887)
!2037 = !DILocation(line: 130, column: 5, scope: !2032, inlinedAt: !2038)
!2038 = !DILocation(line: 774, column: 5, scope: !2014, inlinedAt: !2020)
!2039 = !DILocation(line: 59, column: 9, scope: !2022, inlinedAt: !2028)
!2040 = !DILocation(line: 129, column: 5, scope: !2032, inlinedAt: !2038)
!2041 = !DILocation(line: 135, column: 36, scope: !2032, inlinedAt: !2038)
!2042 = !DILocation(line: 135, column: 14, scope: !2032, inlinedAt: !2038)
!2043 = !DILocation(line: 3016, column: 6, scope: !1973)
!2044 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h9f011f53c6a568b8E", scope: !1974, file: !1393, line: 3008, type: !2045, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !2048)
!2045 = !DISubroutineType(types: !2046)
!2046 = !{null, !2047}
!2047 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!2048 = !{!2049}
!2049 = !DILocalVariable(name: "self", arg: 1, scope: !2044, file: !1393, line: 3008, type: !2047)
!2050 = !DILocation(line: 3008, column: 13, scope: !2044)
!2051 = !DILocalVariable(name: "self", arg: 1, scope: !2052, file: !1393, line: 1270, type: !2047)
!2052 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h0a4c48a84b369c9cE", scope: !39, file: !1393, line: 1270, type: !2053, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !2055, retainedNodes: !2056)
!2053 = !DISubroutineType(types: !2054)
!2054 = !{!647, !2047}
!2055 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h0a4c48a84b369c9cE", scope: !39, file: !1393, line: 1270, type: !2053, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!2056 = !{!2051}
!2057 = !DILocation(line: 1270, column: 23, scope: !2052, inlinedAt: !2058)
!2058 = !DILocation(line: 3013, column: 67, scope: !2044)
!2059 = !DILocalVariable(name: "self", scope: !2060, file: !1406, line: 222, type: !329, align: 8)
!2060 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h9de5a044fe0445c9E", scope: !43, file: !1406, line: 222, type: !2061, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !2063, retainedNodes: !2064)
!2061 = !DISubroutineType(types: !2062)
!2062 = !{!647, !1745}
!2063 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h9de5a044fe0445c9E", scope: !43, file: !1406, line: 222, type: !2061, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!2064 = !{!2059}
!2065 = !DILocation(line: 222, column: 16, scope: !2060, inlinedAt: !2066)
!2066 = !DILocation(line: 1273, column: 18, scope: !2052, inlinedAt: !2058)
!2067 = !DILocalVariable(name: "self", scope: !2068, file: !574, line: 106, type: !47, align: 8)
!2068 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !574, line: 106, type: !1587, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1589, retainedNodes: !2069)
!2069 = !{!2067}
!2070 = !DILocation(line: 106, column: 25, scope: !2068, inlinedAt: !2071)
!2071 = !DILocation(line: 223, column: 18, scope: !2060, inlinedAt: !2066)
!2072 = !DILocation(line: 223, column: 9, scope: !2060, inlinedAt: !2066)
!2073 = !DILocalVariable(name: "self", arg: 1, scope: !2074, file: !604, line: 325, type: !53)
!2074 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !604, line: 325, type: !750, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !752, retainedNodes: !2075)
!2075 = !{!2073}
!2076 = !DILocation(line: 325, column: 25, scope: !2074, inlinedAt: !2077)
!2077 = !DILocation(line: 107, column: 22, scope: !2068, inlinedAt: !2071)
!2078 = !DILocation(line: 326, column: 9, scope: !2074, inlinedAt: !2077)
!2079 = !DILocalVariable(name: "data", arg: 1, scope: !2080, file: !273, line: 773, type: !647)
!2080 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0f4cb15803e0053eE", scope: !49, file: !273, line: 773, type: !875, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2081)
!2081 = !{!2079, !2082}
!2082 = !DILocalVariable(name: "len", arg: 2, scope: !2080, file: !273, line: 773, type: !9)
!2083 = !DILocation(line: 773, column: 42, scope: !2080, inlinedAt: !2084)
!2084 = !DILocation(line: 3013, column: 32, scope: !2044)
!2085 = !DILocalVariable(name: "self", arg: 1, scope: !2086, file: !787, line: 58, type: !647)
!2086 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !817, file: !787, line: 58, type: !1095, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1098, retainedNodes: !2087)
!2087 = !{!2085}
!2088 = !DILocation(line: 58, column: 26, scope: !2086, inlinedAt: !2089)
!2089 = !DILocation(line: 774, column: 29, scope: !2080, inlinedAt: !2084)
!2090 = !DILocation(line: 3013, column: 81, scope: !2044)
!2091 = !DILocation(line: 773, column: 56, scope: !2080, inlinedAt: !2084)
!2092 = !DILocalVariable(name: "metadata", arg: 2, scope: !2093, file: !883, line: 130, type: !9)
!2093 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb2ec3b258fd9169dE", scope: !884, file: !883, line: 128, type: !885, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2094)
!2094 = !{!2095, !2092}
!2095 = !DILocalVariable(name: "data_address", arg: 1, scope: !2093, file: !883, line: 129, type: !887)
!2096 = !DILocation(line: 130, column: 5, scope: !2093, inlinedAt: !2097)
!2097 = !DILocation(line: 774, column: 5, scope: !2080, inlinedAt: !2084)
!2098 = !DILocation(line: 59, column: 9, scope: !2086, inlinedAt: !2089)
!2099 = !DILocation(line: 129, column: 5, scope: !2093, inlinedAt: !2097)
!2100 = !DILocation(line: 135, column: 36, scope: !2093, inlinedAt: !2097)
!2101 = !DILocation(line: 135, column: 14, scope: !2093, inlinedAt: !2097)
!2102 = !DILocation(line: 3016, column: 6, scope: !2044)
!2103 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2eed270e19c9b782E", scope: !2104, file: !1406, line: 493, type: !2105, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !2108)
!2104 = !DINamespace(name: "{impl#3}", scope: !44)
!2105 = !DISubroutineType(types: !2106)
!2106 = !{null, !2107}
!2107 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!2108 = !{!2109, !2110, !2112}
!2109 = !DILocalVariable(name: "self", arg: 1, scope: !2103, file: !1406, line: 493, type: !2107)
!2110 = !DILocalVariable(name: "ptr", scope: !2111, file: !1406, line: 494, type: !53, align: 8)
!2111 = distinct !DILexicalBlock(scope: !2103, file: !1406, line: 494, column: 60)
!2112 = !DILocalVariable(name: "layout", scope: !2111, file: !1406, line: 494, type: !653, align: 8)
!2113 = !DILocation(line: 493, column: 13, scope: !2103)
!2114 = !DILocation(line: 494, column: 38, scope: !2111)
!2115 = !DILocation(line: 494, column: 16, scope: !2111)
!2116 = !{i64 0, i64 -9223372036854775807}
!2117 = !DILocation(line: 494, column: 22, scope: !2111)
!2118 = !DILocation(line: 494, column: 27, scope: !2111)
!2119 = !DILocation(line: 495, column: 22, scope: !2111)
!2120 = !DILocation(line: 494, column: 9, scope: !2103)
!2121 = !DILocation(line: 497, column: 6, scope: !2103)
!2122 = distinct !DISubprogram(name: "drop<&str, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf0a4d9628b44aa8bE", scope: !2104, file: !1406, line: 493, type: !2123, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !2126)
!2123 = !DISubroutineType(types: !2124)
!2124 = !{null, !2125}
!2125 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<&str, alloc::alloc::Global>", baseType: !298, size: 64, align: 64, dwarfAddressSpace: 0)
!2126 = !{!2127, !2128, !2130}
!2127 = !DILocalVariable(name: "self", arg: 1, scope: !2122, file: !1406, line: 493, type: !2125)
!2128 = !DILocalVariable(name: "ptr", scope: !2129, file: !1406, line: 494, type: !53, align: 8)
!2129 = distinct !DILexicalBlock(scope: !2122, file: !1406, line: 494, column: 60)
!2130 = !DILocalVariable(name: "layout", scope: !2129, file: !1406, line: 494, type: !653, align: 8)
!2131 = !DILocation(line: 493, column: 13, scope: !2122)
!2132 = !DILocation(line: 494, column: 38, scope: !2129)
!2133 = !DILocation(line: 494, column: 16, scope: !2129)
!2134 = !DILocation(line: 494, column: 22, scope: !2129)
!2135 = !DILocation(line: 494, column: 27, scope: !2129)
!2136 = !DILocation(line: 495, column: 22, scope: !2129)
!2137 = !DILocation(line: 494, column: 9, scope: !2122)
!2138 = !DILocation(line: 497, column: 6, scope: !2122)
!2139 = distinct !DISubprogram(name: "next<&str>", linkageName: "_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h775fbe7f3f0a0803E", scope: !2141, file: !2140, line: 156, type: !2144, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2167)
!2140 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter/macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9bba063146171aeb521675d0b4e4e3f9")
!2141 = !DINamespace(name: "{impl#181}", scope: !2142)
!2142 = !DINamespace(name: "iter", scope: !2143)
!2143 = !DINamespace(name: "slice", scope: !50)
!2144 = !DISubroutineType(types: !2145)
!2145 = !{!2146, !2160}
!2146 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&&str>", scope: !909, file: !2, size: 64, align: 64, elements: !2147, templateParams: !23, identifier: "5399c05686ad7fa53660506a9b079917")
!2147 = !{!2148}
!2148 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !2146, file: !2, size: 64, align: 64, elements: !2149, templateParams: !23, identifier: "3c5b44fa7b85d0c0b46391327436e6db", discriminator: !2159)
!2149 = !{!2150, !2155}
!2150 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !2148, file: !2, baseType: !2151, size: 64, align: 64, extraData: i128 0)
!2151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !2146, file: !2, size: 64, align: 64, elements: !23, templateParams: !2152, identifier: "973cf25a7581202c37a43aa0be85b6ad")
!2152 = !{!2153}
!2153 = !DITemplateTypeParameter(name: "T", type: !2154)
!2154 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&str", baseType: !308, size: 64, align: 64, dwarfAddressSpace: 0)
!2155 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !2148, file: !2, baseType: !2156, size: 64, align: 64)
!2156 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !2146, file: !2, size: 64, align: 64, elements: !2157, templateParams: !2152, identifier: "758b0536f1d95604d9e9f75b002d20e9")
!2157 = !{!2158}
!2158 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !2156, file: !2, baseType: !2154, size: 64, align: 64)
!2159 = !DIDerivedType(tag: DW_TAG_member, scope: !2146, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!2160 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::slice::iter::Iter<&str>", baseType: !2161, size: 64, align: 64, dwarfAddressSpace: 0)
!2161 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Iter<&str>", scope: !2142, file: !2, size: 128, align: 64, elements: !2162, templateParams: !313, identifier: "12210bcb35d4b947170ceb2c7f82145f")
!2162 = !{!2163, !2164, !2165}
!2163 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !2161, file: !2, baseType: !304, size: 64, align: 64)
!2164 = !DIDerivedType(tag: DW_TAG_member, name: "end_or_len", scope: !2161, file: !2, baseType: !307, size: 64, align: 64, offset: 64)
!2165 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !2161, file: !2, baseType: !2166, align: 8)
!2166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<&&str>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !2152, identifier: "84778b21d7f1982820d425d96bfb1391")
!2167 = !{!2168, !2169, !2171}
!2168 = !DILocalVariable(name: "self", arg: 1, scope: !2139, file: !2140, line: 156, type: !2160)
!2169 = !DILocalVariable(name: "len", scope: !2170, file: !2140, line: 162, type: !9, align: 8)
!2170 = distinct !DILexicalBlock(scope: !2139, file: !2140, line: 29, column: 13)
!2171 = !DILocalVariable(name: "end", scope: !2172, file: !2140, line: 162, type: !304, align: 8)
!2172 = distinct !DILexicalBlock(scope: !2139, file: !2140, line: 33, column: 13)
!2173 = !DILocation(line: 101, column: 49, scope: !2174, inlinedAt: !2189)
!2174 = distinct !DISubprogram(name: "post_inc_start<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$14post_inc_start17he60a41d32572e934E", scope: !2161, file: !2140, line: 101, type: !2175, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !2177, retainedNodes: !2178)
!2175 = !DISubroutineType(types: !2176)
!2176 = !{!304, !2160, !9}
!2177 = !DISubprogram(name: "post_inc_start<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$14post_inc_start17he60a41d32572e934E", scope: !2161, file: !2140, line: 101, type: !2175, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!2178 = !{!2179, !2180, !2181, !2183, !2186}
!2179 = !DILocalVariable(name: "self", arg: 1, scope: !2174, file: !2140, line: 101, type: !2160)
!2180 = !DILocalVariable(name: "offset", scope: !2174, file: !2140, line: 101, type: !9, align: 8)
!2181 = !DILocalVariable(name: "old", scope: !2182, file: !2140, line: 102, type: !304, align: 8)
!2182 = distinct !DILexicalBlock(scope: !2174, file: !2140, line: 102, column: 17)
!2183 = !DILocalVariable(name: "len", scope: !2184, file: !2140, line: 107, type: !2185, align: 8)
!2184 = distinct !DILexicalBlock(scope: !2182, file: !2140, line: 17, column: 13)
!2185 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut usize", baseType: !9, size: 64, align: 64, dwarfAddressSpace: 0)
!2186 = !DILocalVariable(name: "_end", scope: !2187, file: !2140, line: 107, type: !2188, align: 8)
!2187 = distinct !DILexicalBlock(scope: !2182, file: !2140, line: 21, column: 13)
!2188 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ptr::non_null::NonNull<&str>", baseType: !304, size: 64, align: 64, dwarfAddressSpace: 0)
!2189 = !DILocation(line: 77, column: 39, scope: !2139)
!2190 = !DILocation(line: 1267, column: 5, scope: !2191, inlinedAt: !2196)
!2191 = !DILexicalBlockFile(scope: !2192, file: !727, discriminator: 0)
!2192 = distinct !DISubprogram(name: "unchecked_sub", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_sub17h465bbc6b061a2bcaE", scope: !730, file: !729, line: 554, type: !1645, scopeLine: 554, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !2193)
!2193 = !{!2194, !2195}
!2194 = !DILocalVariable(name: "self", arg: 1, scope: !2191, file: !727, line: 1267, type: !9)
!2195 = !DILocalVariable(name: "rhs", scope: !2191, file: !727, line: 1267, type: !9, align: 8)
!2196 = !DILocation(line: 108, column: 43, scope: !2184, inlinedAt: !2189)
!2197 = !DILocation(line: 455, column: 42, scope: !2198, inlinedAt: !2205)
!2198 = distinct !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3add17h61db091d4e37faddE", scope: !304, file: !604, line: 455, type: !2199, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !2201, retainedNodes: !2202)
!2199 = !DISubroutineType(types: !2200)
!2200 = !{!304, !304, !9}
!2201 = !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3add17h61db091d4e37faddE", scope: !304, file: !604, line: 455, type: !2199, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!2202 = !{!2203, !2204}
!2203 = !DILocalVariable(name: "self", arg: 1, scope: !2198, file: !604, line: 455, type: !304)
!2204 = !DILocalVariable(name: "delta", scope: !2198, file: !604, line: 455, type: !9, align: 8)
!2205 = !DILocation(line: 109, column: 53, scope: !2187, inlinedAt: !2189)
!2206 = !DILocation(line: 917, column: 35, scope: !2207, inlinedAt: !2216)
!2207 = distinct !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$3add17h0cf026d20cdd3804E", scope: !2209, file: !2208, line: 917, type: !2211, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2213)
!2208 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!2209 = !DINamespace(name: "{impl#0}", scope: !2210)
!2210 = !DINamespace(name: "const_ptr", scope: !49)
!2211 = !DISubroutineType(types: !2212)
!2212 = !{!307, !307, !9}
!2213 = !{!2214, !2215}
!2214 = !DILocalVariable(name: "self", arg: 1, scope: !2207, file: !2208, line: 917, type: !307)
!2215 = !DILocalVariable(name: "count", scope: !2207, file: !2208, line: 917, type: !9, align: 8)
!2216 = !DILocation(line: 463, column: 50, scope: !2198, inlinedAt: !2205)
!2217 = !DILocation(line: 156, column: 21, scope: !2139)
!2218 = !DILocalVariable(name: "self", scope: !2219, file: !604, line: 764, type: !2188, align: 8)
!2219 = distinct !DISubprogram(name: "eq<&str>", linkageName: "_ZN78_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..cmp..PartialEq$GT$2eq17h031678e8f4681feaE", scope: !2220, file: !604, line: 764, type: !2221, scopeLine: 764, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2224)
!2220 = !DINamespace(name: "{impl#12}", scope: !54)
!2221 = !DISubroutineType(types: !2222)
!2222 = !{!734, !2223, !2223}
!2223 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::ptr::non_null::NonNull<&str>", baseType: !304, size: 64, align: 64, dwarfAddressSpace: 0)
!2224 = !{!2218, !2225}
!2225 = !DILocalVariable(name: "other", arg: 2, scope: !2219, file: !604, line: 764, type: !2188)
!2226 = !DILocation(line: 764, column: 11, scope: !2219, inlinedAt: !2227)
!2227 = !DILocation(line: 44, column: 20, scope: !2172)
!2228 = !DILocation(line: 101, column: 38, scope: !2174, inlinedAt: !2189)
!2229 = !DILocation(line: 162, column: 24, scope: !2139)
!2230 = !DILocalVariable(name: "self", arg: 1, scope: !2231, file: !2208, line: 59, type: !2235)
!2231 = distinct !DISubprogram(name: "cast<*const &str, core::ptr::non_null::NonNull<&str>>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h74f56680aca9d9caE", scope: !2209, file: !2208, line: 59, type: !2232, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2237, retainedNodes: !2236)
!2232 = !DISubroutineType(types: !2233)
!2233 = !{!2234, !2235}
!2234 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ptr::non_null::NonNull<&str>", baseType: !304, size: 64, align: 64, dwarfAddressSpace: 0)
!2235 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const &str", baseType: !307, size: 64, align: 64, dwarfAddressSpace: 0)
!2236 = !{!2230}
!2237 = !{!2238, !2239}
!2238 = !DITemplateTypeParameter(name: "T", type: !307)
!2239 = !DITemplateTypeParameter(name: "U", type: !304)
!2240 = !DILocation(line: 59, column: 26, scope: !2231, inlinedAt: !2241)
!2241 = !DILocation(line: 33, column: 66, scope: !2139)
!2242 = !DILocation(line: 162, column: 24, scope: !2172)
!2243 = !DILocation(line: 764, column: 18, scope: !2219, inlinedAt: !2227)
!2244 = !DILocalVariable(name: "self", arg: 1, scope: !2245, file: !604, line: 325, type: !304)
!2245 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1668, retainedNodes: !2246)
!2246 = !{!2244}
!2247 = !DILocation(line: 325, column: 25, scope: !2245, inlinedAt: !2248)
!2248 = !DILocation(line: 765, column: 32, scope: !2219, inlinedAt: !2227)
!2249 = !DILocation(line: 765, column: 9, scope: !2219, inlinedAt: !2227)
!2250 = !DILocalVariable(name: "self", arg: 1, scope: !2251, file: !604, line: 325, type: !304)
!2251 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1668, retainedNodes: !2252)
!2252 = !{!2250}
!2253 = !DILocation(line: 325, column: 25, scope: !2251, inlinedAt: !2254)
!2254 = !DILocation(line: 765, column: 14, scope: !2219, inlinedAt: !2227)
!2255 = !DILocalVariable(name: "self", arg: 1, scope: !2256, file: !2208, line: 205, type: !307)
!2256 = distinct !DISubprogram(name: "addr<&str>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4addr17h6a095c9ddb7109b6E", scope: !2209, file: !2208, line: 205, type: !2257, scopeLine: 205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2259)
!2257 = !DISubroutineType(types: !2258)
!2258 = !{!9, !307}
!2259 = !{!2255}
!2260 = !DILocation(line: 205, column: 17, scope: !2256, inlinedAt: !2261)
!2261 = !DILocation(line: 29, column: 41, scope: !2139)
!2262 = !DILocalVariable(name: "self", arg: 1, scope: !2263, file: !2208, line: 59, type: !307)
!2263 = distinct !DISubprogram(name: "cast<&str, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h2a298991671b2a15E", scope: !2209, file: !2208, line: 59, type: !2264, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2026, retainedNodes: !2266)
!2264 = !DISubroutineType(types: !2265)
!2265 = !{!6, !307}
!2266 = !{!2262}
!2267 = !DILocation(line: 59, column: 26, scope: !2263, inlinedAt: !2268)
!2268 = !DILocation(line: 209, column: 38, scope: !2256, inlinedAt: !2261)
!2269 = !DILocation(line: 209, column: 18, scope: !2256, inlinedAt: !2261)
!2270 = !DILocation(line: 162, column: 24, scope: !2170)
!2271 = !DILocation(line: 102, column: 27, scope: !2174, inlinedAt: !2189)
!2272 = !DILocation(line: 102, column: 21, scope: !2182, inlinedAt: !2189)
!2273 = !DILocalVariable(name: "self", arg: 1, scope: !2274, file: !604, line: 373, type: !2188)
!2274 = distinct !DISubprogram(name: "as_ref<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ref17h70de3a88e7caaac5E", scope: !304, file: !604, line: 373, type: !2275, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !2277, retainedNodes: !2278)
!2275 = !DISubroutineType(types: !2276)
!2276 = !{!2154, !2223}
!2277 = !DISubprogram(name: "as_ref<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ref17h70de3a88e7caaac5E", scope: !304, file: !604, line: 373, type: !2275, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!2278 = !{!2273}
!2279 = !DILocation(line: 373, column: 36, scope: !2274, inlinedAt: !2280)
!2280 = !DILocation(line: 77, column: 57, scope: !2139)
!2281 = !DILocalVariable(name: "self", arg: 1, scope: !2282, file: !604, line: 325, type: !304)
!2282 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1668, retainedNodes: !2283)
!2283 = !{!2281}
!2284 = !DILocation(line: 325, column: 25, scope: !2282, inlinedAt: !2285)
!2285 = !DILocation(line: 376, column: 25, scope: !2274, inlinedAt: !2280)
!2286 = !DILocation(line: 107, column: 21, scope: !2182, inlinedAt: !2189)
!2287 = !DILocation(line: 163, column: 25, scope: !2139)
!2288 = !DILocation(line: 162, column: 21, scope: !2139)
!2289 = !DILocation(line: 109, column: 44, scope: !2187, inlinedAt: !2189)
!2290 = !DILocation(line: 455, column: 36, scope: !2198, inlinedAt: !2205)
!2291 = !DILocation(line: 463, column: 37, scope: !2198, inlinedAt: !2205)
!2292 = !DILocation(line: 917, column: 29, scope: !2207, inlinedAt: !2216)
!2293 = !DILocation(line: 922, column: 18, scope: !2207, inlinedAt: !2216)
!2294 = !DILocation(line: 463, column: 18, scope: !2198, inlinedAt: !2205)
!2295 = !DILocation(line: 109, column: 33, scope: !2187, inlinedAt: !2189)
!2296 = !DILocalVariable(name: "self", arg: 1, scope: !2297, file: !787, line: 58, type: !2300)
!2297 = distinct !DISubprogram(name: "cast<*const &str, usize>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8ef26eda40a6e5f3E", scope: !817, file: !787, line: 58, type: !2298, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2302, retainedNodes: !2301)
!2298 = !DISubroutineType(types: !2299)
!2299 = !{!2185, !2300}
!2300 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut *const &str", baseType: !307, size: 64, align: 64, dwarfAddressSpace: 0)
!2301 = !{!2296}
!2302 = !{!2238, !2303}
!2303 = !DITemplateTypeParameter(name: "U", type: !9)
!2304 = !DILocation(line: 58, column: 26, scope: !2297, inlinedAt: !2305)
!2305 = !DILocation(line: 17, column: 75, scope: !2182, inlinedAt: !2189)
!2306 = !DILocation(line: 59, column: 9, scope: !2297, inlinedAt: !2305)
!2307 = !DILocation(line: 107, column: 21, scope: !2184, inlinedAt: !2189)
!2308 = !DILocation(line: 108, column: 39, scope: !2184, inlinedAt: !2189)
!2309 = !DILocation(line: 108, column: 32, scope: !2184, inlinedAt: !2189)
!2310 = !DILocation(line: 165, column: 25, scope: !2139)
!2311 = !DILocation(line: 168, column: 14, scope: !2139)
!2312 = distinct !DISubprogram(name: "into_iter<&str, alloc::alloc::Global>", linkageName: "_ZN94_$LT$$RF$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h3ae6a6ed07fcbf14E", scope: !2313, file: !1393, line: 2750, type: !2314, scopeLine: 2750, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !2317)
!2313 = !DINamespace(name: "{impl#16}", scope: !40)
!2314 = !DISubroutineType(types: !2315)
!2315 = !{!2161, !2316}
!2316 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<&str, alloc::alloc::Global>", baseType: !295, size: 64, align: 64, dwarfAddressSpace: 0)
!2317 = !{!2318}
!2318 = !DILocalVariable(name: "self", arg: 1, scope: !2312, file: !1393, line: 2750, type: !2316)
!2319 = !DILocation(line: 2750, column: 18, scope: !2312)
!2320 = !DILocalVariable(name: "self", arg: 1, scope: !2321, file: !1393, line: 2609, type: !2316)
!2321 = distinct !DISubprogram(name: "deref<&str, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h73297d91035e7c7fE", scope: !2322, file: !1393, line: 2609, type: !2323, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, retainedNodes: !2329)
!2322 = !DINamespace(name: "{impl#8}", scope: !40)
!2323 = !DISubroutineType(types: !2324)
!2324 = !{!2325, !2316}
!2325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !2326, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!2326 = !{!2327, !2328}
!2327 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !2325, file: !2, baseType: !1299, size: 64, align: 64)
!2328 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !2325, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!2329 = !{!2320}
!2330 = !DILocation(line: 2609, column: 14, scope: !2321, inlinedAt: !2331)
!2331 = !DILocation(line: 2751, column: 9, scope: !2312)
!2332 = !DILocalVariable(name: "self", arg: 1, scope: !2333, file: !1393, line: 1237, type: !2316)
!2333 = distinct !DISubprogram(name: "as_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h4f0dcf59133fff7cE", scope: !295, file: !1393, line: 1237, type: !2334, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !2336, retainedNodes: !2337)
!2334 = !DISubroutineType(types: !2335)
!2335 = !{!307, !2316}
!2336 = !DISubprogram(name: "as_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h4f0dcf59133fff7cE", scope: !295, file: !1393, line: 1237, type: !2334, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !319)
!2337 = !{!2332}
!2338 = !DILocation(line: 1237, column: 19, scope: !2333, inlinedAt: !2339)
!2339 = !DILocation(line: 2610, column: 45, scope: !2321, inlinedAt: !2331)
!2340 = !DILocalVariable(name: "self", scope: !2341, file: !1406, line: 222, type: !338, align: 8)
!2341 = distinct !DISubprogram(name: "ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h71ba78d141b21462E", scope: !298, file: !1406, line: 222, type: !1992, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !319, declaration: !1994, retainedNodes: !2342)
!2342 = !{!2340}
!2343 = !DILocation(line: 222, column: 16, scope: !2341, inlinedAt: !2344)
!2344 = !DILocation(line: 1240, column: 18, scope: !2333, inlinedAt: !2339)
!2345 = !DILocalVariable(name: "self", scope: !2346, file: !574, line: 106, type: !301, align: 8)
!2346 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6517f15e9c93d735E", scope: !301, file: !574, line: 106, type: !2000, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !2002, retainedNodes: !2347)
!2347 = !{!2345}
!2348 = !DILocation(line: 106, column: 25, scope: !2346, inlinedAt: !2349)
!2349 = !DILocation(line: 223, column: 18, scope: !2341, inlinedAt: !2344)
!2350 = !DILocalVariable(name: "end_or_len", scope: !2351, file: !2352, line: 93, type: !307, align: 8)
!2351 = distinct !DILexicalBlock(scope: !2353, file: !2352, line: 93, column: 13)
!2352 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter.rs", directory: "", checksumkind: CSK_MD5, checksum: "3eff185949d962950e3e4af351aeac03")
!2353 = distinct !DILexicalBlock(scope: !2354, file: !2352, line: 90, column: 9)
!2354 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$3new17hbb337ce4cb2f7fd2E", scope: !2161, file: !2352, line: 89, type: !2355, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !2357, retainedNodes: !2358)
!2355 = !DISubroutineType(types: !2356)
!2356 = !{!2161, !2325}
!2357 = !DISubprogram(name: "new<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$3new17hbb337ce4cb2f7fd2E", scope: !2161, file: !2352, line: 89, type: !2355, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !313)
!2358 = !{!2359, !2360, !2350}
!2359 = !DILocalVariable(name: "slice", arg: 1, scope: !2354, file: !2352, line: 89, type: !1337)
!2360 = !DILocalVariable(name: "ptr", scope: !2353, file: !2352, line: 90, type: !307, align: 8)
!2361 = !DILocation(line: 93, column: 17, scope: !2351, inlinedAt: !2362)
!2362 = !DILocation(line: 1002, column: 9, scope: !2363, inlinedAt: !2368)
!2363 = distinct !DISubprogram(name: "iter<&str>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$4iter17h617e4b9b28ba8b3cE", scope: !2365, file: !2364, line: 1001, type: !2355, scopeLine: 1001, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2366)
!2364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!2365 = !DINamespace(name: "{impl#0}", scope: !2143)
!2366 = !{!2367}
!2367 = !DILocalVariable(name: "self", arg: 1, scope: !2363, file: !2364, line: 1001, type: !1337)
!2368 = !DILocation(line: 2751, column: 14, scope: !2312)
!2369 = !DILocation(line: 223, column: 9, scope: !2341, inlinedAt: !2344)
!2370 = !DILocalVariable(name: "self", arg: 1, scope: !2371, file: !604, line: 325, type: !304)
!2371 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !304, file: !604, line: 325, type: !1666, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1668, retainedNodes: !2372)
!2372 = !{!2370}
!2373 = !DILocation(line: 325, column: 25, scope: !2371, inlinedAt: !2374)
!2374 = !DILocation(line: 107, column: 22, scope: !2346, inlinedAt: !2349)
!2375 = !DILocation(line: 1240, column: 9, scope: !2333, inlinedAt: !2339)
!2376 = !DILocalVariable(name: "data", arg: 1, scope: !2377, file: !2378, line: 93, type: !307)
!2377 = distinct !DISubprogram(name: "from_raw_parts<&str>", linkageName: "_ZN4core5slice3raw14from_raw_parts17hc29d5c063d68a463E", scope: !2379, file: !2378, line: 93, type: !2380, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2382)
!2378 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!2379 = !DINamespace(name: "raw", scope: !2143)
!2380 = !DISubroutineType(types: !2381)
!2381 = !{!2325, !307, !9}
!2382 = !{!2376, !2383}
!2383 = !DILocalVariable(name: "len", arg: 2, scope: !2377, file: !2378, line: 93, type: !9)
!2384 = !DILocation(line: 93, column: 43, scope: !2377, inlinedAt: !2385)
!2385 = !DILocation(line: 2610, column: 18, scope: !2321, inlinedAt: !2331)
!2386 = !DILocalVariable(name: "data", arg: 1, scope: !2387, file: !273, line: 741, type: !307)
!2387 = distinct !DISubprogram(name: "slice_from_raw_parts<&str>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h87b02ce6482de319E", scope: !49, file: !273, line: 741, type: !2388, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2390)
!2388 = !DISubroutineType(types: !2389)
!2389 = !{!1337, !307, !9}
!2390 = !{!2386, !2391}
!2391 = !DILocalVariable(name: "len", arg: 2, scope: !2387, file: !273, line: 741, type: !9)
!2392 = !DILocation(line: 741, column: 38, scope: !2387, inlinedAt: !2393)
!2393 = !DILocation(line: 101, column: 11, scope: !2377, inlinedAt: !2385)
!2394 = !DILocalVariable(name: "self", arg: 1, scope: !2395, file: !2208, line: 59, type: !307)
!2395 = distinct !DISubprogram(name: "cast<&str, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h2a298991671b2a15E", scope: !2209, file: !2208, line: 59, type: !2264, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2026, retainedNodes: !2396)
!2396 = !{!2394}
!2397 = !DILocation(line: 59, column: 26, scope: !2395, inlinedAt: !2398)
!2398 = !DILocation(line: 742, column: 25, scope: !2387, inlinedAt: !2393)
!2399 = !DILocation(line: 2610, column: 55, scope: !2321, inlinedAt: !2331)
!2400 = !DILocation(line: 93, column: 59, scope: !2377, inlinedAt: !2385)
!2401 = !DILocation(line: 741, column: 54, scope: !2387, inlinedAt: !2393)
!2402 = !DILocalVariable(name: "metadata", arg: 2, scope: !2403, file: !883, line: 113, type: !9)
!2403 = distinct !DISubprogram(name: "from_raw_parts<[&str]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h821e943a036de5b5E", scope: !884, file: !883, line: 111, type: !2404, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2406)
!2404 = !DISubroutineType(types: !2405)
!2405 = !{!1337, !6, !9}
!2406 = !{!2407, !2402}
!2407 = !DILocalVariable(name: "data_address", arg: 1, scope: !2403, file: !883, line: 112, type: !6)
!2408 = !DILocation(line: 113, column: 5, scope: !2403, inlinedAt: !2409)
!2409 = !DILocation(line: 742, column: 5, scope: !2387, inlinedAt: !2393)
!2410 = !DILocation(line: 60, column: 9, scope: !2395, inlinedAt: !2398)
!2411 = !DILocation(line: 112, column: 5, scope: !2403, inlinedAt: !2409)
!2412 = !DILocation(line: 118, column: 36, scope: !2403, inlinedAt: !2409)
!2413 = !DILocation(line: 118, column: 14, scope: !2403, inlinedAt: !2409)
!2414 = !DILocation(line: 1001, column: 17, scope: !2363, inlinedAt: !2368)
!2415 = !DILocation(line: 89, column: 23, scope: !2354, inlinedAt: !2362)
!2416 = !DILocalVariable(name: "self", arg: 1, scope: !2417, file: !2364, line: 735, type: !1337)
!2417 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h7e22d47f9cfd1844E", scope: !2365, file: !2364, line: 735, type: !2418, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2420)
!2418 = !DISubroutineType(types: !2419)
!2419 = !{!307, !2325}
!2420 = !{!2416}
!2421 = !DILocation(line: 735, column: 25, scope: !2417, inlinedAt: !2422)
!2422 = !DILocation(line: 90, column: 25, scope: !2354, inlinedAt: !2362)
!2423 = !DILocation(line: 736, column: 9, scope: !2417, inlinedAt: !2422)
!2424 = !DILocation(line: 90, column: 13, scope: !2353, inlinedAt: !2362)
!2425 = !DILocalVariable(name: "self", arg: 1, scope: !2426, file: !2208, line: 917, type: !307)
!2426 = distinct !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$3add17h0cf026d20cdd3804E", scope: !2209, file: !2208, line: 917, type: !2211, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2427)
!2427 = !{!2425, !2428}
!2428 = !DILocalVariable(name: "count", arg: 2, scope: !2426, file: !2208, line: 917, type: !9)
!2429 = !DILocation(line: 917, column: 29, scope: !2426, inlinedAt: !2430)
!2430 = !DILocation(line: 93, column: 79, scope: !2353, inlinedAt: !2362)
!2431 = !DILocation(line: 93, column: 33, scope: !2353, inlinedAt: !2362)
!2432 = !DILocation(line: 93, column: 83, scope: !2353, inlinedAt: !2362)
!2433 = !DILocation(line: 917, column: 35, scope: !2426, inlinedAt: !2430)
!2434 = !DILocation(line: 922, column: 18, scope: !2426, inlinedAt: !2430)
!2435 = !DILocation(line: 93, column: 30, scope: !2353, inlinedAt: !2362)
!2436 = !DILocation(line: 93, column: 53, scope: !2353, inlinedAt: !2362)
!2437 = !DILocalVariable(name: "addr", arg: 1, scope: !2438, file: !273, line: 569, type: !9)
!2438 = distinct !DISubprogram(name: "invalid<&str>", linkageName: "_ZN4core3ptr7invalid17hf31a8f5814cb938fE", scope: !49, file: !273, line: 569, type: !2439, scopeLine: 569, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2441)
!2439 = !DISubroutineType(types: !2440)
!2440 = !{!307, !9}
!2441 = !{!2437}
!2442 = !DILocation(line: 569, column: 25, scope: !2438, inlinedAt: !2443)
!2443 = !DILocation(line: 93, column: 45, scope: !2353, inlinedAt: !2362)
!2444 = !DILocation(line: 575, column: 14, scope: !2438, inlinedAt: !2443)
!2445 = !DILocation(line: 95, column: 48, scope: !2351, inlinedAt: !2362)
!2446 = !DILocalVariable(name: "ptr", arg: 1, scope: !2447, file: !604, line: 197, type: !1396)
!2447 = distinct !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a2db5bc2046519dE", scope: !304, file: !604, line: 197, type: !1495, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, declaration: !1497, retainedNodes: !2448)
!2448 = !{!2446}
!2449 = !DILocation(line: 197, column: 39, scope: !2447, inlinedAt: !2450)
!2450 = !DILocation(line: 95, column: 25, scope: !2351, inlinedAt: !2362)
!2451 = !DILocalVariable(name: "ptr", arg: 1, scope: !2452, file: !604, line: 200, type: !1396)
!2452 = !DILexicalBlockFile(scope: !2453, file: !604, discriminator: 0)
!2453 = distinct !DISubprogram(name: "runtime<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfc5e8f1b7fb073caE", scope: !807, file: !716, line: 2507, type: !1504, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2454)
!2454 = !{!2451}
!2455 = !DILocation(line: 200, column: 13, scope: !2452, inlinedAt: !2456)
!2456 = !DILocation(line: 2519, column: 13, scope: !2457, inlinedAt: !2450)
!2457 = !DILexicalBlockFile(scope: !2447, file: !716, discriminator: 0)
!2458 = !DILocalVariable(name: "self", arg: 1, scope: !2459, file: !787, line: 34, type: !1396)
!2459 = distinct !DISubprogram(name: "is_null<&str>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17had9b4b5e2ab9ce81E", scope: !817, file: !787, line: 34, type: !1512, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !313, retainedNodes: !2460)
!2460 = !{!2458}
!2461 = !DILocation(line: 34, column: 26, scope: !2459, inlinedAt: !2462)
!2462 = !DILocation(line: 200, column: 138, scope: !2452, inlinedAt: !2456)
!2463 = !DILocation(line: 201, column: 13, scope: !2447, inlinedAt: !2450)
!2464 = !DILocation(line: 95, column: 64, scope: !2351, inlinedAt: !2362)
!2465 = !DILocation(line: 95, column: 13, scope: !2351, inlinedAt: !2362)
!2466 = !DILocation(line: 2752, column: 6, scope: !2312)
!2467 = distinct !DISubprogram(name: "main", linkageName: "_ZN12for_cf_cargo4main17hd17a532910f64cacE", scope: !2469, file: !2468, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !2470)
!2468 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "f77411e31e0287f374f3a766f326f076")
!2469 = !DINamespace(name: "for_cf_cargo", scope: null)
!2470 = !{!2471, !2473, !2475, !2477, !2479}
!2471 = !DILocalVariable(name: "strings", scope: !2472, file: !2468, line: 12, type: !295, align: 8)
!2472 = distinct !DILexicalBlock(scope: !2467, file: !2468, line: 12, column: 5)
!2473 = !DILocalVariable(name: "iter", scope: !2474, file: !2468, line: 13, type: !2161, align: 8)
!2474 = distinct !DILexicalBlock(scope: !2472, file: !2468, line: 13, column: 5)
!2475 = !DILocalVariable(name: "s", scope: !2476, file: !2468, line: 13, type: !2154, align: 8)
!2476 = distinct !DILexicalBlock(scope: !2474, file: !2468, line: 13, column: 23)
!2477 = !DILocalVariable(name: "c_string", scope: !2478, file: !2468, line: 14, type: !363, align: 8)
!2478 = distinct !DILexicalBlock(scope: !2476, file: !2468, line: 14, column: 9)
!2479 = !DILocalVariable(name: "raw_ptr", scope: !2480, file: !2468, line: 15, type: !432, align: 8)
!2480 = distinct !DILexicalBlock(scope: !2478, file: !2468, line: 15, column: 9)
!2481 = !DILocation(line: 12, column: 9, scope: !2472)
!2482 = !DILocation(line: 13, column: 14, scope: !2474)
!2483 = !DILocation(line: 12, column: 19, scope: !2467)
!2484 = !DILocation(line: 13, column: 14, scope: !2472)
!2485 = !DILocation(line: 63, column: 1, scope: !2467)
!2486 = !DILocation(line: 13, column: 5, scope: !2474)
!2487 = !DILocation(line: 63, column: 2, scope: !2488)
!2488 = !DILexicalBlockFile(scope: !2467, file: !2468, discriminator: 0)
!2489 = !DILocation(line: 13, column: 9, scope: !2474)
!2490 = !DILocation(line: 13, column: 9, scope: !2476)
!2491 = !DILocation(line: 14, column: 37, scope: !2476)
!2492 = !DILocation(line: 14, column: 24, scope: !2476)
!2493 = !DILocation(line: 14, column: 13, scope: !2478)
!2494 = !DILocation(line: 15, column: 23, scope: !2478)
!2495 = !DILocation(line: 15, column: 13, scope: !2480)
!2496 = !DILocation(line: 17, column: 13, scope: !2480)
!2497 = !DILocation(line: 8, column: 1, scope: !2467)
