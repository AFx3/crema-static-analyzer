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
@alloc_ae7155b5a466897ea0f326ffb92d2d1c = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"Alpha" }>, align 1
@alloc_46448fba14f8c80d890c1262c140d2e0 = private unnamed_addr constant <{ [19 x i8] }> <{ [19 x i8] c"CString::new failed" }>, align 1
@alloc_94d8e0756277383e448ab6981074d5a8 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\00&\00\00\00" }>, align 8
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
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h01cc90d66bbad141E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !282 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !295, metadata !DIExpression()), !dbg !298
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h6c91e88baf4ad9d3E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !298

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17heaa561d6e0c7b6d1E"(ptr align 8 %_1) #14
          to label %bb1 unwind label %terminate, !dbg !298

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17heaa561d6e0c7b6d1E"(ptr align 8 %_1), !dbg !298
  ret void, !dbg !298

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !298
  unreachable, !dbg !298

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !298, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !298
  %11 = load i32, ptr %10, align 8, !dbg !298, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !298
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !298
  resume { ptr, i32 } %13, !dbg !298
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E"(ptr align 8 %_1) unnamed_addr #1 !dbg !299 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !304, metadata !DIExpression()), !dbg !307
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h4b30fc7fa76c8fdeE"(ptr align 8 %_1), !dbg !307
  ret void, !dbg !307
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !308 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !338, metadata !DIExpression()), !dbg !341
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3f3a325c35da8f8bE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !341

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE"(ptr align 8 %_1) #14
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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE"(ptr align 8 %_1), !dbg !341
  ret void, !dbg !341

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !341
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
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h76d40a5430eb6b78E"(ptr align 8 %_1) unnamed_addr #1 !dbg !342 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !347, metadata !DIExpression()), !dbg !350
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2eed270e19c9b782E"(ptr align 8 %_1), !dbg !350
  ret void, !dbg !350
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17heaa561d6e0c7b6d1E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !351 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !356, metadata !DIExpression()), !dbg !359
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !359
  %_6.0 = load ptr, ptr %1, align 8, !dbg !359, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !359
  %_6.1 = load i64, ptr %2, align 8, !dbg !359, !noundef !23
  br label %bb3, !dbg !359

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd956a3d04312c099E"(ptr align 8 %_1), !dbg !359
  ret void, !dbg !359

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd956a3d04312c099E"(ptr align 8 %_1) #14
          to label %bb1 unwind label %terminate, !dbg !359

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !359
  unreachable, !dbg !359

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !359, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !359
  %8 = load i32, ptr %7, align 8, !dbg !359, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !359
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !359
  resume { ptr, i32 } %10, !dbg !359
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE"(ptr align 8 %_1) unnamed_addr #1 !dbg !360 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !365, metadata !DIExpression()), !dbg !368
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf0a4d9628b44aa8bE"(ptr align 8 %_1), !dbg !368
  ret void, !dbg !368
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h874e683409706153E"(ptr align 8 %_1) unnamed_addr #2 !dbg !369 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !373, metadata !DIExpression()), !dbg !376
  ret void, !dbg !376
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE"(ptr align 8 %self, ptr align 1 %msg.0, i64 %msg.1, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !377 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %msg.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !408, metadata !DIExpression()), !dbg !414
  %2 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 0
  store ptr %msg.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 1
  store i64 %msg.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %msg.dbg.spill, metadata !409, metadata !DIExpression()), !dbg !415
  call void @llvm.dbg.declare(metadata ptr %e, metadata !412, metadata !DIExpression()), !dbg !416
  %4 = load ptr, ptr %self, align 8, !dbg !417, !noundef !23
  %5 = ptrtoint ptr %4 to i64, !dbg !417
  %6 = icmp eq i64 %5, 0, !dbg !417
  %_3 = select i1 %6, i64 0, i64 1, !dbg !417
  %7 = icmp eq i64 %_3, 0, !dbg !418
  br i1 %7, label %bb3, label %bb1, !dbg !418

bb3:                                              ; preds = %start
  %8 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !419
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !419
  %t.0 = load ptr, ptr %9, align 8, !dbg !419, !nonnull !23, !align !420, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !419
  %t.1 = load i64, ptr %10, align 8, !dbg !419, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !419
  store ptr %t.0, ptr %11, align 8, !dbg !419
  %12 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !419
  store i64 %t.1, ptr %12, align 8, !dbg !419
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !410, metadata !DIExpression()), !dbg !421
  %13 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !422
  %14 = insertvalue { ptr, i64 } %13, i64 %t.1, 1, !dbg !422
  ret { ptr, i64 } %14, !dbg !422

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !423
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 %msg.0, i64 %msg.1, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #16
          to label %unreachable unwind label %cleanup, !dbg !424

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E"(ptr align 8 %e) #14
          to label %bb5 unwind label %terminate, !dbg !425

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
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !426
  unreachable, !dbg !426

bb5:                                              ; preds = %bb4
  %23 = load ptr, ptr %1, align 8, !dbg !426, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !426
  %25 = load i32, ptr %24, align 8, !dbg !426, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !426
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !426
  resume { ptr, i32 } %27, !dbg !426

bb2:                                              ; No predecessors!
  unreachable, !dbg !417
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha6f2527b1be2933bE"() unnamed_addr #2 !dbg !427 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !432, metadata !DIExpression()), !dbg !434
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !433, metadata !DIExpression()), !dbg !434
  ret i8 0, !dbg !435
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !436 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !442, metadata !DIExpression()), !dbg !443
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !444
  ret void, !dbg !445
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !446 {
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
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !454, metadata !DIExpression()), !dbg !485
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !493, metadata !DIExpression()), !dbg !504
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !506, metadata !DIExpression()), !dbg !515
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !515
  store ptr %self.0, ptr %0, align 8, !dbg !515
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !515
  store i64 %self.1, ptr %1, align 8, !dbg !515
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !453, metadata !DIExpression()), !dbg !517
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !518, metadata !DIExpression()), !dbg !531
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !540
  call void @llvm.dbg.declare(metadata ptr %this, metadata !524, metadata !DIExpression()), !dbg !542
  store ptr %this, ptr %self.ref0.dbg.spill, align 8, !dbg !515
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !543, metadata !DIExpression()), !dbg !552
  store ptr %this, ptr %src.ref0.dbg.spill, align 8, !dbg !515
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !554, metadata !DIExpression()), !dbg !560
  store ptr %self, ptr %self.ref0.dbg.spill2, align 8, !dbg !515
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !562, metadata !DIExpression()), !dbg !573
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !585, metadata !DIExpression()), !dbg !592
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !472, metadata !DIExpression()), !dbg !594
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !595, metadata !DIExpression()), !dbg !601
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !610, metadata !DIExpression()), !dbg !613
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !615, metadata !DIExpression()), !dbg !622
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !472, metadata !DIExpression()), !dbg !594
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !610, metadata !DIExpression()), !dbg !613
  %2 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !624
  store ptr %self.0, ptr %2, align 8, !dbg !624
  %3 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !624
  store i64 %self.1, ptr %3, align 8, !dbg !624
  %4 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !625
  %b.0 = load ptr, ptr %4, align 8, !dbg !625, !nonnull !23, !align !420, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !625
  %b.1 = load i64, ptr %5, align 8, !dbg !625, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0, !dbg !625
  store ptr %b.0, ptr %6, align 8, !dbg !625
  %7 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1, !dbg !625
  store i64 %b.1, ptr %7, align 8, !dbg !625
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !491, metadata !DIExpression()), !dbg !626
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !471, metadata !DIExpression()), !dbg !627
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !503, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !583, metadata !DIExpression()), !dbg !629
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !630, metadata !DIExpression()), !dbg !636
  %8 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !637
  store ptr %b.0, ptr %8, align 8, !dbg !637
  %9 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !637
  store i64 %b.1, ptr %9, align 8, !dbg !637
  %10 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !574
  %self.04 = load ptr, ptr %10, align 8, !dbg !574, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !574
  %self.15 = load i64, ptr %11, align 8, !dbg !574, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 0, !dbg !574
  store ptr %self.04, ptr %12, align 8, !dbg !574
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 1, !dbg !574
  store i64 %self.15, ptr %13, align 8, !dbg !574
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !585, metadata !DIExpression()), !dbg !592
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !638, metadata !DIExpression()), !dbg !641
  %14 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !643
  store ptr %self.04, ptr %14, align 8, !dbg !643
  %15 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !643
  store i64 %self.15, ptr %15, align 8, !dbg !643
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !608, metadata !DIExpression()), !dbg !644
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !645, metadata !DIExpression()), !dbg !651
  %16 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !653
  store ptr %self.04, ptr %16, align 8, !dbg !653
  %17 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !653
  store i64 %self.15, ptr %17, align 8, !dbg !653
  %18 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !654
  %_13.0 = load ptr, ptr %18, align 8, !dbg !654, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !654
  %_13.1 = load i64, ptr %19, align 8, !dbg !654, !noundef !23
  ret ptr %_13.0, !dbg !655
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h9ca0b3d0ea9d02b6E(i64 %size, i64 %align) unnamed_addr #2 !dbg !656 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !677
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !701, metadata !DIExpression()), !dbg !677
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !677
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !662, metadata !DIExpression()), !dbg !704
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !705, metadata !DIExpression()), !dbg !713
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !677
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !663, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !712, metadata !DIExpression()), !dbg !716
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !717, metadata !DIExpression()), !dbg !724
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !726, metadata !DIExpression()), !dbg !735
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !738, metadata !DIExpression()), !dbg !749
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !751, metadata !DIExpression()), !dbg !757
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !664, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !702, metadata !DIExpression()), !dbg !760
  call void @llvm.dbg.declare(metadata ptr %self, metadata !761, metadata !DIExpression()), !dbg !767
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !776
  store i64 %size, ptr %0, align 8, !dbg !776
  store i64 %align, ptr %layout, align 8, !dbg !776
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !777
  %2 = load i64, ptr %1, align 8, !dbg !777, !range !778, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !777
  %4 = load i64, ptr %3, align 8, !dbg !777, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !777
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !777
  %6 = load ptr, ptr %_4, align 8, !dbg !779, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !779
  %8 = icmp eq i64 %7, 0, !dbg !779
  %_5 = select i1 %8, i64 1, i64 0, !dbg !779
  %9 = icmp eq i64 %_5, 0, !dbg !780
  br i1 %9, label %bb3, label %bb1, !dbg !780

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !781
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !781, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !781
  %ptr.1 = load i64, ptr %11, align 8, !dbg !781, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !781
  store ptr %ptr.0, ptr %12, align 8, !dbg !781
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !781
  store i64 %ptr.1, ptr %13, align 8, !dbg !781
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !675, metadata !DIExpression()), !dbg !782
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !774, metadata !DIExpression()), !dbg !783
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !784, metadata !DIExpression()), !dbg !790
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !792, metadata !DIExpression()), !dbg !795
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !797
  store ptr %ptr.0, ptr %14, align 8, !dbg !797
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !797
  store i64 %ptr.1, ptr %15, align 8, !dbg !797
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !798, metadata !DIExpression()), !dbg !806
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !808
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !809, metadata !DIExpression()), !dbg !815
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !817, metadata !DIExpression()), !dbg !825
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !828, metadata !DIExpression()), !dbg !834
  store ptr %ptr.0, ptr %self, align 8, !dbg !836
  %_16 = load ptr, ptr %self, align 8, !dbg !837, !noundef !23
  ret ptr %_16, !dbg !838

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !839
  %17 = load i64, ptr %16, align 8, !dbg !839, !range !778, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !839
  %19 = load i64, ptr %18, align 8, !dbg !839, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #16, !dbg !839
  unreachable, !dbg !839

bb2:                                              ; No predecessors!
  unreachable, !dbg !779
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !840 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !854, metadata !DIExpression()), !dbg !876
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !877
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !884, metadata !DIExpression()), !dbg !877
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !886
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !892, metadata !DIExpression()), !dbg !886
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !894
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !903, metadata !DIExpression()), !dbg !894
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !905
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !910, metadata !DIExpression()), !dbg !905
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !918, metadata !DIExpression()), !dbg !956
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !958, metadata !DIExpression()), !dbg !985
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !987, metadata !DIExpression()), !dbg !997
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !993, metadata !DIExpression()), !dbg !999
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1000, metadata !DIExpression()), !dbg !1009
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !845, metadata !DIExpression()), !dbg !1011
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1009
  store i64 %layout.0, ptr %1, align 8, !dbg !1009
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1009
  store i64 %layout.1, ptr %2, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !846, metadata !DIExpression()), !dbg !1012
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1013, metadata !DIExpression()), !dbg !1021
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1023, metadata !DIExpression()), !dbg !1029
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !1031, metadata !DIExpression()), !dbg !1035
  %3 = zext i1 %zeroed to i8, !dbg !1009
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !847, metadata !DIExpression()), !dbg !1037
  call void @llvm.dbg.declare(metadata ptr %data, metadata !883, metadata !DIExpression()), !dbg !1038
  call void @llvm.dbg.declare(metadata ptr %data, metadata !1039, metadata !DIExpression()), !dbg !1042
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !850, metadata !DIExpression()), !dbg !1044
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !982, metadata !DIExpression()), !dbg !1045
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !953, metadata !DIExpression()), !dbg !1046
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !1047
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !848, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1049, metadata !DIExpression()), !dbg !1053
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1061, metadata !DIExpression()), !dbg !1065
  %4 = icmp eq i64 %layout.1, 0, !dbg !1067
  br i1 %4, label %bb2, label %bb1, !dbg !1067

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !1068
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1069, metadata !DIExpression()), !dbg !1075
  store i64 %layout.0, ptr %_18, align 8, !dbg !1077
  %_19 = load i64, ptr %_18, align 8, !dbg !1077, !range !778, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !1077
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !1077
  %_22 = and i1 %_20, %_21, !dbg !1077
  call void @llvm.assume(i1 %_22), !dbg !1077
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !1077
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !1078, metadata !DIExpression()), !dbg !1083
  %ptr = inttoptr i64 %_19 to ptr, !dbg !1085
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1085
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1086, metadata !DIExpression()), !dbg !1089
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1091, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1098, metadata !DIExpression()), !dbg !1101
  store ptr %ptr, ptr %data, align 8, !dbg !1103
  %_27 = load ptr, ptr %data, align 8, !dbg !1104, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !1104
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !891, metadata !DIExpression()), !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1106, metadata !DIExpression()), !dbg !1113
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !1115
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !902, metadata !DIExpression()), !dbg !1116
  store ptr %_27, ptr %_30, align 8, !dbg !1117
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !1117
  store i64 0, ptr %5, align 8, !dbg !1117
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !1118
  %7 = load ptr, ptr %6, align 8, !dbg !1118, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !1118
  %9 = load i64, ptr %8, align 8, !dbg !1118, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !1118
  store ptr %7, ptr %10, align 8, !dbg !1118
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !1118
  store i64 %9, ptr %11, align 8, !dbg !1118
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !1118
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !1118, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !1118
  %ptr.1 = load i64, ptr %13, align 8, !dbg !1118, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !1118
  store ptr %ptr.0, ptr %14, align 8, !dbg !1118
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !1118
  store i64 %ptr.1, ptr %15, align 8, !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1119, metadata !DIExpression()), !dbg !1125
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1127, metadata !DIExpression()), !dbg !1133
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1136, metadata !DIExpression()), !dbg !1141
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !1143
  store ptr %ptr.0, ptr %16, align 8, !dbg !1143
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !1143
  store i64 %ptr.1, ptr %17, align 8, !dbg !1143
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !1144
  %19 = load ptr, ptr %18, align 8, !dbg !1144, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !1144
  %21 = load i64, ptr %20, align 8, !dbg !1144, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1144
  store ptr %19, ptr %22, align 8, !dbg !1144
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1144
  store i64 %21, ptr %23, align 8, !dbg !1144
  br label %bb10, !dbg !1145

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !1146

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1147
  %25 = load ptr, ptr %24, align 8, !dbg !1147, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1147
  %27 = load i64, ptr %26, align 8, !dbg !1147
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !1147
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !1147
  ret { ptr, i64 } %29, !dbg !1147

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !916, metadata !DIExpression()), !dbg !1149
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !1150, metadata !DIExpression()), !dbg !1153
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !1155, metadata !DIExpression()), !dbg !1158
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !916, metadata !DIExpression()), !dbg !1149
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !1150, metadata !DIExpression()), !dbg !1153
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !1155, metadata !DIExpression()), !dbg !1158
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !1160, metadata !DIExpression()), !dbg !1163
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !1165
  store i8 %30, ptr %0, align 1, !dbg !1165
  %_40 = load i8, ptr %0, align 1, !dbg !1165, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !1166
  %_45 = load i64, ptr %_44, align 8, !dbg !1166, !range !778, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !1166
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !1166
  %_48 = and i1 %_46, %_47, !dbg !1166
  call void @llvm.assume(i1 %_48), !dbg !1166
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #17, !dbg !1167
  store ptr %31, ptr %raw_ptr, align 8, !dbg !1167
  br label %bb5, !dbg !1168

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !1170, metadata !DIExpression()), !dbg !1173
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !1175, metadata !DIExpression()), !dbg !1178
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !1180, metadata !DIExpression()), !dbg !1183
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !1170, metadata !DIExpression()), !dbg !1173
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !1175, metadata !DIExpression()), !dbg !1178
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !1180, metadata !DIExpression()), !dbg !1183
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !1185, metadata !DIExpression()), !dbg !1188
  store i64 %layout.0, ptr %_35, align 8, !dbg !1190
  %_36 = load i64, ptr %_35, align 8, !dbg !1190, !range !778, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !1190
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !1190
  %_39 = and i1 %_37, %_38, !dbg !1190
  call void @llvm.assume(i1 %_39), !dbg !1190
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #17, !dbg !1191
  store ptr %32, ptr %raw_ptr, align 8, !dbg !1191
  br label %bb5, !dbg !1168

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !1192, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1193, metadata !DIExpression()), !dbg !1199
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1200, metadata !DIExpression()), !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1205, metadata !DIExpression()), !dbg !1209
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1211, metadata !DIExpression()), !dbg !1216
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1218, metadata !DIExpression()), !dbg !1221
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1223, metadata !DIExpression()), !dbg !1226
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1228, metadata !DIExpression()), !dbg !1232
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1235, metadata !DIExpression()), !dbg !1238
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !1240
  %_50 = icmp eq i64 %_52, 0, !dbg !1241
  %_49 = xor i1 %_50, true, !dbg !1242
  br i1 %_49, label %bb14, label %bb15, !dbg !1242

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !1243
  br label %bb16, !dbg !1244

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !1245
  %33 = load ptr, ptr %_51, align 8, !dbg !1246, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !1246
  br label %bb16, !dbg !1244

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !1247, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !1247
  %36 = icmp eq i64 %35, 0, !dbg !1247
  %_56 = select i1 %36, i64 0, i64 1, !dbg !1247
  %37 = icmp eq i64 %_56, 0, !dbg !1248
  br i1 %37, label %bb17, label %bb18, !dbg !1248

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !1249
  br label %bb19, !dbg !1250

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !1251, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !1251
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !954, metadata !DIExpression()), !dbg !1252
  store ptr %v, ptr %self6, align 8, !dbg !1253
  br label %bb19, !dbg !1254

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !1255, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !1255
  %40 = icmp eq i64 %39, 0, !dbg !1255
  %_58 = select i1 %40, i64 1, i64 0, !dbg !1255
  %41 = icmp eq i64 %_58, 0, !dbg !1256
  br i1 %41, label %bb21, label %bb20, !dbg !1256

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !1257, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !1257
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !983, metadata !DIExpression()), !dbg !1258
  store ptr %v24, ptr %_8, align 8, !dbg !1259
  br label %bb6, !dbg !1260

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !1261
  br label %bb6, !dbg !1262

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !986, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !986
  %44 = icmp eq i64 %43, 0, !dbg !986
  %_12 = select i1 %44, i64 1, i64 0, !dbg !986
  %45 = icmp eq i64 %_12, 0, !dbg !986
  br i1 %45, label %bb7, label %bb9, !dbg !986

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !986, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !986
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !852, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !874, metadata !DIExpression()), !dbg !1264
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1052, metadata !DIExpression()), !dbg !1265
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1266, metadata !DIExpression()), !dbg !1269
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1058, metadata !DIExpression()), !dbg !1272
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1273, metadata !DIExpression()), !dbg !1276
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !1064, metadata !DIExpression()), !dbg !1279
  store ptr %ptr26, ptr %_65, align 8, !dbg !1280
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1280
  store i64 %layout.1, ptr %46, align 8, !dbg !1280
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !1281
  %48 = load ptr, ptr %47, align 8, !dbg !1281, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1281
  %50 = load i64, ptr %49, align 8, !dbg !1281, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1281
  store ptr %48, ptr %51, align 8, !dbg !1281
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1281
  store i64 %50, ptr %52, align 8, !dbg !1281
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1281
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !1281, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1281
  %ptr.131 = load i64, ptr %54, align 8, !dbg !1281, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !1281
  store ptr %ptr.030, ptr %55, align 8, !dbg !1281
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !1281
  store i64 %ptr.131, ptr %56, align 8, !dbg !1281
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1282, metadata !DIExpression()), !dbg !1285
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1287, metadata !DIExpression()), !dbg !1291
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1294, metadata !DIExpression()), !dbg !1297
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1299
  store ptr %ptr.030, ptr %57, align 8, !dbg !1299
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1299
  store i64 %ptr.131, ptr %58, align 8, !dbg !1299
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1300
  %60 = load ptr, ptr %59, align 8, !dbg !1300, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1300
  %62 = load i64, ptr %61, align 8, !dbg !1300, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1300
  store ptr %60, ptr %63, align 8, !dbg !1300
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1300
  store i64 %62, ptr %64, align 8, !dbg !1300
  br label %bb10, !dbg !1301

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !1302
  br label %bb10, !dbg !1147

bb8:                                              ; No predecessors!
  unreachable, !dbg !986
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8into_vec17hbaeb284cbb561694E"(ptr sret(%"alloc::vec::Vec<&str>") align 8 %_0, ptr align 8 %self.0, i64 %self.1) unnamed_addr #2 !dbg !1303 {
start:
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  store i64 %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1315, metadata !DIExpression()), !dbg !1316
  call void @_ZN5alloc5slice4hack8into_vec17h299600984cb6c106E(ptr sret(%"alloc::vec::Vec<&str>") align 8 %_0, ptr align 8 %self.0, i64 %self.1), !dbg !1317
  ret void, !dbg !1318
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc5slice4hack8into_vec17h299600984cb6c106E(ptr sret(%"alloc::vec::Vec<&str>") align 8 %_0, ptr align 8 %b.0, i64 %b.1) unnamed_addr #1 !dbg !1319 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1322, metadata !DIExpression()), !dbg !1332
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1333, metadata !DIExpression()), !dbg !1357
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1359, metadata !DIExpression()), !dbg !1370
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1372, metadata !DIExpression()), !dbg !1375
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1377, metadata !DIExpression()), !dbg !1386
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1388, metadata !DIExpression()), !dbg !1399
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1331, metadata !DIExpression()), !dbg !1401
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1356, metadata !DIExpression()), !dbg !1402
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1368, metadata !DIExpression()), !dbg !1403
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1404, metadata !DIExpression()), !dbg !1415
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1417, metadata !DIExpression()), !dbg !1426
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1428, metadata !DIExpression()), !dbg !1436
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1437, metadata !DIExpression()), !dbg !1443
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1342, metadata !DIExpression()), !dbg !1445
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1446, metadata !DIExpression()), !dbg !1451
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1459, metadata !DIExpression()), !dbg !1462
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1464, metadata !DIExpression()), !dbg !1470
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1342, metadata !DIExpression()), !dbg !1445
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1459, metadata !DIExpression()), !dbg !1462
  store i64 %b.1, ptr %len.dbg.spill, align 8, !dbg !1472
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1323, metadata !DIExpression()), !dbg !1473
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1413, metadata !DIExpression()), !dbg !1474
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1414, metadata !DIExpression()), !dbg !1475
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1425, metadata !DIExpression()), !dbg !1476
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1477
  store ptr %b.0, ptr %2, align 8, !dbg !1477
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1477
  store i64 %b.1, ptr %3, align 8, !dbg !1477
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1400
  %self.0 = load ptr, ptr %4, align 8, !dbg !1400, !nonnull !23, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1400
  %self.1 = load i64, ptr %5, align 8, !dbg !1400, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !1400
  store ptr %self.0, ptr %6, align 8, !dbg !1400
  %7 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !1400
  store i64 %self.1, ptr %7, align 8, !dbg !1400
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1437, metadata !DIExpression()), !dbg !1443
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1478, metadata !DIExpression()), !dbg !1481
  %8 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !1483
  store ptr %self.0, ptr %8, align 8, !dbg !1483
  %9 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !1483
  store i64 %self.1, ptr %9, align 8, !dbg !1483
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1457, metadata !DIExpression()), !dbg !1484
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1485, metadata !DIExpression()), !dbg !1490
  %10 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1492
  store ptr %self.0, ptr %10, align 8, !dbg !1492
  %11 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1492
  store i64 %self.1, ptr %11, align 8, !dbg !1492
  %12 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1493
  %_15.0 = load ptr, ptr %12, align 8, !dbg !1493, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1493
  %_15.1 = load i64, ptr %13, align 8, !dbg !1493, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill2, i32 0, i32 0, !dbg !1493
  store ptr %_15.0, ptr %14, align 8, !dbg !1493
  %15 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill2, i32 0, i32 1, !dbg !1493
  store i64 %_15.1, ptr %15, align 8, !dbg !1493
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill2, metadata !1325, metadata !DIExpression()), !dbg !1494
  store ptr %_15.0, ptr %ptr.dbg.spill, align 8, !dbg !1495
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1412, metadata !DIExpression()), !dbg !1496
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1424, metadata !DIExpression()), !dbg !1497
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1498, metadata !DIExpression()), !dbg !1504
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1506, metadata !DIExpression()), !dbg !1512
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1514, metadata !DIExpression()), !dbg !1520
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1523, metadata !DIExpression()), !dbg !1528
  store ptr %_15.0, ptr %_19, align 8, !dbg !1530
  %16 = load ptr, ptr %_19, align 8, !dbg !1531, !nonnull !23, !noundef !23
  store ptr %16, ptr %_18, align 8, !dbg !1531
  %17 = load ptr, ptr %_18, align 8, !dbg !1532, !nonnull !23, !noundef !23
  store ptr %17, ptr %_17, align 8, !dbg !1532
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_17, i32 0, i32 1, !dbg !1532
  store i64 %b.1, ptr %18, align 8, !dbg !1532
  %19 = getelementptr inbounds { ptr, i64 }, ptr %_17, i32 0, i32 0, !dbg !1533
  %20 = load ptr, ptr %19, align 8, !dbg !1533, !nonnull !23, !noundef !23
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_17, i32 0, i32 1, !dbg !1533
  %22 = load i64, ptr %21, align 8, !dbg !1533, !noundef !23
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1533
  store ptr %20, ptr %23, align 8, !dbg !1533
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1533
  store i64 %22, ptr %24, align 8, !dbg !1533
  %25 = getelementptr inbounds %"alloc::vec::Vec<&str>", ptr %_0, i32 0, i32 1, !dbg !1533
  store i64 %b.1, ptr %25, align 8, !dbg !1533
  ret void, !dbg !1534
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1535 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1558, metadata !DIExpression()), !dbg !1565
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1563, metadata !DIExpression()), !dbg !1566
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1567, metadata !DIExpression()), !dbg !1570
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1581, metadata !DIExpression()), !dbg !1590
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1592, metadata !DIExpression()), !dbg !1596
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1598, metadata !DIExpression()), !dbg !1604
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1606, metadata !DIExpression()), !dbg !1609
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1598, metadata !DIExpression()), !dbg !1604
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1581, metadata !DIExpression()), !dbg !1590
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1592, metadata !DIExpression()), !dbg !1596
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !1579, metadata !DIExpression()), !dbg !1611
  br i1 false, label %bb1, label %bb2, !dbg !1612

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1613
  %_4 = load i64, ptr %0, align 8, !dbg !1613, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !1613
  %1 = zext i1 %_3 to i8, !dbg !1612
  store i8 %1, ptr %_2, align 1, !dbg !1612
  br label %bb3, !dbg !1612

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !1612
  br label %bb3, !dbg !1612

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !1612, !range !1614, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !1612
  br i1 %3, label %bb4, label %bb5, !dbg !1612

