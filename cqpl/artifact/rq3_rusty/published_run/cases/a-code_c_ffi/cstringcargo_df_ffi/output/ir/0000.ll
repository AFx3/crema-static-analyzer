; ModuleID = '/tmp/project/target/debug/deps/cstringcargo-b51040d7c6c81567.ll'
source_filename = "2jzgyuyf0f4jf8ax"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::marker::PhantomData<[u8]>" = type {}
%"alloc::alloc::Global" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc214f029ce5724e0E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h65f5a4deea9ec1c8E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4d9d46ad4e52c939E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4d9d46ad4e52c939E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h8f8cc80bf6791770E", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_72b1f1a3d8b6e5dffb33799de98049fc = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"cane" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_ab5e18b45947d609e4209268de76c049 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00'\00\00\00%\00\00\00" }>, align 8
@alloc_ec3a93899648c56c505e17112929c0c6 = private unnamed_addr constant <{ [17 x i8] }> <{ [17 x i8] c"Original string: " }>, align 1
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_eca54c0c6cefca9abaa0946176168eaf = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_ec3a93899648c56c505e17112929c0c6, [8 x i8] c"\11\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h420e2942b1f84a3dE(ptr %f) unnamed_addr #0 !dbg !157 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !178
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !178
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !164, metadata !DIExpression()), !dbg !180
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !165, metadata !DIExpression()), !dbg !181
  call void @_ZN4core3ops8function6FnOnce9call_once17h6980ae48c2968d84E(ptr %f), !dbg !182
  call void asm sideeffect "", "~{memory}"(), !dbg !183, !srcloc !184
  ret void, !dbg !185
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h274697b2c2ce2915E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !186 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !193, metadata !DIExpression()), !dbg !199
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !194, metadata !DIExpression()), !dbg !200
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !195, metadata !DIExpression()), !dbg !201
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !196, metadata !DIExpression()), !dbg !202
  store ptr %main, ptr %_8, align 8, !dbg !203
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !204
  store i64 %0, ptr %_5, align 8, !dbg !204
  %v = load i64, ptr %_5, align 8, !dbg !205, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !205
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !197, metadata !DIExpression()), !dbg !206
  ret i64 %v, !dbg !207
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4d9d46ad4e52c939E"(ptr align 8 %_1) unnamed_addr #2 !dbg !208 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !214, metadata !DIExpression(DW_OP_deref)), !dbg !215
  %_4 = load ptr, ptr %_1, align 8, !dbg !216, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h420e2942b1f84a3dE(ptr %_4), !dbg !217
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h5acecc4019bffaafE"(), !dbg !217
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !236
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !238, metadata !DIExpression()), !dbg !247
  %_0 = zext i8 %self to i32, !dbg !249
  ret i32 %_0, !dbg !250
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h33a148458d2c97caE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !251 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !382
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !381, metadata !DIExpression()), !dbg !383
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !384
  br i1 %_4, label %bb1, label %bb2, !dbg !384

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !385
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !386
  %4 = zext i1 %_7 to i8, !dbg !384
  store i8 %4, ptr %_3, align 1, !dbg !384
  br label %bb3, !dbg !384

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !384
  br label %bb3, !dbg !384

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !384, !range !387, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !384
  br i1 %6, label %bb4, label %bb5, !dbg !384

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !388
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !389
  store ptr %pieces.0, ptr %7, align 8, !dbg !389
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !389
  store i64 %pieces.1, ptr %8, align 8, !dbg !389
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !389
  %10 = load ptr, ptr %9, align 8, !dbg !389, !align !390, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !389
  %12 = load i64, ptr %11, align 8, !dbg !389
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !389
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !389
  store ptr %10, ptr %14, align 8, !dbg !389
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !389
  store i64 %12, ptr %15, align 8, !dbg !389
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !389
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !389
  store ptr %args.0, ptr %17, align 8, !dbg !389
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !389
  store i64 %args.1, ptr %18, align 8, !dbg !389
  ret void, !dbg !391

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !392
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !392
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !392
  store i64 1, ptr %20, align 8, !dbg !392
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !393, metadata !DIExpression()), !dbg !399
  store ptr null, ptr %_16, align 8, !dbg !403
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !404
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !404
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !404
  store i64 1, ptr %22, align 8, !dbg !404
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !404
  %24 = load ptr, ptr %23, align 8, !dbg !404, !align !390, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !404
  %26 = load i64, ptr %25, align 8, !dbg !404
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !404
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !404
  store ptr %24, ptr %28, align 8, !dbg !404
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !404
  store i64 %26, ptr %29, align 8, !dbg !404
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !404
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !404
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !404
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !404
  store i64 0, ptr %32, align 8, !dbg !404
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !405
  unreachable, !dbg !405
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h65f5a4deea9ec1c8E"(ptr %_1) unnamed_addr #2 !dbg !406 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !415, metadata !DIExpression()), !dbg !420
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !416, metadata !DIExpression()), !dbg !420
  %0 = load ptr, ptr %_1, align 8, !dbg !420, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb05eb563232acac2E(ptr %0), !dbg !420
  ret i32 %_0, !dbg !420
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h6980ae48c2968d84E(ptr %_1) unnamed_addr #2 !dbg !421 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !423, metadata !DIExpression()), !dbg !427
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !424, metadata !DIExpression()), !dbg !427
  call void %_1(), !dbg !427
  ret void, !dbg !427
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb05eb563232acac2E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !428 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !432, metadata !DIExpression()), !dbg !434
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !433, metadata !DIExpression()), !dbg !434
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4d9d46ad4e52c939E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !434

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !434, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !434
  %4 = load i32, ptr %3, align 8, !dbg !434, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !434
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !434
  resume { ptr, i32 } %6, !dbg !434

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
  ret i32 %_0, !dbg !434
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h934d5f84a6dd3242E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !435 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !441, metadata !DIExpression()), !dbg !444
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3d5365314707c826E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !444

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hf89d4c660ea99d84E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !444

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hf89d4c660ea99d84E"(ptr align 8 %_1), !dbg !444
  ret void, !dbg !444

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !444
  unreachable, !dbg !444

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !444, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !444
  %11 = load i32, ptr %10, align 8, !dbg !444, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !444
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !444
  resume { ptr, i32 } %13, !dbg !444
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h0ed77bc47c4168b5E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !445 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !457, metadata !DIExpression()), !dbg !460
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h8f39fa002d6823f9E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !460

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hab758dec8daa5942E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !460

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hab758dec8daa5942E"(ptr align 8 %_1), !dbg !460
  ret void, !dbg !460

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !460
  unreachable, !dbg !460

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !460, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !460
  %11 = load i32, ptr %10, align 8, !dbg !460, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !460
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !460
  resume { ptr, i32 } %13, !dbg !460
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h8f8cc80bf6791770E"(ptr align 8 %_1) unnamed_addr #1 !dbg !461 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !466, metadata !DIExpression()), !dbg !469
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h934d5f84a6dd3242E"(ptr align 8 %_1), !dbg !469
  ret void, !dbg !469
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hf89d4c660ea99d84E"(ptr align 8 %_1) unnamed_addr #1 !dbg !470 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !475, metadata !DIExpression()), !dbg !478
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h1a33b2efaf704919E"(ptr align 8 %_1), !dbg !478
  ret void, !dbg !478
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hab758dec8daa5942E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !479 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !484, metadata !DIExpression()), !dbg !487
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !487
  %_6.0 = load ptr, ptr %1, align 8, !dbg !487, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !487
  %_6.1 = load i64, ptr %2, align 8, !dbg !487, !noundef !23
  br label %bb3, !dbg !487

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7c8a2e63508064c3E"(ptr align 8 %_1), !dbg !487
  ret void, !dbg !487

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7c8a2e63508064c3E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !487

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !487
  unreachable, !dbg !487

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !487, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !487
  %8 = load i32, ptr %7, align 8, !dbg !487, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !487
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !487
  resume { ptr, i32 } %10, !dbg !487
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc214f029ce5724e0E"(ptr align 8 %_1) unnamed_addr #2 !dbg !488 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !492, metadata !DIExpression()), !dbg !495
  ret void, !dbg !495
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hae621c3d69dd7e33E"(ptr align 8 %self, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !496 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !525, metadata !DIExpression()), !dbg !530
  call void @llvm.dbg.declare(metadata ptr %e, metadata !528, metadata !DIExpression()), !dbg !531
  %2 = load ptr, ptr %self, align 8, !dbg !532, !noundef !23
  %3 = ptrtoint ptr %2 to i64, !dbg !532
  %4 = icmp eq i64 %3, 0, !dbg !532
  %_2 = select i1 %4, i64 0, i64 1, !dbg !532
  %5 = icmp eq i64 %_2, 0, !dbg !533
  br i1 %5, label %bb3, label %bb1, !dbg !533

bb3:                                              ; preds = %start
  %6 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !534
  %7 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 0, !dbg !534
  %t.0 = load ptr, ptr %7, align 8, !dbg !534, !nonnull !23, !align !535, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 1, !dbg !534
  %t.1 = load i64, ptr %8, align 8, !dbg !534, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !534
  store ptr %t.0, ptr %9, align 8, !dbg !534
  %10 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !534
  store i64 %t.1, ptr %10, align 8, !dbg !534
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !526, metadata !DIExpression()), !dbg !536
  %11 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !537
  %12 = insertvalue { ptr, i64 } %11, i64 %t.1, 1, !dbg !537
  ret { ptr, i64 } %12, !dbg !537

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !538
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #10
          to label %unreachable unwind label %cleanup, !dbg !539

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h8f8cc80bf6791770E"(ptr align 8 %e) #11
          to label %bb5 unwind label %terminate, !dbg !540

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
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !541
  unreachable, !dbg !541

bb5:                                              ; preds = %bb4
  %21 = load ptr, ptr %1, align 8, !dbg !541, !noundef !23
  %22 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !541
  %23 = load i32, ptr %22, align 8, !dbg !541, !noundef !23
  %24 = insertvalue { ptr, i32 } poison, ptr %21, 0, !dbg !541
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1, !dbg !541
  resume { ptr, i32 } %25, !dbg !541