bb5:                                              ; preds = %bb3
  store i64 8, ptr %align.dbg.spill, align 8, !dbg !1615
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1559, metadata !DIExpression()), !dbg !1621
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1622, metadata !DIExpression()), !dbg !1626
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1628, metadata !DIExpression()), !dbg !1631
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1633, metadata !DIExpression()), !dbg !1637
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1640, metadata !DIExpression()), !dbg !1644
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1646, metadata !DIExpression()), !dbg !1650
  store i64 16, ptr %self.dbg.spill6, align 8, !dbg !1652
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1655, metadata !DIExpression()), !dbg !1662
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1664
  %rhs = load i64, ptr %4, align 8, !dbg !1664, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1664
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1661, metadata !DIExpression()), !dbg !1662
  %size = mul nuw i64 16, %rhs, !dbg !1662
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1662
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1561, metadata !DIExpression()), !dbg !1665
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1625, metadata !DIExpression()), !dbg !1666
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1667
  store i64 %size, ptr %5, align 8, !dbg !1667
  store i64 8, ptr %layout, align 8, !dbg !1667
  %self7 = load ptr, ptr %self, align 8, !dbg !1668, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1668
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1579, metadata !DIExpression()), !dbg !1611
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1669, metadata !DIExpression()), !dbg !1675
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1677, metadata !DIExpression()), !dbg !1683
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1685
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1686, metadata !DIExpression()), !dbg !1689
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1691, metadata !DIExpression()), !dbg !1695
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1698, metadata !DIExpression()), !dbg !1701
  store ptr %self7, ptr %self1, align 8, !dbg !1703
  %_20 = load ptr, ptr %self1, align 8, !dbg !1704, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1704
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1705, metadata !DIExpression()), !dbg !1711
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1713, metadata !DIExpression()), !dbg !1716
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1718, metadata !DIExpression()), !dbg !1722
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1725, metadata !DIExpression()), !dbg !1728
  store ptr %_20, ptr %self2, align 8, !dbg !1730
  %_25 = load ptr, ptr %self2, align 8, !dbg !1731, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1731
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1732, metadata !DIExpression()), !dbg !1735
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1737, metadata !DIExpression()), !dbg !1741
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1744, metadata !DIExpression()), !dbg !1747
  store ptr %_25, ptr %_11, align 8, !dbg !1749
  %6 = load ptr, ptr %_11, align 8, !dbg !1750, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1750
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1750
  %8 = load i64, ptr %7, align 8, !dbg !1750, !range !778, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1750
  %10 = load i64, ptr %9, align 8, !dbg !1750, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1750
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1750
  store i64 %8, ptr %12, align 8, !dbg !1750
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1750
  store i64 %10, ptr %13, align 8, !dbg !1750
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1751
  br label %bb6, !dbg !1752

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1753
  store i64 0, ptr %14, align 8, !dbg !1753
  br label %bb6, !dbg !1752

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1754
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1755 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1761, metadata !DIExpression()), !dbg !1768
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1766, metadata !DIExpression()), !dbg !1769
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1770, metadata !DIExpression()), !dbg !1773
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1783, metadata !DIExpression()), !dbg !1786
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1788, metadata !DIExpression()), !dbg !1791
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1793, metadata !DIExpression()), !dbg !1796
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1798, metadata !DIExpression()), !dbg !1801
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1793, metadata !DIExpression()), !dbg !1796
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1783, metadata !DIExpression()), !dbg !1786
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1788, metadata !DIExpression()), !dbg !1791
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !1781, metadata !DIExpression()), !dbg !1803
  br i1 false, label %bb1, label %bb2, !dbg !1804

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1805
  %_4 = load i64, ptr %0, align 8, !dbg !1805, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !1805
  %1 = zext i1 %_3 to i8, !dbg !1804
  store i8 %1, ptr %_2, align 1, !dbg !1804
  br label %bb3, !dbg !1804

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !1804
  br label %bb3, !dbg !1804

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !1804, !range !1614, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !1804
  br i1 %3, label %bb4, label %bb5, !dbg !1804

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !1806
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1762, metadata !DIExpression()), !dbg !1809
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1810, metadata !DIExpression()), !dbg !1814
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1816, metadata !DIExpression()), !dbg !1819
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1821, metadata !DIExpression()), !dbg !1825
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1828, metadata !DIExpression()), !dbg !1832
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1834, metadata !DIExpression()), !dbg !1838
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !1840
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1843, metadata !DIExpression()), !dbg !1848
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1850
  %rhs = load i64, ptr %4, align 8, !dbg !1850, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1850
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1847, metadata !DIExpression()), !dbg !1848
  %size = mul nuw i64 1, %rhs, !dbg !1848
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1848
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1764, metadata !DIExpression()), !dbg !1851
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1813, metadata !DIExpression()), !dbg !1852
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1853
  store i64 %size, ptr %5, align 8, !dbg !1853
  store i64 1, ptr %layout, align 8, !dbg !1853
  %self7 = load ptr, ptr %self, align 8, !dbg !1854, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1854
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1781, metadata !DIExpression()), !dbg !1803
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1855, metadata !DIExpression()), !dbg !1861
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1863, metadata !DIExpression()), !dbg !1866
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1868
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1869, metadata !DIExpression()), !dbg !1872
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1874, metadata !DIExpression()), !dbg !1878
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1881, metadata !DIExpression()), !dbg !1884
  store ptr %self7, ptr %self1, align 8, !dbg !1886
  %_20 = load ptr, ptr %self1, align 8, !dbg !1887, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1887
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1888, metadata !DIExpression()), !dbg !1891
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1893, metadata !DIExpression()), !dbg !1896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1898, metadata !DIExpression()), !dbg !1902
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1905, metadata !DIExpression()), !dbg !1908
  store ptr %_20, ptr %self2, align 8, !dbg !1910
  %_25 = load ptr, ptr %self2, align 8, !dbg !1911, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1911
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1912, metadata !DIExpression()), !dbg !1915
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1917, metadata !DIExpression()), !dbg !1921
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1924, metadata !DIExpression()), !dbg !1927
  store ptr %_25, ptr %_11, align 8, !dbg !1929
  %6 = load ptr, ptr %_11, align 8, !dbg !1930, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1930
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1930
  %8 = load i64, ptr %7, align 8, !dbg !1930, !range !778, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1930
  %10 = load i64, ptr %9, align 8, !dbg !1930, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1930
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1930
  store i64 %8, ptr %12, align 8, !dbg !1930
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1930
  store i64 %10, ptr %13, align 8, !dbg !1930
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1931
  br label %bb6, !dbg !1932

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1933
  store i64 0, ptr %14, align 8, !dbg !1933
  br label %bb6, !dbg !1932

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1934
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1935 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1939, metadata !DIExpression()), !dbg !1942
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1940, metadata !DIExpression()), !dbg !1943
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1944, metadata !DIExpression()), !dbg !1947
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1941, metadata !DIExpression()), !dbg !1949
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1950, metadata !DIExpression()), !dbg !1953
  %2 = icmp eq i64 %layout.1, 0, !dbg !1955
  br i1 %2, label %bb2, label %bb1, !dbg !1955

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1956

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1957
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1958, metadata !DIExpression()), !dbg !1964
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1966
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1963, metadata !DIExpression()), !dbg !1967
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1966
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1968, metadata !DIExpression()), !dbg !1971
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1966
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1973, metadata !DIExpression()), !dbg !1976
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1966
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1963, metadata !DIExpression()), !dbg !1967
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1966
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1968, metadata !DIExpression()), !dbg !1971
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1966
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1973, metadata !DIExpression()), !dbg !1976
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1978, metadata !DIExpression()), !dbg !1981
  store i64 %layout.0, ptr %_8, align 8, !dbg !1983
  %_9 = load i64, ptr %_8, align 8, !dbg !1983, !range !778, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1983
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1983
  %_12 = and i1 %_10, %_11, !dbg !1983
  call void @llvm.assume(i1 %_12), !dbg !1983
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #17, !dbg !1984
  br label %bb3, !dbg !1956

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1985
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h6c91e88baf4ad9d3E"(ptr align 8 %self) unnamed_addr #2 !dbg !1986 {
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
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !1993
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !2003, metadata !DIExpression()), !dbg !1993
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !2007
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2015, metadata !DIExpression()), !dbg !2007
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !2020
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !2017, metadata !DIExpression()), !dbg !2020
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !2021
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !2028, metadata !DIExpression()), !dbg !2021
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !2032
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !2038, metadata !DIExpression()), !dbg !2032
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !2032
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1992, metadata !DIExpression()), !dbg !2040
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !2041
  %_2.0 = load ptr, ptr %0, align 8, !dbg !2041, !nonnull !23, !align !420, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !2041
  %_2.1 = load i64, ptr %1, align 8, !dbg !2041, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !2041
  store ptr %_2.0, ptr %2, align 8, !dbg !2041
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !2041
  store i64 %_2.1, ptr %3, align 8, !dbg !2041
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2002, metadata !DIExpression()), !dbg !2042
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !2043
  store ptr %_2.0, ptr %4, align 8, !dbg !2043
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !2043
  store i64 %_2.1, ptr %5, align 8, !dbg !2043
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !2016, metadata !DIExpression()), !dbg !2044
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !2029, metadata !DIExpression()), !dbg !2021
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !2045, metadata !DIExpression()), !dbg !2050
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !2052, metadata !DIExpression()), !dbg !2055
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !2057
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2037, metadata !DIExpression()), !dbg !2058
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !2059
  store i8 0, ptr %_4, align 1, !dbg !2060
  ret void, !dbg !2061
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3f3a325c35da8f8bE"(ptr align 8 %self) unnamed_addr #1 !dbg !2062 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2068, metadata !DIExpression()), !dbg !2069
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2070, metadata !DIExpression()), !dbg !2076
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !2078, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2079, metadata !DIExpression()), !dbg !2085
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !2087, metadata !DIExpression()), !dbg !2093
  %self2 = load ptr, ptr %self, align 8, !dbg !2095, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2095
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2087, metadata !DIExpression()), !dbg !2093
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2096, metadata !DIExpression()), !dbg !2099
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2101
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2102, metadata !DIExpression()), !dbg !2108
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2110, metadata !DIExpression()), !dbg !2116
  %1 = getelementptr inbounds %"alloc::vec::Vec<&str>", ptr %self, i32 0, i32 1, !dbg !2118
  %len = load i64, ptr %1, align 8, !dbg !2118, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2118
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2107, metadata !DIExpression()), !dbg !2119
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2120, metadata !DIExpression()), !dbg !2126
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2128
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2125, metadata !DIExpression()), !dbg !2129
  store ptr %self2, ptr %_10, align 8, !dbg !2130
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2130
  store i64 %len, ptr %2, align 8, !dbg !2130
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2131
  %4 = load ptr, ptr %3, align 8, !dbg !2131, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2131
  %6 = load i64, ptr %5, align 8, !dbg !2131, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2131
  store ptr %4, ptr %7, align 8, !dbg !2131
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2131
  store i64 %6, ptr %8, align 8, !dbg !2131
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2131
  %_2.0 = load ptr, ptr %9, align 8, !dbg !2131, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2131
  %_2.1 = load i64, ptr %10, align 8, !dbg !2131, !noundef !23
  ret void, !dbg !2132
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h9f011f53c6a568b8E"(ptr align 8 %self) unnamed_addr #1 !dbg !2133 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2138, metadata !DIExpression()), !dbg !2139
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2140, metadata !DIExpression()), !dbg !2146
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !2078, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2148, metadata !DIExpression()), !dbg !2154
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !2156, metadata !DIExpression()), !dbg !2159
  %self2 = load ptr, ptr %self, align 8, !dbg !2161, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2161
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2156, metadata !DIExpression()), !dbg !2159
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2162, metadata !DIExpression()), !dbg !2165
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2167
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2168, metadata !DIExpression()), !dbg !2172
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2174, metadata !DIExpression()), !dbg !2177
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !2179
  %len = load i64, ptr %1, align 8, !dbg !2179, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2179
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2171, metadata !DIExpression()), !dbg !2180
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2181, metadata !DIExpression()), !dbg !2185
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2187
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2184, metadata !DIExpression()), !dbg !2188
  store ptr %self2, ptr %_10, align 8, !dbg !2189
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2189
  store i64 %len, ptr %2, align 8, !dbg !2189
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2190
  %4 = load ptr, ptr %3, align 8, !dbg !2190, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2190
  %6 = load i64, ptr %5, align 8, !dbg !2190, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2190
  store ptr %4, ptr %7, align 8, !dbg !2190
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2190
  store i64 %6, ptr %8, align 8, !dbg !2190
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2190
  %_2.0 = load ptr, ptr %9, align 8, !dbg !2190, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2190
  %_2.1 = load i64, ptr %10, align 8, !dbg !2190, !noundef !23
  ret void, !dbg !2191
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd956a3d04312c099E"(ptr align 8 %self) unnamed_addr #2 !dbg !2192 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2198, metadata !DIExpression()), !dbg !2203
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !2201, metadata !DIExpression()), !dbg !2204
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2205, metadata !DIExpression()), !dbg !2208
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !2210, metadata !DIExpression()), !dbg !2213
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !2222, metadata !DIExpression()), !dbg !2225
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !2227, metadata !DIExpression()), !dbg !2230
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !2232, metadata !DIExpression()), !dbg !2235
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !2227, metadata !DIExpression()), !dbg !2230
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !2222, metadata !DIExpression()), !dbg !2225
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2199, metadata !DIExpression()), !dbg !2237
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2238, metadata !DIExpression()), !dbg !2241
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2220, metadata !DIExpression()), !dbg !2243
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !2244
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !2244, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !2244
  %ptr.1 = load i64, ptr %3, align 8, !dbg !2244, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !2244
  store ptr %ptr.0, ptr %4, align 8, !dbg !2244
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !2244
  store i64 %ptr.1, ptr %5, align 8, !dbg !2244
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !2199, metadata !DIExpression()), !dbg !2237
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !2238, metadata !DIExpression()), !dbg !2241
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !2245, metadata !DIExpression()), !dbg !2248
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !2220, metadata !DIExpression()), !dbg !2243
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !2250, metadata !DIExpression()), !dbg !2254
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !2256, metadata !DIExpression()), !dbg !2259
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !2261
  store ptr %ptr.0, ptr %6, align 8, !dbg !2261
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !2261
  store i64 %ptr.1, ptr %7, align 8, !dbg !2261
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !2262, metadata !DIExpression()), !dbg !2271
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !2273, metadata !DIExpression()), !dbg !2278
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !2280, metadata !DIExpression()), !dbg !2283
  %8 = mul nsw i64 %ptr.1, 1, !dbg !2285
  store i64 %8, ptr %1, align 8, !dbg !2285
  %_10 = load i64, ptr %1, align 8, !dbg !2285, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !2286
  store i64 1, ptr %0, align 8, !dbg !2286
  %_11 = load i64, ptr %0, align 8, !dbg !2286, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !2287
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !2268, metadata !DIExpression()), !dbg !2288
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !2289, metadata !DIExpression()), !dbg !2293
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !2287
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2270, metadata !DIExpression()), !dbg !2295
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2292, metadata !DIExpression()), !dbg !2296
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2297, metadata !DIExpression()), !dbg !2300
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2302, metadata !DIExpression()), !dbg !2306
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2309, metadata !DIExpression()), !dbg !2313
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2315, metadata !DIExpression()), !dbg !2319
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !2321
  store i64 %_10, ptr %10, align 8, !dbg !2321
  store i64 %_11, ptr %layout, align 8, !dbg !2321
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !2322
  %_5 = load i64, ptr %11, align 8, !dbg !2322, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !2323
  br i1 %12, label %bb3, label %bb1, !dbg !2323

bb3:                                              ; preds = %start
  br label %bb4, !dbg !2324

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !2325
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !2326, metadata !DIExpression()), !dbg !2329
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !2331, metadata !DIExpression()), !dbg !2335
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !2338, metadata !DIExpression()), !dbg !2341
  store ptr %ptr.0, ptr %self1, align 8, !dbg !2343
  %_22 = load ptr, ptr %self1, align 8, !dbg !2344, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !2344
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2345, metadata !DIExpression()), !dbg !2348
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2350, metadata !DIExpression()), !dbg !2353
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2355, metadata !DIExpression()), !dbg !2359
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2362, metadata !DIExpression()), !dbg !2365
  store ptr %_22, ptr %unique, align 8, !dbg !2367
  %_27 = load ptr, ptr %unique, align 8, !dbg !2368, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !2368
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !2369, metadata !DIExpression()), !dbg !2372
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !2374, metadata !DIExpression()), !dbg !2378
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !2381, metadata !DIExpression()), !dbg !2384
  store ptr %_27, ptr %_8, align 8, !dbg !2386
  %13 = load ptr, ptr %_8, align 8, !dbg !2387, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !2387
  %15 = load i64, ptr %14, align 8, !dbg !2387, !range !778, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !2387
  %17 = load i64, ptr %16, align 8, !dbg !2387, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !2387
  br label %bb4, !dbg !2324

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !2388
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2eed270e19c9b782E"(ptr align 8 %self) unnamed_addr #1 !dbg !2389 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2395, metadata !DIExpression()), !dbg !2399
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !2400
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !2401
  %1 = load i64, ptr %0, align 8, !dbg !2401, !range !2402, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !2401
  %_4 = select i1 %2, i64 0, i64 1, !dbg !2401
  %3 = icmp eq i64 %_4, 1, !dbg !2401
  br i1 %3, label %bb2, label %bb4, !dbg !2401

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !2403, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !2403
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2396, metadata !DIExpression()), !dbg !2403
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !2404
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !2404
  %layout.0 = load i64, ptr %5, align 8, !dbg !2404, !range !778, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !2404
  %layout.1 = load i64, ptr %6, align 8, !dbg !2404, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !2404
  store i64 %layout.0, ptr %7, align 8, !dbg !2404
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !2404
  store i64 %layout.1, ptr %8, align 8, !dbg !2404
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2398, metadata !DIExpression()), !dbg !2404
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !2405
  br label %bb4, !dbg !2406

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !2407
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf0a4d9628b44aa8bE"(ptr align 8 %self) unnamed_addr #1 !dbg !2408 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2413, metadata !DIExpression()), !dbg !2417
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !2418
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !2419
  %1 = load i64, ptr %0, align 8, !dbg !2419, !range !2402, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !2419
  %_4 = select i1 %2, i64 0, i64 1, !dbg !2419
  %3 = icmp eq i64 %_4, 1, !dbg !2419
  br i1 %3, label %bb2, label %bb4, !dbg !2419

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !2420, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !2420
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2414, metadata !DIExpression()), !dbg !2420
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !2421
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !2421
  %layout.0 = load i64, ptr %5, align 8, !dbg !2421, !range !778, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !2421
  %layout.1 = load i64, ptr %6, align 8, !dbg !2421, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !2421
  store i64 %layout.0, ptr %7, align 8, !dbg !2421
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !2421
  store i64 %layout.1, ptr %8, align 8, !dbg !2421
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2416, metadata !DIExpression()), !dbg !2421
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !2422
  br label %bb4, !dbg !2423

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !2424
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 8 ptr @"_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h775fbe7f3f0a0803E"(ptr align 8 %self) unnamed_addr #2 !dbg !2425 {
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
  store i64 1, ptr %offset.dbg.spill, align 8, !dbg !2458
  call void @llvm.dbg.declare(metadata ptr %offset.dbg.spill, metadata !2465, metadata !DIExpression()), !dbg !2458
  store i64 1, ptr %rhs.dbg.spill, align 8, !dbg !2475
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !2480, metadata !DIExpression()), !dbg !2475
  store i64 1, ptr %delta.dbg.spill, align 8, !dbg !2482
  call void @llvm.dbg.declare(metadata ptr %delta.dbg.spill, metadata !2489, metadata !DIExpression()), !dbg !2482
  store i64 1, ptr %count.dbg.spill, align 8, !dbg !2491
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !2500, metadata !DIExpression()), !dbg !2491
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !2491
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2453, metadata !DIExpression()), !dbg !2502
  %0 = load ptr, ptr %self.dbg.spill, align 8, !dbg !2491, !nonnull !23, !align !2078, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8, !dbg !2491
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2503, metadata !DIExpression()), !dbg !2511
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2464, metadata !DIExpression()), !dbg !2513
  br i1 false, label %bb1, label %bb2, !dbg !2514

bb2:                                              ; preds = %start
  %self1 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !2514
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !2514
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !2515, metadata !DIExpression()), !dbg !2525
  %end = load ptr, ptr %self1, align 8, !dbg !2514, !nonnull !23, !noundef !23
  store ptr %end, ptr %end.dbg.spill, align 8, !dbg !2514
  call void @llvm.dbg.declare(metadata ptr %end.dbg.spill, metadata !2456, metadata !DIExpression()), !dbg !2527
  store ptr %end.dbg.spill, ptr %other.ref0.dbg.spill, align 8, !dbg !2514
  call void @llvm.dbg.declare(metadata ptr %other.ref0.dbg.spill, metadata !2510, metadata !DIExpression()), !dbg !2528
  call void @llvm.dbg.declare(metadata ptr %end.dbg.spill, metadata !2529, metadata !DIExpression()), !dbg !2532
  %self3 = load ptr, ptr %self, align 8, !dbg !2534, !nonnull !23, !noundef !23
  store ptr %self3, ptr %self.dbg.spill4, align 8, !dbg !2534
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2535, metadata !DIExpression()), !dbg !2538
  %1 = icmp eq ptr %self3, %end, !dbg !2534
  %2 = zext i1 %1 to i8, !dbg !2534
  store i8 %2, ptr %_2, align 1, !dbg !2534
  br label %bb3, !dbg !2514

bb1:                                              ; preds = %start
  %3 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !2514
  %self5 = load ptr, ptr %3, align 8, !dbg !2514, !noundef !23
  store ptr %self5, ptr %self.dbg.spill6, align 8, !dbg !2514
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !2540, metadata !DIExpression()), !dbg !2545
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !2547, metadata !DIExpression()), !dbg !2552
  %len = ptrtoint ptr %self5 to i64, !dbg !2554
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2554
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2454, metadata !DIExpression()), !dbg !2555
  %4 = icmp eq i64 %len, 0, !dbg !2555
  %5 = zext i1 %4 to i8, !dbg !2555
  store i8 %5, ptr %_2, align 1, !dbg !2555
  br label %bb3, !dbg !2514

bb3:                                              ; preds = %bb1, %bb2
  %6 = load i8, ptr %_2, align 1, !dbg !2514, !range !1614, !noundef !23
  %7 = trunc i8 %6 to i1, !dbg !2514
  br i1 %7, label %bb4, label %bb5, !dbg !2514

bb5:                                              ; preds = %bb3
  %old = load ptr, ptr %self, align 8, !dbg !2556, !nonnull !23, !noundef !23
  store ptr %old, ptr %old.dbg.spill, align 8, !dbg !2556
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !2466, metadata !DIExpression()), !dbg !2557
  store ptr %old.dbg.spill, ptr %self.ref0.dbg.spill7, align 8, !dbg !2556
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !2558, metadata !DIExpression()), !dbg !2564
  call void @llvm.dbg.declare(metadata ptr %old.dbg.spill, metadata !2566, metadata !DIExpression()), !dbg !2569
  br i1 false, label %bb7, label %bb8, !dbg !2571

bb4:                                              ; preds = %bb3
  store ptr null, ptr %_0, align 8, !dbg !2572
  br label %bb6, !dbg !2573

bb8:                                              ; preds = %bb5
  %self8 = load ptr, ptr %self, align 8, !dbg !2574, !nonnull !23, !noundef !23
  store ptr %self8, ptr %self.dbg.spill9, align 8, !dbg !2574
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill9, metadata !2488, metadata !DIExpression()), !dbg !2575
  store ptr %self8, ptr %self.dbg.spill10, align 8, !dbg !2576
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill10, metadata !2499, metadata !DIExpression()), !dbg !2577
  %_26 = getelementptr inbounds { ptr, i64 }, ptr %self8, i64 1, !dbg !2578
  store ptr %_26, ptr %_24, align 8, !dbg !2579
  %8 = load ptr, ptr %_24, align 8, !dbg !2580, !nonnull !23, !noundef !23
  store ptr %8, ptr %self, align 8, !dbg !2580
  br label %bb9, !dbg !2571

bb7:                                              ; preds = %bb5
  %self11 = getelementptr inbounds { ptr, ptr }, ptr %self, i32 0, i32 1, !dbg !2571
  store ptr %self11, ptr %self.dbg.spill12, align 8, !dbg !2571
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill12, metadata !2581, metadata !DIExpression()), !dbg !2589
  store ptr %self11, ptr %len.dbg.spill13, align 8, !dbg !2591
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill13, metadata !2468, metadata !DIExpression()), !dbg !2592
  %self14 = load i64, ptr %self11, align 8, !dbg !2593, !noundef !23
  store i64 %self14, ptr %self.dbg.spill15, align 8, !dbg !2593
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill15, metadata !2479, metadata !DIExpression()), !dbg !2475
  %_20 = sub nuw i64 %self14, 1, !dbg !2475
  store i64 %_20, ptr %self11, align 8, !dbg !2594
  br label %bb9, !dbg !2571

bb9:                                              ; preds = %bb7, %bb8
  store ptr %old, ptr %_0, align 8, !dbg !2595
  br label %bb6, !dbg !2573

bb6:                                              ; preds = %bb9, %bb4
  %9 = load ptr, ptr %_0, align 8, !dbg !2596, !align !2078, !noundef !23
  ret ptr %9, !dbg !2596
}

; Function Attrs: nonlazybind uwtable
define internal { ptr, ptr } @"_ZN94_$LT$$RF$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h3ae6a6ed07fcbf14E"(ptr align 8 %self) unnamed_addr #1 !dbg !2597 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2603, metadata !DIExpression()), !dbg !2604
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2605, metadata !DIExpression()), !dbg !2615
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2617, metadata !DIExpression()), !dbg !2623
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !2078, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2625, metadata !DIExpression()), !dbg !2628
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !2630, metadata !DIExpression()), !dbg !2633
  call void @llvm.dbg.declare(metadata ptr %end_or_len, metadata !2635, metadata !DIExpression()), !dbg !2646
  %self2 = load ptr, ptr %self, align 8, !dbg !2652, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2652
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2630, metadata !DIExpression()), !dbg !2633
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2653, metadata !DIExpression()), !dbg !2656
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2658
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2659, metadata !DIExpression()), !dbg !2667
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2669, metadata !DIExpression()), !dbg !2675
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2677, metadata !DIExpression()), !dbg !2680
  %1 = getelementptr inbounds %"alloc::vec::Vec<&str>", ptr %self, i32 0, i32 1, !dbg !2682
  %len = load i64, ptr %1, align 8, !dbg !2682, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2682
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2666, metadata !DIExpression()), !dbg !2683
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2674, metadata !DIExpression()), !dbg !2684
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2685, metadata !DIExpression()), !dbg !2691
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2693
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2690, metadata !DIExpression()), !dbg !2694
  store ptr %self2, ptr %_11, align 8, !dbg !2695
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_11, i32 0, i32 1, !dbg !2695
  store i64 %len, ptr %2, align 8, !dbg !2695
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_11, i32 0, i32 0, !dbg !2696
  %4 = load ptr, ptr %3, align 8, !dbg !2696, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_11, i32 0, i32 1, !dbg !2696
  %6 = load i64, ptr %5, align 8, !dbg !2696, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2696
  store ptr %4, ptr %7, align 8, !dbg !2696
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2696
  store i64 %6, ptr %8, align 8, !dbg !2696
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2696
  %self.0 = load ptr, ptr %9, align 8, !dbg !2696, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2696
  %self.1 = load i64, ptr %10, align 8, !dbg !2696, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill4, i32 0, i32 0, !dbg !2696
  store ptr %self.0, ptr %11, align 8, !dbg !2696
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill4, i32 0, i32 1, !dbg !2696
  store i64 %self.1, ptr %12, align 8, !dbg !2696
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2650, metadata !DIExpression()), !dbg !2697
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2644, metadata !DIExpression()), !dbg !2698
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2699, metadata !DIExpression()), !dbg !2704
  store ptr %self.0, ptr %ptr.dbg.spill, align 8, !dbg !2706
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2645, metadata !DIExpression()), !dbg !2707
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2708, metadata !DIExpression()), !dbg !2712
  br i1 false, label %bb1, label %bb2, !dbg !2714

bb2:                                              ; preds = %start
  store i64 %self.1, ptr %count.dbg.spill, align 8, !dbg !2715
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !2711, metadata !DIExpression()), !dbg !2716
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.0, i64 %self.1, !dbg !2717
  store ptr %13, ptr %end_or_len, align 8, !dbg !2717
  br label %bb3, !dbg !2718

bb1:                                              ; preds = %start
  store i64 %self.1, ptr %addr.dbg.spill, align 8, !dbg !2719
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !2720, metadata !DIExpression()), !dbg !2725
  %14 = inttoptr i64 %self.1 to ptr, !dbg !2727
  store ptr %14, ptr %end_or_len, align 8, !dbg !2727
  br label %bb3, !dbg !2718

bb3:                                              ; preds = %bb1, %bb2
  store ptr %self.0, ptr %ptr.dbg.spill5, align 8, !dbg !2728
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2729, metadata !DIExpression()), !dbg !2732
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2734, metadata !DIExpression()), !dbg !2738
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !2741, metadata !DIExpression()), !dbg !2744
  store ptr %self.0, ptr %_17, align 8, !dbg !2746
  %_19 = load ptr, ptr %end_or_len, align 8, !dbg !2747, !noundef !23
  %15 = load ptr, ptr %_17, align 8, !dbg !2748, !nonnull !23, !noundef !23
  store ptr %15, ptr %_0, align 8, !dbg !2748
  %16 = getelementptr inbounds { ptr, ptr }, ptr %_0, i32 0, i32 1, !dbg !2748
  store ptr %_19, ptr %16, align 8, !dbg !2748
  %17 = getelementptr inbounds { ptr, ptr }, ptr %_0, i32 0, i32 0, !dbg !2749
  %18 = load ptr, ptr %17, align 8, !dbg !2749, !nonnull !23, !noundef !23
  %19 = getelementptr inbounds { ptr, ptr }, ptr %_0, i32 0, i32 1, !dbg !2749
  %20 = load ptr, ptr %19, align 8, !dbg !2749, !noundef !23
  %21 = insertvalue { ptr, ptr } poison, ptr %18, 0, !dbg !2749
  %22 = insertvalue { ptr, ptr } %21, ptr %20, 1, !dbg !2749
  ret { ptr, ptr } %22, !dbg !2749
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN12for_cf_cargo4main17hd17a532910f64cacE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !2750 {
start:
  %raw_pt.dbg.spill = alloca ptr, align 8
  %c_str.dbg.spill = alloca { ptr, i64 }, align 8
  %a.dbg.spill = alloca ptr, align 8
  %0 = alloca { ptr, i32 }, align 8
  %_24 = alloca { ptr, i64 }, align 8
  %_17 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %_12 = alloca ptr, align 8
  %iter = alloca { ptr, ptr }, align 8
  %strings = alloca %"alloc::vec::Vec<&str>", align 8
  call void @llvm.dbg.declare(metadata ptr %strings, metadata !2754, metadata !DIExpression()), !dbg !2764
  call void @llvm.dbg.declare(metadata ptr %iter, metadata !2756, metadata !DIExpression()), !dbg !2765
  %_5 = call ptr @_ZN5alloc5alloc15exchange_malloc17h9ca0b3d0ea9d02b6E(i64 48, i64 8), !dbg !2766
  %_28 = ptrtoint ptr %_5 to i64, !dbg !2766
  %_31 = and i64 %_28, 7, !dbg !2766
  %_32 = icmp eq i64 %_31, 0, !dbg !2766
  %1 = call i1 @llvm.expect.i1(i1 %_32, i1 true), !dbg !2766
  br i1 %1, label %bb17, label %panic, !dbg !2766

bb17:                                             ; preds = %start
  %2 = getelementptr inbounds [3 x { ptr, i64 }], ptr %_5, i64 0, i64 0, !dbg !2766
  %3 = getelementptr inbounds { ptr, i64 }, ptr %2, i32 0, i32 0, !dbg !2766
  store ptr @alloc_ae7155b5a466897ea0f326ffb92d2d1c, ptr %3, align 8, !dbg !2766
  %4 = getelementptr inbounds { ptr, i64 }, ptr %2, i32 0, i32 1, !dbg !2766
  store i64 5, ptr %4, align 8, !dbg !2766
  %5 = getelementptr inbounds [3 x { ptr, i64 }], ptr %_5, i64 0, i64 1, !dbg !2766
  %6 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 0, !dbg !2766
  store ptr @alloc_bb87674feef76b6289d4aeb0026f33b6, ptr %6, align 8, !dbg !2766
  %7 = getelementptr inbounds { ptr, i64 }, ptr %5, i32 0, i32 1, !dbg !2766
  store i64 4, ptr %7, align 8, !dbg !2766
  %8 = getelementptr inbounds [3 x { ptr, i64 }], ptr %_5, i64 0, i64 2, !dbg !2766
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !2766
  store ptr @alloc_e97265e9d60ca1aef57d13a519698a25, ptr %9, align 8, !dbg !2766
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !2766
  store i64 5, ptr %10, align 8, !dbg !2766
  call void @"_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8into_vec17hbaeb284cbb561694E"(ptr sret(%"alloc::vec::Vec<&str>") align 8 %strings, ptr align 8 %_5, i64 3), !dbg !2766
  %11 = invoke { ptr, ptr } @"_ZN94_$LT$$RF$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h3ae6a6ed07fcbf14E"(ptr align 8 %strings)
          to label %bb3 unwind label %cleanup, !dbg !2767

panic:                                            ; preds = %start
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 8, i64 %_28, ptr align 8 @alloc_7c77610fb6e4077978e559d39f2ad88c) #18, !dbg !2766
  unreachable, !dbg !2766

bb15:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E"(ptr align 8 %strings) #14
          to label %bb16 unwind label %terminate, !dbg !2768

cleanup:                                          ; preds = %bb13, %bb12, %bb11, %bb10, %bb9, %bb6, %bb4, %bb17
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  %15 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %13, ptr %15, align 8
  %16 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %14, ptr %16, align 8
  br label %bb15

bb3:                                              ; preds = %bb17
  %_9.0 = extractvalue { ptr, ptr } %11, 0, !dbg !2767
  %_9.1 = extractvalue { ptr, ptr } %11, 1, !dbg !2767
  %17 = getelementptr inbounds { ptr, ptr }, ptr %iter, i32 0, i32 0, !dbg !2767
  store ptr %_9.0, ptr %17, align 8, !dbg !2767
  %18 = getelementptr inbounds { ptr, ptr }, ptr %iter, i32 0, i32 1, !dbg !2767
  store ptr %_9.1, ptr %18, align 8, !dbg !2767
  br label %bb4, !dbg !2769

bb4:                                              ; preds = %bb13, %bb3
  %19 = invoke align 8 ptr @"_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h775fbe7f3f0a0803E"(ptr align 8 %iter)
          to label %bb5 unwind label %cleanup, !dbg !2765

bb5:                                              ; preds = %bb4
  store ptr %19, ptr %_12, align 8, !dbg !2765
  %20 = load ptr, ptr %_12, align 8, !dbg !2765, !noundef !23
  %21 = ptrtoint ptr %20 to i64, !dbg !2765
  %22 = icmp eq i64 %21, 0, !dbg !2765
  %_14 = select i1 %22, i64 0, i64 1, !dbg !2765
  %23 = icmp eq i64 %_14, 0, !dbg !2765
  br i1 %23, label %bb8, label %bb6, !dbg !2765

bb8:                                              ; preds = %bb5
  call void @"_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E"(ptr align 8 %strings), !dbg !2768
  ret void, !dbg !2770

bb6:                                              ; preds = %bb5
  %a = load ptr, ptr %_12, align 8, !dbg !2772, !nonnull !23, !align !2078, !noundef !23
  store ptr %a, ptr %a.dbg.spill, align 8, !dbg !2772
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !2758, metadata !DIExpression()), !dbg !2773
  %24 = getelementptr inbounds { ptr, i64 }, ptr %a, i32 0, i32 0, !dbg !2774
  %_18.0 = load ptr, ptr %24, align 8, !dbg !2774, !nonnull !23, !align !420, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %a, i32 0, i32 1, !dbg !2774
  %_18.1 = load i64, ptr %25, align 8, !dbg !2774, !noundef !23
  invoke void @_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_17, ptr align 1 %_18.0, i64 %_18.1)
          to label %bb9 unwind label %cleanup, !dbg !2775

bb9:                                              ; preds = %bb6
  %26 = invoke { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE"(ptr align 8 %_17, ptr align 1 @alloc_46448fba14f8c80d890c1262c140d2e0, i64 19, ptr align 8 @alloc_94d8e0756277383e448ab6981074d5a8)
          to label %bb10 unwind label %cleanup, !dbg !2775

bb10:                                             ; preds = %bb9
  %c_str.0 = extractvalue { ptr, i64 } %26, 0, !dbg !2775
  %c_str.1 = extractvalue { ptr, i64 } %26, 1, !dbg !2775
  %27 = getelementptr inbounds { ptr, i64 }, ptr %c_str.dbg.spill, i32 0, i32 0, !dbg !2775
  store ptr %c_str.0, ptr %27, align 8, !dbg !2775
  %28 = getelementptr inbounds { ptr, i64 }, ptr %c_str.dbg.spill, i32 0, i32 1, !dbg !2775
  store i64 %c_str.1, ptr %28, align 8, !dbg !2775
  call void @llvm.dbg.declare(metadata ptr %c_str.dbg.spill, metadata !2760, metadata !DIExpression()), !dbg !2776
  %raw_pt = invoke ptr @_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE(ptr align 1 %c_str.0, i64 %c_str.1)
          to label %bb11 unwind label %cleanup, !dbg !2777

bb11:                                             ; preds = %bb10
  store ptr %raw_pt, ptr %raw_pt.dbg.spill, align 8, !dbg !2777
  call void @llvm.dbg.declare(metadata ptr %raw_pt.dbg.spill, metadata !2762, metadata !DIExpression()), !dbg !2778
  invoke void @print_and(ptr %raw_pt)
          to label %bb12 unwind label %cleanup, !dbg !2779

bb12:                                             ; preds = %bb11
  %29 = invoke { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr %raw_pt)
          to label %bb13 unwind label %cleanup, !dbg !2780

bb13:                                             ; preds = %bb12
  store { ptr, i64 } %29, ptr %_24, align 8, !dbg !2780
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h01cc90d66bbad141E"(ptr align 8 %_24)
          to label %bb4 unwind label %cleanup, !dbg !2781

bb7:                                              ; No predecessors!
  unreachable, !dbg !2765

terminate:                                        ; preds = %bb15
  %30 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %31 = extractvalue { ptr, i32 } %30, 0
  %32 = extractvalue { ptr, i32 } %30, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #15, !dbg !2782
  unreachable, !dbg !2782

bb16:                                             ; preds = %bb15
  %33 = load ptr, ptr %0, align 8, !dbg !2782, !noundef !23
  %34 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !2782
  %35 = load i32, ptr %34, align 8, !dbg !2782, !noundef !23
  %36 = insertvalue { ptr, i32 } poison, ptr %33, 0, !dbg !2782
  %37 = insertvalue { ptr, i32 } %36, i32 %35, 1, !dbg !2782
  resume { ptr, i32 } %37, !dbg !2782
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
declare void @print_and(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr) unnamed_addr #1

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
!176 = !{i32 2685552}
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
!282 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h01cc90d66bbad141E", scope: !49, file: !273, line: 497, type: !283, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !296, retainedNodes: !294)
!283 = !DISubroutineType(types: !284)
!284 = !{null, !285}
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !286, size: 64, align: 64, dwarfAddressSpace: 0)
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !287, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!287 = !{!288}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !286, file: !2, baseType: !289, size: 128, align: 64)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !290, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!290 = !{!291, !293}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !289, file: !2, baseType: !292, size: 64, align: 64)
!292 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !289, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!294 = !{!295}
!295 = !DILocalVariable(arg: 1, scope: !282, file: !273, line: 497, type: !285)
!296 = !{!297}
!297 = !DITemplateTypeParameter(name: "T", type: !286)
!298 = !DILocation(line: 497, column: 1, scope: !282)
!299 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h824f6afd90026972E", scope: !49, file: !273, line: 497, type: !300, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !305, retainedNodes: !303)
!300 = !DISubroutineType(types: !301)
!301 = !{null, !302}
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!303 = !{!304}
!304 = !DILocalVariable(arg: 1, scope: !299, file: !273, line: 497, type: !302)
!305 = !{!306}
!306 = !DITemplateTypeParameter(name: "T", type: !32)
!307 = !DILocation(line: 497, column: 1, scope: !299)
!308 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<&str, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr51drop_in_place$LT$alloc..vec..Vec$LT$$RF$str$GT$$GT$17h3ed09844c5b1e307E", scope: !49, file: !273, line: 497, type: !309, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !339, retainedNodes: !337)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !311}
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<&str, alloc::alloc::Global>", baseType: !312, size: 64, align: 64, dwarfAddressSpace: 0)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<&str, alloc::alloc::Global>", scope: !40, file: !2, size: 192, align: 64, elements: !313, templateParams: !335, identifier: "a6fdae68412a91d1911e8737349c79fd")
!313 = !{!314, !336}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !312, file: !2, baseType: !315, size: 128, align: 64)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<&str, alloc::alloc::Global>", scope: !44, file: !2, size: 128, align: 64, elements: !316, templateParams: !335, identifier: "2c7a6045e44b604d6a6b9dd71e4cd421")
!316 = !{!317, !333, !334}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !315, file: !2, baseType: !318, size: 64, align: 64)
!318 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<&str>", scope: !48, file: !2, size: 64, align: 64, elements: !319, templateParams: !329, identifier: "bd60f520efd45a82defc73606328ef2")
!319 = !{!320, !331}
!320 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !318, file: !2, baseType: !321, size: 64, align: 64)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<&str>", scope: !54, file: !2, size: 64, align: 64, elements: !322, templateParams: !329, identifier: "146f85327dbfe8f7bda0544bcba2ddf1")
!322 = !{!323}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !321, file: !2, baseType: !324, size: 64, align: 64)
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const &str", baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !326, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!326 = !{!327, !328}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !325, file: !2, baseType: !292, size: 64, align: 64)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !325, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!329 = !{!330}
!330 = !DITemplateTypeParameter(name: "T", type: !325)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !318, file: !2, baseType: !332, align: 8)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<&str>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !329, identifier: "30d3bc669a7064b87b5932b1d26d6b5e")
!333 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !315, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !315, file: !2, baseType: !66, align: 8)
!335 = !{!330, !69}
!336 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !312, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!337 = !{!338}
!338 = !DILocalVariable(arg: 1, scope: !308, file: !273, line: 497, type: !311)
!339 = !{!340}
!340 = !DITemplateTypeParameter(name: "T", type: !312)
!341 = !DILocation(line: 497, column: 1, scope: !308)
!342 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h76d40a5430eb6b78E", scope: !49, file: !273, line: 497, type: !343, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !348, retainedNodes: !346)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !345}
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!346 = !{!347}
!347 = !DILocalVariable(arg: 1, scope: !342, file: !273, line: 497, type: !345)
!348 = !{!349}
!349 = !DITemplateTypeParameter(name: "T", type: !43)
!350 = !DILocation(line: 497, column: 1, scope: !342)
!351 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17heaa561d6e0c7b6d1E", scope: !49, file: !273, line: 497, type: !352, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !357, retainedNodes: !355)
!352 = !DISubroutineType(types: !353)
!353 = !{null, !354}
!354 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !289, size: 64, align: 64, dwarfAddressSpace: 0)
!355 = !{!356}
!356 = !DILocalVariable(arg: 1, scope: !351, file: !273, line: 497, type: !354)
!357 = !{!358}
!358 = !DITemplateTypeParameter(name: "T", type: !289)
!359 = !DILocation(line: 497, column: 1, scope: !351)
!360 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<&str, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..raw_vec..RawVec$LT$$RF$str$GT$$GT$17h8ceaec2456d7490dE", scope: !49, file: !273, line: 497, type: !361, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !366, retainedNodes: !364)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !363}
!363 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<&str, alloc::alloc::Global>", baseType: !315, size: 64, align: 64, dwarfAddressSpace: 0)
!364 = !{!365}
!365 = !DILocalVariable(arg: 1, scope: !360, file: !273, line: 497, type: !363)
!366 = !{!367}
!367 = !DITemplateTypeParameter(name: "T", type: !315)
!368 = !DILocation(line: 497, column: 1, scope: !360)
!369 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h874e683409706153E", scope: !49, file: !273, line: 497, type: !370, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !374, retainedNodes: !372)
!370 = !DISubroutineType(types: !371)
!371 = !{null, !250}
!372 = !{!373}
!373 = !DILocalVariable(arg: 1, scope: !369, file: !273, line: 497, type: !250)
!374 = !{!375}
!375 = !DITemplateTypeParameter(name: "T", type: !14)
!376 = !DILocation(line: 497, column: 1, scope: !369)
!377 = distinct !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE", scope: !379, file: !378, line: 1027, type: !395, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !388, declaration: !406, retainedNodes: !407)
!378 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !380, file: !2, size: 256, align: 64, elements: !381, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!380 = !DINamespace(name: "result", scope: !50)
!381 = !{!382}
!382 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !379, file: !2, size: 256, align: 64, elements: !383, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !394)
!383 = !{!384, !390}
!384 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !382, file: !2, baseType: !385, size: 256, align: 64, extraData: i128 0)
!385 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !379, file: !2, size: 256, align: 64, elements: !386, templateParams: !388, identifier: "2a877efd991d226819b8faa0f7fe0501")
!386 = !{!387}
!387 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !385, file: !2, baseType: !286, size: 128, align: 64, offset: 64)
!388 = !{!297, !389}
!389 = !DITemplateTypeParameter(name: "E", type: !32)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !382, file: !2, baseType: !391, size: 256, align: 64)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !379, file: !2, size: 256, align: 64, elements: !392, templateParams: !388, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!392 = !{!393}
!393 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !391, file: !2, baseType: !32, size: 256, align: 64)
!394 = !DIDerivedType(tag: DW_TAG_member, scope: !379, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!395 = !DISubroutineType(types: !396)
!396 = !{!286, !379, !325, !397}
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !398, size: 64, align: 64, dwarfAddressSpace: 0)
!398 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !399, file: !2, size: 192, align: 64, elements: !401, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!399 = !DINamespace(name: "location", scope: !400)
!400 = !DINamespace(name: "panic", scope: !50)
!401 = !{!402, !403, !405}
!402 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !398, file: !2, baseType: !325, size: 128, align: 64)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !398, file: !2, baseType: !404, size: 32, align: 32, offset: 128)
!404 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !398, file: !2, baseType: !404, size: 32, align: 32, offset: 160)
!406 = !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h28f95ef7954cbf7aE", scope: !379, file: !378, line: 1027, type: !395, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !388)
!407 = !{!408, !409, !410, !412}
!408 = !DILocalVariable(name: "self", arg: 1, scope: !377, file: !378, line: 1027, type: !379)
!409 = !DILocalVariable(name: "msg", arg: 2, scope: !377, file: !378, line: 1027, type: !325)
!410 = !DILocalVariable(name: "t", scope: !411, file: !378, line: 1032, type: !286, align: 8)
!411 = distinct !DILexicalBlock(scope: !377, file: !378, line: 1032, column: 13)
!412 = !DILocalVariable(name: "e", scope: !413, file: !378, line: 1033, type: !32, align: 8)
!413 = distinct !DILexicalBlock(scope: !377, file: !378, line: 1033, column: 13)
!414 = !DILocation(line: 1027, column: 19, scope: !377)
!415 = !DILocation(line: 1027, column: 25, scope: !377)
!416 = !DILocation(line: 1033, column: 17, scope: !413)
!417 = !DILocation(line: 1031, column: 15, scope: !377)
!418 = !DILocation(line: 1031, column: 9, scope: !377)
!419 = !DILocation(line: 1032, column: 16, scope: !377)
!420 = !{i64 1}
!421 = !DILocation(line: 1032, column: 16, scope: !411)
!422 = !DILocation(line: 1035, column: 6, scope: !377)
!423 = !DILocation(line: 1033, column: 17, scope: !377)
!424 = !DILocation(line: 1033, column: 23, scope: !413)
!425 = !DILocation(line: 1033, column: 44, scope: !377)
!426 = !DILocation(line: 1027, column: 5, scope: !377)
!427 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha6f2527b1be2933bE", scope: !428, file: !212, line: 2252, type: !429, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !431)
!428 = !DINamespace(name: "{impl#53}", scope: !214)
!429 = !DISubroutineType(types: !430)
!430 = !{!213, !7}
!431 = !{!432, !433}
!432 = !DILocalVariable(name: "self", scope: !427, file: !212, line: 2252, type: !7, align: 1)
!433 = !DILocalVariable(arg: 1, scope: !427, file: !212, line: 2252, type: !7)
!434 = !DILocation(line: 2252, column: 15, scope: !427)
!435 = !DILocation(line: 2254, column: 6, scope: !427)
!436 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E", scope: !286, file: !437, line: 261, type: !438, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !440, retainedNodes: !441)
!437 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!438 = !DISubroutineType(types: !439)
!439 = !{!379, !325}
!440 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hec8f7efe495837e0E", scope: !286, file: !437, line: 261, type: !438, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!441 = !{!442}
!442 = !DILocalVariable(name: "t", arg: 1, scope: !436, file: !437, line: 261, type: !325)
!443 = !DILocation(line: 261, column: 34, scope: !436)
!444 = !DILocation(line: 316, column: 9, scope: !436)
!445 = !DILocation(line: 317, column: 6, scope: !436)
!446 = distinct !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE", scope: !286, file: !437, line: 450, type: !447, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !451, retainedNodes: !452)
!447 = !DISubroutineType(types: !448)
!448 = !{!449, !286}
!449 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !450, size: 64, align: 64, dwarfAddressSpace: 0)
!450 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!451 = !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17hd1faeba877819a4fE", scope: !286, file: !437, line: 450, type: !447, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!452 = !{!453}
!453 = !DILocalVariable(name: "self", arg: 1, scope: !446, file: !437, line: 450, type: !286)
!454 = !DILocalVariable(name: "alloc", scope: !455, file: !456, line: 1104, type: !66, align: 1)
!455 = distinct !DILexicalBlock(scope: !457, file: !456, line: 1104, column: 9)
!456 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!457 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17haa9a86da4b43a229E", scope: !458, file: !456, line: 1103, type: !460, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !470)
!458 = !DINamespace(name: "{impl#7}", scope: !459)
!459 = !DINamespace(name: "boxed", scope: !35)
!460 = !DISubroutineType(types: !461)
!461 = !{!462, !289}
!462 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !463, templateParams: !23, identifier: "cc8ffaf098c71a7acbea01616406d416")
!463 = !{!464, !469}
!464 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !462, file: !2, baseType: !465, size: 128, align: 64)
!465 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !466, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!466 = !{!467, !468}
!467 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !465, file: !2, baseType: !292, size: 64, align: 64)
!468 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !465, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!469 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !462, file: !2, baseType: !66, align: 8, offset: 128)
!470 = !{!471, !472, !454}
!471 = !DILocalVariable(name: "b", arg: 1, scope: !457, file: !456, line: 1103, type: !289)
!472 = !DILocalVariable(name: "leaked", scope: !455, file: !456, line: 1104, type: !473, align: 8)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !474, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!474 = !{!475, !483}
!475 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !473, file: !2, baseType: !476, size: 128, align: 64)
!476 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !477, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!477 = !{!478}
!478 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !476, file: !2, baseType: !479, size: 128, align: 64)
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !480, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!480 = !{!481, !482}
!481 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !479, file: !2, baseType: !292, size: 64, align: 64)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !479, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !473, file: !2, baseType: !484, align: 8)
!484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!485 = !DILocation(line: 1104, column: 22, scope: !455, inlinedAt: !486)
!486 = !DILocation(line: 1052, column: 9, scope: !487, inlinedAt: !492)
!487 = distinct !DISubprogram(name: "into_raw<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h3a1009d2e898da53E", scope: !458, file: !456, line: 1051, type: !488, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !490)
!488 = !DISubroutineType(types: !489)
!489 = !{!465, !289}
!490 = !{!491}
!491 = !DILocalVariable(name: "b", arg: 1, scope: !487, file: !456, line: 1051, type: !289)
!492 = !DILocation(line: 451, column: 9, scope: !446)
!493 = !DILocalVariable(name: "alloc", scope: !494, file: !456, line: 1121, type: !66, align: 1)
!494 = distinct !DILexicalBlock(scope: !495, file: !456, line: 1121, column: 9)
!495 = distinct !DISubprogram(name: "into_unique<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h87ff710118bfb522E", scope: !458, file: !456, line: 1115, type: !496, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !502)
!496 = !DISubroutineType(types: !497)
!497 = !{!498, !289}
!498 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !499, templateParams: !23, identifier: "5c6a52449c877252da3b8bca76988aee")
!499 = !{!500, !501}
!500 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !498, file: !2, baseType: !473, size: 128, align: 64)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !498, file: !2, baseType: !66, align: 8, offset: 128)
!502 = !{!503, !493}
!503 = !DILocalVariable(name: "b", arg: 1, scope: !495, file: !456, line: 1115, type: !289)
!504 = !DILocation(line: 1121, column: 13, scope: !494, inlinedAt: !505)
!505 = !DILocation(line: 1104, column: 31, scope: !457, inlinedAt: !486)
!506 = !DILocalVariable(name: "src", scope: !507, file: !273, line: 1146, type: !514, align: 8)
!507 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hb3fec774e288ea76E", scope: !49, file: !273, line: 1146, type: !508, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !512, retainedNodes: !511)
!508 = !DISubroutineType(types: !509)
!509 = !{null, !510}
!510 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!511 = !{!506}
!512 = !{!513}
!513 = !DITemplateTypeParameter(name: "T", type: !66)
!514 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!515 = !DILocation(line: 1146, column: 29, scope: !507, inlinedAt: !516)
!516 = !DILocation(line: 1121, column: 30, scope: !495, inlinedAt: !505)
!517 = !DILocation(line: 450, column: 21, scope: !446)
!518 = !DILocalVariable(name: "self", arg: 1, scope: !519, file: !437, line: 604, type: !286)
!519 = distinct !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17hc70e5086e2e649afE", scope: !286, file: !437, line: 604, type: !520, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !522, retainedNodes: !523)
!520 = !DISubroutineType(types: !521)
!521 = !{!289, !286}
!522 = !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17hc70e5086e2e649afE", scope: !286, file: !437, line: 604, type: !520, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!523 = !{!518, !524}
!524 = !DILocalVariable(name: "this", scope: !525, file: !437, line: 609, type: !526, align: 8)
!525 = distinct !DILexicalBlock(scope: !519, file: !437, line: 609, column: 9)
!526 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::ffi::c_str::CString>", scope: !527, file: !2, size: 128, align: 64, elements: !529, templateParams: !296, identifier: "3ede710c11c23e03d3d6bc37900ec2c5")
!527 = !DINamespace(name: "manually_drop", scope: !528)
!528 = !DINamespace(name: "mem", scope: !50)
!529 = !{!530}
!530 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !526, file: !2, baseType: !286, size: 128, align: 64)
!531 = !DILocation(line: 604, column: 19, scope: !519, inlinedAt: !532)
!532 = !DILocation(line: 451, column: 28, scope: !446)
!533 = !DILocalVariable(name: "value", arg: 1, scope: !534, file: !535, line: 70, type: !286)
!534 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17he96d52751510c33fE", scope: !526, file: !535, line: 70, type: !536, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !296, declaration: !538, retainedNodes: !539)
!535 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!536 = !DISubroutineType(types: !537)
!537 = !{!526, !286}
!538 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17he96d52751510c33fE", scope: !526, file: !535, line: 70, type: !536, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !296)
!539 = !{!533}
!540 = !DILocation(line: 70, column: 22, scope: !534, inlinedAt: !541)
!541 = !DILocation(line: 609, column: 20, scope: !519, inlinedAt: !532)
!542 = !DILocation(line: 609, column: 13, scope: !525, inlinedAt: !532)
!543 = !DILocalVariable(name: "self", arg: 1, scope: !544, file: !535, line: 152, type: !551)
!544 = distinct !DISubprogram(name: "deref<alloc::ffi::c_str::CString>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h53ae1ec9719bd7b1E", scope: !545, file: !535, line: 152, type: !546, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !296, retainedNodes: !550)
!545 = !DINamespace(name: "{impl#2}", scope: !527)
!546 = !DISubroutineType(types: !547)
!547 = !{!548, !549}
!548 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !286, size: 64, align: 64, dwarfAddressSpace: 0)
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !526, size: 64, align: 64, dwarfAddressSpace: 0)
!550 = !{!543}
!551 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !526, size: 64, align: 64, dwarfAddressSpace: 0)
!552 = !DILocation(line: 152, column: 14, scope: !544, inlinedAt: !553)
!553 = !DILocation(line: 610, column: 29, scope: !525, inlinedAt: !532)
!554 = !DILocalVariable(name: "src", scope: !555, file: !273, line: 1146, type: !354, align: 8)
!555 = distinct !DISubprogram(name: "read<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr4read17he5fcdcfd958ea0f3E", scope: !49, file: !273, line: 1146, type: !556, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !357, retainedNodes: !559)
!556 = !DISubroutineType(types: !557)
!557 = !{!289, !558}
!558 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !289, size: 64, align: 64, dwarfAddressSpace: 0)
!559 = !{!554}
!560 = !DILocation(line: 1146, column: 29, scope: !555, inlinedAt: !561)
!561 = !DILocation(line: 610, column: 18, scope: !525, inlinedAt: !532)
!562 = !DILocalVariable(name: "self", arg: 1, scope: !563, file: !535, line: 152, type: !572)
!563 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hfa9af123a889ca6cE", scope: !545, file: !535, line: 152, type: !564, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !357, retainedNodes: !571)
!564 = !DISubroutineType(types: !565)
!565 = !{!566, !567}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !289, size: 64, align: 64, dwarfAddressSpace: 0)
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !568, size: 64, align: 64, dwarfAddressSpace: 0)
!568 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", scope: !527, file: !2, size: 128, align: 64, elements: !569, templateParams: !357, identifier: "83d5423577e9bf6753c8ca84fb69a39")
!569 = !{!570}
!570 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !568, file: !2, baseType: !289, size: 128, align: 64)
!571 = !{!562}
!572 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !568, size: 64, align: 64, dwarfAddressSpace: 0)
!573 = !DILocation(line: 152, column: 14, scope: !563, inlinedAt: !574)
!574 = !DILocation(line: 1178, column: 24, scope: !575, inlinedAt: !584)
!575 = distinct !DISubprogram(name: "leak<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hc9a88a6dd6693eb9E", scope: !458, file: !456, line: 1174, type: !576, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !582)
!576 = !DISubroutineType(types: !577)
!577 = !{!578, !289}
!578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !579, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!579 = !{!580, !581}
!580 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !578, file: !2, baseType: !292, size: 64, align: 64)
!581 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !578, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!582 = !{!583}
!583 = !DILocalVariable(name: "b", arg: 1, scope: !575, file: !456, line: 1174, type: !289)
!584 = !DILocation(line: 1122, column: 23, scope: !494, inlinedAt: !505)
!585 = !DILocalVariable(name: "self", scope: !586, file: !587, line: 106, type: !473, align: 8)
!586 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !473, file: !587, line: 106, type: !588, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !590, retainedNodes: !591)
!587 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!588 = !DISubroutineType(types: !589)
!589 = !{!465, !473}
!590 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !473, file: !587, line: 106, type: !588, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!591 = !{!585}
!592 = !DILocation(line: 106, column: 25, scope: !586, inlinedAt: !593)
!593 = !DILocation(line: 1178, column: 52, scope: !575, inlinedAt: !584)
!594 = !DILocation(line: 1104, column: 14, scope: !455, inlinedAt: !486)
!595 = !DILocalVariable(name: "pointer", arg: 1, scope: !596, file: !587, line: 194, type: !476)
!596 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hadf54c549069594eE", scope: !597, file: !587, line: 194, type: !598, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !600)
!597 = !DINamespace(name: "{impl#11}", scope: !48)
!598 = !DISubroutineType(types: !599)
!599 = !{!473, !476}
!600 = !{!595}
!601 = !DILocation(line: 194, column: 13, scope: !596, inlinedAt: !602)
!602 = !DILocation(line: 184, column: 9, scope: !603, inlinedAt: !609)
!603 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hee33199caa2d252dE", scope: !604, file: !587, line: 183, type: !605, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !607)
!604 = !DINamespace(name: "{impl#10}", scope: !48)
!605 = !DISubroutineType(types: !606)
!606 = !{!473, !578}
!607 = !{!608}
!608 = !DILocalVariable(name: "reference", arg: 1, scope: !603, file: !587, line: 183, type: !465)
!609 = !DILocation(line: 1122, column: 10, scope: !494, inlinedAt: !505)
!610 = !DILocalVariable(name: "self", scope: !611, file: !587, line: 106, type: !473, align: 8)
!611 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !473, file: !587, line: 106, type: !588, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !590, retainedNodes: !612)
!612 = !{!610}
!613 = !DILocation(line: 106, column: 25, scope: !611, inlinedAt: !614)
!614 = !DILocation(line: 1105, column: 17, scope: !455, inlinedAt: !486)
!615 = !DILocalVariable(name: "self", arg: 1, scope: !616, file: !617, line: 325, type: !476)
!616 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !476, file: !617, line: 325, type: !618, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !620, retainedNodes: !621)
!617 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!618 = !DISubroutineType(types: !619)
!619 = !{!465, !476}
!620 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !476, file: !617, line: 325, type: !618, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!621 = !{!615}
!622 = !DILocation(line: 325, column: 25, scope: !616, inlinedAt: !623)
!623 = !DILocation(line: 107, column: 22, scope: !611, inlinedAt: !614)
!624 = !DILocation(line: 71, column: 9, scope: !534, inlinedAt: !541)
!625 = !DILocation(line: 1179, column: 9, scope: !555, inlinedAt: !561)
!626 = !DILocation(line: 1051, column: 21, scope: !487, inlinedAt: !492)
!627 = !DILocation(line: 1103, column: 36, scope: !457, inlinedAt: !486)
!628 = !DILocation(line: 1115, column: 24, scope: !495, inlinedAt: !505)
!629 = !DILocation(line: 1174, column: 21, scope: !575, inlinedAt: !584)
!630 = !DILocalVariable(name: "value", arg: 1, scope: !631, file: !535, line: 70, type: !289)
!631 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hcfd7abdf1a703ca3E", scope: !568, file: !535, line: 70, type: !632, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !357, declaration: !634, retainedNodes: !635)
!632 = !DISubroutineType(types: !633)
!633 = !{!568, !289}
!634 = !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hcfd7abdf1a703ca3E", scope: !568, file: !535, line: 70, type: !632, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !357)
!635 = !{!630}
!636 = !DILocation(line: 70, column: 22, scope: !631, inlinedAt: !574)
!637 = !DILocation(line: 71, column: 9, scope: !631, inlinedAt: !574)
!638 = !DILocalVariable(name: "self", arg: 1, scope: !639, file: !617, line: 325, type: !476)
!639 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !476, file: !617, line: 325, type: !618, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !620, retainedNodes: !640)
!640 = !{!638}
!641 = !DILocation(line: 325, column: 25, scope: !639, inlinedAt: !642)
!642 = !DILocation(line: 107, column: 22, scope: !586, inlinedAt: !593)
!643 = !DILocation(line: 326, column: 9, scope: !639, inlinedAt: !642)
!644 = !DILocation(line: 183, column: 13, scope: !603, inlinedAt: !609)
!645 = !DILocalVariable(name: "reference", arg: 1, scope: !646, file: !617, line: 809, type: !465)
!646 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h9bc28e06e28668afE", scope: !647, file: !617, line: 809, type: !648, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !650)
!647 = !DINamespace(name: "{impl#17}", scope: !54)
!648 = !DISubroutineType(types: !649)
!649 = !{!476, !578}
!650 = !{!645}
!651 = !DILocation(line: 809, column: 13, scope: !646, inlinedAt: !652)
!652 = !DILocation(line: 184, column: 20, scope: !603, inlinedAt: !609)
!653 = !DILocation(line: 811, column: 18, scope: !646, inlinedAt: !652)
!654 = !DILocation(line: 326, column: 9, scope: !616, inlinedAt: !623)
!655 = !DILocation(line: 452, column: 6, scope: !446)
!656 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h9ca0b3d0ea9d02b6E", scope: !67, file: !657, line: 328, type: !658, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !661)
!657 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!658 = !DISubroutineType(types: !659)
!659 = !{!660, !9, !9}
!660 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!661 = !{!662, !663, !664, !675}
!662 = !DILocalVariable(name: "size", arg: 1, scope: !656, file: !657, line: 328, type: !9)
!663 = !DILocalVariable(name: "align", arg: 2, scope: !656, file: !657, line: 328, type: !9)
!664 = !DILocalVariable(name: "layout", scope: !665, file: !657, line: 329, type: !666, align: 8)
!665 = distinct !DILexicalBlock(scope: !656, file: !657, line: 329, column: 5)
!666 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !667, file: !2, size: 128, align: 64, elements: !669, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!667 = !DINamespace(name: "layout", scope: !668)
!668 = !DINamespace(name: "alloc", scope: !50)
!669 = !{!670, !671}
!670 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !666, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !666, file: !2, baseType: !672, size: 64, align: 64)
!672 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !81, file: !2, size: 64, align: 64, elements: !673, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!673 = !{!674}
!674 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !672, file: !2, baseType: !80, size: 64, align: 64)
!675 = !DILocalVariable(name: "ptr", scope: !676, file: !657, line: 331, type: !476, align: 8)
!676 = distinct !DILexicalBlock(scope: !665, file: !657, line: 331, column: 9)
!677 = !DILocation(line: 240, column: 17, scope: !678, inlinedAt: !703)
!678 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h16dd5a1e3947ab2bE", scope: !679, file: !657, line: 240, type: !680, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !700)
!679 = !DINamespace(name: "{impl#1}", scope: !67)
!680 = !DISubroutineType(types: !681)
!681 = !{!682, !699, !666}
!682 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !380, file: !2, size: 128, align: 64, elements: !683, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!683 = !{!684}
!684 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !682, file: !2, size: 128, align: 64, elements: !685, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !698)
!685 = !{!686, !694}
!686 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !684, file: !2, baseType: !687, size: 128, align: 64)
!687 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !682, file: !2, size: 128, align: 64, elements: !688, templateParams: !690, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!688 = !{!689}
!689 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !687, file: !2, baseType: !476, size: 128, align: 64)
!690 = !{!691, !692}
!691 = !DITemplateTypeParameter(name: "T", type: !476)
!692 = !DITemplateTypeParameter(name: "E", type: !693)
!693 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !668, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!694 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !684, file: !2, baseType: !695, size: 128, align: 64, extraData: i128 0)
!695 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !682, file: !2, size: 128, align: 64, elements: !696, templateParams: !690, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!696 = !{!697}
!697 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !695, file: !2, baseType: !693, align: 8)
!698 = !DIDerivedType(tag: DW_TAG_member, scope: !682, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!699 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!700 = !{!701, !702}
!701 = !DILocalVariable(name: "self", scope: !678, file: !657, line: 240, type: !699, align: 8)
!702 = !DILocalVariable(name: "layout", arg: 2, scope: !678, file: !657, line: 240, type: !666)
!703 = !DILocation(line: 330, column: 18, scope: !665)
!704 = !DILocation(line: 328, column: 27, scope: !656)
!705 = !DILocalVariable(name: "size", arg: 1, scope: !706, file: !707, line: 118, type: !9)
!706 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !666, file: !707, line: 118, type: !708, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !710, retainedNodes: !711)
!707 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!708 = !DISubroutineType(types: !709)
!709 = !{!666, !9, !9}
!710 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !666, file: !707, line: 118, type: !708, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!711 = !{!705, !712}
!712 = !DILocalVariable(name: "align", arg: 2, scope: !706, file: !707, line: 118, type: !9)
!713 = !DILocation(line: 118, column: 51, scope: !706, inlinedAt: !714)
!714 = !DILocation(line: 329, column: 27, scope: !656)
!715 = !DILocation(line: 328, column: 40, scope: !656)
!716 = !DILocation(line: 118, column: 64, scope: !706, inlinedAt: !714)
!717 = !DILocalVariable(name: "align", arg: 1, scope: !718, file: !719, line: 77, type: !9)
!718 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !672, file: !719, line: 77, type: !720, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !722, retainedNodes: !723)
!719 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!720 = !DISubroutineType(types: !721)
!721 = !{!672, !9}
!722 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !672, file: !719, line: 77, type: !720, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!723 = !{!717}
!724 = !DILocation(line: 77, column: 39, scope: !718, inlinedAt: !725)
!725 = !DILocation(line: 120, column: 40, scope: !706, inlinedAt: !714)
!726 = !DILocalVariable(name: "align", arg: 1, scope: !727, file: !719, line: 80, type: !9)
!727 = !DILexicalBlockFile(scope: !728, file: !719, discriminator: 0)
!728 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !730, file: !729, line: 2507, type: !732, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !734)
!729 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!730 = !DINamespace(name: "new_unchecked", scope: !731)
!731 = !DINamespace(name: "{impl#0}", scope: !81)
!732 = !DISubroutineType(types: !733)
!733 = !{null, !9}
!734 = !{!726}
!735 = !DILocation(line: 80, column: 13, scope: !727, inlinedAt: !736)
!736 = !DILocation(line: 2519, column: 13, scope: !737, inlinedAt: !725)
!737 = !DILexicalBlockFile(scope: !718, file: !729, discriminator: 0)
!738 = !DILocalVariable(name: "self", arg: 1, scope: !739, file: !740, line: 1267, type: !9)
!739 = !DILexicalBlockFile(scope: !741, file: !740, discriminator: 0)
!740 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!741 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !743, file: !742, line: 2169, type: !745, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !748)
!742 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!743 = !DINamespace(name: "{impl#11}", scope: !744)
!744 = !DINamespace(name: "num", scope: !50)
!745 = !DISubroutineType(types: !746)
!746 = !{!747, !9}
!747 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!748 = !{!738}
!749 = !DILocation(line: 1267, column: 5, scope: !739, inlinedAt: !750)
!750 = !DILocation(line: 82, column: 41, scope: !727, inlinedAt: !736)
!751 = !DILocalVariable(name: "self", arg: 1, scope: !752, file: !740, line: 1267, type: !9)
!752 = !DILexicalBlockFile(scope: !753, file: !740, discriminator: 0)
!753 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !743, file: !742, line: 106, type: !754, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !756)
!754 = !DISubroutineType(types: !755)
!755 = !{!404, !9}
!756 = !{!751}
!757 = !DILocation(line: 1267, column: 5, scope: !752, inlinedAt: !758)
!758 = !DILocation(line: 2170, column: 18, scope: !741, inlinedAt: !750)
!759 = !DILocation(line: 329, column: 9, scope: !665)
!760 = !DILocation(line: 240, column: 24, scope: !678, inlinedAt: !703)
!761 = !DILocalVariable(name: "self", arg: 1, scope: !762, file: !617, line: 325, type: !53)
!762 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !766)
!763 = !DISubroutineType(types: !764)
!764 = !{!660, !53}
!765 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!766 = !{!761}
!767 = !DILocation(line: 325, column: 25, scope: !762, inlinedAt: !768)
!768 = !DILocation(line: 582, column: 32, scope: !769, inlinedAt: !775)
!769 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h4c2334ce42738ca8E", scope: !476, file: !617, line: 581, type: !770, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !772, retainedNodes: !773)
!770 = !DISubroutineType(types: !771)
!771 = !{!660, !476}
!772 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h4c2334ce42738ca8E", scope: !476, file: !617, line: 581, type: !770, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!773 = !{!774}
!774 = !DILocalVariable(name: "self", arg: 1, scope: !769, file: !617, line: 581, type: !476)
!775 = !DILocation(line: 331, column: 24, scope: !676)
!776 = !DILocation(line: 120, column: 18, scope: !706, inlinedAt: !714)
!777 = !DILocation(line: 241, column: 9, scope: !678, inlinedAt: !703)
!778 = !{i64 1, i64 -9223372036854775807}
!779 = !DILocation(line: 330, column: 11, scope: !665)
!780 = !DILocation(line: 330, column: 5, scope: !665)
!781 = !DILocation(line: 331, column: 12, scope: !665)
!782 = !DILocation(line: 331, column: 12, scope: !676)
!783 = !DILocation(line: 581, column: 29, scope: !769, inlinedAt: !775)
!784 = !DILocalVariable(name: "self", arg: 1, scope: !785, file: !617, line: 561, type: !476)
!785 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h2e222f7b044d6b2dE", scope: !476, file: !617, line: 561, type: !786, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !788, retainedNodes: !789)
!786 = !DISubroutineType(types: !787)
!787 = !{!53, !476}
!788 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h2e222f7b044d6b2dE", scope: !476, file: !617, line: 561, type: !786, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!789 = !{!784}
!790 = !DILocation(line: 561, column: 34, scope: !785, inlinedAt: !791)
!791 = !DILocation(line: 582, column: 14, scope: !769, inlinedAt: !775)
!792 = !DILocalVariable(name: "self", arg: 1, scope: !793, file: !617, line: 325, type: !476)
!793 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !476, file: !617, line: 325, type: !618, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !620, retainedNodes: !794)
!794 = !{!792}
!795 = !DILocation(line: 325, column: 25, scope: !793, inlinedAt: !796)
!796 = !DILocation(line: 563, column: 46, scope: !785, inlinedAt: !791)
!797 = !DILocation(line: 326, column: 9, scope: !793, inlinedAt: !796)
!798 = !DILocalVariable(name: "self", arg: 1, scope: !799, file: !800, line: 2015, type: !465)
!799 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h26e3e5182207c827E", scope: !801, file: !800, line: 2015, type: !803, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !805)
!800 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!801 = !DINamespace(name: "{impl#1}", scope: !802)
!802 = !DINamespace(name: "mut_ptr", scope: !49)
!803 = !DISubroutineType(types: !804)
!804 = !{!660, !465}
!805 = !{!798}
!806 = !DILocation(line: 2015, column: 29, scope: !799, inlinedAt: !807)
!807 = !DILocation(line: 563, column: 55, scope: !785, inlinedAt: !791)
!808 = !DILocation(line: 2016, column: 9, scope: !799, inlinedAt: !807)
!809 = !DILocalVariable(name: "ptr", arg: 1, scope: !810, file: !617, line: 197, type: !660)
!810 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !814)
!811 = !DISubroutineType(types: !812)
!812 = !{!53, !660}
!813 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!814 = !{!809}
!815 = !DILocation(line: 197, column: 39, scope: !810, inlinedAt: !816)
!816 = !DILocation(line: 563, column: 18, scope: !785, inlinedAt: !791)
!817 = !DILocalVariable(name: "ptr", arg: 1, scope: !818, file: !617, line: 200, type: !660)
!818 = !DILexicalBlockFile(scope: !819, file: !617, discriminator: 0)
!819 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !824)
!820 = !DINamespace(name: "new_unchecked", scope: !821)
!821 = !DINamespace(name: "{impl#3}", scope: !54)
!822 = !DISubroutineType(types: !823)
!823 = !{null, !660}
!824 = !{!817}
!825 = !DILocation(line: 200, column: 13, scope: !818, inlinedAt: !826)
!826 = !DILocation(line: 2519, column: 13, scope: !827, inlinedAt: !816)
!827 = !DILexicalBlockFile(scope: !810, file: !729, discriminator: 0)
!828 = !DILocalVariable(name: "self", arg: 1, scope: !829, file: !800, line: 34, type: !660)
!829 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !833)
!830 = !DINamespace(name: "{impl#0}", scope: !802)
!831 = !DISubroutineType(types: !832)
!832 = !{!747, !660}
!833 = !{!828}
!834 = !DILocation(line: 34, column: 26, scope: !829, inlinedAt: !835)
!835 = !DILocation(line: 200, column: 138, scope: !818, inlinedAt: !826)
!836 = !DILocation(line: 201, column: 13, scope: !810, inlinedAt: !816)
!837 = !DILocation(line: 326, column: 9, scope: !762, inlinedAt: !768)
!838 = !DILocation(line: 334, column: 2, scope: !656)
!839 = !DILocation(line: 332, column: 19, scope: !665)
!840 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE", scope: !66, file: !657, line: 176, type: !841, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !843, retainedNodes: !844)
!841 = !DISubroutineType(types: !842)
!842 = !{!682, !699, !666, !747}
!843 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h926d85411c12695cE", scope: !66, file: !657, line: 176, type: !841, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!844 = !{!845, !846, !847, !848, !850, !852, !854, !874}
!845 = !DILocalVariable(name: "self", arg: 1, scope: !840, file: !657, line: 176, type: !699)
!846 = !DILocalVariable(name: "layout", arg: 2, scope: !840, file: !657, line: 176, type: !666)
!847 = !DILocalVariable(name: "zeroed", arg: 3, scope: !840, file: !657, line: 176, type: !747)
!848 = !DILocalVariable(name: "size", scope: !849, file: !657, line: 180, type: !9, align: 8)
!849 = distinct !DILexicalBlock(scope: !840, file: !657, line: 180, column: 13)
!850 = !DILocalVariable(name: "raw_ptr", scope: !851, file: !657, line: 181, type: !660, align: 8)
!851 = distinct !DILexicalBlock(scope: !849, file: !657, line: 181, column: 17)
!852 = !DILocalVariable(name: "ptr", scope: !853, file: !657, line: 182, type: !53, align: 8)
!853 = distinct !DILexicalBlock(scope: !851, file: !657, line: 182, column: 17)
!854 = !DILocalVariable(name: "residual", scope: !855, file: !657, line: 182, type: !856, align: 1)
!855 = distinct !DILexicalBlock(scope: !851, file: !657, line: 182, column: 66)
!856 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !380, file: !2, align: 8, elements: !857, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!857 = !{!858}
!858 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !856, file: !2, align: 8, elements: !859, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!859 = !{!860, !870}
!860 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !858, file: !2, baseType: !861, align: 8)
!861 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !856, file: !2, align: 8, elements: !862, templateParams: !868, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!862 = !{!863}
!863 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !861, file: !2, baseType: !864, align: 8)
!864 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !865, file: !2, align: 8, elements: !866, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!865 = !DINamespace(name: "convert", scope: !50)
!866 = !{!867}
!867 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !864, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!868 = !{!869, !692}
!869 = !DITemplateTypeParameter(name: "T", type: !864)
!870 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !858, file: !2, baseType: !871, align: 8)
!871 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !856, file: !2, align: 8, elements: !872, templateParams: !868, identifier: "2d78e01b790a412d9e5db3ec421de039")
!872 = !{!873}
!873 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !871, file: !2, baseType: !693, align: 8)
!874 = !DILocalVariable(name: "val", scope: !875, file: !657, line: 182, type: !53, align: 8)
!875 = distinct !DILexicalBlock(scope: !851, file: !657, line: 182, column: 27)
!876 = !DILocation(line: 182, column: 66, scope: !855)
!877 = !DILocation(line: 517, column: 57, scope: !878, inlinedAt: !885)
!878 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9279f3f7ade94980E", scope: !476, file: !617, line: 517, type: !879, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !881, retainedNodes: !882)
!879 = !DISubroutineType(types: !880)
!880 = !{!476, !53, !9}
!881 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9279f3f7ade94980E", scope: !476, file: !617, line: 517, type: !879, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!882 = !{!883, !884}
!883 = !DILocalVariable(name: "data", arg: 1, scope: !878, file: !617, line: 517, type: !53)
!884 = !DILocalVariable(name: "len", scope: !878, file: !617, line: 517, type: !9, align: 8)
!885 = !DILocation(line: 178, column: 21, scope: !840)
!886 = !DILocation(line: 773, column: 56, scope: !887, inlinedAt: !893)
!887 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0f4cb15803e0053eE", scope: !49, file: !273, line: 773, type: !888, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !890)
!888 = !DISubroutineType(types: !889)
!889 = !{!465, !660, !9}
!890 = !{!891, !892}
!891 = !DILocalVariable(name: "data", arg: 1, scope: !887, file: !273, line: 773, type: !660)
!892 = !DILocalVariable(name: "len", scope: !887, file: !273, line: 773, type: !9, align: 8)
!893 = !DILocation(line: 519, column: 38, scope: !878, inlinedAt: !885)
!894 = !DILocation(line: 130, column: 5, scope: !895, inlinedAt: !904)
!895 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb2ec3b258fd9169dE", scope: !897, file: !896, line: 128, type: !898, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !901)
!896 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!897 = !DINamespace(name: "metadata", scope: !49)
!898 = !DISubroutineType(types: !899)
!899 = !{!465, !900, !9}
!900 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!901 = !{!902, !903}
!902 = !DILocalVariable(name: "data_address", arg: 1, scope: !895, file: !896, line: 129, type: !900)
!903 = !DILocalVariable(name: "metadata", scope: !895, file: !896, line: 130, type: !9, align: 8)
!904 = !DILocation(line: 774, column: 5, scope: !887, inlinedAt: !893)
!905 = !DILocation(line: 1536, column: 32, scope: !906, inlinedAt: !911)
!906 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h3e3dc4894d0808a0E", scope: !49, file: !273, line: 1536, type: !907, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !909)
!907 = !DISubroutineType(types: !908)
!908 = !{!58, !57}
!909 = !{!910}
!910 = !DILocalVariable(name: "src", scope: !906, file: !273, line: 1536, type: !57, align: 8)
!911 = !DILocation(line: 96, column: 9, scope: !912, inlinedAt: !917)
!912 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17he68280c3d8a09ddeE", scope: !67, file: !657, line: 92, type: !913, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !915)
!913 = !DISubroutineType(types: !914)
!914 = !{!660, !666}
!915 = !{!916}
!916 = !DILocalVariable(name: "layout", scope: !912, file: !657, line: 92, type: !666, align: 8)
!917 = !DILocation(line: 181, column: 73, scope: !849)
!918 = !DILocalVariable(name: "err", scope: !919, file: !920, line: 1207, type: !693, align: 1)
!919 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h827ef0a7c4b34a39E", scope: !921, file: !920, line: 1207, type: !935, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !945, declaration: !951, retainedNodes: !952)
!920 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!921 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !922, file: !2, size: 64, align: 64, elements: !923, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!922 = !DINamespace(name: "option", scope: !50)
!923 = !{!924}
!924 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !921, file: !2, size: 64, align: 64, elements: !925, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !934)
!925 = !{!926, !930}
!926 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !924, file: !2, baseType: !927, size: 64, align: 64, extraData: i128 0)
!927 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !921, file: !2, size: 64, align: 64, elements: !23, templateParams: !928, identifier: "153bcace1956b6211e8959704a624e41")
!928 = !{!929}
!929 = !DITemplateTypeParameter(name: "T", type: !53)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !924, file: !2, baseType: !931, size: 64, align: 64)
!931 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !921, file: !2, size: 64, align: 64, elements: !932, templateParams: !928, identifier: "7dd11dd161ed51293720a52a1a2243b")
!932 = !{!933}
!933 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !931, file: !2, baseType: !53, size: 64, align: 64)
!934 = !DIDerivedType(tag: DW_TAG_member, scope: !921, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!935 = !DISubroutineType(types: !936)
!936 = !{!937, !921, !693}
!937 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !380, file: !2, size: 64, align: 64, elements: !938, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!938 = !{!939}
!939 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !937, file: !2, size: 64, align: 64, elements: !940, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !950)
!940 = !{!941, !946}
!941 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !939, file: !2, baseType: !942, size: 64, align: 64)
!942 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !937, file: !2, size: 64, align: 64, elements: !943, templateParams: !945, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!943 = !{!944}
!944 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !942, file: !2, baseType: !53, size: 64, align: 64)
!945 = !{!929, !692}
!946 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !939, file: !2, baseType: !947, size: 64, align: 64, extraData: i128 0)
!947 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !937, file: !2, size: 64, align: 64, elements: !948, templateParams: !945, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!948 = !{!949}
!949 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !947, file: !2, baseType: !693, align: 8)
!950 = !DIDerivedType(tag: DW_TAG_member, scope: !937, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!951 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h827ef0a7c4b34a39E", scope: !921, file: !920, line: 1207, type: !935, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !945)
!952 = !{!953, !918, !954}
!953 = !DILocalVariable(name: "self", arg: 1, scope: !919, file: !920, line: 1207, type: !921)
!954 = !DILocalVariable(name: "v", scope: !955, file: !920, line: 1209, type: !53, align: 8)
!955 = distinct !DILexicalBlock(scope: !919, file: !920, line: 1209, column: 13)
!956 = !DILocation(line: 1207, column: 27, scope: !919, inlinedAt: !957)
!957 = !DILocation(line: 182, column: 49, scope: !851)
!958 = !DILocalVariable(name: "e", scope: !959, file: !378, line: 1950, type: !693, align: 1)
!959 = distinct !DILexicalBlock(scope: !960, file: !378, line: 1950, column: 13)
!960 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h9c2b809253254597E", scope: !961, file: !378, line: 1947, type: !962, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !945, retainedNodes: !981)
!961 = !DINamespace(name: "{impl#26}", scope: !380)
!962 = !DISubroutineType(types: !963)
!963 = !{!964, !937}
!964 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !965, file: !2, size: 64, align: 64, elements: !966, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!965 = !DINamespace(name: "control_flow", scope: !247)
!966 = !{!967}
!967 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !964, file: !2, size: 64, align: 64, elements: !968, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !980)
!968 = !{!969, !976}
!969 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !967, file: !2, baseType: !970, size: 64, align: 64)
!970 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !964, file: !2, size: 64, align: 64, elements: !971, templateParams: !973, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!971 = !{!972}
!972 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !970, file: !2, baseType: !53, size: 64, align: 64)
!973 = !{!974, !975}
!974 = !DITemplateTypeParameter(name: "B", type: !856)
!975 = !DITemplateTypeParameter(name: "C", type: !53)
!976 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !967, file: !2, baseType: !977, size: 64, align: 64, extraData: i128 0)
!977 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !964, file: !2, size: 64, align: 64, elements: !978, templateParams: !973, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!978 = !{!979}
!979 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !977, file: !2, baseType: !856, align: 8)
!980 = !DIDerivedType(tag: DW_TAG_member, scope: !964, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!981 = !{!982, !983, !958}
!982 = !DILocalVariable(name: "self", arg: 1, scope: !960, file: !378, line: 1947, type: !937)
!983 = !DILocalVariable(name: "v", scope: !984, file: !378, line: 1949, type: !53, align: 8)
!984 = distinct !DILexicalBlock(scope: !960, file: !378, line: 1949, column: 13)
!985 = !DILocation(line: 1950, column: 17, scope: !959, inlinedAt: !986)
!986 = !DILocation(line: 182, column: 27, scope: !851)
!987 = !DILocalVariable(name: "residual", scope: !988, file: !378, line: 1959, type: !856, align: 1)
!988 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h7b06d1ee64d310ecE", scope: !989, file: !378, line: 1959, type: !990, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !995, retainedNodes: !992)
!989 = !DINamespace(name: "{impl#27}", scope: !380)
!990 = !DISubroutineType(types: !991)
!991 = !{!682, !856, !397}
!992 = !{!987, !993}
!993 = !DILocalVariable(name: "e", scope: !994, file: !378, line: 1961, type: !693, align: 1)
!994 = distinct !DILexicalBlock(scope: !988, file: !378, line: 1961, column: 13)
!995 = !{!691, !692, !996}
!996 = !DITemplateTypeParameter(name: "F", type: !693)
!997 = !DILocation(line: 1959, column: 22, scope: !988, inlinedAt: !998)
!998 = !DILocation(line: 182, column: 27, scope: !855)
!999 = !DILocation(line: 1961, column: 17, scope: !994, inlinedAt: !998)
!1000 = !DILocalVariable(name: "t", scope: !1001, file: !1002, line: 725, type: !693, align: 1)
!1001 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h4bd103502857f56bE", scope: !1003, file: !1002, line: 725, type: !1004, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1007, retainedNodes: !1006)
!1002 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!1003 = !DINamespace(name: "{impl#4}", scope: !865)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{null, !693}
!1006 = !{!1000}
!1007 = !{!1008}
!1008 = !DITemplateTypeParameter(name: "T", type: !693)
!1009 = !DILocation(line: 725, column: 13, scope: !1001, inlinedAt: !1010)
!1010 = !DILocation(line: 1961, column: 27, scope: !994, inlinedAt: !998)
!1011 = !DILocation(line: 176, column: 19, scope: !840)
!1012 = !DILocation(line: 176, column: 26, scope: !840)
!1013 = !DILocalVariable(name: "self", arg: 1, scope: !1014, file: !707, line: 128, type: !1020)
!1014 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1018, retainedNodes: !1019)
!1015 = !DISubroutineType(types: !1016)
!1016 = !{!9, !1017}
!1017 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !666, size: 64, align: 64, dwarfAddressSpace: 0)
!1018 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1019 = !{!1013}
!1020 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !666, size: 64, align: 64, dwarfAddressSpace: 0)
!1021 = !DILocation(line: 128, column: 23, scope: !1014, inlinedAt: !1022)
!1022 = !DILocation(line: 177, column: 22, scope: !840)
!1023 = !DILocalVariable(name: "self", arg: 1, scope: !1024, file: !707, line: 214, type: !1020)
!1024 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17he190c6af8c330030E", scope: !666, file: !707, line: 214, type: !1025, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1027, retainedNodes: !1028)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{!53, !1017}
!1027 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17he190c6af8c330030E", scope: !666, file: !707, line: 214, type: !1025, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1028 = !{!1023}
!1029 = !DILocation(line: 214, column: 27, scope: !1024, inlinedAt: !1030)
!1030 = !DILocation(line: 178, column: 58, scope: !840)
!1031 = !DILocalVariable(name: "self", arg: 1, scope: !1032, file: !707, line: 139, type: !1020)
!1032 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !666, file: !707, line: 139, type: !1015, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1033, retainedNodes: !1034)
!1033 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !666, file: !707, line: 139, type: !1015, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1034 = !{!1031}
!1035 = !DILocation(line: 139, column: 24, scope: !1032, inlinedAt: !1036)
!1036 = !DILocation(line: 216, column: 76, scope: !1024, inlinedAt: !1030)
!1037 = !DILocation(line: 176, column: 42, scope: !840)
!1038 = !DILocation(line: 517, column: 39, scope: !878, inlinedAt: !885)
!1039 = !DILocalVariable(name: "self", arg: 1, scope: !1040, file: !617, line: 325, type: !53)
!1040 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1041)
!1041 = !{!1039}
!1042 = !DILocation(line: 325, column: 25, scope: !1040, inlinedAt: !1043)
!1043 = !DILocation(line: 519, column: 75, scope: !878, inlinedAt: !885)
!1044 = !DILocation(line: 181, column: 21, scope: !851)
!1045 = !DILocation(line: 1947, column: 15, scope: !960, inlinedAt: !986)
!1046 = !DILocation(line: 1207, column: 21, scope: !919, inlinedAt: !957)
!1047 = !DILocation(line: 129, column: 9, scope: !1014, inlinedAt: !1022)
!1048 = !DILocation(line: 180, column: 13, scope: !849)
!1049 = !DILocalVariable(name: "len", arg: 2, scope: !1050, file: !617, line: 517, type: !9)
!1050 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9279f3f7ade94980E", scope: !476, file: !617, line: 517, type: !879, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !881, retainedNodes: !1051)
!1051 = !{!1052, !1049}
!1052 = !DILocalVariable(name: "data", arg: 1, scope: !1050, file: !617, line: 517, type: !53)
!1053 = !DILocation(line: 517, column: 57, scope: !1050, inlinedAt: !1054)
!1054 = !DILocation(line: 183, column: 20, scope: !853)
!1055 = !DILocalVariable(name: "len", arg: 2, scope: !1056, file: !273, line: 773, type: !9)
!1056 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0f4cb15803e0053eE", scope: !49, file: !273, line: 773, type: !888, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1057)
!1057 = !{!1058, !1055}
!1058 = !DILocalVariable(name: "data", arg: 1, scope: !1056, file: !273, line: 773, type: !660)
!1059 = !DILocation(line: 773, column: 56, scope: !1056, inlinedAt: !1060)
!1060 = !DILocation(line: 519, column: 38, scope: !1050, inlinedAt: !1054)
!1061 = !DILocalVariable(name: "metadata", arg: 2, scope: !1062, file: !896, line: 130, type: !9)
!1062 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb2ec3b258fd9169dE", scope: !897, file: !896, line: 128, type: !898, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1063)
!1063 = !{!1064, !1061}
!1064 = !DILocalVariable(name: "data_address", arg: 1, scope: !1062, file: !896, line: 129, type: !900)
!1065 = !DILocation(line: 130, column: 5, scope: !1062, inlinedAt: !1066)
!1066 = !DILocation(line: 774, column: 5, scope: !1056, inlinedAt: !1060)
!1067 = !DILocation(line: 177, column: 9, scope: !840)
!1068 = !DILocation(line: 140, column: 9, scope: !1032, inlinedAt: !1036)
!1069 = !DILocalVariable(name: "self", arg: 1, scope: !1070, file: !719, line: 95, type: !672)
!1070 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !672, file: !719, line: 95, type: !1071, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1073, retainedNodes: !1074)
!1071 = !DISubroutineType(types: !1072)
!1072 = !{!9, !672}
!1073 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !672, file: !719, line: 95, type: !1071, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1074 = !{!1069}
!1075 = !DILocation(line: 95, column: 27, scope: !1070, inlinedAt: !1076)
!1076 = !DILocation(line: 140, column: 20, scope: !1032, inlinedAt: !1036)
!1077 = !DILocation(line: 96, column: 9, scope: !1070, inlinedAt: !1076)
!1078 = !DILocalVariable(name: "addr", arg: 1, scope: !1079, file: !273, line: 600, type: !9)
!1079 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hd432d2a22dc46757E", scope: !49, file: !273, line: 600, type: !1080, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1082)
!1080 = !DISubroutineType(types: !1081)
!1081 = !{!660, !9}
!1082 = !{!1078}
!1083 = !DILocation(line: 600, column: 29, scope: !1079, inlinedAt: !1084)
!1084 = !DILocation(line: 216, column: 41, scope: !1024, inlinedAt: !1030)
!1085 = !DILocation(line: 606, column: 14, scope: !1079, inlinedAt: !1084)
!1086 = !DILocalVariable(name: "ptr", arg: 1, scope: !1087, file: !617, line: 197, type: !660)
!1087 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1088)
!1088 = !{!1086}
!1089 = !DILocation(line: 197, column: 39, scope: !1087, inlinedAt: !1090)
!1090 = !DILocation(line: 216, column: 18, scope: !1024, inlinedAt: !1030)
!1091 = !DILocalVariable(name: "ptr", arg: 1, scope: !1092, file: !617, line: 200, type: !660)
!1092 = !DILexicalBlockFile(scope: !1093, file: !617, discriminator: 0)
!1093 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1094)
!1094 = !{!1091}
!1095 = !DILocation(line: 200, column: 13, scope: !1092, inlinedAt: !1096)
!1096 = !DILocation(line: 2519, column: 13, scope: !1097, inlinedAt: !1090)
!1097 = !DILexicalBlockFile(scope: !1087, file: !729, discriminator: 0)
!1098 = !DILocalVariable(name: "self", arg: 1, scope: !1099, file: !800, line: 34, type: !660)
!1099 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1100)
!1100 = !{!1098}
!1101 = !DILocation(line: 34, column: 26, scope: !1099, inlinedAt: !1102)
!1102 = !DILocation(line: 200, column: 138, scope: !1092, inlinedAt: !1096)
!1103 = !DILocation(line: 201, column: 13, scope: !1087, inlinedAt: !1090)
!1104 = !DILocation(line: 326, column: 9, scope: !1040, inlinedAt: !1043)
!1105 = !DILocation(line: 773, column: 42, scope: !887, inlinedAt: !893)
!1106 = !DILocalVariable(name: "self", arg: 1, scope: !1107, file: !800, line: 58, type: !660)
!1107 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !830, file: !800, line: 58, type: !1108, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1111, retainedNodes: !1110)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!900, !660}
!1110 = !{!1106}
!1111 = !{!60, !1112}
!1112 = !DITemplateTypeParameter(name: "U", type: !7)
!1113 = !DILocation(line: 58, column: 26, scope: !1107, inlinedAt: !1114)
!1114 = !DILocation(line: 774, column: 29, scope: !887, inlinedAt: !893)
!1115 = !DILocation(line: 59, column: 9, scope: !1107, inlinedAt: !1114)
!1116 = !DILocation(line: 129, column: 5, scope: !895, inlinedAt: !904)
!1117 = !DILocation(line: 135, column: 36, scope: !895, inlinedAt: !904)
!1118 = !DILocation(line: 135, column: 14, scope: !895, inlinedAt: !904)
!1119 = !DILocalVariable(name: "ptr", arg: 1, scope: !1120, file: !617, line: 197, type: !465)
!1120 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h18cee5c4157c87bbE", scope: !476, file: !617, line: 197, type: !1121, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1123, retainedNodes: !1124)
!1121 = !DISubroutineType(types: !1122)
!1122 = !{!476, !465}
!1123 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h18cee5c4157c87bbE", scope: !476, file: !617, line: 197, type: !1121, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1124 = !{!1119}
!1125 = !DILocation(line: 197, column: 39, scope: !1120, inlinedAt: !1126)
!1126 = !DILocation(line: 519, column: 18, scope: !878, inlinedAt: !885)
!1127 = !DILocalVariable(name: "ptr", arg: 1, scope: !1128, file: !617, line: 200, type: !465)
!1128 = !DILexicalBlockFile(scope: !1129, file: !617, discriminator: 0)
!1129 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h674756af3f44ab65E", scope: !820, file: !729, line: 2507, type: !1130, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1132)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{null, !465}
!1132 = !{!1127}
!1133 = !DILocation(line: 200, column: 13, scope: !1128, inlinedAt: !1134)
!1134 = !DILocation(line: 2519, column: 13, scope: !1135, inlinedAt: !1126)
!1135 = !DILexicalBlockFile(scope: !1120, file: !729, discriminator: 0)
!1136 = !DILocalVariable(name: "self", arg: 1, scope: !1137, file: !800, line: 34, type: !465)
!1137 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf67df81c12e06bacE", scope: !830, file: !800, line: 34, type: !1138, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1140)
!1138 = !DISubroutineType(types: !1139)
!1139 = !{!747, !465}
!1140 = !{!1136}
!1141 = !DILocation(line: 34, column: 26, scope: !1137, inlinedAt: !1142)
!1142 = !DILocation(line: 200, column: 138, scope: !1128, inlinedAt: !1134)
!1143 = !DILocation(line: 201, column: 13, scope: !1120, inlinedAt: !1126)
!1144 = !DILocation(line: 178, column: 18, scope: !840)
!1145 = !DILocation(line: 178, column: 72, scope: !840)
!1146 = !DILocation(line: 181, column: 34, scope: !849)
!1147 = !DILocation(line: 186, column: 6, scope: !840)
!1148 = !DILocation(line: 181, column: 79, scope: !849)
!1149 = !DILocation(line: 92, column: 21, scope: !912, inlinedAt: !917)
!1150 = !DILocalVariable(name: "self", scope: !1151, file: !707, line: 128, type: !1020, align: 8)
!1151 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1018, retainedNodes: !1152)
!1152 = !{!1150}
!1153 = !DILocation(line: 128, column: 23, scope: !1151, inlinedAt: !1154)
!1154 = !DILocation(line: 98, column: 29, scope: !912, inlinedAt: !917)
!1155 = !DILocalVariable(name: "self", scope: !1156, file: !707, line: 139, type: !1020, align: 8)
!1156 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !666, file: !707, line: 139, type: !1015, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1033, retainedNodes: !1157)
!1157 = !{!1155}
!1158 = !DILocation(line: 139, column: 24, scope: !1156, inlinedAt: !1159)
!1159 = !DILocation(line: 98, column: 44, scope: !912, inlinedAt: !917)
!1160 = !DILocalVariable(name: "self", arg: 1, scope: !1161, file: !719, line: 95, type: !672)
!1161 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !672, file: !719, line: 95, type: !1071, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1073, retainedNodes: !1162)
!1162 = !{!1160}
!1163 = !DILocation(line: 95, column: 27, scope: !1161, inlinedAt: !1164)
!1164 = !DILocation(line: 140, column: 20, scope: !1156, inlinedAt: !1159)
!1165 = !DILocation(line: 1543, column: 9, scope: !906, inlinedAt: !911)
!1166 = !DILocation(line: 96, column: 9, scope: !1161, inlinedAt: !1164)
!1167 = !DILocation(line: 98, column: 9, scope: !912, inlinedAt: !917)
!1168 = !DILocation(line: 181, column: 31, scope: !849)
!1169 = !DILocation(line: 181, column: 56, scope: !849)
!1170 = !DILocalVariable(name: "layout", scope: !1171, file: !657, line: 169, type: !666, align: 8)
!1171 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h8cbdd51d9cc3ffdcE", scope: !67, file: !657, line: 169, type: !913, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1172)
!1172 = !{!1170}
!1173 = !DILocation(line: 169, column: 28, scope: !1171, inlinedAt: !1174)
!1174 = !DILocation(line: 181, column: 43, scope: !849)
!1175 = !DILocalVariable(name: "self", scope: !1176, file: !707, line: 128, type: !1020, align: 8)
!1176 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1018, retainedNodes: !1177)
!1177 = !{!1175}
!1178 = !DILocation(line: 128, column: 23, scope: !1176, inlinedAt: !1179)
!1179 = !DILocation(line: 170, column: 41, scope: !1171, inlinedAt: !1174)
!1180 = !DILocalVariable(name: "self", scope: !1181, file: !707, line: 139, type: !1020, align: 8)
!1181 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !666, file: !707, line: 139, type: !1015, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1033, retainedNodes: !1182)
!1182 = !{!1180}
!1183 = !DILocation(line: 139, column: 24, scope: !1181, inlinedAt: !1184)
!1184 = !DILocation(line: 170, column: 56, scope: !1171, inlinedAt: !1174)
!1185 = !DILocalVariable(name: "self", arg: 1, scope: !1186, file: !719, line: 95, type: !672)
!1186 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !672, file: !719, line: 95, type: !1071, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1073, retainedNodes: !1187)
!1187 = !{!1185}
!1188 = !DILocation(line: 95, column: 27, scope: !1186, inlinedAt: !1189)
!1189 = !DILocation(line: 140, column: 20, scope: !1181, inlinedAt: !1184)
!1190 = !DILocation(line: 96, column: 9, scope: !1186, inlinedAt: !1189)
!1191 = !DILocation(line: 170, column: 14, scope: !1171, inlinedAt: !1174)
!1192 = !DILocation(line: 182, column: 40, scope: !851)
!1193 = !DILocalVariable(name: "ptr", arg: 1, scope: !1194, file: !617, line: 222, type: !660)
!1194 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h06a6f50e65e60ed5E", scope: !53, file: !617, line: 222, type: !1195, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1197, retainedNodes: !1198)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{!921, !660}
!1197 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h06a6f50e65e60ed5E", scope: !53, file: !617, line: 222, type: !1195, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1198 = !{!1193}
!1199 = !DILocation(line: 222, column: 22, scope: !1194, inlinedAt: !986)
!1200 = !DILocalVariable(name: "self", arg: 1, scope: !1201, file: !800, line: 34, type: !660)
!1201 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1202)
!1202 = !{!1200}
!1203 = !DILocation(line: 34, column: 26, scope: !1201, inlinedAt: !1204)
!1204 = !DILocation(line: 223, column: 17, scope: !1194, inlinedAt: !986)
!1205 = !DILocalVariable(name: "ptr", arg: 1, scope: !1206, file: !800, line: 36, type: !660)
!1206 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hebbea8be26bf1004E", scope: !1207, file: !800, line: 36, type: !831, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1208)
!1207 = !DINamespace(name: "is_null", scope: !830)
!1208 = !{!1205}
!1209 = !DILocation(line: 36, column: 25, scope: !1206, inlinedAt: !1210)
!1210 = !DILocation(line: 51, column: 18, scope: !1201, inlinedAt: !1204)
!1211 = !DILocalVariable(name: "self", arg: 1, scope: !1212, file: !800, line: 210, type: !660)
!1212 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h09047e945231e6c9E", scope: !830, file: !800, line: 210, type: !1213, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1215)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{!9, !660}
!1215 = !{!1211}
!1216 = !DILocation(line: 210, column: 17, scope: !1212, inlinedAt: !1217)
!1217 = !DILocation(line: 37, column: 17, scope: !1206, inlinedAt: !1210)
!1218 = !DILocalVariable(name: "self", arg: 1, scope: !1219, file: !800, line: 58, type: !660)
!1219 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !830, file: !800, line: 58, type: !1108, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1111, retainedNodes: !1220)
!1220 = !{!1218}
!1221 = !DILocation(line: 58, column: 26, scope: !1219, inlinedAt: !1222)
!1222 = !DILocation(line: 214, column: 38, scope: !1212, inlinedAt: !1217)
!1223 = !DILocalVariable(name: "ptr", arg: 1, scope: !1224, file: !617, line: 197, type: !660)
!1224 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1225)
!1225 = !{!1223}
!1226 = !DILocation(line: 197, column: 39, scope: !1224, inlinedAt: !1227)
!1227 = !DILocation(line: 225, column: 27, scope: !1194, inlinedAt: !986)
!1228 = !DILocalVariable(name: "ptr", arg: 1, scope: !1229, file: !617, line: 200, type: !660)
!1229 = !DILexicalBlockFile(scope: !1230, file: !617, discriminator: 0)
!1230 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1231)
!1231 = !{!1228}
!1232 = !DILocation(line: 200, column: 13, scope: !1229, inlinedAt: !1233)
!1233 = !DILocation(line: 2519, column: 13, scope: !1234, inlinedAt: !1227)
!1234 = !DILexicalBlockFile(scope: !1224, file: !729, discriminator: 0)
!1235 = !DILocalVariable(name: "self", arg: 1, scope: !1236, file: !800, line: 34, type: !660)
!1236 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1237)
!1237 = !{!1235}
!1238 = !DILocation(line: 34, column: 26, scope: !1236, inlinedAt: !1239)
!1239 = !DILocation(line: 200, column: 138, scope: !1229, inlinedAt: !1233)
!1240 = !DILocation(line: 214, column: 18, scope: !1212, inlinedAt: !1217)
!1241 = !DILocation(line: 37, column: 13, scope: !1206, inlinedAt: !1210)
!1242 = !DILocation(line: 223, column: 12, scope: !1194, inlinedAt: !986)
!1243 = !DILocation(line: 227, column: 13, scope: !1194, inlinedAt: !986)
!1244 = !DILocation(line: 223, column: 9, scope: !1194, inlinedAt: !986)
!1245 = !DILocation(line: 201, column: 13, scope: !1224, inlinedAt: !1227)
!1246 = !DILocation(line: 225, column: 13, scope: !1194, inlinedAt: !986)
!1247 = !DILocation(line: 1208, column: 15, scope: !919, inlinedAt: !957)
!1248 = !DILocation(line: 1208, column: 9, scope: !919, inlinedAt: !957)
!1249 = !DILocation(line: 1210, column: 21, scope: !919, inlinedAt: !957)
!1250 = !DILocation(line: 1210, column: 28, scope: !919, inlinedAt: !957)
!1251 = !DILocation(line: 1209, column: 18, scope: !919, inlinedAt: !957)
!1252 = !DILocation(line: 1209, column: 18, scope: !955, inlinedAt: !957)
!1253 = !DILocation(line: 1209, column: 24, scope: !955, inlinedAt: !957)
!1254 = !DILocation(line: 1209, column: 28, scope: !919, inlinedAt: !957)
!1255 = !DILocation(line: 1948, column: 15, scope: !960, inlinedAt: !986)
!1256 = !DILocation(line: 1948, column: 9, scope: !960, inlinedAt: !986)
!1257 = !DILocation(line: 1949, column: 16, scope: !960, inlinedAt: !986)
!1258 = !DILocation(line: 1949, column: 16, scope: !984, inlinedAt: !986)
!1259 = !DILocation(line: 1949, column: 22, scope: !984, inlinedAt: !986)
!1260 = !DILocation(line: 1949, column: 45, scope: !960, inlinedAt: !986)
!1261 = !DILocation(line: 1950, column: 23, scope: !959, inlinedAt: !986)
!1262 = !DILocation(line: 1950, column: 48, scope: !960, inlinedAt: !986)
!1263 = !DILocation(line: 182, column: 21, scope: !853)
!1264 = !DILocation(line: 182, column: 27, scope: !875)
!1265 = !DILocation(line: 517, column: 39, scope: !1050, inlinedAt: !1054)
!1266 = !DILocalVariable(name: "self", arg: 1, scope: !1267, file: !617, line: 325, type: !53)
!1267 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1268)
!1268 = !{!1266}
!1269 = !DILocation(line: 325, column: 25, scope: !1267, inlinedAt: !1270)
!1270 = !DILocation(line: 519, column: 75, scope: !1050, inlinedAt: !1054)
!1271 = !DILocation(line: 326, column: 9, scope: !1267, inlinedAt: !1270)
!1272 = !DILocation(line: 773, column: 42, scope: !1056, inlinedAt: !1060)
!1273 = !DILocalVariable(name: "self", arg: 1, scope: !1274, file: !800, line: 58, type: !660)
!1274 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !830, file: !800, line: 58, type: !1108, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1111, retainedNodes: !1275)
!1275 = !{!1273}
!1276 = !DILocation(line: 58, column: 26, scope: !1274, inlinedAt: !1277)
!1277 = !DILocation(line: 774, column: 29, scope: !1056, inlinedAt: !1060)
!1278 = !DILocation(line: 59, column: 9, scope: !1274, inlinedAt: !1277)
!1279 = !DILocation(line: 129, column: 5, scope: !1062, inlinedAt: !1066)
!1280 = !DILocation(line: 135, column: 36, scope: !1062, inlinedAt: !1066)
!1281 = !DILocation(line: 135, column: 14, scope: !1062, inlinedAt: !1066)
!1282 = !DILocalVariable(name: "ptr", arg: 1, scope: !1283, file: !617, line: 197, type: !465)
!1283 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h18cee5c4157c87bbE", scope: !476, file: !617, line: 197, type: !1121, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1123, retainedNodes: !1284)
!1284 = !{!1282}
!1285 = !DILocation(line: 197, column: 39, scope: !1283, inlinedAt: !1286)
!1286 = !DILocation(line: 519, column: 18, scope: !1050, inlinedAt: !1054)
!1287 = !DILocalVariable(name: "ptr", arg: 1, scope: !1288, file: !617, line: 200, type: !465)
!1288 = !DILexicalBlockFile(scope: !1289, file: !617, discriminator: 0)
!1289 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h674756af3f44ab65E", scope: !820, file: !729, line: 2507, type: !1130, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1290)
!1290 = !{!1287}
!1291 = !DILocation(line: 200, column: 13, scope: !1288, inlinedAt: !1292)
!1292 = !DILocation(line: 2519, column: 13, scope: !1293, inlinedAt: !1286)
!1293 = !DILexicalBlockFile(scope: !1283, file: !729, discriminator: 0)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !800, line: 34, type: !465)
!1295 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf67df81c12e06bacE", scope: !830, file: !800, line: 34, type: !1138, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1296)
!1296 = !{!1294}
!1297 = !DILocation(line: 34, column: 26, scope: !1295, inlinedAt: !1298)
!1298 = !DILocation(line: 200, column: 138, scope: !1288, inlinedAt: !1292)
!1299 = !DILocation(line: 201, column: 13, scope: !1283, inlinedAt: !1286)
!1300 = !DILocation(line: 183, column: 17, scope: !853)
!1301 = !DILocation(line: 184, column: 13, scope: !840)
!1302 = !DILocation(line: 1961, column: 23, scope: !994, inlinedAt: !998)
!1303 = distinct !DISubprogram(name: "into_vec<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8into_vec17hbaeb284cbb561694E", scope: !1305, file: !1304, line: 461, type: !1307, scopeLine: 461, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !1314)
!1304 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/slice.rs", directory: "", checksumkind: CSK_MD5, checksum: "64e057bae5616bdde3ca3d90c2f7a63d")
!1305 = !DINamespace(name: "{impl#0}", scope: !1306)
!1306 = !DINamespace(name: "slice", scope: !35)
!1307 = !DISubroutineType(types: !1308)
!1308 = !{!312, !1309}
!1309 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[&str], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !1310, templateParams: !23, identifier: "defec7b027d05daf380ef3d80761df7c")
!1310 = !{!1311, !1313}
!1311 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1309, file: !2, baseType: !1312, size: 64, align: 64)
!1312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!1313 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1309, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1314 = !{!1315}
!1315 = !DILocalVariable(name: "self", arg: 1, scope: !1303, file: !1304, line: 461, type: !1309)
!1316 = !DILocation(line: 461, column: 35, scope: !1303)
!1317 = !DILocation(line: 463, column: 9, scope: !1303)
!1318 = !DILocation(line: 464, column: 6, scope: !1303)
!1319 = distinct !DISubprogram(name: "into_vec<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc5slice4hack8into_vec17h299600984cb6c106E", scope: !1320, file: !1304, line: 100, type: !1307, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !1321)
!1320 = !DINamespace(name: "hack", scope: !1306)
!1321 = !{!1322, !1323, !1325, !1331}
!1322 = !DILocalVariable(name: "b", arg: 1, scope: !1319, file: !1304, line: 100, type: !1309)
!1323 = !DILocalVariable(name: "len", scope: !1324, file: !1304, line: 102, type: !9, align: 8)
!1324 = distinct !DILexicalBlock(scope: !1319, file: !1304, line: 102, column: 13)
!1325 = !DILocalVariable(name: "b", scope: !1326, file: !1304, line: 103, type: !1327, align: 8)
!1326 = distinct !DILexicalBlock(scope: !1324, file: !1304, line: 103, column: 13)
!1327 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [&str]", file: !2, size: 128, align: 64, elements: !1328, templateParams: !23, identifier: "a410032790c9a2ab97f83368583dedf")
!1328 = !{!1329, !1330}
!1329 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1327, file: !2, baseType: !1312, size: 64, align: 64)
!1330 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1327, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1331 = !DILocalVariable(name: "alloc", scope: !1326, file: !1304, line: 103, type: !66, align: 1)
!1332 = !DILocation(line: 100, column: 38, scope: !1319)
!1333 = !DILocalVariable(name: "b", arg: 1, scope: !1334, file: !456, line: 1103, type: !1309)
!1334 = distinct !DISubprogram(name: "into_raw_with_allocator<[&str], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h7fa37c9e5bb6f934E", scope: !458, file: !456, line: 1103, type: !1335, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !1341)
!1335 = !DISubroutineType(types: !1336)
!1336 = !{!1337, !1309}
!1337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [&str], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !1338, templateParams: !23, identifier: "76369e368caf7cb97d59228b6e6c6d00")
!1338 = !{!1339, !1340}
!1339 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1337, file: !2, baseType: !1327, size: 128, align: 64)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1337, file: !2, baseType: !66, align: 8, offset: 128)
!1341 = !{!1333, !1342, !1356}
!1342 = !DILocalVariable(name: "leaked", scope: !1343, file: !456, line: 1104, type: !1344, align: 8)
!1343 = distinct !DILexicalBlock(scope: !1334, file: !456, line: 1104, column: 9)
!1344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[&str]>", scope: !48, file: !2, size: 128, align: 64, elements: !1345, templateParams: !329, identifier: "1f21f26b8a301906f4451af06b79a1e5")
!1345 = !{!1346, !1354}
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1344, file: !2, baseType: !1347, size: 128, align: 64)
!1347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[&str]>", scope: !54, file: !2, size: 128, align: 64, elements: !1348, templateParams: !329, identifier: "dc2191fb5a4180cb99e9b560ff4d6e81")
!1348 = !{!1349}
!1349 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1347, file: !2, baseType: !1350, size: 128, align: 64)
!1350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [&str]", file: !2, size: 128, align: 64, elements: !1351, templateParams: !23, identifier: "856272d08ade3b42cb28f92506b00563")
!1351 = !{!1352, !1353}
!1352 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1350, file: !2, baseType: !1312, size: 64, align: 64)
!1353 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1350, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1354 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1344, file: !2, baseType: !1355, align: 8)
!1355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[&str]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !329, identifier: "20ba4a9663f4e1e62ff42ec0b1b8b88b")
!1356 = !DILocalVariable(name: "alloc", scope: !1343, file: !456, line: 1104, type: !66, align: 1)
!1357 = !DILocation(line: 1103, column: 36, scope: !1334, inlinedAt: !1358)
!1358 = !DILocation(line: 103, column: 30, scope: !1324)
!1359 = !DILocalVariable(name: "b", arg: 1, scope: !1360, file: !456, line: 1115, type: !1309)
!1360 = distinct !DISubprogram(name: "into_unique<[&str], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h9c7265bc98be3a43E", scope: !458, file: !456, line: 1115, type: !1361, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !1367)
!1361 = !DISubroutineType(types: !1362)
!1362 = !{!1363, !1309}
!1363 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[&str]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !1364, templateParams: !23, identifier: "d6dd8183032fa5665b0919f2a74270df")
!1364 = !{!1365, !1366}
!1365 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1363, file: !2, baseType: !1344, size: 128, align: 64)
!1366 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1363, file: !2, baseType: !66, align: 8, offset: 128)
!1367 = !{!1359, !1368}
!1368 = !DILocalVariable(name: "alloc", scope: !1369, file: !456, line: 1121, type: !66, align: 1)
!1369 = distinct !DILexicalBlock(scope: !1360, file: !456, line: 1121, column: 9)
!1370 = !DILocation(line: 1115, column: 24, scope: !1360, inlinedAt: !1371)
!1371 = !DILocation(line: 1104, column: 31, scope: !1334, inlinedAt: !1358)
!1372 = !DILocalVariable(name: "src", scope: !1373, file: !273, line: 1146, type: !514, align: 8)
!1373 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hb3fec774e288ea76E", scope: !49, file: !273, line: 1146, type: !508, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !512, retainedNodes: !1374)
!1374 = !{!1372}
!1375 = !DILocation(line: 1146, column: 29, scope: !1373, inlinedAt: !1376)
!1376 = !DILocation(line: 1121, column: 30, scope: !1360, inlinedAt: !1371)
!1377 = !DILocalVariable(name: "b", arg: 1, scope: !1378, file: !456, line: 1174, type: !1309)
!1378 = distinct !DISubprogram(name: "leak<[&str], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hf0b14a50998167a8E", scope: !458, file: !456, line: 1174, type: !1379, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !1385)
!1379 = !DISubroutineType(types: !1380)
!1380 = !{!1381, !1309}
!1381 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [&str]", file: !2, size: 128, align: 64, elements: !1382, templateParams: !23, identifier: "500d6d25897a969f1168d42069388f39")
!1382 = !{!1383, !1384}
!1383 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1381, file: !2, baseType: !1312, size: 64, align: 64)
!1384 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1381, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1385 = !{!1377}
!1386 = !DILocation(line: 1174, column: 21, scope: !1378, inlinedAt: !1387)
!1387 = !DILocation(line: 1122, column: 23, scope: !1369, inlinedAt: !1371)
!1388 = !DILocalVariable(name: "value", arg: 1, scope: !1389, file: !535, line: 70, type: !1309)
!1389 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[&str], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hca2197c55cc32523E", scope: !1390, file: !535, line: 70, type: !1395, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1393, declaration: !1397, retainedNodes: !1398)
!1390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[&str], alloc::alloc::Global>>", scope: !527, file: !2, size: 128, align: 64, elements: !1391, templateParams: !1393, identifier: "b80a8a9a733640cd6c82124ff7180086")
!1391 = !{!1392}
!1392 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1390, file: !2, baseType: !1309, size: 128, align: 64)
!1393 = !{!1394}
!1394 = !DITemplateTypeParameter(name: "T", type: !1309)
!1395 = !DISubroutineType(types: !1396)
!1396 = !{!1390, !1309}
!1397 = !DISubprogram(name: "new<alloc::boxed::Box<[&str], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hca2197c55cc32523E", scope: !1390, file: !535, line: 70, type: !1395, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1393)
!1398 = !{!1388}
!1399 = !DILocation(line: 70, column: 22, scope: !1389, inlinedAt: !1400)
!1400 = !DILocation(line: 1178, column: 24, scope: !1378, inlinedAt: !1387)
!1401 = !DILocation(line: 103, column: 21, scope: !1326)
!1402 = !DILocation(line: 1104, column: 22, scope: !1343, inlinedAt: !1358)
!1403 = !DILocation(line: 1121, column: 13, scope: !1369, inlinedAt: !1371)
!1404 = !DILocalVariable(name: "alloc", arg: 4, scope: !1405, file: !1406, line: 783, type: !66)
!1405 = distinct !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hcf656e5a36ca2e64E", scope: !312, file: !1406, line: 783, type: !1407, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !1410, retainedNodes: !1411)
!1406 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!1407 = !DISubroutineType(types: !1408)
!1408 = !{!312, !1409, !9, !9, !66}
!1409 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut &str", baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!1410 = !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hcf656e5a36ca2e64E", scope: !312, file: !1406, line: 783, type: !1407, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!1411 = !{!1412, !1413, !1414, !1404}
!1412 = !DILocalVariable(name: "ptr", arg: 1, scope: !1405, file: !1406, line: 783, type: !1409)
!1413 = !DILocalVariable(name: "length", arg: 2, scope: !1405, file: !1406, line: 783, type: !9)
!1414 = !DILocalVariable(name: "capacity", arg: 3, scope: !1405, file: !1406, line: 783, type: !9)
!1415 = !DILocation(line: 783, column: 82, scope: !1405, inlinedAt: !1416)
!1416 = !DILocation(line: 104, column: 13, scope: !1326)
!1417 = !DILocalVariable(name: "alloc", arg: 3, scope: !1418, file: !1419, line: 214, type: !66)
!1418 = distinct !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h828f452d9fa06153E", scope: !315, file: !1419, line: 214, type: !1420, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !1422, retainedNodes: !1423)
!1419 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!1420 = !DISubroutineType(types: !1421)
!1421 = !{!315, !1409, !9, !66}
!1422 = !DISubprogram(name: "from_raw_parts_in<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h828f452d9fa06153E", scope: !315, file: !1419, line: 214, type: !1420, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!1423 = !{!1424, !1425, !1417}
!1424 = !DILocalVariable(name: "ptr", arg: 1, scope: !1418, file: !1419, line: 214, type: !1409)
!1425 = !DILocalVariable(name: "capacity", arg: 2, scope: !1418, file: !1419, line: 214, type: !9)
!1426 = !DILocation(line: 214, column: 67, scope: !1418, inlinedAt: !1427)
!1427 = !DILocation(line: 784, column: 29, scope: !1405, inlinedAt: !1416)
!1428 = !DILocalVariable(name: "self", arg: 1, scope: !1429, file: !535, line: 152, type: !1435)
!1429 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[&str], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h29f7be8194764a08E", scope: !545, file: !535, line: 152, type: !1430, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1393, retainedNodes: !1434)
!1430 = !DISubroutineType(types: !1431)
!1431 = !{!1432, !1433}
!1432 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[&str], alloc::alloc::Global>", baseType: !1309, size: 64, align: 64, dwarfAddressSpace: 0)
!1433 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[&str], alloc::alloc::Global>>", baseType: !1390, size: 64, align: 64, dwarfAddressSpace: 0)
!1434 = !{!1428}
!1435 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[&str], alloc::alloc::Global>>", baseType: !1390, size: 64, align: 64, dwarfAddressSpace: 0)
!1436 = !DILocation(line: 152, column: 14, scope: !1429, inlinedAt: !1400)
!1437 = !DILocalVariable(name: "self", scope: !1438, file: !587, line: 106, type: !1344, align: 8)
!1438 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbe9fe1ebedc604bbE", scope: !1344, file: !587, line: 106, type: !1439, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1441, retainedNodes: !1442)
!1439 = !DISubroutineType(types: !1440)
!1440 = !{!1327, !1344}
!1441 = !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbe9fe1ebedc604bbE", scope: !1344, file: !587, line: 106, type: !1439, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!1442 = !{!1437}
!1443 = !DILocation(line: 106, column: 25, scope: !1438, inlinedAt: !1444)
!1444 = !DILocation(line: 1178, column: 52, scope: !1378, inlinedAt: !1387)
!1445 = !DILocation(line: 1104, column: 14, scope: !1343, inlinedAt: !1358)
!1446 = !DILocalVariable(name: "pointer", arg: 1, scope: !1447, file: !587, line: 194, type: !1347)
!1447 = distinct !DISubprogram(name: "from<[&str]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h6fcc5acd66a8e391E", scope: !597, file: !587, line: 194, type: !1448, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !1450)
!1448 = !DISubroutineType(types: !1449)
!1449 = !{!1344, !1347}
!1450 = !{!1446}
!1451 = !DILocation(line: 194, column: 13, scope: !1447, inlinedAt: !1452)
!1452 = !DILocation(line: 184, column: 9, scope: !1453, inlinedAt: !1458)
!1453 = distinct !DISubprogram(name: "from<[&str]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h8201da55d6b2061fE", scope: !604, file: !587, line: 183, type: !1454, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !1456)
!1454 = !DISubroutineType(types: !1455)
!1455 = !{!1344, !1381}
!1456 = !{!1457}
!1457 = !DILocalVariable(name: "reference", arg: 1, scope: !1453, file: !587, line: 183, type: !1327)
!1458 = !DILocation(line: 1122, column: 10, scope: !1369, inlinedAt: !1371)
!1459 = !DILocalVariable(name: "self", scope: !1460, file: !587, line: 106, type: !1344, align: 8)
!1460 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbe9fe1ebedc604bbE", scope: !1344, file: !587, line: 106, type: !1439, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1441, retainedNodes: !1461)
!1461 = !{!1459}
!1462 = !DILocation(line: 106, column: 25, scope: !1460, inlinedAt: !1463)
!1463 = !DILocation(line: 1105, column: 17, scope: !1343, inlinedAt: !1358)
!1464 = !DILocalVariable(name: "self", arg: 1, scope: !1465, file: !617, line: 325, type: !1347)
!1465 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1d1816218fab1cd0E", scope: !1347, file: !617, line: 325, type: !1466, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1468, retainedNodes: !1469)
!1466 = !DISubroutineType(types: !1467)
!1467 = !{!1327, !1347}
!1468 = !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1d1816218fab1cd0E", scope: !1347, file: !617, line: 325, type: !1466, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!1469 = !{!1464}
!1470 = !DILocation(line: 325, column: 25, scope: !1465, inlinedAt: !1471)
!1471 = !DILocation(line: 107, column: 22, scope: !1460, inlinedAt: !1463)
!1472 = !DILocation(line: 102, column: 23, scope: !1319)
!1473 = !DILocation(line: 102, column: 17, scope: !1324)
!1474 = !DILocation(line: 783, column: 50, scope: !1405, inlinedAt: !1416)
!1475 = !DILocation(line: 783, column: 65, scope: !1405, inlinedAt: !1416)
!1476 = !DILocation(line: 214, column: 50, scope: !1418, inlinedAt: !1427)
!1477 = !DILocation(line: 71, column: 9, scope: !1389, inlinedAt: !1400)
!1478 = !DILocalVariable(name: "self", arg: 1, scope: !1479, file: !617, line: 325, type: !1347)
!1479 = distinct !DISubprogram(name: "as_ptr<[&str]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1d1816218fab1cd0E", scope: !1347, file: !617, line: 325, type: !1466, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1468, retainedNodes: !1480)
!1480 = !{!1478}
!1481 = !DILocation(line: 325, column: 25, scope: !1479, inlinedAt: !1482)
!1482 = !DILocation(line: 107, column: 22, scope: !1438, inlinedAt: !1444)
!1483 = !DILocation(line: 326, column: 9, scope: !1479, inlinedAt: !1482)
!1484 = !DILocation(line: 183, column: 13, scope: !1453, inlinedAt: !1458)
!1485 = !DILocalVariable(name: "reference", arg: 1, scope: !1486, file: !617, line: 809, type: !1327)
!1486 = distinct !DISubprogram(name: "from<[&str]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h57989af3a01b2b95E", scope: !647, file: !617, line: 809, type: !1487, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !1489)
!1487 = !DISubroutineType(types: !1488)
!1488 = !{!1347, !1381}
!1489 = !{!1485}
!1490 = !DILocation(line: 809, column: 13, scope: !1486, inlinedAt: !1491)
!1491 = !DILocation(line: 184, column: 20, scope: !1453, inlinedAt: !1458)
!1492 = !DILocation(line: 811, column: 18, scope: !1486, inlinedAt: !1491)
!1493 = !DILocation(line: 326, column: 9, scope: !1465, inlinedAt: !1471)
!1494 = !DILocation(line: 103, column: 18, scope: !1326)
!1495 = !DILocation(line: 104, column: 36, scope: !1326)
!1496 = !DILocation(line: 783, column: 37, scope: !1405, inlinedAt: !1416)
!1497 = !DILocation(line: 214, column: 37, scope: !1418, inlinedAt: !1427)
!1498 = !DILocalVariable(name: "ptr", arg: 1, scope: !1499, file: !587, line: 88, type: !1409)
!1499 = distinct !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc426111a40c245fdE", scope: !318, file: !587, line: 88, type: !1500, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1502, retainedNodes: !1503)
!1500 = !DISubroutineType(types: !1501)
!1501 = !{!318, !1409}
!1502 = !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc426111a40c245fdE", scope: !318, file: !587, line: 88, type: !1500, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!1503 = !{!1498}
!1504 = !DILocation(line: 88, column: 39, scope: !1499, inlinedAt: !1505)
!1505 = !DILocation(line: 215, column: 30, scope: !1418, inlinedAt: !1427)
!1506 = !DILocalVariable(name: "ptr", arg: 1, scope: !1507, file: !617, line: 197, type: !1409)
!1507 = distinct !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a2db5bc2046519dE", scope: !321, file: !617, line: 197, type: !1508, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1510, retainedNodes: !1511)
!1508 = !DISubroutineType(types: !1509)
!1509 = !{!321, !1409}
!1510 = !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a2db5bc2046519dE", scope: !321, file: !617, line: 197, type: !1508, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!1511 = !{!1506}
!1512 = !DILocation(line: 197, column: 39, scope: !1507, inlinedAt: !1513)
!1513 = !DILocation(line: 90, column: 36, scope: !1499, inlinedAt: !1505)
!1514 = !DILocalVariable(name: "ptr", arg: 1, scope: !1515, file: !617, line: 200, type: !1409)
!1515 = !DILexicalBlockFile(scope: !1516, file: !617, discriminator: 0)
!1516 = distinct !DISubprogram(name: "runtime<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfc5e8f1b7fb073caE", scope: !820, file: !729, line: 2507, type: !1517, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !1519)
!1517 = !DISubroutineType(types: !1518)
!1518 = !{null, !1409}
!1519 = !{!1514}
!1520 = !DILocation(line: 200, column: 13, scope: !1515, inlinedAt: !1521)
!1521 = !DILocation(line: 2519, column: 13, scope: !1522, inlinedAt: !1513)
!1522 = !DILexicalBlockFile(scope: !1507, file: !729, discriminator: 0)
!1523 = !DILocalVariable(name: "self", arg: 1, scope: !1524, file: !800, line: 34, type: !1409)
!1524 = distinct !DISubprogram(name: "is_null<&str>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17had9b4b5e2ab9ce81E", scope: !830, file: !800, line: 34, type: !1525, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !1527)
!1525 = !DISubroutineType(types: !1526)
!1526 = !{!747, !1409}
!1527 = !{!1523}
!1528 = !DILocation(line: 34, column: 26, scope: !1524, inlinedAt: !1529)
!1529 = !DILocation(line: 200, column: 138, scope: !1515, inlinedAt: !1521)
!1530 = !DILocation(line: 201, column: 13, scope: !1507, inlinedAt: !1513)
!1531 = !DILocation(line: 90, column: 18, scope: !1499, inlinedAt: !1505)
!1532 = !DILocation(line: 215, column: 9, scope: !1418, inlinedAt: !1427)
!1533 = !DILocation(line: 784, column: 18, scope: !1405, inlinedAt: !1416)
!1534 = !DILocation(line: 106, column: 6, scope: !1319)
!1535 = distinct !DISubprogram(name: "current_memory<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE", scope: !315, file: !1419, line: 239, type: !1536, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !1556, retainedNodes: !1557)
!1536 = !DISubroutineType(types: !1537)
!1537 = !{!1538, !1555}
!1538 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !922, file: !2, size: 192, align: 64, elements: !1539, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!1539 = !{!1540}
!1540 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1538, file: !2, size: 192, align: 64, elements: !1541, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !1554)
!1541 = !{!1542, !1550}
!1542 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !1540, file: !2, baseType: !1543, size: 192, align: 64, extraData: i128 0)
!1543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !1538, file: !2, size: 192, align: 64, elements: !23, templateParams: !1544, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!1544 = !{!1545}
!1545 = !DITemplateTypeParameter(name: "T", type: !1546)
!1546 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !1547, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!1547 = !{!1548, !1549}
!1548 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1546, file: !2, baseType: !53, size: 64, align: 64)
!1549 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1546, file: !2, baseType: !666, size: 128, align: 64, offset: 64)
!1550 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !1540, file: !2, baseType: !1551, size: 192, align: 64)
!1551 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !1538, file: !2, size: 192, align: 64, elements: !1552, templateParams: !1544, identifier: "f170977a7efbc917ea4f74f876590a03")
!1552 = !{!1553}
!1553 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1551, file: !2, baseType: !1546, size: 192, align: 64)
!1554 = !DIDerivedType(tag: DW_TAG_member, scope: !1538, file: !2, baseType: !82, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!1555 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<&str, alloc::alloc::Global>", baseType: !315, size: 64, align: 64, dwarfAddressSpace: 0)
!1556 = !DISubprogram(name: "current_memory<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hb8fd3b3786c47b6aE", scope: !315, file: !1419, line: 239, type: !1536, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!1557 = !{!1558, !1559, !1561, !1563}
!1558 = !DILocalVariable(name: "self", arg: 1, scope: !1535, file: !1419, line: 239, type: !1555)
!1559 = !DILocalVariable(name: "align", scope: !1560, file: !1419, line: 249, type: !9, align: 8)
!1560 = distinct !DILexicalBlock(scope: !1535, file: !1419, line: 249, column: 17)
!1561 = !DILocalVariable(name: "size", scope: !1562, file: !1419, line: 250, type: !9, align: 8)
!1562 = distinct !DILexicalBlock(scope: !1560, file: !1419, line: 250, column: 17)
!1563 = !DILocalVariable(name: "layout", scope: !1564, file: !1419, line: 251, type: !666, align: 8)
!1564 = distinct !DILexicalBlock(scope: !1562, file: !1419, line: 251, column: 17)
!1565 = !DILocation(line: 239, column: 23, scope: !1535)
!1566 = !DILocation(line: 251, column: 21, scope: !1564)
!1567 = !DILocalVariable(name: "self", arg: 1, scope: !1568, file: !617, line: 325, type: !53)
!1568 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1569)
!1569 = !{!1567}
!1570 = !DILocation(line: 325, column: 25, scope: !1568, inlinedAt: !1571)
!1571 = !DILocation(line: 142, column: 60, scope: !1572, inlinedAt: !1580)
!1572 = distinct !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h450c69cb43a2d91aE", scope: !318, file: !587, line: 139, type: !1573, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1576, declaration: !1575, retainedNodes: !1578)
!1573 = !DISubroutineType(types: !1574)
!1574 = !{!47, !318}
!1575 = !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h450c69cb43a2d91aE", scope: !318, file: !587, line: 139, type: !1573, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1576)
!1576 = !{!330, !1577}
!1577 = !DITemplateTypeParameter(name: "U", type: !58)
!1578 = !{!1579}
!1579 = !DILocalVariable(name: "self", scope: !1572, file: !587, line: 139, type: !318, align: 8)
!1580 = !DILocation(line: 252, column: 32, scope: !1564)
!1581 = !DILocalVariable(name: "self", scope: !1582, file: !1002, line: 715, type: !47, align: 8)
!1582 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17hf14d707d6a8432e0E", scope: !1583, file: !1002, line: 715, type: !1584, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1587, retainedNodes: !1586)
!1583 = !DINamespace(name: "{impl#3}", scope: !865)
!1584 = !DISubroutineType(types: !1585)
!1585 = !{!53, !47}
!1586 = !{!1581}
!1587 = !{!1588, !1589}
!1588 = !DITemplateTypeParameter(name: "T", type: !47)
!1589 = !DITemplateTypeParameter(name: "U", type: !53)
!1590 = !DILocation(line: 715, column: 13, scope: !1582, inlinedAt: !1591)
!1591 = !DILocation(line: 252, column: 39, scope: !1564)
!1592 = !DILocalVariable(name: "unique", scope: !1593, file: !617, line: 796, type: !47, align: 8)
!1593 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0f9b04ee05d6b80bE", scope: !1594, file: !617, line: 796, type: !1584, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1595)
!1594 = !DINamespace(name: "{impl#16}", scope: !54)
!1595 = !{!1592}
!1596 = !DILocation(line: 796, column: 13, scope: !1593, inlinedAt: !1597)
!1597 = !DILocation(line: 716, column: 9, scope: !1582, inlinedAt: !1591)
!1598 = !DILocalVariable(name: "self", scope: !1599, file: !587, line: 106, type: !47, align: 8)
!1599 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !587, line: 106, type: !1600, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1602, retainedNodes: !1603)
!1600 = !DISubroutineType(types: !1601)
!1601 = !{!660, !47}
!1602 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !587, line: 106, type: !1600, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1603 = !{!1598}
!1604 = !DILocation(line: 106, column: 25, scope: !1599, inlinedAt: !1605)
!1605 = !DILocation(line: 799, column: 48, scope: !1593, inlinedAt: !1597)
!1606 = !DILocalVariable(name: "self", arg: 1, scope: !1607, file: !617, line: 325, type: !53)
!1607 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1608)
!1608 = !{!1606}
!1609 = !DILocation(line: 325, column: 25, scope: !1607, inlinedAt: !1610)
!1610 = !DILocation(line: 107, column: 22, scope: !1599, inlinedAt: !1605)
!1611 = !DILocation(line: 139, column: 26, scope: !1572, inlinedAt: !1580)
!1612 = !DILocation(line: 240, column: 12, scope: !1535)
!1613 = !DILocation(line: 240, column: 25, scope: !1535)
!1614 = !{i8 0, i8 2}
!1615 = !DILocation(line: 466, column: 5, scope: !1616, inlinedAt: !1620)
!1616 = distinct !DISubprogram(name: "align_of<&str>", linkageName: "_ZN4core3mem8align_of17h751cd181c002f308E", scope: !528, file: !1617, line: 465, type: !1618, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !23)
!1617 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1618 = !DISubroutineType(types: !1619)
!1619 = !{!9}
!1620 = !DILocation(line: 249, column: 29, scope: !1535)
!1621 = !DILocation(line: 249, column: 21, scope: !1560)
!1622 = !DILocalVariable(name: "align", arg: 2, scope: !1623, file: !707, line: 118, type: !9)
!1623 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !666, file: !707, line: 118, type: !708, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !710, retainedNodes: !1624)
!1624 = !{!1625, !1622}
!1625 = !DILocalVariable(name: "size", arg: 1, scope: !1623, file: !707, line: 118, type: !9)
!1626 = !DILocation(line: 118, column: 64, scope: !1623, inlinedAt: !1627)
!1627 = !DILocation(line: 251, column: 30, scope: !1562)
!1628 = !DILocalVariable(name: "align", arg: 1, scope: !1629, file: !719, line: 77, type: !9)
!1629 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !672, file: !719, line: 77, type: !720, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !722, retainedNodes: !1630)
!1630 = !{!1628}
!1631 = !DILocation(line: 77, column: 39, scope: !1629, inlinedAt: !1632)
!1632 = !DILocation(line: 120, column: 40, scope: !1623, inlinedAt: !1627)
!1633 = !DILocalVariable(name: "align", arg: 1, scope: !1634, file: !719, line: 80, type: !9)
!1634 = !DILexicalBlockFile(scope: !1635, file: !719, discriminator: 0)
!1635 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !730, file: !729, line: 2507, type: !732, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1636)
!1636 = !{!1633}
!1637 = !DILocation(line: 80, column: 13, scope: !1634, inlinedAt: !1638)
!1638 = !DILocation(line: 2519, column: 13, scope: !1639, inlinedAt: !1632)
!1639 = !DILexicalBlockFile(scope: !1629, file: !729, discriminator: 0)
!1640 = !DILocalVariable(name: "self", arg: 1, scope: !1641, file: !740, line: 1267, type: !9)
!1641 = !DILexicalBlockFile(scope: !1642, file: !740, discriminator: 0)
!1642 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !743, file: !742, line: 2169, type: !745, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1643)
!1643 = !{!1640}
!1644 = !DILocation(line: 1267, column: 5, scope: !1641, inlinedAt: !1645)
!1645 = !DILocation(line: 82, column: 41, scope: !1634, inlinedAt: !1638)
!1646 = !DILocalVariable(name: "self", arg: 1, scope: !1647, file: !740, line: 1267, type: !9)
!1647 = !DILexicalBlockFile(scope: !1648, file: !740, discriminator: 0)
!1648 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !743, file: !742, line: 106, type: !754, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1649)
!1649 = !{!1646}
!1650 = !DILocation(line: 1267, column: 5, scope: !1647, inlinedAt: !1651)
!1651 = !DILocation(line: 2170, column: 18, scope: !1642, inlinedAt: !1645)
!1652 = !DILocation(line: 313, column: 5, scope: !1653, inlinedAt: !1654)
!1653 = distinct !DISubprogram(name: "size_of<&str>", linkageName: "_ZN4core3mem7size_of17h95e942d2c5e07902E", scope: !528, file: !1617, line: 312, type: !1618, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !23)
!1654 = !DILocation(line: 250, column: 28, scope: !1560)
!1655 = !DILocalVariable(name: "self", arg: 1, scope: !1656, file: !740, line: 1267, type: !9)
!1656 = !DILexicalBlockFile(scope: !1657, file: !740, discriminator: 0)
!1657 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !743, file: !742, line: 601, type: !1658, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1660)
!1658 = !DISubroutineType(types: !1659)
!1659 = !{!9, !9, !9}
!1660 = !{!1655, !1661}
!1661 = !DILocalVariable(name: "rhs", arg: 2, scope: !1656, file: !740, line: 1267, type: !9)
!1662 = !DILocation(line: 1267, column: 5, scope: !1656, inlinedAt: !1663)
!1663 = !DILocation(line: 250, column: 48, scope: !1560)
!1664 = !DILocation(line: 250, column: 62, scope: !1560)
!1665 = !DILocation(line: 250, column: 21, scope: !1562)
!1666 = !DILocation(line: 118, column: 51, scope: !1623, inlinedAt: !1627)
!1667 = !DILocation(line: 120, column: 18, scope: !1623, inlinedAt: !1627)
!1668 = !DILocation(line: 252, column: 23, scope: !1564)
!1669 = !DILocalVariable(name: "self", arg: 1, scope: !1670, file: !617, line: 448, type: !321)
!1670 = distinct !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h67fdc93d2ad9d9f8E", scope: !321, file: !617, line: 448, type: !1671, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1576, declaration: !1673, retainedNodes: !1674)
!1671 = !DISubroutineType(types: !1672)
!1672 = !{!53, !321}
!1673 = !DISubprogram(name: "cast<&str, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h67fdc93d2ad9d9f8E", scope: !321, file: !617, line: 448, type: !1671, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1576)
!1674 = !{!1669}
!1675 = !DILocation(line: 448, column: 26, scope: !1670, inlinedAt: !1676)
!1676 = !DILocation(line: 142, column: 53, scope: !1572, inlinedAt: !1580)
!1677 = !DILocalVariable(name: "self", arg: 1, scope: !1678, file: !617, line: 325, type: !321)
!1678 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1681, retainedNodes: !1682)
!1679 = !DISubroutineType(types: !1680)
!1680 = !{!1409, !321}
!1681 = !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!1682 = !{!1677}
!1683 = !DILocation(line: 325, column: 25, scope: !1678, inlinedAt: !1684)
!1684 = !DILocation(line: 450, column: 46, scope: !1670, inlinedAt: !1676)
!1685 = !DILocation(line: 450, column: 41, scope: !1670, inlinedAt: !1676)
!1686 = !DILocalVariable(name: "ptr", arg: 1, scope: !1687, file: !617, line: 197, type: !660)
!1687 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1688)
!1688 = !{!1686}
!1689 = !DILocation(line: 197, column: 39, scope: !1687, inlinedAt: !1690)
!1690 = !DILocation(line: 450, column: 18, scope: !1670, inlinedAt: !1676)
!1691 = !DILocalVariable(name: "ptr", arg: 1, scope: !1692, file: !617, line: 200, type: !660)
!1692 = !DILexicalBlockFile(scope: !1693, file: !617, discriminator: 0)
!1693 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1694)
!1694 = !{!1691}
!1695 = !DILocation(line: 200, column: 13, scope: !1692, inlinedAt: !1696)
!1696 = !DILocation(line: 2519, column: 13, scope: !1697, inlinedAt: !1690)
!1697 = !DILexicalBlockFile(scope: !1687, file: !729, discriminator: 0)
!1698 = !DILocalVariable(name: "self", arg: 1, scope: !1699, file: !800, line: 34, type: !660)
!1699 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1700)
!1700 = !{!1698}
!1701 = !DILocation(line: 34, column: 26, scope: !1699, inlinedAt: !1702)
!1702 = !DILocation(line: 200, column: 138, scope: !1692, inlinedAt: !1696)
!1703 = !DILocation(line: 201, column: 13, scope: !1687, inlinedAt: !1690)
!1704 = !DILocation(line: 326, column: 9, scope: !1568, inlinedAt: !1571)
!1705 = !DILocalVariable(name: "ptr", arg: 1, scope: !1706, file: !587, line: 88, type: !660)
!1706 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !587, line: 88, type: !1707, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1709, retainedNodes: !1710)
!1707 = !DISubroutineType(types: !1708)
!1708 = !{!47, !660}
!1709 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !587, line: 88, type: !1707, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1710 = !{!1705}
!1711 = !DILocation(line: 88, column: 39, scope: !1706, inlinedAt: !1712)
!1712 = !DILocation(line: 142, column: 18, scope: !1572, inlinedAt: !1580)
!1713 = !DILocalVariable(name: "ptr", arg: 1, scope: !1714, file: !617, line: 197, type: !660)
!1714 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1715)
!1715 = !{!1713}
!1716 = !DILocation(line: 197, column: 39, scope: !1714, inlinedAt: !1717)
!1717 = !DILocation(line: 90, column: 36, scope: !1706, inlinedAt: !1712)
!1718 = !DILocalVariable(name: "ptr", arg: 1, scope: !1719, file: !617, line: 200, type: !660)
!1719 = !DILexicalBlockFile(scope: !1720, file: !617, discriminator: 0)
!1720 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1721)
!1721 = !{!1718}
!1722 = !DILocation(line: 200, column: 13, scope: !1719, inlinedAt: !1723)
!1723 = !DILocation(line: 2519, column: 13, scope: !1724, inlinedAt: !1717)
!1724 = !DILexicalBlockFile(scope: !1714, file: !729, discriminator: 0)
!1725 = !DILocalVariable(name: "self", arg: 1, scope: !1726, file: !800, line: 34, type: !660)
!1726 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1727)
!1727 = !{!1725}
!1728 = !DILocation(line: 34, column: 26, scope: !1726, inlinedAt: !1729)
!1729 = !DILocation(line: 200, column: 138, scope: !1719, inlinedAt: !1723)
!1730 = !DILocation(line: 201, column: 13, scope: !1714, inlinedAt: !1717)
!1731 = !DILocation(line: 326, column: 9, scope: !1607, inlinedAt: !1610)
!1732 = !DILocalVariable(name: "ptr", arg: 1, scope: !1733, file: !617, line: 197, type: !660)
!1733 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1734)
!1734 = !{!1732}
!1735 = !DILocation(line: 197, column: 39, scope: !1733, inlinedAt: !1736)
!1736 = !DILocation(line: 799, column: 18, scope: !1593, inlinedAt: !1597)
!1737 = !DILocalVariable(name: "ptr", arg: 1, scope: !1738, file: !617, line: 200, type: !660)
!1738 = !DILexicalBlockFile(scope: !1739, file: !617, discriminator: 0)
!1739 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1740)
!1740 = !{!1737}
!1741 = !DILocation(line: 200, column: 13, scope: !1738, inlinedAt: !1742)
!1742 = !DILocation(line: 2519, column: 13, scope: !1743, inlinedAt: !1736)
!1743 = !DILexicalBlockFile(scope: !1733, file: !729, discriminator: 0)
!1744 = !DILocalVariable(name: "self", arg: 1, scope: !1745, file: !800, line: 34, type: !660)
!1745 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1746)
!1746 = !{!1744}
!1747 = !DILocation(line: 34, column: 26, scope: !1745, inlinedAt: !1748)
!1748 = !DILocation(line: 200, column: 138, scope: !1738, inlinedAt: !1742)
!1749 = !DILocation(line: 201, column: 13, scope: !1733, inlinedAt: !1736)
!1750 = !DILocation(line: 252, column: 22, scope: !1564)
!1751 = !DILocation(line: 252, column: 17, scope: !1564)
!1752 = !DILocation(line: 240, column: 9, scope: !1535)
!1753 = !DILocation(line: 241, column: 13, scope: !1535)
!1754 = !DILocation(line: 255, column: 6, scope: !1535)
!1755 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E", scope: !43, file: !1419, line: 239, type: !1756, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1759, retainedNodes: !1760)
!1756 = !DISubroutineType(types: !1757)
!1757 = !{!1538, !1758}
!1758 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1759 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hf7a7aab37155aaa1E", scope: !43, file: !1419, line: 239, type: !1756, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1760 = !{!1761, !1762, !1764, !1766}
!1761 = !DILocalVariable(name: "self", arg: 1, scope: !1755, file: !1419, line: 239, type: !1758)
!1762 = !DILocalVariable(name: "align", scope: !1763, file: !1419, line: 249, type: !9, align: 8)
!1763 = distinct !DILexicalBlock(scope: !1755, file: !1419, line: 249, column: 17)
!1764 = !DILocalVariable(name: "size", scope: !1765, file: !1419, line: 250, type: !9, align: 8)
!1765 = distinct !DILexicalBlock(scope: !1763, file: !1419, line: 250, column: 17)
!1766 = !DILocalVariable(name: "layout", scope: !1767, file: !1419, line: 251, type: !666, align: 8)
!1767 = distinct !DILexicalBlock(scope: !1765, file: !1419, line: 251, column: 17)
!1768 = !DILocation(line: 239, column: 23, scope: !1755)
!1769 = !DILocation(line: 251, column: 21, scope: !1767)
!1770 = !DILocalVariable(name: "self", arg: 1, scope: !1771, file: !617, line: 325, type: !53)
!1771 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1772)
!1772 = !{!1770}
!1773 = !DILocation(line: 325, column: 25, scope: !1771, inlinedAt: !1774)
!1774 = !DILocation(line: 142, column: 60, scope: !1775, inlinedAt: !1782)
!1775 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17heab517e2000892beE", scope: !47, file: !587, line: 139, type: !1776, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1779, declaration: !1778, retainedNodes: !1780)
!1776 = !DISubroutineType(types: !1777)
!1777 = !{!47, !47}
!1778 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17heab517e2000892beE", scope: !47, file: !587, line: 139, type: !1776, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1779)
!1779 = !{!60, !1577}
!1780 = !{!1781}
!1781 = !DILocalVariable(name: "self", scope: !1775, file: !587, line: 139, type: !47, align: 8)
!1782 = !DILocation(line: 252, column: 32, scope: !1767)
!1783 = !DILocalVariable(name: "self", scope: !1784, file: !1002, line: 715, type: !47, align: 8)
!1784 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17hf14d707d6a8432e0E", scope: !1583, file: !1002, line: 715, type: !1584, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1587, retainedNodes: !1785)
!1785 = !{!1783}
!1786 = !DILocation(line: 715, column: 13, scope: !1784, inlinedAt: !1787)
!1787 = !DILocation(line: 252, column: 39, scope: !1767)
!1788 = !DILocalVariable(name: "unique", scope: !1789, file: !617, line: 796, type: !47, align: 8)
!1789 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0f9b04ee05d6b80bE", scope: !1594, file: !617, line: 796, type: !1584, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1790)
!1790 = !{!1788}
!1791 = !DILocation(line: 796, column: 13, scope: !1789, inlinedAt: !1792)
!1792 = !DILocation(line: 716, column: 9, scope: !1784, inlinedAt: !1787)
!1793 = !DILocalVariable(name: "self", scope: !1794, file: !587, line: 106, type: !47, align: 8)
!1794 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !587, line: 106, type: !1600, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1602, retainedNodes: !1795)
!1795 = !{!1793}
!1796 = !DILocation(line: 106, column: 25, scope: !1794, inlinedAt: !1797)
!1797 = !DILocation(line: 799, column: 48, scope: !1789, inlinedAt: !1792)
!1798 = !DILocalVariable(name: "self", arg: 1, scope: !1799, file: !617, line: 325, type: !53)
!1799 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1800)
!1800 = !{!1798}
!1801 = !DILocation(line: 325, column: 25, scope: !1799, inlinedAt: !1802)
!1802 = !DILocation(line: 107, column: 22, scope: !1794, inlinedAt: !1797)
!1803 = !DILocation(line: 139, column: 26, scope: !1775, inlinedAt: !1782)
!1804 = !DILocation(line: 240, column: 12, scope: !1755)
!1805 = !DILocation(line: 240, column: 25, scope: !1755)
!1806 = !DILocation(line: 466, column: 5, scope: !1807, inlinedAt: !1808)
!1807 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h6eea04ada6b4202bE", scope: !528, file: !1617, line: 465, type: !1618, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1808 = !DILocation(line: 249, column: 29, scope: !1755)
!1809 = !DILocation(line: 249, column: 21, scope: !1763)
!1810 = !DILocalVariable(name: "align", arg: 2, scope: !1811, file: !707, line: 118, type: !9)
!1811 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !666, file: !707, line: 118, type: !708, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !710, retainedNodes: !1812)
!1812 = !{!1813, !1810}
!1813 = !DILocalVariable(name: "size", arg: 1, scope: !1811, file: !707, line: 118, type: !9)
!1814 = !DILocation(line: 118, column: 64, scope: !1811, inlinedAt: !1815)
!1815 = !DILocation(line: 251, column: 30, scope: !1765)
!1816 = !DILocalVariable(name: "align", arg: 1, scope: !1817, file: !719, line: 77, type: !9)
!1817 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !672, file: !719, line: 77, type: !720, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !722, retainedNodes: !1818)
!1818 = !{!1816}
!1819 = !DILocation(line: 77, column: 39, scope: !1817, inlinedAt: !1820)
!1820 = !DILocation(line: 120, column: 40, scope: !1811, inlinedAt: !1815)
!1821 = !DILocalVariable(name: "align", arg: 1, scope: !1822, file: !719, line: 80, type: !9)
!1822 = !DILexicalBlockFile(scope: !1823, file: !719, discriminator: 0)
!1823 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !730, file: !729, line: 2507, type: !732, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1824)
!1824 = !{!1821}
!1825 = !DILocation(line: 80, column: 13, scope: !1822, inlinedAt: !1826)
!1826 = !DILocation(line: 2519, column: 13, scope: !1827, inlinedAt: !1820)
!1827 = !DILexicalBlockFile(scope: !1817, file: !729, discriminator: 0)
!1828 = !DILocalVariable(name: "self", arg: 1, scope: !1829, file: !740, line: 1267, type: !9)
!1829 = !DILexicalBlockFile(scope: !1830, file: !740, discriminator: 0)
!1830 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !743, file: !742, line: 2169, type: !745, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1831)
!1831 = !{!1828}
!1832 = !DILocation(line: 1267, column: 5, scope: !1829, inlinedAt: !1833)
!1833 = !DILocation(line: 82, column: 41, scope: !1822, inlinedAt: !1826)
!1834 = !DILocalVariable(name: "self", arg: 1, scope: !1835, file: !740, line: 1267, type: !9)
!1835 = !DILexicalBlockFile(scope: !1836, file: !740, discriminator: 0)
!1836 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !743, file: !742, line: 106, type: !754, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1837)
!1837 = !{!1834}
!1838 = !DILocation(line: 1267, column: 5, scope: !1835, inlinedAt: !1839)
!1839 = !DILocation(line: 2170, column: 18, scope: !1830, inlinedAt: !1833)
!1840 = !DILocation(line: 313, column: 5, scope: !1841, inlinedAt: !1842)
!1841 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h3f9a1f63ee9f3dc4E", scope: !528, file: !1617, line: 312, type: !1618, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1842 = !DILocation(line: 250, column: 28, scope: !1763)
!1843 = !DILocalVariable(name: "self", arg: 1, scope: !1844, file: !740, line: 1267, type: !9)
!1844 = !DILexicalBlockFile(scope: !1845, file: !740, discriminator: 0)
!1845 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !743, file: !742, line: 601, type: !1658, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1846)
!1846 = !{!1843, !1847}
!1847 = !DILocalVariable(name: "rhs", arg: 2, scope: !1844, file: !740, line: 1267, type: !9)
!1848 = !DILocation(line: 1267, column: 5, scope: !1844, inlinedAt: !1849)
!1849 = !DILocation(line: 250, column: 48, scope: !1763)
!1850 = !DILocation(line: 250, column: 62, scope: !1763)
!1851 = !DILocation(line: 250, column: 21, scope: !1765)
!1852 = !DILocation(line: 118, column: 51, scope: !1811, inlinedAt: !1815)
!1853 = !DILocation(line: 120, column: 18, scope: !1811, inlinedAt: !1815)
!1854 = !DILocation(line: 252, column: 23, scope: !1767)
!1855 = !DILocalVariable(name: "self", arg: 1, scope: !1856, file: !617, line: 448, type: !53)
!1856 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h4be74e7e0f0d794dE", scope: !53, file: !617, line: 448, type: !1857, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1779, declaration: !1859, retainedNodes: !1860)
!1857 = !DISubroutineType(types: !1858)
!1858 = !{!53, !53}
!1859 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h4be74e7e0f0d794dE", scope: !53, file: !617, line: 448, type: !1857, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1779)
!1860 = !{!1855}
!1861 = !DILocation(line: 448, column: 26, scope: !1856, inlinedAt: !1862)
!1862 = !DILocation(line: 142, column: 53, scope: !1775, inlinedAt: !1782)
!1863 = !DILocalVariable(name: "self", arg: 1, scope: !1864, file: !617, line: 325, type: !53)
!1864 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1865)
!1865 = !{!1863}
!1866 = !DILocation(line: 325, column: 25, scope: !1864, inlinedAt: !1867)
!1867 = !DILocation(line: 450, column: 46, scope: !1856, inlinedAt: !1862)
!1868 = !DILocation(line: 450, column: 41, scope: !1856, inlinedAt: !1862)
!1869 = !DILocalVariable(name: "ptr", arg: 1, scope: !1870, file: !617, line: 197, type: !660)
!1870 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1871)
!1871 = !{!1869}
!1872 = !DILocation(line: 197, column: 39, scope: !1870, inlinedAt: !1873)
!1873 = !DILocation(line: 450, column: 18, scope: !1856, inlinedAt: !1862)
!1874 = !DILocalVariable(name: "ptr", arg: 1, scope: !1875, file: !617, line: 200, type: !660)
!1875 = !DILexicalBlockFile(scope: !1876, file: !617, discriminator: 0)
!1876 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1877)
!1877 = !{!1874}
!1878 = !DILocation(line: 200, column: 13, scope: !1875, inlinedAt: !1879)
!1879 = !DILocation(line: 2519, column: 13, scope: !1880, inlinedAt: !1873)
!1880 = !DILexicalBlockFile(scope: !1870, file: !729, discriminator: 0)
!1881 = !DILocalVariable(name: "self", arg: 1, scope: !1882, file: !800, line: 34, type: !660)
!1882 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1883)
!1883 = !{!1881}
!1884 = !DILocation(line: 34, column: 26, scope: !1882, inlinedAt: !1885)
!1885 = !DILocation(line: 200, column: 138, scope: !1875, inlinedAt: !1879)
!1886 = !DILocation(line: 201, column: 13, scope: !1870, inlinedAt: !1873)
!1887 = !DILocation(line: 326, column: 9, scope: !1771, inlinedAt: !1774)
!1888 = !DILocalVariable(name: "ptr", arg: 1, scope: !1889, file: !587, line: 88, type: !660)
!1889 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !587, line: 88, type: !1707, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1709, retainedNodes: !1890)
!1890 = !{!1888}
!1891 = !DILocation(line: 88, column: 39, scope: !1889, inlinedAt: !1892)
!1892 = !DILocation(line: 142, column: 18, scope: !1775, inlinedAt: !1782)
!1893 = !DILocalVariable(name: "ptr", arg: 1, scope: !1894, file: !617, line: 197, type: !660)
!1894 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1895)
!1895 = !{!1893}
!1896 = !DILocation(line: 197, column: 39, scope: !1894, inlinedAt: !1897)
!1897 = !DILocation(line: 90, column: 36, scope: !1889, inlinedAt: !1892)
!1898 = !DILocalVariable(name: "ptr", arg: 1, scope: !1899, file: !617, line: 200, type: !660)
!1899 = !DILexicalBlockFile(scope: !1900, file: !617, discriminator: 0)
!1900 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1901)
!1901 = !{!1898}
!1902 = !DILocation(line: 200, column: 13, scope: !1899, inlinedAt: !1903)
!1903 = !DILocation(line: 2519, column: 13, scope: !1904, inlinedAt: !1897)
!1904 = !DILexicalBlockFile(scope: !1894, file: !729, discriminator: 0)
!1905 = !DILocalVariable(name: "self", arg: 1, scope: !1906, file: !800, line: 34, type: !660)
!1906 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1907)
!1907 = !{!1905}
!1908 = !DILocation(line: 34, column: 26, scope: !1906, inlinedAt: !1909)
!1909 = !DILocation(line: 200, column: 138, scope: !1899, inlinedAt: !1903)
!1910 = !DILocation(line: 201, column: 13, scope: !1894, inlinedAt: !1897)
!1911 = !DILocation(line: 326, column: 9, scope: !1799, inlinedAt: !1802)
!1912 = !DILocalVariable(name: "ptr", arg: 1, scope: !1913, file: !617, line: 197, type: !660)
!1913 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !1914)
!1914 = !{!1912}
!1915 = !DILocation(line: 197, column: 39, scope: !1913, inlinedAt: !1916)
!1916 = !DILocation(line: 799, column: 18, scope: !1789, inlinedAt: !1792)
!1917 = !DILocalVariable(name: "ptr", arg: 1, scope: !1918, file: !617, line: 200, type: !660)
!1918 = !DILexicalBlockFile(scope: !1919, file: !617, discriminator: 0)
!1919 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1920)
!1920 = !{!1917}
!1921 = !DILocation(line: 200, column: 13, scope: !1918, inlinedAt: !1922)
!1922 = !DILocation(line: 2519, column: 13, scope: !1923, inlinedAt: !1916)
!1923 = !DILexicalBlockFile(scope: !1913, file: !729, discriminator: 0)
!1924 = !DILocalVariable(name: "self", arg: 1, scope: !1925, file: !800, line: 34, type: !660)
!1925 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1926)
!1926 = !{!1924}
!1927 = !DILocation(line: 34, column: 26, scope: !1925, inlinedAt: !1928)
!1928 = !DILocation(line: 200, column: 138, scope: !1918, inlinedAt: !1922)
!1929 = !DILocation(line: 201, column: 13, scope: !1913, inlinedAt: !1916)
!1930 = !DILocation(line: 252, column: 22, scope: !1767)
!1931 = !DILocation(line: 252, column: 17, scope: !1767)
!1932 = !DILocation(line: 240, column: 9, scope: !1755)
!1933 = !DILocation(line: 241, column: 13, scope: !1755)
!1934 = !DILocation(line: 255, column: 6, scope: !1755)
!1935 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h99dfe1bf9e55e9e7E", scope: !679, file: !657, line: 250, type: !1936, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1938)
!1936 = !DISubroutineType(types: !1937)
!1937 = !{null, !699, !53, !666}
!1938 = !{!1939, !1940, !1941}
!1939 = !DILocalVariable(name: "self", arg: 1, scope: !1935, file: !657, line: 250, type: !699)
!1940 = !DILocalVariable(name: "ptr", arg: 2, scope: !1935, file: !657, line: 250, type: !53)
!1941 = !DILocalVariable(name: "layout", arg: 3, scope: !1935, file: !657, line: 250, type: !666)
!1942 = !DILocation(line: 250, column: 26, scope: !1935)
!1943 = !DILocation(line: 250, column: 33, scope: !1935)
!1944 = !DILocalVariable(name: "self", arg: 1, scope: !1945, file: !617, line: 325, type: !53)
!1945 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !1946)
!1946 = !{!1944}
!1947 = !DILocation(line: 325, column: 25, scope: !1945, inlinedAt: !1948)
!1948 = !DILocation(line: 254, column: 34, scope: !1935)
!1949 = !DILocation(line: 250, column: 51, scope: !1935)
!1950 = !DILocalVariable(name: "self", arg: 1, scope: !1951, file: !707, line: 128, type: !1020)
!1951 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1018, retainedNodes: !1952)
!1952 = !{!1950}
!1953 = !DILocation(line: 128, column: 23, scope: !1951, inlinedAt: !1954)
!1954 = !DILocation(line: 251, column: 19, scope: !1935)
!1955 = !DILocation(line: 251, column: 12, scope: !1935)
!1956 = !DILocation(line: 251, column: 9, scope: !1935)
!1957 = !DILocation(line: 326, column: 9, scope: !1945, inlinedAt: !1948)
!1958 = !DILocalVariable(name: "ptr", arg: 1, scope: !1959, file: !657, line: 116, type: !660)
!1959 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hf2b971b92b824165E", scope: !67, file: !657, line: 116, type: !1960, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1962)
!1960 = !DISubroutineType(types: !1961)
!1961 = !{null, !660, !666}
!1962 = !{!1958, !1963}
!1963 = !DILocalVariable(name: "layout", scope: !1959, file: !657, line: 116, type: !666, align: 8)
!1964 = !DILocation(line: 116, column: 23, scope: !1959, inlinedAt: !1965)
!1965 = !DILocation(line: 254, column: 22, scope: !1935)
!1966 = !DILocation(line: 254, column: 44, scope: !1935)
!1967 = !DILocation(line: 116, column: 37, scope: !1959, inlinedAt: !1965)
!1968 = !DILocalVariable(name: "self", scope: !1969, file: !707, line: 128, type: !1020, align: 8)
!1969 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1018, retainedNodes: !1970)
!1970 = !{!1968}
!1971 = !DILocation(line: 128, column: 23, scope: !1969, inlinedAt: !1972)
!1972 = !DILocation(line: 117, column: 41, scope: !1959, inlinedAt: !1965)
!1973 = !DILocalVariable(name: "self", scope: !1974, file: !707, line: 139, type: !1020, align: 8)
!1974 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hcf7981ade427448cE", scope: !666, file: !707, line: 139, type: !1015, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1033, retainedNodes: !1975)
!1975 = !{!1973}
!1976 = !DILocation(line: 139, column: 24, scope: !1974, inlinedAt: !1977)
!1977 = !DILocation(line: 117, column: 56, scope: !1959, inlinedAt: !1965)
!1978 = !DILocalVariable(name: "self", arg: 1, scope: !1979, file: !719, line: 95, type: !672)
!1979 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hfa141531c9c27c17E", scope: !672, file: !719, line: 95, type: !1071, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1073, retainedNodes: !1980)
!1980 = !{!1978}
!1981 = !DILocation(line: 95, column: 27, scope: !1979, inlinedAt: !1982)
!1982 = !DILocation(line: 140, column: 20, scope: !1974, inlinedAt: !1977)
!1983 = !DILocation(line: 96, column: 9, scope: !1979, inlinedAt: !1982)
!1984 = !DILocation(line: 117, column: 14, scope: !1959, inlinedAt: !1965)
!1985 = !DILocation(line: 256, column: 6, scope: !1935)
!1986 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h6c91e88baf4ad9d3E", scope: !1987, file: !437, line: 701, type: !1988, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1991)
!1987 = !DINamespace(name: "{impl#2}", scope: !33)
!1988 = !DISubroutineType(types: !1989)
!1989 = !{null, !1990}
!1990 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !286, size: 64, align: 64, dwarfAddressSpace: 0)
!1991 = !{!1992}
!1992 = !DILocalVariable(name: "self", arg: 1, scope: !1986, file: !437, line: 701, type: !1990)
!1993 = !DILocation(line: 695, column: 51, scope: !1994, inlinedAt: !2006)
!1994 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17hb2615e92eb42e682E", scope: !1996, file: !1995, line: 695, type: !1998, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2004, retainedNodes: !2001)
!1995 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1996 = !DINamespace(name: "{impl#0}", scope: !1997)
!1997 = !DINamespace(name: "slice", scope: !50)
!1998 = !DISubroutineType(types: !1999)
!1999 = !{!2000, !578, !9}
!2000 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!2001 = !{!2002, !2003}
!2002 = !DILocalVariable(name: "self", arg: 1, scope: !1994, file: !1995, line: 695, type: !479)
!2003 = !DILocalVariable(name: "index", scope: !1994, file: !1995, line: 695, type: !9, align: 8)
!2004 = !{!60, !2005}
!2005 = !DITemplateTypeParameter(name: "I", type: !9)
!2006 = !DILocation(line: 703, column: 25, scope: !1986)
!2007 = !DILocation(line: 246, column: 33, scope: !2008, inlinedAt: !2019)
!2008 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17h98e8b9a8e17f9bdcE", scope: !2010, file: !2009, line: 246, type: !2012, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2014)
!2009 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!2010 = !DINamespace(name: "{impl#2}", scope: !2011)
!2011 = !DINamespace(name: "index", scope: !1997)
!2012 = !DISubroutineType(types: !2013)
!2013 = !{!660, !9, !465}
!2014 = !{!2015, !2016, !2017}
!2015 = !DILocalVariable(name: "self", scope: !2008, file: !2009, line: 246, type: !9, align: 8)
!2016 = !DILocalVariable(name: "slice", arg: 2, scope: !2008, file: !2009, line: 246, type: !465)
!2017 = !DILocalVariable(name: "this", scope: !2018, file: !2009, line: 247, type: !9, align: 8)
!2018 = distinct !DILexicalBlock(scope: !2008, file: !2009, line: 247, column: 9)
!2019 = !DILocation(line: 702, column: 30, scope: !1994, inlinedAt: !2006)
!2020 = !DILocation(line: 247, column: 13, scope: !2018, inlinedAt: !2019)
!2021 = !DILocation(line: 250, column: 13, scope: !2022, inlinedAt: !2030)
!2022 = !DILexicalBlockFile(scope: !2023, file: !2009, discriminator: 0)
!2023 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17h08fd0845ec420904E", scope: !2024, file: !729, line: 2507, type: !2025, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2027)
!2024 = !DINamespace(name: "get_unchecked_mut", scope: !2010)
!2025 = !DISubroutineType(types: !2026)
!2026 = !{null, !9, !465}
!2027 = !{!2028, !2029}
!2028 = !DILocalVariable(name: "this", scope: !2022, file: !2009, line: 250, type: !9, align: 8)
!2029 = !DILocalVariable(name: "slice", arg: 2, scope: !2022, file: !2009, line: 250, type: !465)
!2030 = !DILocation(line: 2519, column: 13, scope: !2031, inlinedAt: !2019)
!2031 = !DILexicalBlockFile(scope: !2018, file: !729, discriminator: 0)
!2032 = !DILocation(line: 1016, column: 35, scope: !2033, inlinedAt: !2039)
!2033 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17h53a4aea28836cb6bE", scope: !830, file: !800, line: 1016, type: !2034, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2036)
!2034 = !DISubroutineType(types: !2035)
!2035 = !{!660, !660, !9}
!2036 = !{!2037, !2038}
!2037 = !DILocalVariable(name: "self", arg: 1, scope: !2033, file: !800, line: 1016, type: !660)
!2038 = !DILocalVariable(name: "count", scope: !2033, file: !800, line: 1016, type: !9, align: 8)
!2039 = !DILocation(line: 254, column: 32, scope: !2018, inlinedAt: !2019)
!2040 = !DILocation(line: 701, column: 13, scope: !1986)
!2041 = !DILocation(line: 703, column: 14, scope: !1986)
!2042 = !DILocation(line: 695, column: 40, scope: !1994, inlinedAt: !2006)
!2043 = !DILocation(line: 702, column: 48, scope: !1994, inlinedAt: !2006)
!2044 = !DILocation(line: 246, column: 39, scope: !2008, inlinedAt: !2019)
!2045 = !DILocalVariable(name: "self", arg: 1, scope: !2046, file: !800, line: 1879, type: !465)
!2046 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17ha953665823bd14dbE", scope: !801, file: !800, line: 1879, type: !2047, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2049)
!2047 = !DISubroutineType(types: !2048)
!2048 = !{!9, !465}
!2049 = !{!2045}
!2050 = !DILocation(line: 1879, column: 22, scope: !2046, inlinedAt: !2051)
!2051 = !DILocation(line: 252, column: 67, scope: !2022, inlinedAt: !2030)
!2052 = !DILocalVariable(name: "self", arg: 1, scope: !2053, file: !800, line: 2015, type: !465)
!2053 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h26e3e5182207c827E", scope: !801, file: !800, line: 2015, type: !803, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2054)
!2054 = !{!2052}
!2055 = !DILocation(line: 2015, column: 29, scope: !2053, inlinedAt: !2056)
!2056 = !DILocation(line: 254, column: 19, scope: !2018, inlinedAt: !2019)
!2057 = !DILocation(line: 2016, column: 9, scope: !2053, inlinedAt: !2056)
!2058 = !DILocation(line: 1016, column: 29, scope: !2033, inlinedAt: !2039)
!2059 = !DILocation(line: 1021, column: 18, scope: !2033, inlinedAt: !2039)
!2060 = !DILocation(line: 703, column: 13, scope: !1986)
!2061 = !DILocation(line: 705, column: 6, scope: !1986)
!2062 = distinct !DISubprogram(name: "drop<&str, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3f3a325c35da8f8bE", scope: !2063, file: !1406, line: 3008, type: !2064, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !2067)
!2063 = !DINamespace(name: "{impl#24}", scope: !40)
!2064 = !DISubroutineType(types: !2065)
!2065 = !{null, !2066}
!2066 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<&str, alloc::alloc::Global>", baseType: !312, size: 64, align: 64, dwarfAddressSpace: 0)
!2067 = !{!2068}
!2068 = !DILocalVariable(name: "self", arg: 1, scope: !2062, file: !1406, line: 3008, type: !2066)
!2069 = !DILocation(line: 3008, column: 13, scope: !2062)
!2070 = !DILocalVariable(name: "self", arg: 1, scope: !2071, file: !1406, line: 1270, type: !2066)
!2071 = distinct !DISubprogram(name: "as_mut_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h91bb5dda0870c3c9E", scope: !312, file: !1406, line: 1270, type: !2072, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !2074, retainedNodes: !2075)
!2072 = !DISubroutineType(types: !2073)
!2073 = !{!1409, !2066}
!2074 = !DISubprogram(name: "as_mut_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h91bb5dda0870c3c9E", scope: !312, file: !1406, line: 1270, type: !2072, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!2075 = !{!2070}
!2076 = !DILocation(line: 1270, column: 23, scope: !2071, inlinedAt: !2077)
!2077 = !DILocation(line: 3013, column: 67, scope: !2062)
!2078 = !{i64 8}
!2079 = !DILocalVariable(name: "self", scope: !2080, file: !1419, line: 222, type: !363, align: 8)
!2080 = distinct !DISubprogram(name: "ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h71ba78d141b21462E", scope: !315, file: !1419, line: 222, type: !2081, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !2083, retainedNodes: !2084)
!2081 = !DISubroutineType(types: !2082)
!2082 = !{!1409, !1555}
!2083 = !DISubprogram(name: "ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h71ba78d141b21462E", scope: !315, file: !1419, line: 222, type: !2081, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!2084 = !{!2079}
!2085 = !DILocation(line: 222, column: 16, scope: !2080, inlinedAt: !2086)
!2086 = !DILocation(line: 1273, column: 18, scope: !2071, inlinedAt: !2077)
!2087 = !DILocalVariable(name: "self", scope: !2088, file: !587, line: 106, type: !318, align: 8)
!2088 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6517f15e9c93d735E", scope: !318, file: !587, line: 106, type: !2089, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !2091, retainedNodes: !2092)
!2089 = !DISubroutineType(types: !2090)
!2090 = !{!1409, !318}
!2091 = !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6517f15e9c93d735E", scope: !318, file: !587, line: 106, type: !2089, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!2092 = !{!2087}
!2093 = !DILocation(line: 106, column: 25, scope: !2088, inlinedAt: !2094)
!2094 = !DILocation(line: 223, column: 18, scope: !2080, inlinedAt: !2086)
!2095 = !DILocation(line: 223, column: 9, scope: !2080, inlinedAt: !2086)
!2096 = !DILocalVariable(name: "self", arg: 1, scope: !2097, file: !617, line: 325, type: !321)
!2097 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1681, retainedNodes: !2098)
!2098 = !{!2096}
!2099 = !DILocation(line: 325, column: 25, scope: !2097, inlinedAt: !2100)
!2100 = !DILocation(line: 107, column: 22, scope: !2088, inlinedAt: !2094)
!2101 = !DILocation(line: 326, column: 9, scope: !2097, inlinedAt: !2100)
!2102 = !DILocalVariable(name: "data", arg: 1, scope: !2103, file: !273, line: 773, type: !1409)
!2103 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<&str>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h76ad84f6b161c870E", scope: !49, file: !273, line: 773, type: !2104, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2106)
!2104 = !DISubroutineType(types: !2105)
!2105 = !{!1327, !1409, !9}
!2106 = !{!2102, !2107}
!2107 = !DILocalVariable(name: "len", arg: 2, scope: !2103, file: !273, line: 773, type: !9)
!2108 = !DILocation(line: 773, column: 42, scope: !2103, inlinedAt: !2109)
!2109 = !DILocation(line: 3013, column: 32, scope: !2062)
!2110 = !DILocalVariable(name: "self", arg: 1, scope: !2111, file: !800, line: 58, type: !1409)
!2111 = distinct !DISubprogram(name: "cast<&str, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h551b993922e58f19E", scope: !830, file: !800, line: 58, type: !2112, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2115, retainedNodes: !2114)
!2112 = !DISubroutineType(types: !2113)
!2113 = !{!900, !1409}
!2114 = !{!2110}
!2115 = !{!330, !1112}
!2116 = !DILocation(line: 58, column: 26, scope: !2111, inlinedAt: !2117)
!2117 = !DILocation(line: 774, column: 29, scope: !2103, inlinedAt: !2109)
!2118 = !DILocation(line: 3013, column: 81, scope: !2062)
!2119 = !DILocation(line: 773, column: 56, scope: !2103, inlinedAt: !2109)
!2120 = !DILocalVariable(name: "metadata", arg: 2, scope: !2121, file: !896, line: 130, type: !9)
!2121 = distinct !DISubprogram(name: "from_raw_parts_mut<[&str]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h37b5208cdea1b8a2E", scope: !897, file: !896, line: 128, type: !2122, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2124)
!2122 = !DISubroutineType(types: !2123)
!2123 = !{!1327, !900, !9}
!2124 = !{!2125, !2120}
!2125 = !DILocalVariable(name: "data_address", arg: 1, scope: !2121, file: !896, line: 129, type: !900)
!2126 = !DILocation(line: 130, column: 5, scope: !2121, inlinedAt: !2127)
!2127 = !DILocation(line: 774, column: 5, scope: !2103, inlinedAt: !2109)
!2128 = !DILocation(line: 59, column: 9, scope: !2111, inlinedAt: !2117)
!2129 = !DILocation(line: 129, column: 5, scope: !2121, inlinedAt: !2127)
!2130 = !DILocation(line: 135, column: 36, scope: !2121, inlinedAt: !2127)
!2131 = !DILocation(line: 135, column: 14, scope: !2121, inlinedAt: !2127)
!2132 = !DILocation(line: 3016, column: 6, scope: !2062)
!2133 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h9f011f53c6a568b8E", scope: !2063, file: !1406, line: 3008, type: !2134, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !2137)
!2134 = !DISubroutineType(types: !2135)
!2135 = !{null, !2136}
!2136 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!2137 = !{!2138}
!2138 = !DILocalVariable(name: "self", arg: 1, scope: !2133, file: !1406, line: 3008, type: !2136)
!2139 = !DILocation(line: 3008, column: 13, scope: !2133)
!2140 = !DILocalVariable(name: "self", arg: 1, scope: !2141, file: !1406, line: 1270, type: !2136)
!2141 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h0a4c48a84b369c9cE", scope: !39, file: !1406, line: 1270, type: !2142, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !2144, retainedNodes: !2145)
!2142 = !DISubroutineType(types: !2143)
!2143 = !{!660, !2136}
!2144 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h0a4c48a84b369c9cE", scope: !39, file: !1406, line: 1270, type: !2142, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!2145 = !{!2140}
!2146 = !DILocation(line: 1270, column: 23, scope: !2141, inlinedAt: !2147)
!2147 = !DILocation(line: 3013, column: 67, scope: !2133)
!2148 = !DILocalVariable(name: "self", scope: !2149, file: !1419, line: 222, type: !345, align: 8)
!2149 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h9de5a044fe0445c9E", scope: !43, file: !1419, line: 222, type: !2150, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !2152, retainedNodes: !2153)
!2150 = !DISubroutineType(types: !2151)
!2151 = !{!660, !1758}
!2152 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h9de5a044fe0445c9E", scope: !43, file: !1419, line: 222, type: !2150, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!2153 = !{!2148}
!2154 = !DILocation(line: 222, column: 16, scope: !2149, inlinedAt: !2155)
!2155 = !DILocation(line: 1273, column: 18, scope: !2141, inlinedAt: !2147)
!2156 = !DILocalVariable(name: "self", scope: !2157, file: !587, line: 106, type: !47, align: 8)
!2157 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !587, line: 106, type: !1600, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1602, retainedNodes: !2158)
!2158 = !{!2156}
!2159 = !DILocation(line: 106, column: 25, scope: !2157, inlinedAt: !2160)
!2160 = !DILocation(line: 223, column: 18, scope: !2149, inlinedAt: !2155)
!2161 = !DILocation(line: 223, column: 9, scope: !2149, inlinedAt: !2155)
!2162 = !DILocalVariable(name: "self", arg: 1, scope: !2163, file: !617, line: 325, type: !53)
!2163 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !2164)
!2164 = !{!2162}
!2165 = !DILocation(line: 325, column: 25, scope: !2163, inlinedAt: !2166)
!2166 = !DILocation(line: 107, column: 22, scope: !2157, inlinedAt: !2160)
!2167 = !DILocation(line: 326, column: 9, scope: !2163, inlinedAt: !2166)
!2168 = !DILocalVariable(name: "data", arg: 1, scope: !2169, file: !273, line: 773, type: !660)
!2169 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h0f4cb15803e0053eE", scope: !49, file: !273, line: 773, type: !888, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2170)
!2170 = !{!2168, !2171}
!2171 = !DILocalVariable(name: "len", arg: 2, scope: !2169, file: !273, line: 773, type: !9)
!2172 = !DILocation(line: 773, column: 42, scope: !2169, inlinedAt: !2173)
!2173 = !DILocation(line: 3013, column: 32, scope: !2133)
!2174 = !DILocalVariable(name: "self", arg: 1, scope: !2175, file: !800, line: 58, type: !660)
!2175 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5b050872d1fe7333E", scope: !830, file: !800, line: 58, type: !1108, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1111, retainedNodes: !2176)
!2176 = !{!2174}
!2177 = !DILocation(line: 58, column: 26, scope: !2175, inlinedAt: !2178)
!2178 = !DILocation(line: 774, column: 29, scope: !2169, inlinedAt: !2173)
!2179 = !DILocation(line: 3013, column: 81, scope: !2133)
!2180 = !DILocation(line: 773, column: 56, scope: !2169, inlinedAt: !2173)
!2181 = !DILocalVariable(name: "metadata", arg: 2, scope: !2182, file: !896, line: 130, type: !9)
!2182 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb2ec3b258fd9169dE", scope: !897, file: !896, line: 128, type: !898, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2183)
!2183 = !{!2184, !2181}
!2184 = !DILocalVariable(name: "data_address", arg: 1, scope: !2182, file: !896, line: 129, type: !900)
!2185 = !DILocation(line: 130, column: 5, scope: !2182, inlinedAt: !2186)
!2186 = !DILocation(line: 774, column: 5, scope: !2169, inlinedAt: !2173)
!2187 = !DILocation(line: 59, column: 9, scope: !2175, inlinedAt: !2178)
!2188 = !DILocation(line: 129, column: 5, scope: !2182, inlinedAt: !2186)
!2189 = !DILocation(line: 135, column: 36, scope: !2182, inlinedAt: !2186)
!2190 = !DILocation(line: 135, column: 14, scope: !2182, inlinedAt: !2186)
!2191 = !DILocation(line: 3016, column: 6, scope: !2133)
!2192 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd956a3d04312c099E", scope: !2193, file: !456, line: 1227, type: !2194, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !2197)
!2193 = !DINamespace(name: "{impl#8}", scope: !459)
!2194 = !DISubroutineType(types: !2195)
!2195 = !{null, !2196}
!2196 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !289, size: 64, align: 64, dwarfAddressSpace: 0)
!2197 = !{!2198, !2199, !2201}
!2198 = !DILocalVariable(name: "self", arg: 1, scope: !2192, file: !456, line: 1227, type: !2196)
!2199 = !DILocalVariable(name: "ptr", scope: !2200, file: !456, line: 1230, type: !473, align: 8)
!2200 = distinct !DILexicalBlock(scope: !2192, file: !456, line: 1230, column: 9)
!2201 = !DILocalVariable(name: "layout", scope: !2202, file: !456, line: 1233, type: !666, align: 8)
!2202 = distinct !DILexicalBlock(scope: !2200, file: !456, line: 1233, column: 13)
!2203 = !DILocation(line: 1227, column: 13, scope: !2192)
!2204 = !DILocation(line: 1233, column: 17, scope: !2202)
!2205 = !DILocalVariable(name: "self", arg: 1, scope: !2206, file: !707, line: 128, type: !1020)
!2206 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hbeb202e2a47e6d46E", scope: !666, file: !707, line: 128, type: !1015, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1018, retainedNodes: !2207)
!2207 = !{!2205}
!2208 = !DILocation(line: 128, column: 23, scope: !2206, inlinedAt: !2209)
!2209 = !DILocation(line: 1234, column: 23, scope: !2202)
!2210 = !DILocalVariable(name: "self", arg: 1, scope: !2211, file: !617, line: 325, type: !53)
!2211 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !2212)
!2212 = !{!2210}
!2213 = !DILocation(line: 325, column: 25, scope: !2211, inlinedAt: !2214)
!2214 = !DILocation(line: 142, column: 60, scope: !2215, inlinedAt: !2221)
!2215 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb20b0a675f8dca9bE", scope: !473, file: !587, line: 139, type: !2216, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1779, declaration: !2218, retainedNodes: !2219)
!2216 = !DISubroutineType(types: !2217)
!2217 = !{!47, !473}
!2218 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb20b0a675f8dca9bE", scope: !473, file: !587, line: 139, type: !2216, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1779)
!2219 = !{!2220}
!2220 = !DILocalVariable(name: "self", scope: !2215, file: !587, line: 139, type: !473, align: 8)
!2221 = !DILocation(line: 1235, column: 50, scope: !2202)
!2222 = !DILocalVariable(name: "unique", scope: !2223, file: !617, line: 796, type: !47, align: 8)
!2223 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h0f9b04ee05d6b80bE", scope: !1594, file: !617, line: 796, type: !1584, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2224)
!2224 = !{!2222}
!2225 = !DILocation(line: 796, column: 13, scope: !2223, inlinedAt: !2226)
!2226 = !DILocation(line: 1235, column: 35, scope: !2202)
!2227 = !DILocalVariable(name: "self", scope: !2228, file: !587, line: 106, type: !47, align: 8)
!2228 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h762fe36072fca98aE", scope: !47, file: !587, line: 106, type: !1600, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1602, retainedNodes: !2229)
!2229 = !{!2227}
!2230 = !DILocation(line: 106, column: 25, scope: !2228, inlinedAt: !2231)
!2231 = !DILocation(line: 799, column: 48, scope: !2223, inlinedAt: !2226)
!2232 = !DILocalVariable(name: "self", arg: 1, scope: !2233, file: !617, line: 325, type: !53)
!2233 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h09f40e45886e9790E", scope: !53, file: !617, line: 325, type: !763, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !765, retainedNodes: !2234)
!2234 = !{!2232}
!2235 = !DILocation(line: 325, column: 25, scope: !2233, inlinedAt: !2236)
!2236 = !DILocation(line: 107, column: 22, scope: !2228, inlinedAt: !2231)
!2237 = !DILocation(line: 1230, column: 13, scope: !2200)
!2238 = !DILocalVariable(name: "self", scope: !2239, file: !587, line: 106, type: !473, align: 8)
!2239 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h16da5cb828065626E", scope: !473, file: !587, line: 106, type: !588, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !590, retainedNodes: !2240)
!2240 = !{!2238}
!2241 = !DILocation(line: 106, column: 25, scope: !2239, inlinedAt: !2242)
!2242 = !DILocation(line: 1233, column: 52, scope: !2200)
!2243 = !DILocation(line: 139, column: 26, scope: !2215, inlinedAt: !2221)
!2244 = !DILocation(line: 1230, column: 19, scope: !2192)
!2245 = !DILocalVariable(name: "self", arg: 1, scope: !2246, file: !617, line: 325, type: !476)
!2246 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !476, file: !617, line: 325, type: !618, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !620, retainedNodes: !2247)
!2247 = !{!2245}
!2248 = !DILocation(line: 325, column: 25, scope: !2246, inlinedAt: !2249)
!2249 = !DILocation(line: 107, column: 22, scope: !2239, inlinedAt: !2242)
!2250 = !DILocalVariable(name: "self", arg: 1, scope: !2251, file: !617, line: 448, type: !476)
!2251 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hb67e77b8e453c690E", scope: !476, file: !617, line: 448, type: !786, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1779, declaration: !2252, retainedNodes: !2253)
!2252 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hb67e77b8e453c690E", scope: !476, file: !617, line: 448, type: !786, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1779)
!2253 = !{!2250}
!2254 = !DILocation(line: 448, column: 26, scope: !2251, inlinedAt: !2255)
!2255 = !DILocation(line: 142, column: 53, scope: !2215, inlinedAt: !2221)
!2256 = !DILocalVariable(name: "self", arg: 1, scope: !2257, file: !617, line: 325, type: !476)
!2257 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h73f68c42790422eaE", scope: !476, file: !617, line: 325, type: !618, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !620, retainedNodes: !2258)
!2258 = !{!2256}
!2259 = !DILocation(line: 325, column: 25, scope: !2257, inlinedAt: !2260)
!2260 = !DILocation(line: 450, column: 46, scope: !2251, inlinedAt: !2255)
!2261 = !DILocation(line: 1233, column: 48, scope: !2200)
!2262 = !DILocalVariable(name: "t", arg: 1, scope: !2263, file: !707, line: 197, type: !479)
!2263 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17he0a1b9133447d91fE", scope: !666, file: !707, line: 197, type: !2264, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !2266, retainedNodes: !2267)
!2264 = !DISubroutineType(types: !2265)
!2265 = !{!666, !479}
!2266 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17he0a1b9133447d91fE", scope: !666, file: !707, line: 197, type: !2264, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!2267 = !{!2262, !2268, !2270}
!2268 = !DILocalVariable(name: "size", scope: !2269, file: !707, line: 199, type: !9, align: 8)
!2269 = distinct !DILexicalBlock(scope: !2263, file: !707, line: 199, column: 9)
!2270 = !DILocalVariable(name: "align", scope: !2269, file: !707, line: 199, type: !9, align: 8)
!2271 = !DILocation(line: 197, column: 50, scope: !2263, inlinedAt: !2272)
!2272 = !DILocation(line: 1233, column: 26, scope: !2200)
!2273 = !DILocalVariable(name: "val", arg: 1, scope: !2274, file: !1617, line: 392, type: !479)
!2274 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h1b13406df3b76713E", scope: !528, file: !1617, line: 392, type: !2275, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2277)
!2275 = !DISubroutineType(types: !2276)
!2276 = !{!9, !479}
!2277 = !{!2273}
!2278 = !DILocation(line: 392, column: 48, scope: !2274, inlinedAt: !2279)
!2279 = !DILocation(line: 199, column: 39, scope: !2263, inlinedAt: !2272)
!2280 = !DILocalVariable(name: "val", arg: 1, scope: !2281, file: !1617, line: 534, type: !479)
!2281 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hf744eb0d8b48217eE", scope: !528, file: !1617, line: 534, type: !2275, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2282)
!2282 = !{!2280}
!2283 = !DILocation(line: 534, column: 49, scope: !2281, inlinedAt: !2284)
!2284 = !DILocation(line: 199, column: 64, scope: !2263, inlinedAt: !2272)
!2285 = !DILocation(line: 394, column: 14, scope: !2274, inlinedAt: !2279)
!2286 = !DILocation(line: 536, column: 14, scope: !2281, inlinedAt: !2284)
!2287 = !DILocation(line: 199, column: 38, scope: !2263, inlinedAt: !2272)
!2288 = !DILocation(line: 199, column: 14, scope: !2269, inlinedAt: !2272)
!2289 = !DILocalVariable(name: "size", arg: 1, scope: !2290, file: !707, line: 118, type: !9)
!2290 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4d0533f36018ec2fE", scope: !666, file: !707, line: 118, type: !708, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !710, retainedNodes: !2291)
!2291 = !{!2289, !2292}
!2292 = !DILocalVariable(name: "align", arg: 2, scope: !2290, file: !707, line: 118, type: !9)
!2293 = !DILocation(line: 118, column: 51, scope: !2290, inlinedAt: !2294)
!2294 = !DILocation(line: 201, column: 18, scope: !2269, inlinedAt: !2272)
!2295 = !DILocation(line: 199, column: 20, scope: !2269, inlinedAt: !2272)
!2296 = !DILocation(line: 118, column: 64, scope: !2290, inlinedAt: !2294)
!2297 = !DILocalVariable(name: "align", arg: 1, scope: !2298, file: !719, line: 77, type: !9)
!2298 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17971ce4494d321aE", scope: !672, file: !719, line: 77, type: !720, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !722, retainedNodes: !2299)
!2299 = !{!2297}
!2300 = !DILocation(line: 77, column: 39, scope: !2298, inlinedAt: !2301)
!2301 = !DILocation(line: 120, column: 40, scope: !2290, inlinedAt: !2294)
!2302 = !DILocalVariable(name: "align", arg: 1, scope: !2303, file: !719, line: 80, type: !9)
!2303 = !DILexicalBlockFile(scope: !2304, file: !719, discriminator: 0)
!2304 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !730, file: !729, line: 2507, type: !732, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !2305)
!2305 = !{!2302}
!2306 = !DILocation(line: 80, column: 13, scope: !2303, inlinedAt: !2307)
!2307 = !DILocation(line: 2519, column: 13, scope: !2308, inlinedAt: !2301)
!2308 = !DILexicalBlockFile(scope: !2298, file: !729, discriminator: 0)
!2309 = !DILocalVariable(name: "self", arg: 1, scope: !2310, file: !740, line: 1267, type: !9)
!2310 = !DILexicalBlockFile(scope: !2311, file: !740, discriminator: 0)
!2311 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !743, file: !742, line: 2169, type: !745, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !2312)
!2312 = !{!2309}
!2313 = !DILocation(line: 1267, column: 5, scope: !2310, inlinedAt: !2314)
!2314 = !DILocation(line: 82, column: 41, scope: !2303, inlinedAt: !2307)
!2315 = !DILocalVariable(name: "self", arg: 1, scope: !2316, file: !740, line: 1267, type: !9)
!2316 = !DILexicalBlockFile(scope: !2317, file: !740, discriminator: 0)
!2317 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !743, file: !742, line: 106, type: !754, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !2318)
!2318 = !{!2315}
!2319 = !DILocation(line: 1267, column: 5, scope: !2316, inlinedAt: !2320)
!2320 = !DILocation(line: 2170, column: 18, scope: !2311, inlinedAt: !2314)
!2321 = !DILocation(line: 120, column: 18, scope: !2290, inlinedAt: !2294)
!2322 = !DILocation(line: 129, column: 9, scope: !2206, inlinedAt: !2209)
!2323 = !DILocation(line: 1234, column: 16, scope: !2202)
!2324 = !DILocation(line: 1234, column: 13, scope: !2202)
!2325 = !DILocation(line: 450, column: 41, scope: !2251, inlinedAt: !2255)
!2326 = !DILocalVariable(name: "ptr", arg: 1, scope: !2327, file: !617, line: 197, type: !660)
!2327 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !2328)
!2328 = !{!2326}
!2329 = !DILocation(line: 197, column: 39, scope: !2327, inlinedAt: !2330)
!2330 = !DILocation(line: 450, column: 18, scope: !2251, inlinedAt: !2255)
!2331 = !DILocalVariable(name: "ptr", arg: 1, scope: !2332, file: !617, line: 200, type: !660)
!2332 = !DILexicalBlockFile(scope: !2333, file: !617, discriminator: 0)
!2333 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2334)
!2334 = !{!2331}
!2335 = !DILocation(line: 200, column: 13, scope: !2332, inlinedAt: !2336)
!2336 = !DILocation(line: 2519, column: 13, scope: !2337, inlinedAt: !2330)
!2337 = !DILexicalBlockFile(scope: !2327, file: !729, discriminator: 0)
!2338 = !DILocalVariable(name: "self", arg: 1, scope: !2339, file: !800, line: 34, type: !660)
!2339 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2340)
!2340 = !{!2338}
!2341 = !DILocation(line: 34, column: 26, scope: !2339, inlinedAt: !2342)
!2342 = !DILocation(line: 200, column: 138, scope: !2332, inlinedAt: !2336)
!2343 = !DILocation(line: 201, column: 13, scope: !2327, inlinedAt: !2330)
!2344 = !DILocation(line: 326, column: 9, scope: !2211, inlinedAt: !2214)
!2345 = !DILocalVariable(name: "ptr", arg: 1, scope: !2346, file: !587, line: 88, type: !660)
!2346 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h90de965e3d11fde4E", scope: !47, file: !587, line: 88, type: !1707, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1709, retainedNodes: !2347)
!2347 = !{!2345}
!2348 = !DILocation(line: 88, column: 39, scope: !2346, inlinedAt: !2349)
!2349 = !DILocation(line: 142, column: 18, scope: !2215, inlinedAt: !2221)
!2350 = !DILocalVariable(name: "ptr", arg: 1, scope: !2351, file: !617, line: 197, type: !660)
!2351 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !2352)
!2352 = !{!2350}
!2353 = !DILocation(line: 197, column: 39, scope: !2351, inlinedAt: !2354)
!2354 = !DILocation(line: 90, column: 36, scope: !2346, inlinedAt: !2349)
!2355 = !DILocalVariable(name: "ptr", arg: 1, scope: !2356, file: !617, line: 200, type: !660)
!2356 = !DILexicalBlockFile(scope: !2357, file: !617, discriminator: 0)
!2357 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2358)
!2358 = !{!2355}
!2359 = !DILocation(line: 200, column: 13, scope: !2356, inlinedAt: !2360)
!2360 = !DILocation(line: 2519, column: 13, scope: !2361, inlinedAt: !2354)
!2361 = !DILexicalBlockFile(scope: !2351, file: !729, discriminator: 0)
!2362 = !DILocalVariable(name: "self", arg: 1, scope: !2363, file: !800, line: 34, type: !660)
!2363 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2364)
!2364 = !{!2362}
!2365 = !DILocation(line: 34, column: 26, scope: !2363, inlinedAt: !2366)
!2366 = !DILocation(line: 200, column: 138, scope: !2356, inlinedAt: !2360)
!2367 = !DILocation(line: 201, column: 13, scope: !2351, inlinedAt: !2354)
!2368 = !DILocation(line: 326, column: 9, scope: !2233, inlinedAt: !2236)
!2369 = !DILocalVariable(name: "ptr", arg: 1, scope: !2370, file: !617, line: 197, type: !660)
!2370 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hc0390a2e7d546ecbE", scope: !53, file: !617, line: 197, type: !811, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !813, retainedNodes: !2371)
!2371 = !{!2369}
!2372 = !DILocation(line: 197, column: 39, scope: !2370, inlinedAt: !2373)
!2373 = !DILocation(line: 799, column: 18, scope: !2223, inlinedAt: !2226)
!2374 = !DILocalVariable(name: "ptr", arg: 1, scope: !2375, file: !617, line: 200, type: !660)
!2375 = !DILexicalBlockFile(scope: !2376, file: !617, discriminator: 0)
!2376 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h7c280aa00aae69f8E", scope: !820, file: !729, line: 2507, type: !822, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2377)
!2377 = !{!2374}
!2378 = !DILocation(line: 200, column: 13, scope: !2375, inlinedAt: !2379)
!2379 = !DILocation(line: 2519, column: 13, scope: !2380, inlinedAt: !2373)
!2380 = !DILexicalBlockFile(scope: !2370, file: !729, discriminator: 0)
!2381 = !DILocalVariable(name: "self", arg: 1, scope: !2382, file: !800, line: 34, type: !660)
!2382 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h03b7373a609e5dfcE", scope: !830, file: !800, line: 34, type: !831, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !2383)
!2383 = !{!2381}
!2384 = !DILocation(line: 34, column: 26, scope: !2382, inlinedAt: !2385)
!2385 = !DILocation(line: 200, column: 138, scope: !2375, inlinedAt: !2379)
!2386 = !DILocation(line: 201, column: 13, scope: !2370, inlinedAt: !2373)
!2387 = !DILocation(line: 1235, column: 17, scope: !2202)
!2388 = !DILocation(line: 1238, column: 6, scope: !2192)
!2389 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2eed270e19c9b782E", scope: !2390, file: !1419, line: 493, type: !2391, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !2394)
!2390 = !DINamespace(name: "{impl#3}", scope: !44)
!2391 = !DISubroutineType(types: !2392)
!2392 = !{null, !2393}
!2393 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!2394 = !{!2395, !2396, !2398}
!2395 = !DILocalVariable(name: "self", arg: 1, scope: !2389, file: !1419, line: 493, type: !2393)
!2396 = !DILocalVariable(name: "ptr", scope: !2397, file: !1419, line: 494, type: !53, align: 8)
!2397 = distinct !DILexicalBlock(scope: !2389, file: !1419, line: 494, column: 60)
!2398 = !DILocalVariable(name: "layout", scope: !2397, file: !1419, line: 494, type: !666, align: 8)
!2399 = !DILocation(line: 493, column: 13, scope: !2389)
!2400 = !DILocation(line: 494, column: 38, scope: !2397)
!2401 = !DILocation(line: 494, column: 16, scope: !2397)
!2402 = !{i64 0, i64 -9223372036854775807}
!2403 = !DILocation(line: 494, column: 22, scope: !2397)
!2404 = !DILocation(line: 494, column: 27, scope: !2397)
!2405 = !DILocation(line: 495, column: 22, scope: !2397)
!2406 = !DILocation(line: 494, column: 9, scope: !2389)
!2407 = !DILocation(line: 497, column: 6, scope: !2389)
!2408 = distinct !DISubprogram(name: "drop<&str, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf0a4d9628b44aa8bE", scope: !2390, file: !1419, line: 493, type: !2409, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !2412)
!2409 = !DISubroutineType(types: !2410)
!2410 = !{null, !2411}
!2411 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<&str, alloc::alloc::Global>", baseType: !315, size: 64, align: 64, dwarfAddressSpace: 0)
!2412 = !{!2413, !2414, !2416}
!2413 = !DILocalVariable(name: "self", arg: 1, scope: !2408, file: !1419, line: 493, type: !2411)
!2414 = !DILocalVariable(name: "ptr", scope: !2415, file: !1419, line: 494, type: !53, align: 8)
!2415 = distinct !DILexicalBlock(scope: !2408, file: !1419, line: 494, column: 60)
!2416 = !DILocalVariable(name: "layout", scope: !2415, file: !1419, line: 494, type: !666, align: 8)
!2417 = !DILocation(line: 493, column: 13, scope: !2408)
!2418 = !DILocation(line: 494, column: 38, scope: !2415)
!2419 = !DILocation(line: 494, column: 16, scope: !2415)
!2420 = !DILocation(line: 494, column: 22, scope: !2415)
!2421 = !DILocation(line: 494, column: 27, scope: !2415)
!2422 = !DILocation(line: 495, column: 22, scope: !2415)
!2423 = !DILocation(line: 494, column: 9, scope: !2408)
!2424 = !DILocation(line: 497, column: 6, scope: !2408)
!2425 = distinct !DISubprogram(name: "next<&str>", linkageName: "_ZN91_$LT$core..slice..iter..Iter$LT$T$GT$$u20$as$u20$core..iter..traits..iterator..Iterator$GT$4next17h775fbe7f3f0a0803E", scope: !2427, file: !2426, line: 156, type: !2429, scopeLine: 156, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2452)
!2426 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter/macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9bba063146171aeb521675d0b4e4e3f9")
!2427 = !DINamespace(name: "{impl#181}", scope: !2428)
!2428 = !DINamespace(name: "iter", scope: !1997)
!2429 = !DISubroutineType(types: !2430)
!2430 = !{!2431, !2445}
!2431 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&&str>", scope: !922, file: !2, size: 64, align: 64, elements: !2432, templateParams: !23, identifier: "5399c05686ad7fa53660506a9b079917")
!2432 = !{!2433}
!2433 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !2431, file: !2, size: 64, align: 64, elements: !2434, templateParams: !23, identifier: "3c5b44fa7b85d0c0b46391327436e6db", discriminator: !2444)
!2434 = !{!2435, !2440}
!2435 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !2433, file: !2, baseType: !2436, size: 64, align: 64, extraData: i128 0)
!2436 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !2431, file: !2, size: 64, align: 64, elements: !23, templateParams: !2437, identifier: "973cf25a7581202c37a43aa0be85b6ad")
!2437 = !{!2438}
!2438 = !DITemplateTypeParameter(name: "T", type: !2439)
!2439 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&str", baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!2440 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !2433, file: !2, baseType: !2441, size: 64, align: 64)
!2441 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !2431, file: !2, size: 64, align: 64, elements: !2442, templateParams: !2437, identifier: "758b0536f1d95604d9e9f75b002d20e9")
!2442 = !{!2443}
!2443 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !2441, file: !2, baseType: !2439, size: 64, align: 64)
!2444 = !DIDerivedType(tag: DW_TAG_member, scope: !2431, file: !2, baseType: !82, size: 64, align: 64, flags: DIFlagArtificial)
!2445 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::slice::iter::Iter<&str>", baseType: !2446, size: 64, align: 64, dwarfAddressSpace: 0)
!2446 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Iter<&str>", scope: !2428, file: !2, size: 128, align: 64, elements: !2447, templateParams: !329, identifier: "12210bcb35d4b947170ceb2c7f82145f")
!2447 = !{!2448, !2449, !2450}
!2448 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !2446, file: !2, baseType: !321, size: 64, align: 64)
!2449 = !DIDerivedType(tag: DW_TAG_member, name: "end_or_len", scope: !2446, file: !2, baseType: !324, size: 64, align: 64, offset: 64)
!2450 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !2446, file: !2, baseType: !2451, align: 8)
!2451 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<&&str>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !2437, identifier: "84778b21d7f1982820d425d96bfb1391")
!2452 = !{!2453, !2454, !2456}
!2453 = !DILocalVariable(name: "self", arg: 1, scope: !2425, file: !2426, line: 156, type: !2445)
!2454 = !DILocalVariable(name: "len", scope: !2455, file: !2426, line: 162, type: !9, align: 8)
!2455 = distinct !DILexicalBlock(scope: !2425, file: !2426, line: 29, column: 13)
!2456 = !DILocalVariable(name: "end", scope: !2457, file: !2426, line: 162, type: !321, align: 8)
!2457 = distinct !DILexicalBlock(scope: !2425, file: !2426, line: 33, column: 13)
!2458 = !DILocation(line: 101, column: 49, scope: !2459, inlinedAt: !2474)
!2459 = distinct !DISubprogram(name: "post_inc_start<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$14post_inc_start17he60a41d32572e934E", scope: !2446, file: !2426, line: 101, type: !2460, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !2462, retainedNodes: !2463)
!2460 = !DISubroutineType(types: !2461)
!2461 = !{!321, !2445, !9}
!2462 = !DISubprogram(name: "post_inc_start<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$14post_inc_start17he60a41d32572e934E", scope: !2446, file: !2426, line: 101, type: !2460, scopeLine: 101, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!2463 = !{!2464, !2465, !2466, !2468, !2471}
!2464 = !DILocalVariable(name: "self", arg: 1, scope: !2459, file: !2426, line: 101, type: !2445)
!2465 = !DILocalVariable(name: "offset", scope: !2459, file: !2426, line: 101, type: !9, align: 8)
!2466 = !DILocalVariable(name: "old", scope: !2467, file: !2426, line: 102, type: !321, align: 8)
!2467 = distinct !DILexicalBlock(scope: !2459, file: !2426, line: 102, column: 17)
!2468 = !DILocalVariable(name: "len", scope: !2469, file: !2426, line: 107, type: !2470, align: 8)
!2469 = distinct !DILexicalBlock(scope: !2467, file: !2426, line: 17, column: 13)
!2470 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut usize", baseType: !9, size: 64, align: 64, dwarfAddressSpace: 0)
!2471 = !DILocalVariable(name: "_end", scope: !2472, file: !2426, line: 107, type: !2473, align: 8)
!2472 = distinct !DILexicalBlock(scope: !2467, file: !2426, line: 21, column: 13)
!2473 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ptr::non_null::NonNull<&str>", baseType: !321, size: 64, align: 64, dwarfAddressSpace: 0)
!2474 = !DILocation(line: 77, column: 39, scope: !2425)
!2475 = !DILocation(line: 1267, column: 5, scope: !2476, inlinedAt: !2481)
!2476 = !DILexicalBlockFile(scope: !2477, file: !740, discriminator: 0)
!2477 = distinct !DISubprogram(name: "unchecked_sub", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_sub17h465bbc6b061a2bcaE", scope: !743, file: !742, line: 554, type: !1658, scopeLine: 554, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !2478)
!2478 = !{!2479, !2480}
!2479 = !DILocalVariable(name: "self", arg: 1, scope: !2476, file: !740, line: 1267, type: !9)
!2480 = !DILocalVariable(name: "rhs", scope: !2476, file: !740, line: 1267, type: !9, align: 8)
!2481 = !DILocation(line: 108, column: 43, scope: !2469, inlinedAt: !2474)
!2482 = !DILocation(line: 455, column: 42, scope: !2483, inlinedAt: !2490)
!2483 = distinct !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3add17h61db091d4e37faddE", scope: !321, file: !617, line: 455, type: !2484, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !2486, retainedNodes: !2487)
!2484 = !DISubroutineType(types: !2485)
!2485 = !{!321, !321, !9}
!2486 = !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3add17h61db091d4e37faddE", scope: !321, file: !617, line: 455, type: !2484, scopeLine: 455, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!2487 = !{!2488, !2489}
!2488 = !DILocalVariable(name: "self", arg: 1, scope: !2483, file: !617, line: 455, type: !321)
!2489 = !DILocalVariable(name: "delta", scope: !2483, file: !617, line: 455, type: !9, align: 8)
!2490 = !DILocation(line: 109, column: 53, scope: !2472, inlinedAt: !2474)
!2491 = !DILocation(line: 917, column: 35, scope: !2492, inlinedAt: !2501)
!2492 = distinct !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$3add17h0cf026d20cdd3804E", scope: !2494, file: !2493, line: 917, type: !2496, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2498)
!2493 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!2494 = !DINamespace(name: "{impl#0}", scope: !2495)
!2495 = !DINamespace(name: "const_ptr", scope: !49)
!2496 = !DISubroutineType(types: !2497)
!2497 = !{!324, !324, !9}
!2498 = !{!2499, !2500}
!2499 = !DILocalVariable(name: "self", arg: 1, scope: !2492, file: !2493, line: 917, type: !324)
!2500 = !DILocalVariable(name: "count", scope: !2492, file: !2493, line: 917, type: !9, align: 8)
!2501 = !DILocation(line: 463, column: 50, scope: !2483, inlinedAt: !2490)
!2502 = !DILocation(line: 156, column: 21, scope: !2425)
!2503 = !DILocalVariable(name: "self", scope: !2504, file: !617, line: 764, type: !2473, align: 8)
!2504 = distinct !DISubprogram(name: "eq<&str>", linkageName: "_ZN78_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..cmp..PartialEq$GT$2eq17h031678e8f4681feaE", scope: !2505, file: !617, line: 764, type: !2506, scopeLine: 764, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2509)
!2505 = !DINamespace(name: "{impl#12}", scope: !54)
!2506 = !DISubroutineType(types: !2507)
!2507 = !{!747, !2508, !2508}
!2508 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::ptr::non_null::NonNull<&str>", baseType: !321, size: 64, align: 64, dwarfAddressSpace: 0)
!2509 = !{!2503, !2510}
!2510 = !DILocalVariable(name: "other", arg: 2, scope: !2504, file: !617, line: 764, type: !2473)
!2511 = !DILocation(line: 764, column: 11, scope: !2504, inlinedAt: !2512)
!2512 = !DILocation(line: 44, column: 20, scope: !2457)
!2513 = !DILocation(line: 101, column: 38, scope: !2459, inlinedAt: !2474)
!2514 = !DILocation(line: 162, column: 24, scope: !2425)
!2515 = !DILocalVariable(name: "self", arg: 1, scope: !2516, file: !2493, line: 59, type: !2520)
!2516 = distinct !DISubprogram(name: "cast<*const &str, core::ptr::non_null::NonNull<&str>>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h74f56680aca9d9caE", scope: !2494, file: !2493, line: 59, type: !2517, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2522, retainedNodes: !2521)
!2517 = !DISubroutineType(types: !2518)
!2518 = !{!2519, !2520}
!2519 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ptr::non_null::NonNull<&str>", baseType: !321, size: 64, align: 64, dwarfAddressSpace: 0)
!2520 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const &str", baseType: !324, size: 64, align: 64, dwarfAddressSpace: 0)
!2521 = !{!2515}
!2522 = !{!2523, !2524}
!2523 = !DITemplateTypeParameter(name: "T", type: !324)
!2524 = !DITemplateTypeParameter(name: "U", type: !321)
!2525 = !DILocation(line: 59, column: 26, scope: !2516, inlinedAt: !2526)
!2526 = !DILocation(line: 33, column: 66, scope: !2425)
!2527 = !DILocation(line: 162, column: 24, scope: !2457)
!2528 = !DILocation(line: 764, column: 18, scope: !2504, inlinedAt: !2512)
!2529 = !DILocalVariable(name: "self", arg: 1, scope: !2530, file: !617, line: 325, type: !321)
!2530 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1681, retainedNodes: !2531)
!2531 = !{!2529}
!2532 = !DILocation(line: 325, column: 25, scope: !2530, inlinedAt: !2533)
!2533 = !DILocation(line: 765, column: 32, scope: !2504, inlinedAt: !2512)
!2534 = !DILocation(line: 765, column: 9, scope: !2504, inlinedAt: !2512)
!2535 = !DILocalVariable(name: "self", arg: 1, scope: !2536, file: !617, line: 325, type: !321)
!2536 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1681, retainedNodes: !2537)
!2537 = !{!2535}
!2538 = !DILocation(line: 325, column: 25, scope: !2536, inlinedAt: !2539)
!2539 = !DILocation(line: 765, column: 14, scope: !2504, inlinedAt: !2512)
!2540 = !DILocalVariable(name: "self", arg: 1, scope: !2541, file: !2493, line: 205, type: !324)
!2541 = distinct !DISubprogram(name: "addr<&str>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4addr17h6a095c9ddb7109b6E", scope: !2494, file: !2493, line: 205, type: !2542, scopeLine: 205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2544)
!2542 = !DISubroutineType(types: !2543)
!2543 = !{!9, !324}
!2544 = !{!2540}
!2545 = !DILocation(line: 205, column: 17, scope: !2541, inlinedAt: !2546)
!2546 = !DILocation(line: 29, column: 41, scope: !2425)
!2547 = !DILocalVariable(name: "self", arg: 1, scope: !2548, file: !2493, line: 59, type: !324)
!2548 = distinct !DISubprogram(name: "cast<&str, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h2a298991671b2a15E", scope: !2494, file: !2493, line: 59, type: !2549, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2115, retainedNodes: !2551)
!2549 = !DISubroutineType(types: !2550)
!2550 = !{!6, !324}
!2551 = !{!2547}
!2552 = !DILocation(line: 59, column: 26, scope: !2548, inlinedAt: !2553)
!2553 = !DILocation(line: 209, column: 38, scope: !2541, inlinedAt: !2546)
!2554 = !DILocation(line: 209, column: 18, scope: !2541, inlinedAt: !2546)
!2555 = !DILocation(line: 162, column: 24, scope: !2455)
!2556 = !DILocation(line: 102, column: 27, scope: !2459, inlinedAt: !2474)
!2557 = !DILocation(line: 102, column: 21, scope: !2467, inlinedAt: !2474)
!2558 = !DILocalVariable(name: "self", arg: 1, scope: !2559, file: !617, line: 373, type: !2473)
!2559 = distinct !DISubprogram(name: "as_ref<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ref17h70de3a88e7caaac5E", scope: !321, file: !617, line: 373, type: !2560, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !2562, retainedNodes: !2563)
!2560 = !DISubroutineType(types: !2561)
!2561 = !{!2439, !2508}
!2562 = !DISubprogram(name: "as_ref<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ref17h70de3a88e7caaac5E", scope: !321, file: !617, line: 373, type: !2560, scopeLine: 373, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!2563 = !{!2558}
!2564 = !DILocation(line: 373, column: 36, scope: !2559, inlinedAt: !2565)
!2565 = !DILocation(line: 77, column: 57, scope: !2425)
!2566 = !DILocalVariable(name: "self", arg: 1, scope: !2567, file: !617, line: 325, type: !321)
!2567 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1681, retainedNodes: !2568)
!2568 = !{!2566}
!2569 = !DILocation(line: 325, column: 25, scope: !2567, inlinedAt: !2570)
!2570 = !DILocation(line: 376, column: 25, scope: !2559, inlinedAt: !2565)
!2571 = !DILocation(line: 107, column: 21, scope: !2467, inlinedAt: !2474)
!2572 = !DILocation(line: 163, column: 25, scope: !2425)
!2573 = !DILocation(line: 162, column: 21, scope: !2425)
!2574 = !DILocation(line: 109, column: 44, scope: !2472, inlinedAt: !2474)
!2575 = !DILocation(line: 455, column: 36, scope: !2483, inlinedAt: !2490)
!2576 = !DILocation(line: 463, column: 37, scope: !2483, inlinedAt: !2490)
!2577 = !DILocation(line: 917, column: 29, scope: !2492, inlinedAt: !2501)
!2578 = !DILocation(line: 922, column: 18, scope: !2492, inlinedAt: !2501)
!2579 = !DILocation(line: 463, column: 18, scope: !2483, inlinedAt: !2490)
!2580 = !DILocation(line: 109, column: 33, scope: !2472, inlinedAt: !2474)
!2581 = !DILocalVariable(name: "self", arg: 1, scope: !2582, file: !800, line: 58, type: !2585)
!2582 = distinct !DISubprogram(name: "cast<*const &str, usize>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8ef26eda40a6e5f3E", scope: !830, file: !800, line: 58, type: !2583, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2587, retainedNodes: !2586)
!2583 = !DISubroutineType(types: !2584)
!2584 = !{!2470, !2585}
!2585 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut *const &str", baseType: !324, size: 64, align: 64, dwarfAddressSpace: 0)
!2586 = !{!2581}
!2587 = !{!2523, !2588}
!2588 = !DITemplateTypeParameter(name: "U", type: !9)
!2589 = !DILocation(line: 58, column: 26, scope: !2582, inlinedAt: !2590)
!2590 = !DILocation(line: 17, column: 75, scope: !2467, inlinedAt: !2474)
!2591 = !DILocation(line: 59, column: 9, scope: !2582, inlinedAt: !2590)
!2592 = !DILocation(line: 107, column: 21, scope: !2469, inlinedAt: !2474)
!2593 = !DILocation(line: 108, column: 39, scope: !2469, inlinedAt: !2474)
!2594 = !DILocation(line: 108, column: 32, scope: !2469, inlinedAt: !2474)
!2595 = !DILocation(line: 165, column: 25, scope: !2425)
!2596 = !DILocation(line: 168, column: 14, scope: !2425)
!2597 = distinct !DISubprogram(name: "into_iter<&str, alloc::alloc::Global>", linkageName: "_ZN94_$LT$$RF$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h3ae6a6ed07fcbf14E", scope: !2598, file: !1406, line: 2750, type: !2599, scopeLine: 2750, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !2602)
!2598 = !DINamespace(name: "{impl#16}", scope: !40)
!2599 = !DISubroutineType(types: !2600)
!2600 = !{!2446, !2601}
!2601 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<&str, alloc::alloc::Global>", baseType: !312, size: 64, align: 64, dwarfAddressSpace: 0)
!2602 = !{!2603}
!2603 = !DILocalVariable(name: "self", arg: 1, scope: !2597, file: !1406, line: 2750, type: !2601)
!2604 = !DILocation(line: 2750, column: 18, scope: !2597)
!2605 = !DILocalVariable(name: "self", arg: 1, scope: !2606, file: !1406, line: 2609, type: !2601)
!2606 = distinct !DISubprogram(name: "deref<&str, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h73297d91035e7c7fE", scope: !2607, file: !1406, line: 2609, type: !2608, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, retainedNodes: !2614)
!2607 = !DINamespace(name: "{impl#8}", scope: !40)
!2608 = !DISubroutineType(types: !2609)
!2609 = !{!2610, !2601}
!2610 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !2611, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!2611 = !{!2612, !2613}
!2612 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !2610, file: !2, baseType: !1312, size: 64, align: 64)
!2613 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !2610, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!2614 = !{!2605}
!2615 = !DILocation(line: 2609, column: 14, scope: !2606, inlinedAt: !2616)
!2616 = !DILocation(line: 2751, column: 9, scope: !2597)
!2617 = !DILocalVariable(name: "self", arg: 1, scope: !2618, file: !1406, line: 1237, type: !2601)
!2618 = distinct !DISubprogram(name: "as_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h4f0dcf59133fff7cE", scope: !312, file: !1406, line: 1237, type: !2619, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !2621, retainedNodes: !2622)
!2619 = !DISubroutineType(types: !2620)
!2620 = !{!324, !2601}
!2621 = !DISubprogram(name: "as_ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h4f0dcf59133fff7cE", scope: !312, file: !1406, line: 1237, type: !2619, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !335)
!2622 = !{!2617}
!2623 = !DILocation(line: 1237, column: 19, scope: !2618, inlinedAt: !2624)
!2624 = !DILocation(line: 2610, column: 45, scope: !2606, inlinedAt: !2616)
!2625 = !DILocalVariable(name: "self", scope: !2626, file: !1419, line: 222, type: !363, align: 8)
!2626 = distinct !DISubprogram(name: "ptr<&str, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h71ba78d141b21462E", scope: !315, file: !1419, line: 222, type: !2081, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !335, declaration: !2083, retainedNodes: !2627)
!2627 = !{!2625}
!2628 = !DILocation(line: 222, column: 16, scope: !2626, inlinedAt: !2629)
!2629 = !DILocation(line: 1240, column: 18, scope: !2618, inlinedAt: !2624)
!2630 = !DILocalVariable(name: "self", scope: !2631, file: !587, line: 106, type: !318, align: 8)
!2631 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6517f15e9c93d735E", scope: !318, file: !587, line: 106, type: !2089, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !2091, retainedNodes: !2632)
!2632 = !{!2630}
!2633 = !DILocation(line: 106, column: 25, scope: !2631, inlinedAt: !2634)
!2634 = !DILocation(line: 223, column: 18, scope: !2626, inlinedAt: !2629)
!2635 = !DILocalVariable(name: "end_or_len", scope: !2636, file: !2637, line: 93, type: !324, align: 8)
!2636 = distinct !DILexicalBlock(scope: !2638, file: !2637, line: 93, column: 13)
!2637 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/iter.rs", directory: "", checksumkind: CSK_MD5, checksum: "3eff185949d962950e3e4af351aeac03")
!2638 = distinct !DILexicalBlock(scope: !2639, file: !2637, line: 90, column: 9)
!2639 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$3new17hbb337ce4cb2f7fd2E", scope: !2446, file: !2637, line: 89, type: !2640, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !2642, retainedNodes: !2643)
!2640 = !DISubroutineType(types: !2641)
!2641 = !{!2446, !2610}
!2642 = !DISubprogram(name: "new<&str>", linkageName: "_ZN4core5slice4iter13Iter$LT$T$GT$3new17hbb337ce4cb2f7fd2E", scope: !2446, file: !2637, line: 89, type: !2640, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !329)
!2643 = !{!2644, !2645, !2635}
!2644 = !DILocalVariable(name: "slice", arg: 1, scope: !2639, file: !2637, line: 89, type: !1350)
!2645 = !DILocalVariable(name: "ptr", scope: !2638, file: !2637, line: 90, type: !324, align: 8)
!2646 = !DILocation(line: 93, column: 17, scope: !2636, inlinedAt: !2647)
!2647 = !DILocation(line: 1002, column: 9, scope: !2648, inlinedAt: !2651)
!2648 = distinct !DISubprogram(name: "iter<&str>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$4iter17h617e4b9b28ba8b3cE", scope: !1996, file: !1995, line: 1001, type: !2640, scopeLine: 1001, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2649)
!2649 = !{!2650}
!2650 = !DILocalVariable(name: "self", arg: 1, scope: !2648, file: !1995, line: 1001, type: !1350)
!2651 = !DILocation(line: 2751, column: 14, scope: !2597)
!2652 = !DILocation(line: 223, column: 9, scope: !2626, inlinedAt: !2629)
!2653 = !DILocalVariable(name: "self", arg: 1, scope: !2654, file: !617, line: 325, type: !321)
!2654 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha679c1ab539413beE", scope: !321, file: !617, line: 325, type: !1679, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1681, retainedNodes: !2655)
!2655 = !{!2653}
!2656 = !DILocation(line: 325, column: 25, scope: !2654, inlinedAt: !2657)
!2657 = !DILocation(line: 107, column: 22, scope: !2631, inlinedAt: !2634)
!2658 = !DILocation(line: 1240, column: 9, scope: !2618, inlinedAt: !2624)
!2659 = !DILocalVariable(name: "data", arg: 1, scope: !2660, file: !2661, line: 93, type: !324)
!2660 = distinct !DISubprogram(name: "from_raw_parts<&str>", linkageName: "_ZN4core5slice3raw14from_raw_parts17hc29d5c063d68a463E", scope: !2662, file: !2661, line: 93, type: !2663, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2665)
!2661 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!2662 = !DINamespace(name: "raw", scope: !1997)
!2663 = !DISubroutineType(types: !2664)
!2664 = !{!2610, !324, !9}
!2665 = !{!2659, !2666}
!2666 = !DILocalVariable(name: "len", arg: 2, scope: !2660, file: !2661, line: 93, type: !9)
!2667 = !DILocation(line: 93, column: 43, scope: !2660, inlinedAt: !2668)
!2668 = !DILocation(line: 2610, column: 18, scope: !2606, inlinedAt: !2616)
!2669 = !DILocalVariable(name: "data", arg: 1, scope: !2670, file: !273, line: 741, type: !324)
!2670 = distinct !DISubprogram(name: "slice_from_raw_parts<&str>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h87b02ce6482de319E", scope: !49, file: !273, line: 741, type: !2671, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2673)
!2671 = !DISubroutineType(types: !2672)
!2672 = !{!1350, !324, !9}
!2673 = !{!2669, !2674}
!2674 = !DILocalVariable(name: "len", arg: 2, scope: !2670, file: !273, line: 741, type: !9)
!2675 = !DILocation(line: 741, column: 38, scope: !2670, inlinedAt: !2676)
!2676 = !DILocation(line: 101, column: 11, scope: !2660, inlinedAt: !2668)
!2677 = !DILocalVariable(name: "self", arg: 1, scope: !2678, file: !2493, line: 59, type: !324)
!2678 = distinct !DISubprogram(name: "cast<&str, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h2a298991671b2a15E", scope: !2494, file: !2493, line: 59, type: !2549, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !2115, retainedNodes: !2679)
!2679 = !{!2677}
!2680 = !DILocation(line: 59, column: 26, scope: !2678, inlinedAt: !2681)
!2681 = !DILocation(line: 742, column: 25, scope: !2670, inlinedAt: !2676)
!2682 = !DILocation(line: 2610, column: 55, scope: !2606, inlinedAt: !2616)
!2683 = !DILocation(line: 93, column: 59, scope: !2660, inlinedAt: !2668)
!2684 = !DILocation(line: 741, column: 54, scope: !2670, inlinedAt: !2676)
!2685 = !DILocalVariable(name: "metadata", arg: 2, scope: !2686, file: !896, line: 113, type: !9)
!2686 = distinct !DISubprogram(name: "from_raw_parts<[&str]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h821e943a036de5b5E", scope: !897, file: !896, line: 111, type: !2687, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2689)
!2687 = !DISubroutineType(types: !2688)
!2688 = !{!1350, !6, !9}
!2689 = !{!2690, !2685}
!2690 = !DILocalVariable(name: "data_address", arg: 1, scope: !2686, file: !896, line: 112, type: !6)
!2691 = !DILocation(line: 113, column: 5, scope: !2686, inlinedAt: !2692)
!2692 = !DILocation(line: 742, column: 5, scope: !2670, inlinedAt: !2676)
!2693 = !DILocation(line: 60, column: 9, scope: !2678, inlinedAt: !2681)
!2694 = !DILocation(line: 112, column: 5, scope: !2686, inlinedAt: !2692)
!2695 = !DILocation(line: 118, column: 36, scope: !2686, inlinedAt: !2692)
!2696 = !DILocation(line: 118, column: 14, scope: !2686, inlinedAt: !2692)
!2697 = !DILocation(line: 1001, column: 17, scope: !2648, inlinedAt: !2651)
!2698 = !DILocation(line: 89, column: 23, scope: !2639, inlinedAt: !2647)
!2699 = !DILocalVariable(name: "self", arg: 1, scope: !2700, file: !1995, line: 735, type: !1350)
!2700 = distinct !DISubprogram(name: "as_ptr<&str>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h7e22d47f9cfd1844E", scope: !1996, file: !1995, line: 735, type: !2701, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2703)
!2701 = !DISubroutineType(types: !2702)
!2702 = !{!324, !2610}
!2703 = !{!2699}
!2704 = !DILocation(line: 735, column: 25, scope: !2700, inlinedAt: !2705)
!2705 = !DILocation(line: 90, column: 25, scope: !2639, inlinedAt: !2647)
!2706 = !DILocation(line: 736, column: 9, scope: !2700, inlinedAt: !2705)
!2707 = !DILocation(line: 90, column: 13, scope: !2638, inlinedAt: !2647)
!2708 = !DILocalVariable(name: "self", arg: 1, scope: !2709, file: !2493, line: 917, type: !324)
!2709 = distinct !DISubprogram(name: "add<&str>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$3add17h0cf026d20cdd3804E", scope: !2494, file: !2493, line: 917, type: !2496, scopeLine: 917, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2710)
!2710 = !{!2708, !2711}
!2711 = !DILocalVariable(name: "count", arg: 2, scope: !2709, file: !2493, line: 917, type: !9)
!2712 = !DILocation(line: 917, column: 29, scope: !2709, inlinedAt: !2713)
!2713 = !DILocation(line: 93, column: 79, scope: !2638, inlinedAt: !2647)
!2714 = !DILocation(line: 93, column: 33, scope: !2638, inlinedAt: !2647)
!2715 = !DILocation(line: 93, column: 83, scope: !2638, inlinedAt: !2647)
!2716 = !DILocation(line: 917, column: 35, scope: !2709, inlinedAt: !2713)
!2717 = !DILocation(line: 922, column: 18, scope: !2709, inlinedAt: !2713)
!2718 = !DILocation(line: 93, column: 30, scope: !2638, inlinedAt: !2647)
!2719 = !DILocation(line: 93, column: 53, scope: !2638, inlinedAt: !2647)
!2720 = !DILocalVariable(name: "addr", arg: 1, scope: !2721, file: !273, line: 569, type: !9)
!2721 = distinct !DISubprogram(name: "invalid<&str>", linkageName: "_ZN4core3ptr7invalid17hf31a8f5814cb938fE", scope: !49, file: !273, line: 569, type: !2722, scopeLine: 569, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2724)
!2722 = !DISubroutineType(types: !2723)
!2723 = !{!324, !9}
!2724 = !{!2720}
!2725 = !DILocation(line: 569, column: 25, scope: !2721, inlinedAt: !2726)
!2726 = !DILocation(line: 93, column: 45, scope: !2638, inlinedAt: !2647)
!2727 = !DILocation(line: 575, column: 14, scope: !2721, inlinedAt: !2726)
!2728 = !DILocation(line: 95, column: 48, scope: !2636, inlinedAt: !2647)
!2729 = !DILocalVariable(name: "ptr", arg: 1, scope: !2730, file: !617, line: 197, type: !1409)
!2730 = distinct !DISubprogram(name: "new_unchecked<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h4a2db5bc2046519dE", scope: !321, file: !617, line: 197, type: !1508, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, declaration: !1510, retainedNodes: !2731)
!2731 = !{!2729}
!2732 = !DILocation(line: 197, column: 39, scope: !2730, inlinedAt: !2733)
!2733 = !DILocation(line: 95, column: 25, scope: !2636, inlinedAt: !2647)
!2734 = !DILocalVariable(name: "ptr", arg: 1, scope: !2735, file: !617, line: 200, type: !1409)
!2735 = !DILexicalBlockFile(scope: !2736, file: !617, discriminator: 0)
!2736 = distinct !DISubprogram(name: "runtime<&str>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hfc5e8f1b7fb073caE", scope: !820, file: !729, line: 2507, type: !1517, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2737)
!2737 = !{!2734}
!2738 = !DILocation(line: 200, column: 13, scope: !2735, inlinedAt: !2739)
!2739 = !DILocation(line: 2519, column: 13, scope: !2740, inlinedAt: !2733)
!2740 = !DILexicalBlockFile(scope: !2730, file: !729, discriminator: 0)
!2741 = !DILocalVariable(name: "self", arg: 1, scope: !2742, file: !800, line: 34, type: !1409)
!2742 = distinct !DISubprogram(name: "is_null<&str>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17had9b4b5e2ab9ce81E", scope: !830, file: !800, line: 34, type: !1525, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !329, retainedNodes: !2743)
!2743 = !{!2741}
!2744 = !DILocation(line: 34, column: 26, scope: !2742, inlinedAt: !2745)
!2745 = !DILocation(line: 200, column: 138, scope: !2735, inlinedAt: !2739)
!2746 = !DILocation(line: 201, column: 13, scope: !2730, inlinedAt: !2733)
!2747 = !DILocation(line: 95, column: 64, scope: !2636, inlinedAt: !2647)
!2748 = !DILocation(line: 95, column: 13, scope: !2636, inlinedAt: !2647)
!2749 = !DILocation(line: 2752, column: 6, scope: !2597)
!2750 = distinct !DISubprogram(name: "main", linkageName: "_ZN12for_cf_cargo4main17hd17a532910f64cacE", scope: !2752, file: !2751, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !2753)
!2751 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "24055d721b126707da4c9932fd5b3fc0")
!2752 = !DINamespace(name: "for_cf_cargo", scope: null)
!2753 = !{!2754, !2756, !2758, !2760, !2762}
!2754 = !DILocalVariable(name: "strings", scope: !2755, file: !2751, line: 12, type: !312, align: 8)
!2755 = distinct !DILexicalBlock(scope: !2750, file: !2751, line: 12, column: 5)
!2756 = !DILocalVariable(name: "iter", scope: !2757, file: !2751, line: 13, type: !2446, align: 8)
!2757 = distinct !DILexicalBlock(scope: !2755, file: !2751, line: 13, column: 5)
!2758 = !DILocalVariable(name: "a", scope: !2759, file: !2751, line: 13, type: !2439, align: 8)
!2759 = distinct !DILexicalBlock(scope: !2757, file: !2751, line: 13, column: 23)
!2760 = !DILocalVariable(name: "c_str", scope: !2761, file: !2751, line: 14, type: !286, align: 8)
!2761 = distinct !DILexicalBlock(scope: !2759, file: !2751, line: 14, column: 9)
!2762 = !DILocalVariable(name: "raw_pt", scope: !2763, file: !2751, line: 15, type: !449, align: 8)
!2763 = distinct !DILexicalBlock(scope: !2761, file: !2751, line: 15, column: 9)
!2764 = !DILocation(line: 12, column: 9, scope: !2755)
!2765 = !DILocation(line: 13, column: 14, scope: !2757)
!2766 = !DILocation(line: 12, column: 19, scope: !2750)
!2767 = !DILocation(line: 13, column: 14, scope: !2755)
!2768 = !DILocation(line: 49, column: 1, scope: !2750)
!2769 = !DILocation(line: 13, column: 5, scope: !2757)
!2770 = !DILocation(line: 49, column: 2, scope: !2771)
!2771 = !DILexicalBlockFile(scope: !2750, file: !2751, discriminator: 0)
!2772 = !DILocation(line: 13, column: 9, scope: !2757)
!2773 = !DILocation(line: 13, column: 9, scope: !2759)
!2774 = !DILocation(line: 14, column: 34, scope: !2759)
!2775 = !DILocation(line: 14, column: 21, scope: !2759)
!2776 = !DILocation(line: 14, column: 13, scope: !2761)
!2777 = !DILocation(line: 15, column: 22, scope: !2761)
!2778 = !DILocation(line: 15, column: 13, scope: !2763)
!2779 = !DILocation(line: 17, column: 13, scope: !2763)
!2780 = !DILocation(line: 18, column: 21, scope: !2763)
!2781 = !DILocation(line: 18, column: 46, scope: !2763)
!2782 = !DILocation(line: 8, column: 1, scope: !2750)