bb2:                                              ; No predecessors!
  unreachable, !dbg !532
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h5acecc4019bffaafE"() unnamed_addr #2 !dbg !542 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !547, metadata !DIExpression()), !dbg !549
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !548, metadata !DIExpression()), !dbg !549
  ret i8 0, !dbg !550
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17hd5f4fc463b10226eE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !551 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !559, metadata !DIExpression()), !dbg !560
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !561
  ret void, !dbg !562
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h0f77ba23fe7ceae1E(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !563 {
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
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !571, metadata !DIExpression()), !dbg !602
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !610, metadata !DIExpression()), !dbg !621
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !623, metadata !DIExpression()), !dbg !632
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !632
  store ptr %self.0, ptr %0, align 8, !dbg !632
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !632
  store i64 %self.1, ptr %1, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !570, metadata !DIExpression()), !dbg !634
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !635, metadata !DIExpression()), !dbg !648
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !650, metadata !DIExpression()), !dbg !657
  call void @llvm.dbg.declare(metadata ptr %this, metadata !641, metadata !DIExpression()), !dbg !659
  store ptr %this, ptr %self.ref0.dbg.spill, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !660, metadata !DIExpression()), !dbg !669
  store ptr %this, ptr %src.ref0.dbg.spill, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !671, metadata !DIExpression()), !dbg !677
  store ptr %self, ptr %self.ref0.dbg.spill2, align 8, !dbg !632
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !679, metadata !DIExpression()), !dbg !690
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !702, metadata !DIExpression()), !dbg !709
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !589, metadata !DIExpression()), !dbg !711
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !712, metadata !DIExpression()), !dbg !718
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !727, metadata !DIExpression()), !dbg !730
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !732, metadata !DIExpression()), !dbg !739
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !589, metadata !DIExpression()), !dbg !711
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !727, metadata !DIExpression()), !dbg !730
  %2 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !741
  store ptr %self.0, ptr %2, align 8, !dbg !741
  %3 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !741
  store i64 %self.1, ptr %3, align 8, !dbg !741
  %4 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !742
  %b.0 = load ptr, ptr %4, align 8, !dbg !742, !nonnull !23, !align !535, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !742
  %b.1 = load i64, ptr %5, align 8, !dbg !742, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0, !dbg !742
  store ptr %b.0, ptr %6, align 8, !dbg !742
  %7 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1, !dbg !742
  store i64 %b.1, ptr %7, align 8, !dbg !742
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !608, metadata !DIExpression()), !dbg !743
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !588, metadata !DIExpression()), !dbg !744
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !620, metadata !DIExpression()), !dbg !745
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !700, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !747, metadata !DIExpression()), !dbg !753
  %8 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !754
  store ptr %b.0, ptr %8, align 8, !dbg !754
  %9 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !754
  store i64 %b.1, ptr %9, align 8, !dbg !754
  %10 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !691
  %self.04 = load ptr, ptr %10, align 8, !dbg !691, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !691
  %self.15 = load i64, ptr %11, align 8, !dbg !691, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 0, !dbg !691
  store ptr %self.04, ptr %12, align 8, !dbg !691
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 1, !dbg !691
  store i64 %self.15, ptr %13, align 8, !dbg !691
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !702, metadata !DIExpression()), !dbg !709
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !755, metadata !DIExpression()), !dbg !758
  %14 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !760
  store ptr %self.04, ptr %14, align 8, !dbg !760
  %15 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !760
  store i64 %self.15, ptr %15, align 8, !dbg !760
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !725, metadata !DIExpression()), !dbg !761
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !762, metadata !DIExpression()), !dbg !768
  %16 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !770
  store ptr %self.04, ptr %16, align 8, !dbg !770
  %17 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !770
  store i64 %self.15, ptr %17, align 8, !dbg !770
  %18 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !771
  %_13.0 = load ptr, ptr %18, align 8, !dbg !771, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !771
  %_13.1 = load i64, ptr %19, align 8, !dbg !771, !noundef !23
  ret ptr %_13.0, !dbg !772
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h06b931fd62313a1aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !773 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !806, metadata !DIExpression()), !dbg !813
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !811, metadata !DIExpression()), !dbg !814
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !815, metadata !DIExpression()), !dbg !822
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !833, metadata !DIExpression()), !dbg !844
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !846, metadata !DIExpression()), !dbg !850
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !852, metadata !DIExpression()), !dbg !858
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !860, metadata !DIExpression()), !dbg !863
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !852, metadata !DIExpression()), !dbg !858
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !833, metadata !DIExpression()), !dbg !844
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !846, metadata !DIExpression()), !dbg !850
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !831, metadata !DIExpression()), !dbg !865
  br i1 false, label %bb1, label %bb2, !dbg !866

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !867
  %_4 = load i64, ptr %0, align 8, !dbg !867, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !867
  %1 = zext i1 %_3 to i8, !dbg !866
  store i8 %1, ptr %_2, align 1, !dbg !866
  br label %bb3, !dbg !866

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !866
  br label %bb3, !dbg !866

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !866, !range !387, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !866
  br i1 %3, label %bb4, label %bb5, !dbg !866

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !868
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !807, metadata !DIExpression()), !dbg !874
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !875, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !885, metadata !DIExpression()), !dbg !892
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !894, metadata !DIExpression()), !dbg !903
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !906, metadata !DIExpression()), !dbg !917
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !919, metadata !DIExpression()), !dbg !925
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !927
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !930, metadata !DIExpression()), !dbg !937
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !939
  %rhs = load i64, ptr %4, align 8, !dbg !939, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !939
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !936, metadata !DIExpression()), !dbg !937
  %size = mul nuw i64 1, %rhs, !dbg !937
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !937
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !809, metadata !DIExpression()), !dbg !940
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !882, metadata !DIExpression()), !dbg !941
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !942
  store i64 %size, ptr %5, align 8, !dbg !942
  store i64 1, ptr %layout, align 8, !dbg !942
  %self7 = load ptr, ptr %self, align 8, !dbg !943, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !943
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !831, metadata !DIExpression()), !dbg !865
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !944, metadata !DIExpression()), !dbg !950
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !952, metadata !DIExpression()), !dbg !955
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !957
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !958, metadata !DIExpression()), !dbg !964
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !966, metadata !DIExpression()), !dbg !974
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !977, metadata !DIExpression()), !dbg !985
  store ptr %self7, ptr %self1, align 8, !dbg !987
  %_20 = load ptr, ptr %self1, align 8, !dbg !988, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !988
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !989, metadata !DIExpression()), !dbg !995
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !997, metadata !DIExpression()), !dbg !1000
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1002, metadata !DIExpression()), !dbg !1006
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1009, metadata !DIExpression()), !dbg !1012
  store ptr %_20, ptr %self2, align 8, !dbg !1014
  %_25 = load ptr, ptr %self2, align 8, !dbg !1015, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1016, metadata !DIExpression()), !dbg !1019
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1021, metadata !DIExpression()), !dbg !1025
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1028, metadata !DIExpression()), !dbg !1031
  store ptr %_25, ptr %_11, align 8, !dbg !1033
  %6 = load ptr, ptr %_11, align 8, !dbg !1034, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1034
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1034
  %8 = load i64, ptr %7, align 8, !dbg !1034, !range !1035, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1034
  %10 = load i64, ptr %9, align 8, !dbg !1034, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1034
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1034
  store i64 %8, ptr %12, align 8, !dbg !1034
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1034
  store i64 %10, ptr %13, align 8, !dbg !1034
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1036
  br label %bb6, !dbg !1037

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1038
  store i64 0, ptr %14, align 8, !dbg !1038
  br label %bb6, !dbg !1037

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1039
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab02f8f24a46fd90E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1040 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1047, metadata !DIExpression()), !dbg !1050
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1048, metadata !DIExpression()), !dbg !1051
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1052, metadata !DIExpression()), !dbg !1055
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1049, metadata !DIExpression()), !dbg !1057
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1058, metadata !DIExpression()), !dbg !1066
  %2 = icmp eq i64 %layout.1, 0, !dbg !1068
  br i1 %2, label %bb2, label %bb1, !dbg !1068

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1069

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1070
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1071, metadata !DIExpression()), !dbg !1077
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1076, metadata !DIExpression()), !dbg !1080
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1081, metadata !DIExpression()), !dbg !1084
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1086, metadata !DIExpression()), !dbg !1090
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1076, metadata !DIExpression()), !dbg !1080
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1081, metadata !DIExpression()), !dbg !1084
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1086, metadata !DIExpression()), !dbg !1090
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1092, metadata !DIExpression()), !dbg !1098
  store i64 %layout.0, ptr %_8, align 8, !dbg !1100
  %_9 = load i64, ptr %_8, align 8, !dbg !1100, !range !1035, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1100
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1100
  %_12 = and i1 %_10, %_11, !dbg !1100
  call void @llvm.assume(i1 %_12), !dbg !1100
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1101
  br label %bb3, !dbg !1069

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1102
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h8f39fa002d6823f9E"(ptr align 8 %self) unnamed_addr #2 !dbg !1103 {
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
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !1110
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !1120, metadata !DIExpression()), !dbg !1110
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !1124
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1132, metadata !DIExpression()), !dbg !1124
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !1137
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !1134, metadata !DIExpression()), !dbg !1137
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !1138
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !1145, metadata !DIExpression()), !dbg !1138
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !1149
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !1155, metadata !DIExpression()), !dbg !1149
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !1149
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1109, metadata !DIExpression()), !dbg !1157
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1158
  %_2.0 = load ptr, ptr %0, align 8, !dbg !1158, !nonnull !23, !align !535, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1158
  %_2.1 = load i64, ptr %1, align 8, !dbg !1158, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !1158
  store ptr %_2.0, ptr %2, align 8, !dbg !1158
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !1158
  store i64 %_2.1, ptr %3, align 8, !dbg !1158
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1119, metadata !DIExpression()), !dbg !1159
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !1160
  store ptr %_2.0, ptr %4, align 8, !dbg !1160
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !1160
  store i64 %_2.1, ptr %5, align 8, !dbg !1160
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1133, metadata !DIExpression()), !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1146, metadata !DIExpression()), !dbg !1138
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1162, metadata !DIExpression()), !dbg !1168
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1170, metadata !DIExpression()), !dbg !1175
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !1177
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1154, metadata !DIExpression()), !dbg !1178
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !1179
  store i8 0, ptr %_4, align 1, !dbg !1180
  ret void, !dbg !1181
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3d5365314707c826E"(ptr align 8 %self) unnamed_addr #1 !dbg !1182 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1189, metadata !DIExpression()), !dbg !1190
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1191, metadata !DIExpression()), !dbg !1197
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !390, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1199, metadata !DIExpression()), !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1207, metadata !DIExpression()), !dbg !1210
  %self2 = load ptr, ptr %self, align 8, !dbg !1212, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1212
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1207, metadata !DIExpression()), !dbg !1210
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1213, metadata !DIExpression()), !dbg !1216
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1218
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1219, metadata !DIExpression()), !dbg !1225
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1227, metadata !DIExpression()), !dbg !1235
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1237
  %len = load i64, ptr %1, align 8, !dbg !1237, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1237
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1224, metadata !DIExpression()), !dbg !1238
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1239, metadata !DIExpression()), !dbg !1247
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1249
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1246, metadata !DIExpression()), !dbg !1250
  store ptr %self2, ptr %_10, align 8, !dbg !1251
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1251
  store i64 %len, ptr %2, align 8, !dbg !1251
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1252
  %4 = load ptr, ptr %3, align 8, !dbg !1252, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1252
  %6 = load i64, ptr %5, align 8, !dbg !1252, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1252
  store ptr %4, ptr %7, align 8, !dbg !1252
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1252
  store i64 %6, ptr %8, align 8, !dbg !1252
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1252
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1252, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1252
  %_2.1 = load i64, ptr %10, align 8, !dbg !1252, !noundef !23
  ret void, !dbg !1253
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7c8a2e63508064c3E"(ptr align 8 %self) unnamed_addr #2 !dbg !1254 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1260, metadata !DIExpression()), !dbg !1265
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1263, metadata !DIExpression()), !dbg !1266
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1267, metadata !DIExpression()), !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1272, metadata !DIExpression()), !dbg !1275
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1284, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1289, metadata !DIExpression()), !dbg !1292
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1294, metadata !DIExpression()), !dbg !1297
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1289, metadata !DIExpression()), !dbg !1292
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1284, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1261, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1300, metadata !DIExpression()), !dbg !1303
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1282, metadata !DIExpression()), !dbg !1305
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1306
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !1306, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1306
  %ptr.1 = load i64, ptr %3, align 8, !dbg !1306, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !1306
  store ptr %ptr.0, ptr %4, align 8, !dbg !1306
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !1306
  store i64 %ptr.1, ptr %5, align 8, !dbg !1306
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1261, metadata !DIExpression()), !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1300, metadata !DIExpression()), !dbg !1303
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1307, metadata !DIExpression()), !dbg !1310
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1282, metadata !DIExpression()), !dbg !1305
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1312, metadata !DIExpression()), !dbg !1318
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1320, metadata !DIExpression()), !dbg !1323
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !1325
  store ptr %ptr.0, ptr %6, align 8, !dbg !1325
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !1325
  store i64 %ptr.1, ptr %7, align 8, !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1326, metadata !DIExpression()), !dbg !1335
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1337, metadata !DIExpression()), !dbg !1342
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1344, metadata !DIExpression()), !dbg !1347
  %8 = mul nsw i64 %ptr.1, 1, !dbg !1349
  store i64 %8, ptr %1, align 8, !dbg !1349
  %_10 = load i64, ptr %1, align 8, !dbg !1349, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !1350
  store i64 1, ptr %0, align 8, !dbg !1350
  %_11 = load i64, ptr %0, align 8, !dbg !1350, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1351
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1332, metadata !DIExpression()), !dbg !1352
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1353, metadata !DIExpression()), !dbg !1357
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1351
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1334, metadata !DIExpression()), !dbg !1359
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1356, metadata !DIExpression()), !dbg !1360
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1361, metadata !DIExpression()), !dbg !1364
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1366, metadata !DIExpression()), !dbg !1370
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1373, metadata !DIExpression()), !dbg !1377
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1379, metadata !DIExpression()), !dbg !1383
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1385
  store i64 %_10, ptr %10, align 8, !dbg !1385
  store i64 %_11, ptr %layout, align 8, !dbg !1385
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1386
  %_5 = load i64, ptr %11, align 8, !dbg !1386, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !1387
  br i1 %12, label %bb3, label %bb1, !dbg !1387

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1388

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !1389
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1390, metadata !DIExpression()), !dbg !1393
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1395, metadata !DIExpression()), !dbg !1399
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1402, metadata !DIExpression()), !dbg !1405
  store ptr %ptr.0, ptr %self1, align 8, !dbg !1407
  %_22 = load ptr, ptr %self1, align 8, !dbg !1408, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1408
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1409, metadata !DIExpression()), !dbg !1412
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1414, metadata !DIExpression()), !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1419, metadata !DIExpression()), !dbg !1423
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1426, metadata !DIExpression()), !dbg !1429
  store ptr %_22, ptr %unique, align 8, !dbg !1431
  %_27 = load ptr, ptr %unique, align 8, !dbg !1432, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1432
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1433, metadata !DIExpression()), !dbg !1436
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1438, metadata !DIExpression()), !dbg !1442
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1445, metadata !DIExpression()), !dbg !1448
  store ptr %_27, ptr %_8, align 8, !dbg !1450
  %13 = load ptr, ptr %_8, align 8, !dbg !1451, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1451
  %15 = load i64, ptr %14, align 8, !dbg !1451, !range !1035, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1451
  %17 = load i64, ptr %16, align 8, !dbg !1451, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab02f8f24a46fd90E"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !1451
  br label %bb4, !dbg !1388

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1452
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h1a33b2efaf704919E"(ptr align 8 %self) unnamed_addr #1 !dbg !1453 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1459, metadata !DIExpression()), !dbg !1463
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h06b931fd62313a1aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1464
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1465
  %1 = load i64, ptr %0, align 8, !dbg !1465, !range !1466, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1465
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1465
  %3 = icmp eq i64 %_4, 1, !dbg !1465
  br i1 %3, label %bb2, label %bb4, !dbg !1465

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1467, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1467
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1460, metadata !DIExpression()), !dbg !1467
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1468
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1468
  %layout.0 = load i64, ptr %5, align 8, !dbg !1468, !range !1035, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1468
  %layout.1 = load i64, ptr %6, align 8, !dbg !1468, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1468
  store i64 %layout.0, ptr %7, align 8, !dbg !1468
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1468
  store i64 %layout.1, ptr %8, align 8, !dbg !1468
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1462, metadata !DIExpression()), !dbg !1468
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab02f8f24a46fd90E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1469
  br label %bb4, !dbg !1470

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1471
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN12cstringcargo4main17haed888ef18acdb22E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1472 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %0 = alloca { ptr, i32 }, align 8
  %_18 = alloca i8, align 1
  %_15 = alloca { ptr, i64 }, align 8
  %_8 = alloca [1 x { ptr, ptr }], align 8
  %_4 = alloca %"core::fmt::Arguments<'_>", align 8
  %_2 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %c_string = alloca { ptr, i64 }, align 8
  call void @llvm.dbg.declare(metadata ptr %c_string, metadata !1476, metadata !DIExpression()), !dbg !1480
  store i8 0, ptr %_18, align 1, !dbg !1481
  call void @_ZN5alloc3ffi5c_str7CString3new17hd5f4fc463b10226eE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_2, ptr align 1 @alloc_72b1f1a3d8b6e5dffb33799de98049fc, i64 4), !dbg !1482
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hae621c3d69dd7e33E"(ptr align 8 %_2, ptr align 8 @alloc_ab5e18b45947d609e4209268de76c049), !dbg !1482
  store { ptr, i64 } %1, ptr %c_string, align 8, !dbg !1482
  store i8 1, ptr %_18, align 1, !dbg !1483
  store ptr %c_string, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1484, metadata !DIExpression()), !dbg !1491
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1493, metadata !DIExpression()), !dbg !1503
  store ptr @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E", ptr %f.dbg.spill.i, align 8, !dbg !1505
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1502, metadata !DIExpression()), !dbg !1506
  store ptr %c_string, ptr %_0.i, align 8, !dbg !1507
  %2 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1507
  store ptr @"_ZN63_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c84f250b8948ae6E", ptr %2, align 8, !dbg !1507
  %3 = load ptr, ptr %_0.i, align 8, !dbg !1508, !nonnull !23, !align !535, !noundef !23
  %4 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1508
  %5 = load ptr, ptr %4, align 8, !dbg !1508, !nonnull !23, !noundef !23
  %6 = insertvalue { ptr, ptr } poison, ptr %3, 0, !dbg !1508
  %7 = insertvalue { ptr, ptr } %6, ptr %5, 1, !dbg !1508
  br label %bb3, !dbg !1508

bb12:                                             ; preds = %cleanup
  %8 = load i8, ptr %_18, align 1, !dbg !1509, !range !387, !noundef !23
  %9 = trunc i8 %8 to i1, !dbg !1509
  br i1 %9, label %bb11, label %bb10, !dbg !1509

cleanup:                                          ; preds = %bb8, %bb7, %bb6, %bb5, %bb4, %bb3
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  %12 = extractvalue { ptr, i32 } %10, 1
  %13 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %11, ptr %13, align 8
  %14 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %12, ptr %14, align 8
  br label %bb12

bb3:                                              ; preds = %start
  %_9.0 = extractvalue { ptr, ptr } %7, 0, !dbg !1510
  %_9.1 = extractvalue { ptr, ptr } %7, 1, !dbg !1510
  %15 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_8, i64 0, i64 0, !dbg !1510
  %16 = getelementptr inbounds { ptr, ptr }, ptr %15, i32 0, i32 0, !dbg !1510
  store ptr %_9.0, ptr %16, align 8, !dbg !1510
  %17 = getelementptr inbounds { ptr, ptr }, ptr %15, i32 0, i32 1, !dbg !1510
  store ptr %_9.1, ptr %17, align 8, !dbg !1510
  invoke void @_ZN4core3fmt9Arguments6new_v117h33a148458d2c97caE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_4, ptr align 8 @alloc_eca54c0c6cefca9abaa0946176168eaf, i64 2, ptr align 8 %_8, i64 1)
          to label %bb4 unwind label %cleanup, !dbg !1510

bb4:                                              ; preds = %bb3
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_4)
          to label %bb5 unwind label %cleanup, !dbg !1510

bb5:                                              ; preds = %bb4
  store i8 0, ptr %_18, align 1, !dbg !1511
  %18 = getelementptr inbounds { ptr, i64 }, ptr %c_string, i32 0, i32 0, !dbg !1511
  %_12.0 = load ptr, ptr %18, align 8, !dbg !1511, !nonnull !23, !align !535, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %c_string, i32 0, i32 1, !dbg !1511
  %_12.1 = load i64, ptr %19, align 8, !dbg !1511, !noundef !23
  %ptr = invoke ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h0f77ba23fe7ceae1E(ptr align 1 %_12.0, i64 %_12.1)
          to label %bb6 unwind label %cleanup, !dbg !1511

bb6:                                              ; preds = %bb5
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1511
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1478, metadata !DIExpression()), !dbg !1512
  invoke void @modify_and_free_string(ptr %ptr)
          to label %bb7 unwind label %cleanup, !dbg !1513

bb7:                                              ; preds = %bb6
  %20 = invoke { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr %ptr)
          to label %bb8 unwind label %cleanup, !dbg !1514

bb8:                                              ; preds = %bb7
  store { ptr, i64 } %20, ptr %_15, align 8, !dbg !1514
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h0ed77bc47c4168b5E"(ptr align 8 %_15)
          to label %bb9 unwind label %cleanup, !dbg !1515

bb9:                                              ; preds = %bb8
  store i8 0, ptr %_18, align 1, !dbg !1509
  ret void, !dbg !1516

bb10:                                             ; preds = %bb11, %bb12
  %21 = load ptr, ptr %0, align 8, !dbg !1517, !noundef !23
  %22 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1517
  %23 = load i32, ptr %22, align 8, !dbg !1517, !noundef !23
  %24 = insertvalue { ptr, i32 } poison, ptr %21, 0, !dbg !1517
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1, !dbg !1517
  resume { ptr, i32 } %25, !dbg !1517

bb11:                                             ; preds = %bb12
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h0ed77bc47c4168b5E"(ptr align 8 %c_string) #11
          to label %bb10 unwind label %terminate, !dbg !1509

terminate:                                        ; preds = %bb11
  %26 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %27 = extractvalue { ptr, i32 } %26, 0
  %28 = extractvalue { ptr, i32 } %26, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1517
  unreachable, !dbg !1517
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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1, i64, ptr align 1, ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @modify_and_free_string(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h274697b2c2ce2915E(ptr @_ZN12cstringcargo4main17haed888ef18acdb22E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #8 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nonlazybind "target-cpu"="x86-64" }
attributes #10 = { noreturn }
attributes #11 = { noinline }
attributes #12 = { noinline noreturn nounwind }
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
!77 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !78, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !79, globals: !156, splitDebugInlining: false)
!78 = !DIFile(filename: "src/main.rs/@/2jzgyuyf0f4jf8ax", directory: "/tmp/project")
!79 = !{!80, !88}
!80 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Alignment", scope: !81, file: !2, baseType: !58, size: 8, align: 8, flags: DIFlagEnumClass, elements: !83)
!81 = !DINamespace(name: "rt", scope: !82)
!82 = !DINamespace(name: "fmt", scope: !50)
!83 = !{!84, !85, !86, !87}
!84 = !DIEnumerator(name: "Left", value: 0, isUnsigned: true)
!85 = !DIEnumerator(name: "Right", value: 1, isUnsigned: true)
!86 = !DIEnumerator(name: "Center", value: 2, isUnsigned: true)
!87 = !DIEnumerator(name: "Unknown", value: 3, isUnsigned: true)
!88 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !89, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagEnumClass, elements: !91)
!89 = !DINamespace(name: "alignment", scope: !49)
!90 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!91 = !{!92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155}
!92 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!114 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!115 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!116 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!117 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!118 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!122 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!123 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!124 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!125 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!126 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!127 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!128 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!129 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!130 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!131 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!132 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!133 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!134 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!135 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!136 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!137 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!138 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!139 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!140 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!141 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!142 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!143 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!144 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!145 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!146 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!147 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!148 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!149 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!150 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!151 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!152 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!153 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!154 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!155 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!156 = !{!0, !24}
!157 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h420e2942b1f84a3dE", scope: !159, file: !158, line: 131, type: !161, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !167, retainedNodes: !163)
!158 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!159 = !DINamespace(name: "backtrace", scope: !160)
!160 = !DINamespace(name: "sys_common", scope: !17)
!161 = !DISubroutineType(types: !162)
!162 = !{null, !20}
!163 = !{!164, !165}
!164 = !DILocalVariable(name: "f", arg: 1, scope: !157, file: !158, line: 131, type: !20)
!165 = !DILocalVariable(name: "result", scope: !166, file: !158, line: 135, type: !7, align: 1)
!166 = distinct !DILexicalBlock(scope: !157, file: !158, line: 135, column: 5)
!167 = !{!168, !169}
!168 = !DITemplateTypeParameter(name: "F", type: !20)
!169 = !DITemplateTypeParameter(name: "T", type: !7)
!170 = !DILocalVariable(name: "dummy", scope: !171, file: !172, line: 292, type: !7, align: 1)
!171 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h909243162dca718cE", scope: !173, file: !172, line: 292, type: !174, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !176)
!172 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!173 = !DINamespace(name: "hint", scope: !50)
!174 = !DISubroutineType(types: !175)
!175 = !{null, !7}
!176 = !{!170}
!177 = !{!169}
!178 = !DILocation(line: 292, column: 27, scope: !171, inlinedAt: !179)
!179 = !DILocation(line: 138, column: 5, scope: !166)
!180 = !DILocation(line: 131, column: 43, scope: !157)
!181 = !DILocation(line: 135, column: 9, scope: !166)
!182 = !DILocation(line: 135, column: 18, scope: !157)
!183 = !DILocation(line: 293, column: 5, scope: !171, inlinedAt: !179)
!184 = !{i32 2427763}
!185 = !DILocation(line: 141, column: 2, scope: !157)
!186 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h274697b2c2ce2915E", scope: !16, file: !187, line: 159, type: !188, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !192)
!187 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!188 = !DISubroutineType(types: !189)
!189 = !{!190, !20, !190, !191, !58}
!190 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !57, size: 64, align: 64, dwarfAddressSpace: 0)
!192 = !{!193, !194, !195, !196, !197}
!193 = !DILocalVariable(name: "main", arg: 1, scope: !186, file: !187, line: 160, type: !20)
!194 = !DILocalVariable(name: "argc", arg: 2, scope: !186, file: !187, line: 161, type: !190)
!195 = !DILocalVariable(name: "argv", arg: 3, scope: !186, file: !187, line: 162, type: !191)
!196 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !186, file: !187, line: 163, type: !58)
!197 = !DILocalVariable(name: "v", scope: !198, file: !187, line: 165, type: !190, align: 8)
!198 = distinct !DILexicalBlock(scope: !186, file: !187, line: 165, column: 5)
!199 = !DILocation(line: 160, column: 5, scope: !186)
!200 = !DILocation(line: 161, column: 5, scope: !186)
!201 = !DILocation(line: 162, column: 5, scope: !186)
!202 = !DILocation(line: 163, column: 5, scope: !186)
!203 = !DILocation(line: 166, column: 10, scope: !186)
!204 = !DILocation(line: 165, column: 17, scope: !186)
!205 = !DILocation(line: 165, column: 12, scope: !186)
!206 = !DILocation(line: 165, column: 12, scope: !198)
!207 = !DILocation(line: 172, column: 2, scope: !186)
!208 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h4d9d46ad4e52c939E", scope: !15, file: !187, line: 166, type: !209, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !213)
!209 = !DISubroutineType(types: !210)
!210 = !{!211, !212}
!211 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !{!214}
!214 = !DILocalVariable(name: "main", scope: !208, file: !187, line: 160, type: !20, align: 8)
!215 = !DILocation(line: 160, column: 5, scope: !208)
!216 = !DILocation(line: 166, column: 77, scope: !208)
!217 = !DILocation(line: 166, column: 18, scope: !208)
!218 = !DILocalVariable(name: "self", arg: 1, scope: !219, file: !220, line: 1888, type: !221)
!219 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h53173beccbebd965E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !234, retainedNodes: !235)
!220 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!221 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !222, file: !2, size: 8, align: 8, elements: !223, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!222 = !DINamespace(name: "process", scope: !17)
!223 = !{!224}
!224 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !221, file: !2, baseType: !225, size: 8, align: 8)
!225 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !226, file: !2, size: 8, align: 8, elements: !230, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!226 = !DINamespace(name: "process_common", scope: !227)
!227 = !DINamespace(name: "process", scope: !228)
!228 = !DINamespace(name: "unix", scope: !229)
!229 = !DINamespace(name: "sys", scope: !17)
!230 = !{!231}
!231 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !225, file: !2, baseType: !58, size: 8, align: 8)
!232 = !DISubroutineType(types: !233)
!233 = !{!211, !221}
!234 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h53173beccbebd965E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!235 = !{!218}
!236 = !DILocation(line: 1888, column: 19, scope: !219, inlinedAt: !237)
!237 = !DILocation(line: 166, column: 92, scope: !208)
!238 = !DILocalVariable(name: "self", scope: !239, file: !240, line: 593, type: !246, align: 8)
!239 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h09c1b49dd545b65cE", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !244, retainedNodes: !245)
!240 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!241 = !DISubroutineType(types: !242)
!242 = !{!211, !243}
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!244 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h09c1b49dd545b65cE", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!245 = !{!238}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!247 = !DILocation(line: 593, column: 19, scope: !239, inlinedAt: !248)
!248 = !DILocation(line: 1889, column: 16, scope: !219, inlinedAt: !237)
!249 = !DILocation(line: 594, column: 9, scope: !239, inlinedAt: !248)
!250 = !DILocation(line: 166, column: 100, scope: !208)
!251 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h33a148458d2c97caE", scope: !253, file: !252, line: 307, type: !376, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !378, retainedNodes: !379)
!252 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !82, file: !2, size: 384, align: 64, elements: !254, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!254 = !{!255, !266, !311}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !253, file: !2, baseType: !256, size: 128, align: 64)
!256 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !257, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!257 = !{!258, !265}
!258 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !256, file: !2, baseType: !259, size: 64, align: 64)
!259 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !260, size: 64, align: 64, dwarfAddressSpace: 0)
!260 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !261, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!261 = !{!262, !264}
!262 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !260, file: !2, baseType: !263, size: 64, align: 64)
!263 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !260, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !256, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !253, file: !2, baseType: !267, size: 128, align: 64, offset: 256)
!267 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !268, file: !2, size: 128, align: 64, elements: !269, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!268 = !DINamespace(name: "option", scope: !50)
!269 = !{!270}
!270 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !267, file: !2, size: 128, align: 64, elements: !271, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !310)
!271 = !{!272, !306}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !270, file: !2, baseType: !273, size: 128, align: 64, extraData: i128 0)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !267, file: !2, size: 128, align: 64, elements: !23, templateParams: !274, identifier: "af362d272fbf41cd531991b2065d863d")
!274 = !{!275}
!275 = !DITemplateTypeParameter(name: "T", type: !276)
!276 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !277, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!277 = !{!278, !305}
!278 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !276, file: !2, baseType: !279, size: 64, align: 64)
!279 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !280, size: 64, align: 64, dwarfAddressSpace: 0)
!280 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !81, file: !2, size: 448, align: 64, elements: !281, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!281 = !{!282, !283, !285, !286, !288, !304}
!282 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !280, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !280, file: !2, baseType: !284, size: 32, align: 32, offset: 320)
!284 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !280, file: !2, baseType: !80, size: 8, align: 8, offset: 384)
!286 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !280, file: !2, baseType: !287, size: 32, align: 32, offset: 352)
!287 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !280, file: !2, baseType: !289, size: 128, align: 64)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !81, file: !2, size: 128, align: 64, elements: !290, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!290 = !{!291}
!291 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !289, file: !2, size: 128, align: 64, elements: !292, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !303)
!292 = !{!293, !297, !301}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !291, file: !2, baseType: !294, size: 128, align: 64, extraData: i128 0)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !289, file: !2, size: 128, align: 64, elements: !295, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!295 = !{!296}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !294, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !291, file: !2, baseType: !298, size: 128, align: 64, extraData: i128 1)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !289, file: !2, size: 128, align: 64, elements: !299, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!299 = !{!300}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !298, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !291, file: !2, baseType: !302, size: 128, align: 64, extraData: i128 2)
!302 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !289, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!303 = !DIDerivedType(tag: DW_TAG_member, scope: !289, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !280, file: !2, baseType: !289, size: 128, align: 64, offset: 128)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !276, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !270, file: !2, baseType: !307, size: 128, align: 64)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !267, file: !2, size: 128, align: 64, elements: !308, templateParams: !274, identifier: "f7261d75e4e26656401509bb19c411a")
!308 = !{!309}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !307, file: !2, baseType: !276, size: 128, align: 64)
!310 = !DIDerivedType(tag: DW_TAG_member, scope: !267, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !253, file: !2, baseType: !312, size: 128, align: 64, offset: 128)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !313, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!313 = !{!314, !375}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !312, file: !2, baseType: !315, size: 64, align: 64)
!315 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !316, size: 64, align: 64, dwarfAddressSpace: 0)
!316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !81, file: !2, size: 128, align: 64, elements: !317, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!317 = !{!318, !322}
!318 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !316, file: !2, baseType: !319, size: 64, align: 64)
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !320, size: 64, align: 64, dwarfAddressSpace: 0)
!320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !321, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!321 = !DINamespace(name: "{extern#0}", scope: !81)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !316, file: !2, baseType: !323, size: 64, align: 64, offset: 64)
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !324, size: 64, align: 64, dwarfAddressSpace: 0)
!324 = !DISubroutineType(types: !325)
!325 = !{!326, !319, !343}
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !327, file: !2, size: 8, align: 8, elements: !328, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!327 = !DINamespace(name: "result", scope: !50)
!328 = !{!329}
!329 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !326, file: !2, size: 8, align: 8, elements: !330, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !342)
!330 = !{!331, !338}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !329, file: !2, baseType: !332, size: 8, align: 8, extraData: i128 0)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !326, file: !2, size: 8, align: 8, elements: !333, templateParams: !335, identifier: "3ffb1052c90972388064fd146e2f8322")
!333 = !{!334}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !332, file: !2, baseType: !7, align: 8, offset: 8)
!335 = !{!169, !336}
!336 = !DITemplateTypeParameter(name: "E", type: !337)
!337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !82, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!338 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !329, file: !2, baseType: !339, size: 8, align: 8, extraData: i128 1)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !326, file: !2, size: 8, align: 8, elements: !340, templateParams: !335, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!340 = !{!341}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !339, file: !2, baseType: !337, align: 8, offset: 8)
!342 = !DIDerivedType(tag: DW_TAG_member, scope: !326, file: !2, baseType: !58, size: 8, align: 8, flags: DIFlagArtificial)
!343 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !344, size: 64, align: 64, dwarfAddressSpace: 0)
!344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !82, file: !2, size: 512, align: 64, elements: !345, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!345 = !{!346, !347, !348, !349, !363, !364}
!346 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !344, file: !2, baseType: !287, size: 32, align: 32, offset: 416)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !344, file: !2, baseType: !284, size: 32, align: 32, offset: 384)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !344, file: !2, baseType: !80, size: 8, align: 8, offset: 448)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !344, file: !2, baseType: !350, size: 128, align: 64)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !268, file: !2, size: 128, align: 64, elements: !351, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!351 = !{!352}
!352 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !350, file: !2, size: 128, align: 64, elements: !353, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !362)
!353 = !{!354, !358}
!354 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !352, file: !2, baseType: !355, size: 128, align: 64, extraData: i128 0)
!355 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !350, file: !2, size: 128, align: 64, elements: !23, templateParams: !356, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!356 = !{!357}
!357 = !DITemplateTypeParameter(name: "T", type: !9)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !352, file: !2, baseType: !359, size: 128, align: 64, extraData: i128 1)
!359 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !350, file: !2, size: 128, align: 64, elements: !360, templateParams: !356, identifier: "2d2e55d78e19b5a1a3da181652619641")
!360 = !{!361}
!361 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !359, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!362 = !DIDerivedType(tag: DW_TAG_member, scope: !350, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !344, file: !2, baseType: !350, size: 128, align: 64, offset: 128)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !344, file: !2, baseType: !365, size: 128, align: 64, offset: 256)
!365 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !366, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!366 = !{!367, !370}
!367 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !365, file: !2, baseType: !368, size: 64, align: 64)
!368 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !369, size: 64, align: 64, dwarfAddressSpace: 0)
!369 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!370 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !365, file: !2, baseType: !371, size: 64, align: 64, offset: 64)
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !372, size: 64, align: 64, dwarfAddressSpace: 0)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !373)
!373 = !{!374}
!374 = !DISubrange(count: 3, lowerBound: 0)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !312, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!376 = !DISubroutineType(types: !377)
!377 = !{!253, !256, !312}
!378 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h33a148458d2c97caE", scope: !253, file: !252, line: 307, type: !376, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!379 = !{!380, !381}
!380 = !DILocalVariable(name: "pieces", arg: 1, scope: !251, file: !252, line: 307, type: !256)
!381 = !DILocalVariable(name: "args", arg: 2, scope: !251, file: !252, line: 307, type: !312)
!382 = !DILocation(line: 307, column: 19, scope: !251)
!383 = !DILocation(line: 307, column: 47, scope: !251)
!384 = !DILocation(line: 308, column: 12, scope: !251)
!385 = !DILocation(line: 308, column: 56, scope: !251)
!386 = !DILocation(line: 308, column: 41, scope: !251)
!387 = !{i8 0, i8 2}
!388 = !DILocation(line: 311, column: 34, scope: !251)
!389 = !DILocation(line: 311, column: 9, scope: !251)
!390 = !{i64 8}
!391 = !DILocation(line: 312, column: 6, scope: !251)
!392 = !DILocation(line: 309, column: 20, scope: !251)
!393 = !DILocalVariable(name: "pieces", arg: 1, scope: !394, file: !252, line: 297, type: !256)
!394 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h796547fa006e24fdE", scope: !253, file: !252, line: 297, type: !395, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !397, retainedNodes: !398)
!395 = !DISubroutineType(types: !396)
!396 = !{!253, !256}
!397 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h796547fa006e24fdE", scope: !253, file: !252, line: 297, type: !395, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!398 = !{!393}
!399 = !DILocation(line: 297, column: 28, scope: !394, inlinedAt: !400)
!400 = !DILocation(line: 61, column: 38, scope: !401)
!401 = !DILexicalBlockFile(scope: !251, file: !402, discriminator: 0)
!402 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!403 = !DILocation(line: 301, column: 34, scope: !394, inlinedAt: !400)
!404 = !DILocation(line: 301, column: 9, scope: !394, inlinedAt: !400)
!405 = !DILocation(line: 309, column: 13, scope: !251)
!406 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h65f5a4deea9ec1c8E", scope: !408, file: !407, line: 250, type: !411, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !417, retainedNodes: !414)
!407 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!408 = !DINamespace(name: "FnOnce", scope: !409)
!409 = !DINamespace(name: "function", scope: !410)
!410 = !DINamespace(name: "ops", scope: !50)
!411 = !DISubroutineType(types: !412)
!412 = !{!211, !413}
!413 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!414 = !{!415, !416}
!415 = !DILocalVariable(arg: 1, scope: !406, file: !407, line: 250, type: !413)
!416 = !DILocalVariable(arg: 2, scope: !406, file: !407, line: 250, type: !7)
!417 = !{!418, !419}
!418 = !DITemplateTypeParameter(name: "Self", type: !14)
!419 = !DITemplateTypeParameter(name: "Args", type: !7)
!420 = !DILocation(line: 250, column: 5, scope: !406)
!421 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h6980ae48c2968d84E", scope: !408, file: !407, line: 250, type: !161, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !425, retainedNodes: !422)
!422 = !{!423, !424}
!423 = !DILocalVariable(arg: 1, scope: !421, file: !407, line: 250, type: !20)
!424 = !DILocalVariable(arg: 2, scope: !421, file: !407, line: 250, type: !7)
!425 = !{!426, !419}
!426 = !DITemplateTypeParameter(name: "Self", type: !20)
!427 = !DILocation(line: 250, column: 5, scope: !421)
!428 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb05eb563232acac2E", scope: !408, file: !407, line: 250, type: !429, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !417, retainedNodes: !431)
!429 = !DISubroutineType(types: !430)
!430 = !{!211, !14}
!431 = !{!432, !433}
!432 = !DILocalVariable(arg: 1, scope: !428, file: !407, line: 250, type: !14)
!433 = !DILocalVariable(arg: 2, scope: !428, file: !407, line: 250, type: !7)
!434 = !DILocation(line: 250, column: 5, scope: !428)
!435 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h934d5f84a6dd3242E", scope: !49, file: !436, line: 497, type: !437, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !442, retainedNodes: !440)
!436 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!437 = !DISubroutineType(types: !438)
!438 = !{null, !439}
!439 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!440 = !{!441}
!441 = !DILocalVariable(arg: 1, scope: !435, file: !436, line: 497, type: !439)
!442 = !{!443}
!443 = !DITemplateTypeParameter(name: "T", type: !39)
!444 = !DILocation(line: 497, column: 1, scope: !435)
!445 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h0ed77bc47c4168b5E", scope: !49, file: !436, line: 497, type: !446, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !458, retainedNodes: !456)
!446 = !DISubroutineType(types: !447)
!447 = !{null, !448}
!448 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !449, size: 64, align: 64, dwarfAddressSpace: 0)
!449 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !450, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!450 = !{!451}
!451 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !449, file: !2, baseType: !452, size: 128, align: 64)
!452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !453, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!453 = !{!454, !455}
!454 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !452, file: !2, baseType: !263, size: 64, align: 64)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !452, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!456 = !{!457}
!457 = !DILocalVariable(arg: 1, scope: !445, file: !436, line: 497, type: !448)
!458 = !{!459}
!459 = !DITemplateTypeParameter(name: "T", type: !449)
!460 = !DILocation(line: 497, column: 1, scope: !445)
!461 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h8f8cc80bf6791770E", scope: !49, file: !436, line: 497, type: !462, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !467, retainedNodes: !465)
!462 = !DISubroutineType(types: !463)
!463 = !{null, !464}
!464 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!465 = !{!466}
!466 = !DILocalVariable(arg: 1, scope: !461, file: !436, line: 497, type: !464)
!467 = !{!468}
!468 = !DITemplateTypeParameter(name: "T", type: !32)
!469 = !DILocation(line: 497, column: 1, scope: !461)
!470 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hf89d4c660ea99d84E", scope: !49, file: !436, line: 497, type: !471, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !476, retainedNodes: !474)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !473}
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!474 = !{!475}
!475 = !DILocalVariable(arg: 1, scope: !470, file: !436, line: 497, type: !473)
!476 = !{!477}
!477 = !DITemplateTypeParameter(name: "T", type: !43)
!478 = !DILocation(line: 497, column: 1, scope: !470)
!479 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17hab758dec8daa5942E", scope: !49, file: !436, line: 497, type: !480, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !485, retainedNodes: !483)
!480 = !DISubroutineType(types: !481)
!481 = !{null, !482}
!482 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !452, size: 64, align: 64, dwarfAddressSpace: 0)
!483 = !{!484}
!484 = !DILocalVariable(arg: 1, scope: !479, file: !436, line: 497, type: !482)
!485 = !{!486}
!486 = !DITemplateTypeParameter(name: "T", type: !452)
!487 = !DILocation(line: 497, column: 1, scope: !479)
!488 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc214f029ce5724e0E", scope: !49, file: !436, line: 497, type: !489, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !493, retainedNodes: !491)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !413}
!491 = !{!492}
!492 = !DILocalVariable(arg: 1, scope: !488, file: !436, line: 497, type: !413)
!493 = !{!494}
!494 = !DITemplateTypeParameter(name: "T", type: !14)
!495 = !DILocation(line: 497, column: 1, scope: !488)
!496 = distinct !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hae621c3d69dd7e33E", scope: !498, file: !497, line: 1070, type: !513, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !506, declaration: !523, retainedNodes: !524)
!497 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!498 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !327, file: !2, size: 256, align: 64, elements: !499, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!499 = !{!500}
!500 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !498, file: !2, size: 256, align: 64, elements: !501, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !512)
!501 = !{!502, !508}
!502 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !500, file: !2, baseType: !503, size: 256, align: 64, extraData: i128 0)
!503 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !498, file: !2, size: 256, align: 64, elements: !504, templateParams: !506, identifier: "2a877efd991d226819b8faa0f7fe0501")
!504 = !{!505}
!505 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !503, file: !2, baseType: !449, size: 128, align: 64, offset: 64)
!506 = !{!459, !507}
!507 = !DITemplateTypeParameter(name: "E", type: !32)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !500, file: !2, baseType: !509, size: 256, align: 64)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !498, file: !2, size: 256, align: 64, elements: !510, templateParams: !506, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!510 = !{!511}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !509, file: !2, baseType: !32, size: 256, align: 64)
!512 = !DIDerivedType(tag: DW_TAG_member, scope: !498, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!513 = !DISubroutineType(types: !514)
!514 = !{!449, !498, !515}
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !516, size: 64, align: 64, dwarfAddressSpace: 0)
!516 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !517, file: !2, size: 192, align: 64, elements: !519, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!517 = !DINamespace(name: "location", scope: !518)
!518 = !DINamespace(name: "panic", scope: !50)
!519 = !{!520, !521, !522}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !516, file: !2, baseType: !260, size: 128, align: 64)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !516, file: !2, baseType: !287, size: 32, align: 32, offset: 128)
!522 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !516, file: !2, baseType: !287, size: 32, align: 32, offset: 160)
!523 = !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17hae621c3d69dd7e33E", scope: !498, file: !497, line: 1070, type: !513, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !506)
!524 = !{!525, !526, !528}
!525 = !DILocalVariable(name: "self", arg: 1, scope: !496, file: !497, line: 1070, type: !498)
!526 = !DILocalVariable(name: "t", scope: !527, file: !497, line: 1075, type: !449, align: 8)
!527 = distinct !DILexicalBlock(scope: !496, file: !497, line: 1075, column: 13)
!528 = !DILocalVariable(name: "e", scope: !529, file: !497, line: 1076, type: !32, align: 8)
!529 = distinct !DILexicalBlock(scope: !496, file: !497, line: 1076, column: 13)
!530 = !DILocation(line: 1070, column: 19, scope: !496)
!531 = !DILocation(line: 1076, column: 17, scope: !529)
!532 = !DILocation(line: 1074, column: 15, scope: !496)
!533 = !DILocation(line: 1074, column: 9, scope: !496)
!534 = !DILocation(line: 1075, column: 16, scope: !496)
!535 = !{i64 1}
!536 = !DILocation(line: 1075, column: 16, scope: !527)
!537 = !DILocation(line: 1078, column: 6, scope: !496)
!538 = !DILocation(line: 1076, column: 17, scope: !496)
!539 = !DILocation(line: 1076, column: 23, scope: !529)
!540 = !DILocation(line: 1076, column: 86, scope: !496)
!541 = !DILocation(line: 1070, column: 5, scope: !496)
!542 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h5acecc4019bffaafE", scope: !543, file: !220, line: 2252, type: !544, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !546)
!543 = !DINamespace(name: "{impl#53}", scope: !222)
!544 = !DISubroutineType(types: !545)
!545 = !{!221, !7}
!546 = !{!547, !548}
!547 = !DILocalVariable(name: "self", scope: !542, file: !220, line: 2252, type: !7, align: 1)
!548 = !DILocalVariable(arg: 1, scope: !542, file: !220, line: 2252, type: !7)
!549 = !DILocation(line: 2252, column: 15, scope: !542)
!550 = !DILocation(line: 2254, column: 6, scope: !542)
!551 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hd5f4fc463b10226eE", scope: !449, file: !552, line: 261, type: !553, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !556, declaration: !555, retainedNodes: !558)
!552 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!553 = !DISubroutineType(types: !554)
!554 = !{!498, !260}
!555 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17hd5f4fc463b10226eE", scope: !449, file: !552, line: 261, type: !553, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !556)
!556 = !{!557}
!557 = !DITemplateTypeParameter(name: "T", type: !260)
!558 = !{!559}
!559 = !DILocalVariable(name: "t", arg: 1, scope: !551, file: !552, line: 261, type: !260)
!560 = !DILocation(line: 261, column: 34, scope: !551)
!561 = !DILocation(line: 316, column: 9, scope: !551)
!562 = !DILocation(line: 317, column: 6, scope: !551)
!563 = distinct !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h0f77ba23fe7ceae1E", scope: !449, file: !552, line: 450, type: !564, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !568, retainedNodes: !569)
!564 = !DISubroutineType(types: !565)
!565 = !{!566, !449}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !567, size: 64, align: 64, dwarfAddressSpace: 0)
!567 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!568 = !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h0f77ba23fe7ceae1E", scope: !449, file: !552, line: 450, type: !564, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!569 = !{!570}
!570 = !DILocalVariable(name: "self", arg: 1, scope: !563, file: !552, line: 450, type: !449)
!571 = !DILocalVariable(name: "alloc", scope: !572, file: !573, line: 1104, type: !66, align: 1)
!572 = distinct !DILexicalBlock(scope: !574, file: !573, line: 1104, column: 9)
!573 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!574 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h7f25f3bb58265367E", scope: !575, file: !573, line: 1103, type: !577, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !587)
!575 = !DINamespace(name: "{impl#7}", scope: !576)
!576 = !DINamespace(name: "boxed", scope: !35)
!577 = !DISubroutineType(types: !578)
!578 = !{!579, !452}
!579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !580, templateParams: !23, identifier: "cc8ffaf098c71a7acbea01616406d416")
!580 = !{!581, !586}
!581 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !579, file: !2, baseType: !582, size: 128, align: 64)
!582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !583, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!583 = !{!584, !585}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !582, file: !2, baseType: !263, size: 64, align: 64)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !582, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!586 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !579, file: !2, baseType: !66, align: 8, offset: 128)
!587 = !{!588, !589, !571}
!588 = !DILocalVariable(name: "b", arg: 1, scope: !574, file: !573, line: 1103, type: !452)
!589 = !DILocalVariable(name: "leaked", scope: !572, file: !573, line: 1104, type: !590, align: 8)
!590 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !591, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!591 = !{!592, !600}
!592 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !590, file: !2, baseType: !593, size: 128, align: 64)
!593 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !594, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!594 = !{!595}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !593, file: !2, baseType: !596, size: 128, align: 64)
!596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !597, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!597 = !{!598, !599}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !596, file: !2, baseType: !263, size: 64, align: 64)
!599 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !596, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!600 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !590, file: !2, baseType: !601, align: 8)
!601 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!602 = !DILocation(line: 1104, column: 22, scope: !572, inlinedAt: !603)
!603 = !DILocation(line: 1052, column: 9, scope: !604, inlinedAt: !609)
!604 = distinct !DISubprogram(name: "into_raw<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h3c792f9471abc9afE", scope: !575, file: !573, line: 1051, type: !605, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !607)
!605 = !DISubroutineType(types: !606)
!606 = !{!582, !452}
!607 = !{!608}
!608 = !DILocalVariable(name: "b", arg: 1, scope: !604, file: !573, line: 1051, type: !452)
!609 = !DILocation(line: 451, column: 9, scope: !563)
!610 = !DILocalVariable(name: "alloc", scope: !611, file: !573, line: 1121, type: !66, align: 1)
!611 = distinct !DILexicalBlock(scope: !612, file: !573, line: 1121, column: 9)
!612 = distinct !DISubprogram(name: "into_unique<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hf006260711287f47E", scope: !575, file: !573, line: 1115, type: !613, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !619)
!613 = !DISubroutineType(types: !614)
!614 = !{!615, !452}
!615 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !616, templateParams: !23, identifier: "5c6a52449c877252da3b8bca76988aee")
!616 = !{!617, !618}
!617 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !615, file: !2, baseType: !590, size: 128, align: 64)
!618 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !615, file: !2, baseType: !66, align: 8, offset: 128)
!619 = !{!620, !610}
!620 = !DILocalVariable(name: "b", arg: 1, scope: !612, file: !573, line: 1115, type: !452)
!621 = !DILocation(line: 1121, column: 13, scope: !611, inlinedAt: !622)
!622 = !DILocation(line: 1104, column: 31, scope: !574, inlinedAt: !603)
!623 = !DILocalVariable(name: "src", scope: !624, file: !436, line: 1146, type: !631, align: 8)
!624 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h3756981b757de29eE", scope: !49, file: !436, line: 1146, type: !625, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !629, retainedNodes: !628)
!625 = !DISubroutineType(types: !626)
!626 = !{null, !627}
!627 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!628 = !{!623}
!629 = !{!630}
!630 = !DITemplateTypeParameter(name: "T", type: !66)
!631 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!632 = !DILocation(line: 1146, column: 29, scope: !624, inlinedAt: !633)
!633 = !DILocation(line: 1121, column: 30, scope: !612, inlinedAt: !622)
!634 = !DILocation(line: 450, column: 21, scope: !563)
!635 = !DILocalVariable(name: "self", arg: 1, scope: !636, file: !552, line: 604, type: !449)
!636 = distinct !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h8d5c81db185519c5E", scope: !449, file: !552, line: 604, type: !637, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !639, retainedNodes: !640)
!637 = !DISubroutineType(types: !638)
!638 = !{!452, !449}
!639 = !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h8d5c81db185519c5E", scope: !449, file: !552, line: 604, type: !637, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!640 = !{!635, !641}
!641 = !DILocalVariable(name: "this", scope: !642, file: !552, line: 609, type: !643, align: 8)
!642 = distinct !DILexicalBlock(scope: !636, file: !552, line: 609, column: 9)
!643 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::ffi::c_str::CString>", scope: !644, file: !2, size: 128, align: 64, elements: !646, templateParams: !458, identifier: "3ede710c11c23e03d3d6bc37900ec2c5")
!644 = !DINamespace(name: "manually_drop", scope: !645)
!645 = !DINamespace(name: "mem", scope: !50)
!646 = !{!647}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !643, file: !2, baseType: !449, size: 128, align: 64)
!648 = !DILocation(line: 604, column: 19, scope: !636, inlinedAt: !649)
!649 = !DILocation(line: 451, column: 28, scope: !563)
!650 = !DILocalVariable(name: "value", arg: 1, scope: !651, file: !652, line: 70, type: !449)
!651 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h4b9fee08b70e9c60E", scope: !643, file: !652, line: 70, type: !653, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !458, declaration: !655, retainedNodes: !656)
!652 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!653 = !DISubroutineType(types: !654)
!654 = !{!643, !449}
!655 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h4b9fee08b70e9c60E", scope: !643, file: !652, line: 70, type: !653, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !458)
!656 = !{!650}
!657 = !DILocation(line: 70, column: 22, scope: !651, inlinedAt: !658)
!658 = !DILocation(line: 609, column: 20, scope: !636, inlinedAt: !649)
!659 = !DILocation(line: 609, column: 13, scope: !642, inlinedAt: !649)
!660 = !DILocalVariable(name: "self", arg: 1, scope: !661, file: !652, line: 152, type: !668)
!661 = distinct !DISubprogram(name: "deref<alloc::ffi::c_str::CString>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h6e507a42ffaf2ce9E", scope: !662, file: !652, line: 152, type: !663, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !458, retainedNodes: !667)
!662 = !DINamespace(name: "{impl#2}", scope: !644)
!663 = !DISubroutineType(types: !664)
!664 = !{!665, !666}
!665 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !449, size: 64, align: 64, dwarfAddressSpace: 0)
!666 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !643, size: 64, align: 64, dwarfAddressSpace: 0)
!667 = !{!660}
!668 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !643, size: 64, align: 64, dwarfAddressSpace: 0)
!669 = !DILocation(line: 152, column: 14, scope: !661, inlinedAt: !670)
!670 = !DILocation(line: 610, column: 29, scope: !642, inlinedAt: !649)
!671 = !DILocalVariable(name: "src", scope: !672, file: !436, line: 1146, type: !482, align: 8)
!672 = distinct !DISubprogram(name: "read<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr4read17h6a04764df381e3a1E", scope: !49, file: !436, line: 1146, type: !673, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !485, retainedNodes: !676)
!673 = !DISubroutineType(types: !674)
!674 = !{!452, !675}
!675 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !452, size: 64, align: 64, dwarfAddressSpace: 0)
!676 = !{!671}
!677 = !DILocation(line: 1146, column: 29, scope: !672, inlinedAt: !678)
!678 = !DILocation(line: 610, column: 18, scope: !642, inlinedAt: !649)
!679 = !DILocalVariable(name: "self", arg: 1, scope: !680, file: !652, line: 152, type: !689)
!680 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h38be2b4cfb206805E", scope: !662, file: !652, line: 152, type: !681, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !485, retainedNodes: !688)
!681 = !DISubroutineType(types: !682)
!682 = !{!683, !684}
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !452, size: 64, align: 64, dwarfAddressSpace: 0)
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !685, size: 64, align: 64, dwarfAddressSpace: 0)
!685 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", scope: !644, file: !2, size: 128, align: 64, elements: !686, templateParams: !485, identifier: "83d5423577e9bf6753c8ca84fb69a39")
!686 = !{!687}
!687 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !685, file: !2, baseType: !452, size: 128, align: 64)
!688 = !{!679}
!689 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !685, size: 64, align: 64, dwarfAddressSpace: 0)
!690 = !DILocation(line: 152, column: 14, scope: !680, inlinedAt: !691)
!691 = !DILocation(line: 1178, column: 24, scope: !692, inlinedAt: !701)
!692 = distinct !DISubprogram(name: "leak<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h3f15c05090afbcb8E", scope: !575, file: !573, line: 1174, type: !693, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !699)
!693 = !DISubroutineType(types: !694)
!694 = !{!695, !452}
!695 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !696, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!696 = !{!697, !698}
!697 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !695, file: !2, baseType: !263, size: 64, align: 64)
!698 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !695, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!699 = !{!700}
!700 = !DILocalVariable(name: "b", arg: 1, scope: !692, file: !573, line: 1174, type: !452)
!701 = !DILocation(line: 1122, column: 23, scope: !611, inlinedAt: !622)
!702 = !DILocalVariable(name: "self", scope: !703, file: !704, line: 106, type: !590, align: 8)
!703 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfe62aacf157f1839E", scope: !590, file: !704, line: 106, type: !705, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !707, retainedNodes: !708)
!704 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!705 = !DISubroutineType(types: !706)
!706 = !{!582, !590}
!707 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfe62aacf157f1839E", scope: !590, file: !704, line: 106, type: !705, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!708 = !{!702}
!709 = !DILocation(line: 106, column: 25, scope: !703, inlinedAt: !710)
!710 = !DILocation(line: 1178, column: 52, scope: !692, inlinedAt: !701)
!711 = !DILocation(line: 1104, column: 14, scope: !572, inlinedAt: !603)
!712 = !DILocalVariable(name: "pointer", arg: 1, scope: !713, file: !704, line: 194, type: !593)
!713 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hf11cad5e0412b27eE", scope: !714, file: !704, line: 194, type: !715, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !717)
!714 = !DINamespace(name: "{impl#11}", scope: !48)
!715 = !DISubroutineType(types: !716)
!716 = !{!590, !593}
!717 = !{!712}
!718 = !DILocation(line: 194, column: 13, scope: !713, inlinedAt: !719)
!719 = !DILocation(line: 184, column: 9, scope: !720, inlinedAt: !726)
!720 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h3b49bb10f52b1c02E", scope: !721, file: !704, line: 183, type: !722, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !724)
!721 = !DINamespace(name: "{impl#10}", scope: !48)
!722 = !DISubroutineType(types: !723)
!723 = !{!590, !695}
!724 = !{!725}
!725 = !DILocalVariable(name: "reference", arg: 1, scope: !720, file: !704, line: 183, type: !582)
!726 = !DILocation(line: 1122, column: 10, scope: !611, inlinedAt: !622)
!727 = !DILocalVariable(name: "self", scope: !728, file: !704, line: 106, type: !590, align: 8)
!728 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfe62aacf157f1839E", scope: !590, file: !704, line: 106, type: !705, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !707, retainedNodes: !729)
!729 = !{!727}
!730 = !DILocation(line: 106, column: 25, scope: !728, inlinedAt: !731)
!731 = !DILocation(line: 1105, column: 17, scope: !572, inlinedAt: !603)
!732 = !DILocalVariable(name: "self", arg: 1, scope: !733, file: !734, line: 325, type: !593)
!733 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcb305f670d5887eaE", scope: !593, file: !734, line: 325, type: !735, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !737, retainedNodes: !738)
!734 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!735 = !DISubroutineType(types: !736)
!736 = !{!582, !593}
!737 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcb305f670d5887eaE", scope: !593, file: !734, line: 325, type: !735, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!738 = !{!732}
!739 = !DILocation(line: 325, column: 25, scope: !733, inlinedAt: !740)
!740 = !DILocation(line: 107, column: 22, scope: !728, inlinedAt: !731)
!741 = !DILocation(line: 71, column: 9, scope: !651, inlinedAt: !658)
!742 = !DILocation(line: 1179, column: 9, scope: !672, inlinedAt: !678)
!743 = !DILocation(line: 1051, column: 21, scope: !604, inlinedAt: !609)
!744 = !DILocation(line: 1103, column: 36, scope: !574, inlinedAt: !603)
!745 = !DILocation(line: 1115, column: 24, scope: !612, inlinedAt: !622)
!746 = !DILocation(line: 1174, column: 21, scope: !692, inlinedAt: !701)
!747 = !DILocalVariable(name: "value", arg: 1, scope: !748, file: !652, line: 70, type: !452)
!748 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h4f16fc8458538420E", scope: !685, file: !652, line: 70, type: !749, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !485, declaration: !751, retainedNodes: !752)
!749 = !DISubroutineType(types: !750)
!750 = !{!685, !452}
!751 = !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h4f16fc8458538420E", scope: !685, file: !652, line: 70, type: !749, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !485)
!752 = !{!747}
!753 = !DILocation(line: 70, column: 22, scope: !748, inlinedAt: !691)
!754 = !DILocation(line: 71, column: 9, scope: !748, inlinedAt: !691)
!755 = !DILocalVariable(name: "self", arg: 1, scope: !756, file: !734, line: 325, type: !593)
!756 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcb305f670d5887eaE", scope: !593, file: !734, line: 325, type: !735, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !737, retainedNodes: !757)
!757 = !{!755}
!758 = !DILocation(line: 325, column: 25, scope: !756, inlinedAt: !759)
!759 = !DILocation(line: 107, column: 22, scope: !703, inlinedAt: !710)
!760 = !DILocation(line: 326, column: 9, scope: !756, inlinedAt: !759)
!761 = !DILocation(line: 183, column: 13, scope: !720, inlinedAt: !726)
!762 = !DILocalVariable(name: "reference", arg: 1, scope: !763, file: !734, line: 809, type: !582)
!763 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h8e1ece6b55fd0888E", scope: !764, file: !734, line: 809, type: !765, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !767)
!764 = !DINamespace(name: "{impl#17}", scope: !54)
!765 = !DISubroutineType(types: !766)
!766 = !{!593, !695}
!767 = !{!762}
!768 = !DILocation(line: 809, column: 13, scope: !763, inlinedAt: !769)
!769 = !DILocation(line: 184, column: 20, scope: !720, inlinedAt: !726)
!770 = !DILocation(line: 811, column: 18, scope: !763, inlinedAt: !769)
!771 = !DILocation(line: 326, column: 9, scope: !733, inlinedAt: !740)
!772 = !DILocation(line: 452, column: 6, scope: !563)
!773 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h06b931fd62313a1aE", scope: !43, file: !774, line: 239, type: !775, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !804, retainedNodes: !805)
!774 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!775 = !DISubroutineType(types: !776)
!776 = !{!777, !803}
!777 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !268, file: !2, size: 192, align: 64, elements: !778, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!778 = !{!779}
!779 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !777, file: !2, size: 192, align: 64, elements: !780, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !802)
!780 = !{!781, !798}
!781 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !779, file: !2, baseType: !782, size: 192, align: 64, extraData: i128 0)
!782 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !777, file: !2, size: 192, align: 64, elements: !23, templateParams: !783, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!783 = !{!784}
!784 = !DITemplateTypeParameter(name: "T", type: !785)
!785 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !786, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!786 = !{!787, !788}
!787 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !785, file: !2, baseType: !53, size: 64, align: 64)
!788 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !785, file: !2, baseType: !789, size: 128, align: 64, offset: 64)
!789 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !790, file: !2, size: 128, align: 64, elements: !792, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!790 = !DINamespace(name: "layout", scope: !791)
!791 = !DINamespace(name: "alloc", scope: !50)
!792 = !{!793, !794}
!793 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !789, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!794 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !789, file: !2, baseType: !795, size: 64, align: 64)
!795 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !89, file: !2, size: 64, align: 64, elements: !796, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!796 = !{!797}
!797 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !795, file: !2, baseType: !88, size: 64, align: 64)
!798 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !779, file: !2, baseType: !799, size: 192, align: 64)
!799 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !777, file: !2, size: 192, align: 64, elements: !800, templateParams: !783, identifier: "f170977a7efbc917ea4f74f876590a03")
!800 = !{!801}
!801 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !799, file: !2, baseType: !785, size: 192, align: 64)
!802 = !DIDerivedType(tag: DW_TAG_member, scope: !777, file: !2, baseType: !90, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!803 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!804 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h06b931fd62313a1aE", scope: !43, file: !774, line: 239, type: !775, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!805 = !{!806, !807, !809, !811}
!806 = !DILocalVariable(name: "self", arg: 1, scope: !773, file: !774, line: 239, type: !803)
!807 = !DILocalVariable(name: "align", scope: !808, file: !774, line: 249, type: !9, align: 8)
!808 = distinct !DILexicalBlock(scope: !773, file: !774, line: 249, column: 17)
!809 = !DILocalVariable(name: "size", scope: !810, file: !774, line: 250, type: !9, align: 8)
!810 = distinct !DILexicalBlock(scope: !808, file: !774, line: 250, column: 17)
!811 = !DILocalVariable(name: "layout", scope: !812, file: !774, line: 251, type: !789, align: 8)
!812 = distinct !DILexicalBlock(scope: !810, file: !774, line: 251, column: 17)
!813 = !DILocation(line: 239, column: 23, scope: !773)
!814 = !DILocation(line: 251, column: 21, scope: !812)
!815 = !DILocalVariable(name: "self", arg: 1, scope: !816, file: !734, line: 325, type: !53)
!816 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !821)
!817 = !DISubroutineType(types: !818)
!818 = !{!819, !53}
!819 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!820 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!821 = !{!815}
!822 = !DILocation(line: 325, column: 25, scope: !816, inlinedAt: !823)
!823 = !DILocation(line: 142, column: 60, scope: !824, inlinedAt: !832)
!824 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h84981cf538f25b29E", scope: !47, file: !704, line: 139, type: !825, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !828, declaration: !827, retainedNodes: !830)
!825 = !DISubroutineType(types: !826)
!826 = !{!47, !47}
!827 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h84981cf538f25b29E", scope: !47, file: !704, line: 139, type: !825, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !828)
!828 = !{!60, !829}
!829 = !DITemplateTypeParameter(name: "U", type: !58)
!830 = !{!831}
!831 = !DILocalVariable(name: "self", scope: !824, file: !704, line: 139, type: !47, align: 8)
!832 = !DILocation(line: 252, column: 32, scope: !812)
!833 = !DILocalVariable(name: "self", scope: !834, file: !835, line: 715, type: !47, align: 8)
!834 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h49af30f9098d6871E", scope: !836, file: !835, line: 715, type: !838, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !841, retainedNodes: !840)
!835 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!836 = !DINamespace(name: "{impl#3}", scope: !837)
!837 = !DINamespace(name: "convert", scope: !50)
!838 = !DISubroutineType(types: !839)
!839 = !{!53, !47}
!840 = !{!833}
!841 = !{!842, !843}
!842 = !DITemplateTypeParameter(name: "T", type: !47)
!843 = !DITemplateTypeParameter(name: "U", type: !53)
!844 = !DILocation(line: 715, column: 13, scope: !834, inlinedAt: !845)
!845 = !DILocation(line: 252, column: 39, scope: !812)
!846 = !DILocalVariable(name: "unique", scope: !847, file: !734, line: 796, type: !47, align: 8)
!847 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17he6f358582aed2558E", scope: !848, file: !734, line: 796, type: !838, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !849)
!848 = !DINamespace(name: "{impl#16}", scope: !54)
!849 = !{!846}
!850 = !DILocation(line: 796, column: 13, scope: !847, inlinedAt: !851)
!851 = !DILocation(line: 716, column: 9, scope: !834, inlinedAt: !845)
!852 = !DILocalVariable(name: "self", scope: !853, file: !704, line: 106, type: !47, align: 8)
!853 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h38fec3e759de12c5E", scope: !47, file: !704, line: 106, type: !854, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !856, retainedNodes: !857)
!854 = !DISubroutineType(types: !855)
!855 = !{!819, !47}
!856 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h38fec3e759de12c5E", scope: !47, file: !704, line: 106, type: !854, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!857 = !{!852}
!858 = !DILocation(line: 106, column: 25, scope: !853, inlinedAt: !859)
!859 = !DILocation(line: 799, column: 48, scope: !847, inlinedAt: !851)
!860 = !DILocalVariable(name: "self", arg: 1, scope: !861, file: !734, line: 325, type: !53)
!861 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !862)
!862 = !{!860}
!863 = !DILocation(line: 325, column: 25, scope: !861, inlinedAt: !864)
!864 = !DILocation(line: 107, column: 22, scope: !853, inlinedAt: !859)
!865 = !DILocation(line: 139, column: 26, scope: !824, inlinedAt: !832)
!866 = !DILocation(line: 240, column: 12, scope: !773)
!867 = !DILocation(line: 240, column: 25, scope: !773)
!868 = !DILocation(line: 466, column: 5, scope: !869, inlinedAt: !873)
!869 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h639a04c317c30488E", scope: !645, file: !870, line: 465, type: !871, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!870 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!871 = !DISubroutineType(types: !872)
!872 = !{!9}
!873 = !DILocation(line: 249, column: 29, scope: !773)
!874 = !DILocation(line: 249, column: 21, scope: !808)
!875 = !DILocalVariable(name: "align", arg: 2, scope: !876, file: !877, line: 118, type: !9)
!876 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hd28ce3b55e69eb8eE", scope: !789, file: !877, line: 118, type: !878, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !880, retainedNodes: !881)
!877 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!878 = !DISubroutineType(types: !879)
!879 = !{!789, !9, !9}
!880 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hd28ce3b55e69eb8eE", scope: !789, file: !877, line: 118, type: !878, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!881 = !{!882, !875}
!882 = !DILocalVariable(name: "size", arg: 1, scope: !876, file: !877, line: 118, type: !9)
!883 = !DILocation(line: 118, column: 64, scope: !876, inlinedAt: !884)
!884 = !DILocation(line: 251, column: 30, scope: !810)
!885 = !DILocalVariable(name: "align", arg: 1, scope: !886, file: !887, line: 77, type: !9)
!886 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hb82531ef2b24d12aE", scope: !795, file: !887, line: 77, type: !888, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !890, retainedNodes: !891)
!887 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!888 = !DISubroutineType(types: !889)
!889 = !{!795, !9}
!890 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hb82531ef2b24d12aE", scope: !795, file: !887, line: 77, type: !888, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!891 = !{!885}
!892 = !DILocation(line: 77, column: 39, scope: !886, inlinedAt: !893)
!893 = !DILocation(line: 120, column: 40, scope: !876, inlinedAt: !884)
!894 = !DILocalVariable(name: "align", arg: 1, scope: !895, file: !887, line: 80, type: !9)
!895 = !DILexicalBlockFile(scope: !896, file: !887, discriminator: 0)
!896 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !898, file: !897, line: 2507, type: !900, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !902)
!897 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!898 = !DINamespace(name: "new_unchecked", scope: !899)
!899 = !DINamespace(name: "{impl#0}", scope: !89)
!900 = !DISubroutineType(types: !901)
!901 = !{null, !9}
!902 = !{!894}
!903 = !DILocation(line: 80, column: 13, scope: !895, inlinedAt: !904)
!904 = !DILocation(line: 2519, column: 13, scope: !905, inlinedAt: !893)
!905 = !DILexicalBlockFile(scope: !886, file: !897, discriminator: 0)
!906 = !DILocalVariable(name: "self", arg: 1, scope: !907, file: !908, line: 1267, type: !9)
!907 = !DILexicalBlockFile(scope: !909, file: !908, discriminator: 0)
!908 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!909 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !911, file: !910, line: 2169, type: !913, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !916)
!910 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!911 = !DINamespace(name: "{impl#11}", scope: !912)
!912 = !DINamespace(name: "num", scope: !50)
!913 = !DISubroutineType(types: !914)
!914 = !{!915, !9}
!915 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!916 = !{!906}
!917 = !DILocation(line: 1267, column: 5, scope: !907, inlinedAt: !918)
!918 = !DILocation(line: 82, column: 41, scope: !895, inlinedAt: !904)
!919 = !DILocalVariable(name: "self", arg: 1, scope: !920, file: !908, line: 1267, type: !9)
!920 = !DILexicalBlockFile(scope: !921, file: !908, discriminator: 0)
!921 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !911, file: !910, line: 106, type: !922, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !924)
!922 = !DISubroutineType(types: !923)
!923 = !{!287, !9}
!924 = !{!919}
!925 = !DILocation(line: 1267, column: 5, scope: !920, inlinedAt: !926)
!926 = !DILocation(line: 2170, column: 18, scope: !909, inlinedAt: !918)
!927 = !DILocation(line: 313, column: 5, scope: !928, inlinedAt: !929)
!928 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h42b2fe9386a1ff6eE", scope: !645, file: !870, line: 312, type: !871, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!929 = !DILocation(line: 250, column: 28, scope: !808)
!930 = !DILocalVariable(name: "self", arg: 1, scope: !931, file: !908, line: 1267, type: !9)
!931 = !DILexicalBlockFile(scope: !932, file: !908, discriminator: 0)
!932 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !911, file: !910, line: 601, type: !933, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !935)
!933 = !DISubroutineType(types: !934)
!934 = !{!9, !9, !9}
!935 = !{!930, !936}
!936 = !DILocalVariable(name: "rhs", arg: 2, scope: !931, file: !908, line: 1267, type: !9)
!937 = !DILocation(line: 1267, column: 5, scope: !931, inlinedAt: !938)
!938 = !DILocation(line: 250, column: 48, scope: !808)
!939 = !DILocation(line: 250, column: 62, scope: !808)
!940 = !DILocation(line: 250, column: 21, scope: !810)
!941 = !DILocation(line: 118, column: 51, scope: !876, inlinedAt: !884)
!942 = !DILocation(line: 120, column: 18, scope: !876, inlinedAt: !884)
!943 = !DILocation(line: 252, column: 23, scope: !812)
!944 = !DILocalVariable(name: "self", arg: 1, scope: !945, file: !734, line: 448, type: !53)
!945 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17ha5b06232117df71dE", scope: !53, file: !734, line: 448, type: !946, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !828, declaration: !948, retainedNodes: !949)
!946 = !DISubroutineType(types: !947)
!947 = !{!53, !53}
!948 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17ha5b06232117df71dE", scope: !53, file: !734, line: 448, type: !946, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !828)
!949 = !{!944}
!950 = !DILocation(line: 448, column: 26, scope: !945, inlinedAt: !951)
!951 = !DILocation(line: 142, column: 53, scope: !824, inlinedAt: !832)
!952 = !DILocalVariable(name: "self", arg: 1, scope: !953, file: !734, line: 325, type: !53)
!953 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !954)
!954 = !{!952}
!955 = !DILocation(line: 325, column: 25, scope: !953, inlinedAt: !956)
!956 = !DILocation(line: 450, column: 46, scope: !945, inlinedAt: !951)
!957 = !DILocation(line: 450, column: 41, scope: !945, inlinedAt: !951)
!958 = !DILocalVariable(name: "ptr", arg: 1, scope: !959, file: !734, line: 197, type: !819)
!959 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !962, retainedNodes: !963)
!960 = !DISubroutineType(types: !961)
!961 = !{!53, !819}
!962 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!963 = !{!958}
!964 = !DILocation(line: 197, column: 39, scope: !959, inlinedAt: !965)
!965 = !DILocation(line: 450, column: 18, scope: !945, inlinedAt: !951)
!966 = !DILocalVariable(name: "ptr", arg: 1, scope: !967, file: !734, line: 200, type: !819)
!967 = !DILexicalBlockFile(scope: !968, file: !734, discriminator: 0)
!968 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hba15adeaafa9f964E", scope: !969, file: !897, line: 2507, type: !971, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !973)
!969 = !DINamespace(name: "new_unchecked", scope: !970)
!970 = !DINamespace(name: "{impl#3}", scope: !54)
!971 = !DISubroutineType(types: !972)
!972 = !{null, !819}
!973 = !{!966}
!974 = !DILocation(line: 200, column: 13, scope: !967, inlinedAt: !975)
!975 = !DILocation(line: 2519, column: 13, scope: !976, inlinedAt: !965)
!976 = !DILexicalBlockFile(scope: !959, file: !897, discriminator: 0)
!977 = !DILocalVariable(name: "self", arg: 1, scope: !978, file: !979, line: 34, type: !819)
!978 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4e1df123c81160e2E", scope: !980, file: !979, line: 34, type: !982, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !984)
!979 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!980 = !DINamespace(name: "{impl#0}", scope: !981)
!981 = !DINamespace(name: "mut_ptr", scope: !49)
!982 = !DISubroutineType(types: !983)
!983 = !{!915, !819}
!984 = !{!977}
!985 = !DILocation(line: 34, column: 26, scope: !978, inlinedAt: !986)
!986 = !DILocation(line: 200, column: 138, scope: !967, inlinedAt: !975)
!987 = !DILocation(line: 201, column: 13, scope: !959, inlinedAt: !965)
!988 = !DILocation(line: 326, column: 9, scope: !816, inlinedAt: !823)
!989 = !DILocalVariable(name: "ptr", arg: 1, scope: !990, file: !704, line: 88, type: !819)
!990 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h268eb45074d1ec12E", scope: !47, file: !704, line: 88, type: !991, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !993, retainedNodes: !994)
!991 = !DISubroutineType(types: !992)
!992 = !{!47, !819}
!993 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h268eb45074d1ec12E", scope: !47, file: !704, line: 88, type: !991, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!994 = !{!989}
!995 = !DILocation(line: 88, column: 39, scope: !990, inlinedAt: !996)
!996 = !DILocation(line: 142, column: 18, scope: !824, inlinedAt: !832)
!997 = !DILocalVariable(name: "ptr", arg: 1, scope: !998, file: !734, line: 197, type: !819)
!998 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !962, retainedNodes: !999)
!999 = !{!997}
!1000 = !DILocation(line: 197, column: 39, scope: !998, inlinedAt: !1001)
!1001 = !DILocation(line: 90, column: 36, scope: !990, inlinedAt: !996)
!1002 = !DILocalVariable(name: "ptr", arg: 1, scope: !1003, file: !734, line: 200, type: !819)
!1003 = !DILexicalBlockFile(scope: !1004, file: !734, discriminator: 0)
!1004 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hba15adeaafa9f964E", scope: !969, file: !897, line: 2507, type: !971, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1005)
!1005 = !{!1002}
!1006 = !DILocation(line: 200, column: 13, scope: !1003, inlinedAt: !1007)
!1007 = !DILocation(line: 2519, column: 13, scope: !1008, inlinedAt: !1001)
!1008 = !DILexicalBlockFile(scope: !998, file: !897, discriminator: 0)
!1009 = !DILocalVariable(name: "self", arg: 1, scope: !1010, file: !979, line: 34, type: !819)
!1010 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4e1df123c81160e2E", scope: !980, file: !979, line: 34, type: !982, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1011)
!1011 = !{!1009}
!1012 = !DILocation(line: 34, column: 26, scope: !1010, inlinedAt: !1013)
!1013 = !DILocation(line: 200, column: 138, scope: !1003, inlinedAt: !1007)
!1014 = !DILocation(line: 201, column: 13, scope: !998, inlinedAt: !1001)
!1015 = !DILocation(line: 326, column: 9, scope: !861, inlinedAt: !864)
!1016 = !DILocalVariable(name: "ptr", arg: 1, scope: !1017, file: !734, line: 197, type: !819)
!1017 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !962, retainedNodes: !1018)
!1018 = !{!1016}
!1019 = !DILocation(line: 197, column: 39, scope: !1017, inlinedAt: !1020)
!1020 = !DILocation(line: 799, column: 18, scope: !847, inlinedAt: !851)
!1021 = !DILocalVariable(name: "ptr", arg: 1, scope: !1022, file: !734, line: 200, type: !819)
!1022 = !DILexicalBlockFile(scope: !1023, file: !734, discriminator: 0)
!1023 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hba15adeaafa9f964E", scope: !969, file: !897, line: 2507, type: !971, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1024)
!1024 = !{!1021}
!1025 = !DILocation(line: 200, column: 13, scope: !1022, inlinedAt: !1026)
!1026 = !DILocation(line: 2519, column: 13, scope: !1027, inlinedAt: !1020)
!1027 = !DILexicalBlockFile(scope: !1017, file: !897, discriminator: 0)
!1028 = !DILocalVariable(name: "self", arg: 1, scope: !1029, file: !979, line: 34, type: !819)
!1029 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4e1df123c81160e2E", scope: !980, file: !979, line: 34, type: !982, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1030)
!1030 = !{!1028}
!1031 = !DILocation(line: 34, column: 26, scope: !1029, inlinedAt: !1032)
!1032 = !DILocation(line: 200, column: 138, scope: !1022, inlinedAt: !1026)
!1033 = !DILocation(line: 201, column: 13, scope: !1017, inlinedAt: !1020)
!1034 = !DILocation(line: 252, column: 22, scope: !812)
!1035 = !{i64 1, i64 -9223372036854775807}
!1036 = !DILocation(line: 252, column: 17, scope: !812)
!1037 = !DILocation(line: 240, column: 9, scope: !773)
!1038 = !DILocation(line: 241, column: 13, scope: !773)
!1039 = !DILocation(line: 255, column: 6, scope: !773)
!1040 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hab02f8f24a46fd90E", scope: !1042, file: !1041, line: 250, type: !1043, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1046)
!1041 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1042 = !DINamespace(name: "{impl#1}", scope: !67)
!1043 = !DISubroutineType(types: !1044)
!1044 = !{null, !1045, !53, !789}
!1045 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!1046 = !{!1047, !1048, !1049}
!1047 = !DILocalVariable(name: "self", arg: 1, scope: !1040, file: !1041, line: 250, type: !1045)
!1048 = !DILocalVariable(name: "ptr", arg: 2, scope: !1040, file: !1041, line: 250, type: !53)
!1049 = !DILocalVariable(name: "layout", arg: 3, scope: !1040, file: !1041, line: 250, type: !789)
!1050 = !DILocation(line: 250, column: 26, scope: !1040)
!1051 = !DILocation(line: 250, column: 33, scope: !1040)
!1052 = !DILocalVariable(name: "self", arg: 1, scope: !1053, file: !734, line: 325, type: !53)
!1053 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !1054)
!1054 = !{!1052}
!1055 = !DILocation(line: 325, column: 25, scope: !1053, inlinedAt: !1056)
!1056 = !DILocation(line: 254, column: 34, scope: !1040)
!1057 = !DILocation(line: 250, column: 51, scope: !1040)
!1058 = !DILocalVariable(name: "self", arg: 1, scope: !1059, file: !877, line: 128, type: !1065)
!1059 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h453bdd1d0eb07a58E", scope: !789, file: !877, line: 128, type: !1060, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1063, retainedNodes: !1064)
!1060 = !DISubroutineType(types: !1061)
!1061 = !{!9, !1062}
!1062 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !789, size: 64, align: 64, dwarfAddressSpace: 0)
!1063 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h453bdd1d0eb07a58E", scope: !789, file: !877, line: 128, type: !1060, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1064 = !{!1058}
!1065 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !789, size: 64, align: 64, dwarfAddressSpace: 0)
!1066 = !DILocation(line: 128, column: 23, scope: !1059, inlinedAt: !1067)
!1067 = !DILocation(line: 251, column: 19, scope: !1040)
!1068 = !DILocation(line: 251, column: 12, scope: !1040)
!1069 = !DILocation(line: 251, column: 9, scope: !1040)
!1070 = !DILocation(line: 326, column: 9, scope: !1053, inlinedAt: !1056)
!1071 = !DILocalVariable(name: "ptr", arg: 1, scope: !1072, file: !1041, line: 116, type: !819)
!1072 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h25979654144e235eE", scope: !67, file: !1041, line: 116, type: !1073, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1075)
!1073 = !DISubroutineType(types: !1074)
!1074 = !{null, !819, !789}
!1075 = !{!1071, !1076}
!1076 = !DILocalVariable(name: "layout", scope: !1072, file: !1041, line: 116, type: !789, align: 8)
!1077 = !DILocation(line: 116, column: 23, scope: !1072, inlinedAt: !1078)
!1078 = !DILocation(line: 254, column: 22, scope: !1040)
!1079 = !DILocation(line: 254, column: 44, scope: !1040)
!1080 = !DILocation(line: 116, column: 37, scope: !1072, inlinedAt: !1078)
!1081 = !DILocalVariable(name: "self", scope: !1082, file: !877, line: 128, type: !1065, align: 8)
!1082 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h453bdd1d0eb07a58E", scope: !789, file: !877, line: 128, type: !1060, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1063, retainedNodes: !1083)
!1083 = !{!1081}
!1084 = !DILocation(line: 128, column: 23, scope: !1082, inlinedAt: !1085)
!1085 = !DILocation(line: 117, column: 41, scope: !1072, inlinedAt: !1078)
!1086 = !DILocalVariable(name: "self", scope: !1087, file: !877, line: 139, type: !1065, align: 8)
!1087 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h35958d8182d6a0afE", scope: !789, file: !877, line: 139, type: !1060, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1088, retainedNodes: !1089)
!1088 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h35958d8182d6a0afE", scope: !789, file: !877, line: 139, type: !1060, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1089 = !{!1086}
!1090 = !DILocation(line: 139, column: 24, scope: !1087, inlinedAt: !1091)
!1091 = !DILocation(line: 117, column: 56, scope: !1072, inlinedAt: !1078)
!1092 = !DILocalVariable(name: "self", arg: 1, scope: !1093, file: !887, line: 95, type: !795)
!1093 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h1e42f071d44991e1E", scope: !795, file: !887, line: 95, type: !1094, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1096, retainedNodes: !1097)
!1094 = !DISubroutineType(types: !1095)
!1095 = !{!9, !795}
!1096 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h1e42f071d44991e1E", scope: !795, file: !887, line: 95, type: !1094, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1097 = !{!1092}
!1098 = !DILocation(line: 95, column: 27, scope: !1093, inlinedAt: !1099)
!1099 = !DILocation(line: 140, column: 20, scope: !1087, inlinedAt: !1091)
!1100 = !DILocation(line: 96, column: 9, scope: !1093, inlinedAt: !1099)
!1101 = !DILocation(line: 117, column: 14, scope: !1072, inlinedAt: !1078)
!1102 = !DILocation(line: 256, column: 6, scope: !1040)
!1103 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17h8f39fa002d6823f9E", scope: !1104, file: !552, line: 701, type: !1105, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1108)
!1104 = !DINamespace(name: "{impl#2}", scope: !33)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{null, !1107}
!1107 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !449, size: 64, align: 64, dwarfAddressSpace: 0)
!1108 = !{!1109}
!1109 = !DILocalVariable(name: "self", arg: 1, scope: !1103, file: !552, line: 701, type: !1107)
!1110 = !DILocation(line: 695, column: 51, scope: !1111, inlinedAt: !1123)
!1111 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17h61693ea05c5bd9baE", scope: !1113, file: !1112, line: 695, type: !1115, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1121, retainedNodes: !1118)
!1112 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1113 = !DINamespace(name: "{impl#0}", scope: !1114)
!1114 = !DINamespace(name: "slice", scope: !50)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{!1117, !695, !9}
!1117 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!1118 = !{!1119, !1120}
!1119 = !DILocalVariable(name: "self", arg: 1, scope: !1111, file: !1112, line: 695, type: !596)
!1120 = !DILocalVariable(name: "index", scope: !1111, file: !1112, line: 695, type: !9, align: 8)
!1121 = !{!60, !1122}
!1122 = !DITemplateTypeParameter(name: "I", type: !9)
!1123 = !DILocation(line: 703, column: 25, scope: !1103)
!1124 = !DILocation(line: 246, column: 33, scope: !1125, inlinedAt: !1136)
!1125 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17h6422935db5b2fae7E", scope: !1127, file: !1126, line: 246, type: !1129, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1131)
!1126 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!1127 = !DINamespace(name: "{impl#2}", scope: !1128)
!1128 = !DINamespace(name: "index", scope: !1114)
!1129 = !DISubroutineType(types: !1130)
!1130 = !{!819, !9, !582}
!1131 = !{!1132, !1133, !1134}
!1132 = !DILocalVariable(name: "self", scope: !1125, file: !1126, line: 246, type: !9, align: 8)
!1133 = !DILocalVariable(name: "slice", arg: 2, scope: !1125, file: !1126, line: 246, type: !582)
!1134 = !DILocalVariable(name: "this", scope: !1135, file: !1126, line: 247, type: !9, align: 8)
!1135 = distinct !DILexicalBlock(scope: !1125, file: !1126, line: 247, column: 9)
!1136 = !DILocation(line: 702, column: 30, scope: !1111, inlinedAt: !1123)
!1137 = !DILocation(line: 247, column: 13, scope: !1135, inlinedAt: !1136)
!1138 = !DILocation(line: 250, column: 13, scope: !1139, inlinedAt: !1147)
!1139 = !DILexicalBlockFile(scope: !1140, file: !1126, discriminator: 0)
!1140 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17h669d53d4225b62d3E", scope: !1141, file: !897, line: 2507, type: !1142, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1144)
!1141 = !DINamespace(name: "get_unchecked_mut", scope: !1127)
!1142 = !DISubroutineType(types: !1143)
!1143 = !{null, !9, !582}
!1144 = !{!1145, !1146}
!1145 = !DILocalVariable(name: "this", scope: !1139, file: !1126, line: 250, type: !9, align: 8)
!1146 = !DILocalVariable(name: "slice", arg: 2, scope: !1139, file: !1126, line: 250, type: !582)
!1147 = !DILocation(line: 2519, column: 13, scope: !1148, inlinedAt: !1136)
!1148 = !DILexicalBlockFile(scope: !1135, file: !897, discriminator: 0)
!1149 = !DILocation(line: 1016, column: 35, scope: !1150, inlinedAt: !1156)
!1150 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17hd03191861c262ec4E", scope: !980, file: !979, line: 1016, type: !1151, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1153)
!1151 = !DISubroutineType(types: !1152)
!1152 = !{!819, !819, !9}
!1153 = !{!1154, !1155}
!1154 = !DILocalVariable(name: "self", arg: 1, scope: !1150, file: !979, line: 1016, type: !819)
!1155 = !DILocalVariable(name: "count", scope: !1150, file: !979, line: 1016, type: !9, align: 8)
!1156 = !DILocation(line: 254, column: 32, scope: !1135, inlinedAt: !1136)
!1157 = !DILocation(line: 701, column: 13, scope: !1103)
!1158 = !DILocation(line: 703, column: 14, scope: !1103)
!1159 = !DILocation(line: 695, column: 40, scope: !1111, inlinedAt: !1123)
!1160 = !DILocation(line: 702, column: 48, scope: !1111, inlinedAt: !1123)
!1161 = !DILocation(line: 246, column: 39, scope: !1125, inlinedAt: !1136)
!1162 = !DILocalVariable(name: "self", arg: 1, scope: !1163, file: !979, line: 1879, type: !582)
!1163 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17h2c51e3bb1114b09aE", scope: !1164, file: !979, line: 1879, type: !1165, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1167)
!1164 = !DINamespace(name: "{impl#1}", scope: !981)
!1165 = !DISubroutineType(types: !1166)
!1166 = !{!9, !582}
!1167 = !{!1162}
!1168 = !DILocation(line: 1879, column: 22, scope: !1163, inlinedAt: !1169)
!1169 = !DILocation(line: 252, column: 67, scope: !1139, inlinedAt: !1147)
!1170 = !DILocalVariable(name: "self", arg: 1, scope: !1171, file: !979, line: 2015, type: !582)
!1171 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h4938fc654124215eE", scope: !1164, file: !979, line: 2015, type: !1172, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1174)
!1172 = !DISubroutineType(types: !1173)
!1173 = !{!819, !582}
!1174 = !{!1170}
!1175 = !DILocation(line: 2015, column: 29, scope: !1171, inlinedAt: !1176)
!1176 = !DILocation(line: 254, column: 19, scope: !1135, inlinedAt: !1136)
!1177 = !DILocation(line: 2016, column: 9, scope: !1171, inlinedAt: !1176)
!1178 = !DILocation(line: 1016, column: 29, scope: !1150, inlinedAt: !1156)
!1179 = !DILocation(line: 1021, column: 18, scope: !1150, inlinedAt: !1156)
!1180 = !DILocation(line: 703, column: 13, scope: !1103)
!1181 = !DILocation(line: 705, column: 6, scope: !1103)
!1182 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h3d5365314707c826E", scope: !1184, file: !1183, line: 3008, type: !1185, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1188)
!1183 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!1184 = !DINamespace(name: "{impl#24}", scope: !40)
!1185 = !DISubroutineType(types: !1186)
!1186 = !{null, !1187}
!1187 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!1188 = !{!1189}
!1189 = !DILocalVariable(name: "self", arg: 1, scope: !1182, file: !1183, line: 3008, type: !1187)
!1190 = !DILocation(line: 3008, column: 13, scope: !1182)
!1191 = !DILocalVariable(name: "self", arg: 1, scope: !1192, file: !1183, line: 1270, type: !1187)
!1192 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17he0b50916f58b66b9E", scope: !39, file: !1183, line: 1270, type: !1193, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1195, retainedNodes: !1196)
!1193 = !DISubroutineType(types: !1194)
!1194 = !{!819, !1187}
!1195 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17he0b50916f58b66b9E", scope: !39, file: !1183, line: 1270, type: !1193, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1196 = !{!1191}
!1197 = !DILocation(line: 1270, column: 23, scope: !1192, inlinedAt: !1198)
!1198 = !DILocation(line: 3013, column: 67, scope: !1182)
!1199 = !DILocalVariable(name: "self", scope: !1200, file: !774, line: 222, type: !473, align: 8)
!1200 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h1302293d0489ba29E", scope: !43, file: !774, line: 222, type: !1201, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1203, retainedNodes: !1204)
!1201 = !DISubroutineType(types: !1202)
!1202 = !{!819, !803}
!1203 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h1302293d0489ba29E", scope: !43, file: !774, line: 222, type: !1201, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1204 = !{!1199}
!1205 = !DILocation(line: 222, column: 16, scope: !1200, inlinedAt: !1206)
!1206 = !DILocation(line: 1273, column: 18, scope: !1192, inlinedAt: !1198)
!1207 = !DILocalVariable(name: "self", scope: !1208, file: !704, line: 106, type: !47, align: 8)
!1208 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h38fec3e759de12c5E", scope: !47, file: !704, line: 106, type: !854, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !856, retainedNodes: !1209)
!1209 = !{!1207}
!1210 = !DILocation(line: 106, column: 25, scope: !1208, inlinedAt: !1211)
!1211 = !DILocation(line: 223, column: 18, scope: !1200, inlinedAt: !1206)
!1212 = !DILocation(line: 223, column: 9, scope: !1200, inlinedAt: !1206)
!1213 = !DILocalVariable(name: "self", arg: 1, scope: !1214, file: !734, line: 325, type: !53)
!1214 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !1215)
!1215 = !{!1213}
!1216 = !DILocation(line: 325, column: 25, scope: !1214, inlinedAt: !1217)
!1217 = !DILocation(line: 107, column: 22, scope: !1208, inlinedAt: !1211)
!1218 = !DILocation(line: 326, column: 9, scope: !1214, inlinedAt: !1217)
!1219 = !DILocalVariable(name: "data", arg: 1, scope: !1220, file: !436, line: 773, type: !819)
!1220 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h13c5bd9aef5e4144E", scope: !49, file: !436, line: 773, type: !1221, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1223)
!1221 = !DISubroutineType(types: !1222)
!1222 = !{!582, !819, !9}
!1223 = !{!1219, !1224}
!1224 = !DILocalVariable(name: "len", arg: 2, scope: !1220, file: !436, line: 773, type: !9)
!1225 = !DILocation(line: 773, column: 42, scope: !1220, inlinedAt: !1226)
!1226 = !DILocation(line: 3013, column: 32, scope: !1182)
!1227 = !DILocalVariable(name: "self", arg: 1, scope: !1228, file: !979, line: 58, type: !819)
!1228 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hd43a455336a1ca4aE", scope: !980, file: !979, line: 58, type: !1229, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1233, retainedNodes: !1232)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{!1231, !819}
!1231 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!1232 = !{!1227}
!1233 = !{!60, !1234}
!1234 = !DITemplateTypeParameter(name: "U", type: !7)
!1235 = !DILocation(line: 58, column: 26, scope: !1228, inlinedAt: !1236)
!1236 = !DILocation(line: 774, column: 29, scope: !1220, inlinedAt: !1226)
!1237 = !DILocation(line: 3013, column: 81, scope: !1182)
!1238 = !DILocation(line: 773, column: 56, scope: !1220, inlinedAt: !1226)
!1239 = !DILocalVariable(name: "metadata", arg: 2, scope: !1240, file: !1241, line: 130, type: !9)
!1240 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h040d35488b0ca55fE", scope: !1242, file: !1241, line: 128, type: !1243, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1245)
!1241 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!1242 = !DINamespace(name: "metadata", scope: !49)
!1243 = !DISubroutineType(types: !1244)
!1244 = !{!582, !1231, !9}
!1245 = !{!1246, !1239}
!1246 = !DILocalVariable(name: "data_address", arg: 1, scope: !1240, file: !1241, line: 129, type: !1231)
!1247 = !DILocation(line: 130, column: 5, scope: !1240, inlinedAt: !1248)
!1248 = !DILocation(line: 774, column: 5, scope: !1220, inlinedAt: !1226)
!1249 = !DILocation(line: 59, column: 9, scope: !1228, inlinedAt: !1236)
!1250 = !DILocation(line: 129, column: 5, scope: !1240, inlinedAt: !1248)
!1251 = !DILocation(line: 135, column: 36, scope: !1240, inlinedAt: !1248)
!1252 = !DILocation(line: 135, column: 14, scope: !1240, inlinedAt: !1248)
!1253 = !DILocation(line: 3016, column: 6, scope: !1182)
!1254 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h7c8a2e63508064c3E", scope: !1255, file: !573, line: 1227, type: !1256, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1259)
!1255 = !DINamespace(name: "{impl#8}", scope: !576)
!1256 = !DISubroutineType(types: !1257)
!1257 = !{null, !1258}
!1258 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !452, size: 64, align: 64, dwarfAddressSpace: 0)
!1259 = !{!1260, !1261, !1263}
!1260 = !DILocalVariable(name: "self", arg: 1, scope: !1254, file: !573, line: 1227, type: !1258)
!1261 = !DILocalVariable(name: "ptr", scope: !1262, file: !573, line: 1230, type: !590, align: 8)
!1262 = distinct !DILexicalBlock(scope: !1254, file: !573, line: 1230, column: 9)
!1263 = !DILocalVariable(name: "layout", scope: !1264, file: !573, line: 1233, type: !789, align: 8)
!1264 = distinct !DILexicalBlock(scope: !1262, file: !573, line: 1233, column: 13)
!1265 = !DILocation(line: 1227, column: 13, scope: !1254)
!1266 = !DILocation(line: 1233, column: 17, scope: !1264)
!1267 = !DILocalVariable(name: "self", arg: 1, scope: !1268, file: !877, line: 128, type: !1065)
!1268 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h453bdd1d0eb07a58E", scope: !789, file: !877, line: 128, type: !1060, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1063, retainedNodes: !1269)
!1269 = !{!1267}
!1270 = !DILocation(line: 128, column: 23, scope: !1268, inlinedAt: !1271)
!1271 = !DILocation(line: 1234, column: 23, scope: !1264)
!1272 = !DILocalVariable(name: "self", arg: 1, scope: !1273, file: !734, line: 325, type: !53)
!1273 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !1274)
!1274 = !{!1272}
!1275 = !DILocation(line: 325, column: 25, scope: !1273, inlinedAt: !1276)
!1276 = !DILocation(line: 142, column: 60, scope: !1277, inlinedAt: !1283)
!1277 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb0331fab199c0bf3E", scope: !590, file: !704, line: 139, type: !1278, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !828, declaration: !1280, retainedNodes: !1281)
!1278 = !DISubroutineType(types: !1279)
!1279 = !{!47, !590}
!1280 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb0331fab199c0bf3E", scope: !590, file: !704, line: 139, type: !1278, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !828)
!1281 = !{!1282}
!1282 = !DILocalVariable(name: "self", scope: !1277, file: !704, line: 139, type: !590, align: 8)
!1283 = !DILocation(line: 1235, column: 50, scope: !1264)
!1284 = !DILocalVariable(name: "unique", scope: !1285, file: !734, line: 796, type: !47, align: 8)
!1285 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17he6f358582aed2558E", scope: !848, file: !734, line: 796, type: !838, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1286)
!1286 = !{!1284}
!1287 = !DILocation(line: 796, column: 13, scope: !1285, inlinedAt: !1288)
!1288 = !DILocation(line: 1235, column: 35, scope: !1264)
!1289 = !DILocalVariable(name: "self", scope: !1290, file: !704, line: 106, type: !47, align: 8)
!1290 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h38fec3e759de12c5E", scope: !47, file: !704, line: 106, type: !854, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !856, retainedNodes: !1291)
!1291 = !{!1289}
!1292 = !DILocation(line: 106, column: 25, scope: !1290, inlinedAt: !1293)
!1293 = !DILocation(line: 799, column: 48, scope: !1285, inlinedAt: !1288)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !734, line: 325, type: !53)
!1295 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20272ea8ef870f0aE", scope: !53, file: !734, line: 325, type: !817, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !820, retainedNodes: !1296)
!1296 = !{!1294}
!1297 = !DILocation(line: 325, column: 25, scope: !1295, inlinedAt: !1298)
!1298 = !DILocation(line: 107, column: 22, scope: !1290, inlinedAt: !1293)
!1299 = !DILocation(line: 1230, column: 13, scope: !1262)
!1300 = !DILocalVariable(name: "self", scope: !1301, file: !704, line: 106, type: !590, align: 8)
!1301 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfe62aacf157f1839E", scope: !590, file: !704, line: 106, type: !705, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !707, retainedNodes: !1302)
!1302 = !{!1300}
!1303 = !DILocation(line: 106, column: 25, scope: !1301, inlinedAt: !1304)
!1304 = !DILocation(line: 1233, column: 52, scope: !1262)
!1305 = !DILocation(line: 139, column: 26, scope: !1277, inlinedAt: !1283)
!1306 = !DILocation(line: 1230, column: 19, scope: !1254)
!1307 = !DILocalVariable(name: "self", arg: 1, scope: !1308, file: !734, line: 325, type: !593)
!1308 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcb305f670d5887eaE", scope: !593, file: !734, line: 325, type: !735, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !737, retainedNodes: !1309)
!1309 = !{!1307}
!1310 = !DILocation(line: 325, column: 25, scope: !1308, inlinedAt: !1311)
!1311 = !DILocation(line: 107, column: 22, scope: !1301, inlinedAt: !1304)
!1312 = !DILocalVariable(name: "self", arg: 1, scope: !1313, file: !734, line: 448, type: !593)
!1313 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h616232cbb645b2daE", scope: !593, file: !734, line: 448, type: !1314, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !828, declaration: !1316, retainedNodes: !1317)
!1314 = !DISubroutineType(types: !1315)
!1315 = !{!53, !593}
!1316 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h616232cbb645b2daE", scope: !593, file: !734, line: 448, type: !1314, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !828)
!1317 = !{!1312}
!1318 = !DILocation(line: 448, column: 26, scope: !1313, inlinedAt: !1319)
!1319 = !DILocation(line: 142, column: 53, scope: !1277, inlinedAt: !1283)
!1320 = !DILocalVariable(name: "self", arg: 1, scope: !1321, file: !734, line: 325, type: !593)
!1321 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcb305f670d5887eaE", scope: !593, file: !734, line: 325, type: !735, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !737, retainedNodes: !1322)
!1322 = !{!1320}
!1323 = !DILocation(line: 325, column: 25, scope: !1321, inlinedAt: !1324)
!1324 = !DILocation(line: 450, column: 46, scope: !1313, inlinedAt: !1319)
!1325 = !DILocation(line: 1233, column: 48, scope: !1262)
!1326 = !DILocalVariable(name: "t", arg: 1, scope: !1327, file: !877, line: 197, type: !596)
!1327 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h2407928190a86d3fE", scope: !789, file: !877, line: 197, type: !1328, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1330, retainedNodes: !1331)
!1328 = !DISubroutineType(types: !1329)
!1329 = !{!789, !596}
!1330 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h2407928190a86d3fE", scope: !789, file: !877, line: 197, type: !1328, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1331 = !{!1326, !1332, !1334}
!1332 = !DILocalVariable(name: "size", scope: !1333, file: !877, line: 199, type: !9, align: 8)
!1333 = distinct !DILexicalBlock(scope: !1327, file: !877, line: 199, column: 9)
!1334 = !DILocalVariable(name: "align", scope: !1333, file: !877, line: 199, type: !9, align: 8)
!1335 = !DILocation(line: 197, column: 50, scope: !1327, inlinedAt: !1336)
!1336 = !DILocation(line: 1233, column: 26, scope: !1262)
!1337 = !DILocalVariable(name: "val", arg: 1, scope: !1338, file: !870, line: 392, type: !596)
!1338 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hbe15d0afc192485cE", scope: !645, file: !870, line: 392, type: !1339, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1341)
!1339 = !DISubroutineType(types: !1340)
!1340 = !{!9, !596}
!1341 = !{!1337}
!1342 = !DILocation(line: 392, column: 48, scope: !1338, inlinedAt: !1343)
!1343 = !DILocation(line: 199, column: 39, scope: !1327, inlinedAt: !1336)
!1344 = !DILocalVariable(name: "val", arg: 1, scope: !1345, file: !870, line: 534, type: !596)
!1345 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17ha952fede47002fb6E", scope: !645, file: !870, line: 534, type: !1339, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1346)
!1346 = !{!1344}
!1347 = !DILocation(line: 534, column: 49, scope: !1345, inlinedAt: !1348)
!1348 = !DILocation(line: 199, column: 64, scope: !1327, inlinedAt: !1336)
!1349 = !DILocation(line: 394, column: 14, scope: !1338, inlinedAt: !1343)
!1350 = !DILocation(line: 536, column: 14, scope: !1345, inlinedAt: !1348)
!1351 = !DILocation(line: 199, column: 38, scope: !1327, inlinedAt: !1336)
!1352 = !DILocation(line: 199, column: 14, scope: !1333, inlinedAt: !1336)
!1353 = !DILocalVariable(name: "size", arg: 1, scope: !1354, file: !877, line: 118, type: !9)
!1354 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hd28ce3b55e69eb8eE", scope: !789, file: !877, line: 118, type: !878, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !880, retainedNodes: !1355)
!1355 = !{!1353, !1356}
!1356 = !DILocalVariable(name: "align", arg: 2, scope: !1354, file: !877, line: 118, type: !9)
!1357 = !DILocation(line: 118, column: 51, scope: !1354, inlinedAt: !1358)
!1358 = !DILocation(line: 201, column: 18, scope: !1333, inlinedAt: !1336)
!1359 = !DILocation(line: 199, column: 20, scope: !1333, inlinedAt: !1336)
!1360 = !DILocation(line: 118, column: 64, scope: !1354, inlinedAt: !1358)
!1361 = !DILocalVariable(name: "align", arg: 1, scope: !1362, file: !887, line: 77, type: !9)
!1362 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hb82531ef2b24d12aE", scope: !795, file: !887, line: 77, type: !888, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !890, retainedNodes: !1363)
!1363 = !{!1361}
!1364 = !DILocation(line: 77, column: 39, scope: !1362, inlinedAt: !1365)
!1365 = !DILocation(line: 120, column: 40, scope: !1354, inlinedAt: !1358)
!1366 = !DILocalVariable(name: "align", arg: 1, scope: !1367, file: !887, line: 80, type: !9)
!1367 = !DILexicalBlockFile(scope: !1368, file: !887, discriminator: 0)
!1368 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !898, file: !897, line: 2507, type: !900, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1369)
!1369 = !{!1366}
!1370 = !DILocation(line: 80, column: 13, scope: !1367, inlinedAt: !1371)
!1371 = !DILocation(line: 2519, column: 13, scope: !1372, inlinedAt: !1365)
!1372 = !DILexicalBlockFile(scope: !1362, file: !897, discriminator: 0)
!1373 = !DILocalVariable(name: "self", arg: 1, scope: !1374, file: !908, line: 1267, type: !9)
!1374 = !DILexicalBlockFile(scope: !1375, file: !908, discriminator: 0)
!1375 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !911, file: !910, line: 2169, type: !913, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1376)
!1376 = !{!1373}
!1377 = !DILocation(line: 1267, column: 5, scope: !1374, inlinedAt: !1378)
!1378 = !DILocation(line: 82, column: 41, scope: !1367, inlinedAt: !1371)
!1379 = !DILocalVariable(name: "self", arg: 1, scope: !1380, file: !908, line: 1267, type: !9)
!1380 = !DILexicalBlockFile(scope: !1381, file: !908, discriminator: 0)
!1381 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !911, file: !910, line: 106, type: !922, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1382)
!1382 = !{!1379}
!1383 = !DILocation(line: 1267, column: 5, scope: !1380, inlinedAt: !1384)
!1384 = !DILocation(line: 2170, column: 18, scope: !1375, inlinedAt: !1378)
!1385 = !DILocation(line: 120, column: 18, scope: !1354, inlinedAt: !1358)
!1386 = !DILocation(line: 129, column: 9, scope: !1268, inlinedAt: !1271)
!1387 = !DILocation(line: 1234, column: 16, scope: !1264)
!1388 = !DILocation(line: 1234, column: 13, scope: !1264)
!1389 = !DILocation(line: 450, column: 41, scope: !1313, inlinedAt: !1319)
!1390 = !DILocalVariable(name: "ptr", arg: 1, scope: !1391, file: !734, line: 197, type: !819)
!1391 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !962, retainedNodes: !1392)
!1392 = !{!1390}
!1393 = !DILocation(line: 197, column: 39, scope: !1391, inlinedAt: !1394)
!1394 = !DILocation(line: 450, column: 18, scope: !1313, inlinedAt: !1319)
!1395 = !DILocalVariable(name: "ptr", arg: 1, scope: !1396, file: !734, line: 200, type: !819)
!1396 = !DILexicalBlockFile(scope: !1397, file: !734, discriminator: 0)
!1397 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hba15adeaafa9f964E", scope: !969, file: !897, line: 2507, type: !971, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1398)
!1398 = !{!1395}
!1399 = !DILocation(line: 200, column: 13, scope: !1396, inlinedAt: !1400)
!1400 = !DILocation(line: 2519, column: 13, scope: !1401, inlinedAt: !1394)
!1401 = !DILexicalBlockFile(scope: !1391, file: !897, discriminator: 0)
!1402 = !DILocalVariable(name: "self", arg: 1, scope: !1403, file: !979, line: 34, type: !819)
!1403 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4e1df123c81160e2E", scope: !980, file: !979, line: 34, type: !982, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1404)
!1404 = !{!1402}
!1405 = !DILocation(line: 34, column: 26, scope: !1403, inlinedAt: !1406)
!1406 = !DILocation(line: 200, column: 138, scope: !1396, inlinedAt: !1400)
!1407 = !DILocation(line: 201, column: 13, scope: !1391, inlinedAt: !1394)
!1408 = !DILocation(line: 326, column: 9, scope: !1273, inlinedAt: !1276)
!1409 = !DILocalVariable(name: "ptr", arg: 1, scope: !1410, file: !704, line: 88, type: !819)
!1410 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h268eb45074d1ec12E", scope: !47, file: !704, line: 88, type: !991, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !993, retainedNodes: !1411)
!1411 = !{!1409}
!1412 = !DILocation(line: 88, column: 39, scope: !1410, inlinedAt: !1413)
!1413 = !DILocation(line: 142, column: 18, scope: !1277, inlinedAt: !1283)
!1414 = !DILocalVariable(name: "ptr", arg: 1, scope: !1415, file: !734, line: 197, type: !819)
!1415 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !962, retainedNodes: !1416)
!1416 = !{!1414}
!1417 = !DILocation(line: 197, column: 39, scope: !1415, inlinedAt: !1418)
!1418 = !DILocation(line: 90, column: 36, scope: !1410, inlinedAt: !1413)
!1419 = !DILocalVariable(name: "ptr", arg: 1, scope: !1420, file: !734, line: 200, type: !819)
!1420 = !DILexicalBlockFile(scope: !1421, file: !734, discriminator: 0)
!1421 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hba15adeaafa9f964E", scope: !969, file: !897, line: 2507, type: !971, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1422)
!1422 = !{!1419}
!1423 = !DILocation(line: 200, column: 13, scope: !1420, inlinedAt: !1424)
!1424 = !DILocation(line: 2519, column: 13, scope: !1425, inlinedAt: !1418)
!1425 = !DILexicalBlockFile(scope: !1415, file: !897, discriminator: 0)
!1426 = !DILocalVariable(name: "self", arg: 1, scope: !1427, file: !979, line: 34, type: !819)
!1427 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4e1df123c81160e2E", scope: !980, file: !979, line: 34, type: !982, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1428)
!1428 = !{!1426}
!1429 = !DILocation(line: 34, column: 26, scope: !1427, inlinedAt: !1430)
!1430 = !DILocation(line: 200, column: 138, scope: !1420, inlinedAt: !1424)
!1431 = !DILocation(line: 201, column: 13, scope: !1415, inlinedAt: !1418)
!1432 = !DILocation(line: 326, column: 9, scope: !1295, inlinedAt: !1298)
!1433 = !DILocalVariable(name: "ptr", arg: 1, scope: !1434, file: !734, line: 197, type: !819)
!1434 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h77956d80f8988b47E", scope: !53, file: !734, line: 197, type: !960, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !962, retainedNodes: !1435)
!1435 = !{!1433}
!1436 = !DILocation(line: 197, column: 39, scope: !1434, inlinedAt: !1437)
!1437 = !DILocation(line: 799, column: 18, scope: !1285, inlinedAt: !1288)
!1438 = !DILocalVariable(name: "ptr", arg: 1, scope: !1439, file: !734, line: 200, type: !819)
!1439 = !DILexicalBlockFile(scope: !1440, file: !734, discriminator: 0)
!1440 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hba15adeaafa9f964E", scope: !969, file: !897, line: 2507, type: !971, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1441)
!1441 = !{!1438}
!1442 = !DILocation(line: 200, column: 13, scope: !1439, inlinedAt: !1443)
!1443 = !DILocation(line: 2519, column: 13, scope: !1444, inlinedAt: !1437)
!1444 = !DILexicalBlockFile(scope: !1434, file: !897, discriminator: 0)
!1445 = !DILocalVariable(name: "self", arg: 1, scope: !1446, file: !979, line: 34, type: !819)
!1446 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4e1df123c81160e2E", scope: !980, file: !979, line: 34, type: !982, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1447)
!1447 = !{!1445}
!1448 = !DILocation(line: 34, column: 26, scope: !1446, inlinedAt: !1449)
!1449 = !DILocation(line: 200, column: 138, scope: !1439, inlinedAt: !1443)
!1450 = !DILocation(line: 201, column: 13, scope: !1434, inlinedAt: !1437)
!1451 = !DILocation(line: 1235, column: 17, scope: !1264)
!1452 = !DILocation(line: 1238, column: 6, scope: !1254)
!1453 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h1a33b2efaf704919E", scope: !1454, file: !774, line: 493, type: !1455, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1458)
!1454 = !DINamespace(name: "{impl#3}", scope: !44)
!1455 = !DISubroutineType(types: !1456)
!1456 = !{null, !1457}
!1457 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1458 = !{!1459, !1460, !1462}
!1459 = !DILocalVariable(name: "self", arg: 1, scope: !1453, file: !774, line: 493, type: !1457)
!1460 = !DILocalVariable(name: "ptr", scope: !1461, file: !774, line: 494, type: !53, align: 8)
!1461 = distinct !DILexicalBlock(scope: !1453, file: !774, line: 494, column: 60)
!1462 = !DILocalVariable(name: "layout", scope: !1461, file: !774, line: 494, type: !789, align: 8)
!1463 = !DILocation(line: 493, column: 13, scope: !1453)
!1464 = !DILocation(line: 494, column: 38, scope: !1461)
!1465 = !DILocation(line: 494, column: 16, scope: !1461)
!1466 = !{i64 0, i64 -9223372036854775807}
!1467 = !DILocation(line: 494, column: 22, scope: !1461)
!1468 = !DILocation(line: 494, column: 27, scope: !1461)
!1469 = !DILocation(line: 495, column: 22, scope: !1461)
!1470 = !DILocation(line: 494, column: 9, scope: !1453)
!1471 = !DILocation(line: 497, column: 6, scope: !1453)
!1472 = distinct !DISubprogram(name: "main", linkageName: "_ZN12cstringcargo4main17haed888ef18acdb22E", scope: !1474, file: !1473, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !1475)
!1473 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "b7850438afee66d0d852b9b406978242")
!1474 = !DINamespace(name: "cstringcargo", scope: null)
!1475 = !{!1476, !1478}
!1476 = !DILocalVariable(name: "c_string", scope: !1477, file: !1473, line: 39, type: !449, align: 8)
!1477 = distinct !DILexicalBlock(scope: !1472, file: !1473, line: 39, column: 1)
!1478 = !DILocalVariable(name: "ptr", scope: !1479, file: !1473, line: 42, type: !566, align: 8)
!1479 = distinct !DILexicalBlock(scope: !1477, file: !1473, line: 42, column: 1)
!1480 = !DILocation(line: 39, column: 5, scope: !1477)
!1481 = !DILocation(line: 39, column: 5, scope: !1472)
!1482 = !DILocation(line: 39, column: 16, scope: !1472)
!1483 = !DILocation(line: 39, column: 44, scope: !1472)
!1484 = !DILocalVariable(name: "x", arg: 1, scope: !1485, file: !1486, line: 100, type: !665)
!1485 = distinct !DISubprogram(name: "new_debug<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17hdcd9739316b756d6E", scope: !316, file: !1486, line: 100, type: !1487, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !458, declaration: !1489, retainedNodes: !1490)
!1486 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1487 = !DISubroutineType(types: !1488)
!1488 = !{!316, !665}
!1489 = !DISubprogram(name: "new_debug<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17hdcd9739316b756d6E", scope: !316, file: !1486, line: 100, type: !1487, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !458)
!1490 = !{!1484}
!1491 = !DILocation(line: 100, column: 36, scope: !1485, inlinedAt: !1492)
!1492 = distinct !DILocation(line: 41, column: 1, scope: !1477)
!1493 = !DILocalVariable(name: "x", arg: 1, scope: !1494, file: !1486, line: 83, type: !665)
!1494 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument3new17he7ce3e2af0478e1dE", scope: !316, file: !1486, line: 83, type: !1495, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !458, declaration: !1500, retainedNodes: !1501)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!316, !665, !1497}
!1497 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::ffi::c_str::CString, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1498, size: 64, align: 64, dwarfAddressSpace: 0)
!1498 = !DISubroutineType(types: !1499)
!1499 = !{!326, !665, !343}
!1500 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3fmt2rt8Argument3new17he7ce3e2af0478e1dE", scope: !316, file: !1486, line: 83, type: !1495, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !458)
!1501 = !{!1493, !1502}
!1502 = !DILocalVariable(name: "f", arg: 2, scope: !1494, file: !1486, line: 83, type: !1497)
!1503 = !DILocation(line: 83, column: 19, scope: !1494, inlinedAt: !1504)
!1504 = distinct !DILocation(line: 101, column: 9, scope: !1485, inlinedAt: !1492)
!1505 = !DILocation(line: 101, column: 22, scope: !1485, inlinedAt: !1492)
!1506 = !DILocation(line: 83, column: 29, scope: !1494, inlinedAt: !1504)
!1507 = !DILocation(line: 92, column: 18, scope: !1494, inlinedAt: !1504)
!1508 = !DILocation(line: 102, column: 6, scope: !1485, inlinedAt: !1492)
!1509 = !DILocation(line: 81, column: 1, scope: !1472)
!1510 = !DILocation(line: 41, column: 1, scope: !1477)
!1511 = !DILocation(line: 42, column: 11, scope: !1477)
!1512 = !DILocation(line: 42, column: 5, scope: !1479)
!1513 = !DILocation(line: 63, column: 1, scope: !1479)
!1514 = !DILocation(line: 64, column: 9, scope: !1479)
!1515 = !DILocation(line: 64, column: 31, scope: !1479)
!1516 = !DILocation(line: 81, column: 2, scope: !1472)
!1517 = !DILocation(line: 8, column: 1, scope: !1472)
