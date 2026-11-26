; ModuleID = '/tmp/project/target/debug/deps/diff_fn_cargo-0859e9d1b2977003.ll'
source_filename = "1f9xxcd0i27f3618"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"core::str::error::Utf8Error" = type { i64, { i8, i8 }, [6 x i8] }
%"core::result::Result<&str, core::str::error::Utf8Error>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::result::Result<&str, core::str::error::Utf8Error>::Err" = type { [1 x i64], %"core::str::error::Utf8Error" }
%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<u8>" = type {}
%"core::marker::PhantomData<[u8]>" = type {}
%"core::result::Result<&str, core::str::error::Utf8Error>" = type { i64, [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h4ec2fd5471e6ea6aE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17ha9c672fb335f6946E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1d577f02a95b50a6E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1d577f02a95b50a6E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$core..str..error..Utf8Error$GT$17h39ec1e64ab1fdcf3E", [16 x i8] c"\10\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$core..str..error..Utf8Error$u20$as$u20$core..fmt..Debug$GT$3fmt17h8e8b81c08338fa4bE" }>, align 8, !dbg !24
@vtable.2 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h64c1df8199fc6f35E", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !54
@alloc_3c515dff91b4970127dd250203de599a = private unnamed_addr constant <{ [9 x i8] }> <{ [9 x i8] c"String!!!" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_8636af12ae58924b5af0105e744843ac = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00.\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@alloc_6f5dff99b8a822642bcbc0f7c93d8a20 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\007\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h105248d143cb7953E(ptr %f) unnamed_addr #0 !dbg !183 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !196, metadata !DIExpression()), !dbg !204
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !204
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !190, metadata !DIExpression()), !dbg !206
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !191, metadata !DIExpression()), !dbg !207
  call void @_ZN4core3ops8function6FnOnce9call_once17h73bee19277b3a49cE(ptr %f), !dbg !208
  call void asm sideeffect "", "~{memory}"(), !dbg !209, !srcloc !210
  ret void, !dbg !211
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h4c1c4b7092c42146E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !212 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !219, metadata !DIExpression()), !dbg !225
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !220, metadata !DIExpression()), !dbg !226
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !221, metadata !DIExpression()), !dbg !227
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !222, metadata !DIExpression()), !dbg !228
  store ptr %main, ptr %_8, align 8, !dbg !229
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !230
  store i64 %0, ptr %_5, align 8, !dbg !230
  %v = load i64, ptr %_5, align 8, !dbg !231, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !231
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !223, metadata !DIExpression()), !dbg !232
  ret i64 %v, !dbg !233
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1d577f02a95b50a6E"(ptr align 8 %_1) unnamed_addr #2 !dbg !234 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !240, metadata !DIExpression(DW_OP_deref)), !dbg !241
  %_4 = load ptr, ptr %_1, align 8, !dbg !242, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h105248d143cb7953E(ptr %_4), !dbg !243
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h4a48f6c8df0d2412E"(), !dbg !243
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !243
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !244, metadata !DIExpression()), !dbg !262
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !243
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !264, metadata !DIExpression()), !dbg !273
  %_0 = zext i8 %self to i32, !dbg !275
  ret i32 %_0, !dbg !276
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17h8d7083fb88da80b4E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !277 {
start:
  %f.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !340, metadata !DIExpression()), !dbg !342
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !341, metadata !DIExpression()), !dbg !343
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !344
  %_3.0 = load ptr, ptr %0, align 8, !dbg !344, !nonnull !23, !align !345, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !344
  %_3.1 = load i64, ptr %1, align 8, !dbg !344, !noundef !23
  %_0 = call zeroext i1 @"_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17h448a479b8f02be3aE"(ptr align 1 %_3.0, i64 %_3.1, ptr align 8 %f), !dbg !346
  ret i1 %_0, !dbg !347
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core3ffi5c_str4CStr6as_ptr17h3bd6eaaad83355adE(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !348 {
start:
  %self.ref0.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  store i64 %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !366, metadata !DIExpression()), !dbg !367
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  %3 = load ptr, ptr %2, align 8, !nonnull !23, !align !345, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  %5 = load i64, ptr %4, align 8, !noundef !23
  store ptr %3, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !368, metadata !DIExpression()), !dbg !387
  ret ptr %self.0, !dbg !389
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17h29b5294aa906a809E(ptr %ptr) unnamed_addr #2 !dbg !390 {
start:
  %bytes.dbg.spill = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill2 = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %_9 = alloca { ptr, i64 }, align 8
  %_8 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !395, metadata !DIExpression()), !dbg !398
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !399, metadata !DIExpression()), !dbg !409
  %len = call i64 @_ZN4core3ffi5c_str4CStr8from_ptr9strlen_rt17h370cae52b10f9b5dE(ptr %ptr), !dbg !411
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !411
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !396, metadata !DIExpression()), !dbg !412
  store ptr %ptr, ptr %data.dbg.spill, align 8, !dbg !413
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !414, metadata !DIExpression()), !dbg !426
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !428, metadata !DIExpression()), !dbg !439
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !441, metadata !DIExpression()), !dbg !448
  %len1 = add i64 %len, 1, !dbg !450
  store i64 %len1, ptr %len.dbg.spill2, align 8, !dbg !450
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !425, metadata !DIExpression()), !dbg !451
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !438, metadata !DIExpression()), !dbg !452
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !453, metadata !DIExpression()), !dbg !461
  store ptr %ptr, ptr %data_address.dbg.spill, align 8, !dbg !463
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !460, metadata !DIExpression()), !dbg !464
  store ptr %ptr, ptr %_9, align 8, !dbg !465
  %0 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !465
  store i64 %len1, ptr %0, align 8, !dbg !465
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !466
  %2 = load ptr, ptr %1, align 8, !dbg !466, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !466
  %4 = load i64, ptr %3, align 8, !dbg !466, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !466
  store ptr %2, ptr %5, align 8, !dbg !466
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !466
  store i64 %4, ptr %6, align 8, !dbg !466
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !466
  %bytes.0 = load ptr, ptr %7, align 8, !dbg !466, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !466
  %bytes.1 = load i64, ptr %8, align 8, !dbg !466, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 0, !dbg !466
  store ptr %bytes.0, ptr %9, align 8, !dbg !466
  %10 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 1, !dbg !466
  store i64 %bytes.1, ptr %10, align 8, !dbg !466
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !467, metadata !DIExpression()), !dbg !473
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !475, metadata !DIExpression()), !dbg !480
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !482, metadata !DIExpression()), !dbg !488
  %11 = insertvalue { ptr, i64 } poison, ptr %bytes.0, 0, !dbg !490
  %12 = insertvalue { ptr, i64 } %11, i64 %bytes.1, 1, !dbg !490
  ret { ptr, i64 } %12, !dbg !490
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h31f37f5a4c322c4eE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !491 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !562, metadata !DIExpression()), !dbg !564
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !563, metadata !DIExpression()), !dbg !565
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !566
  br i1 %_4, label %bb1, label %bb2, !dbg !566

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !567
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !568
  %4 = zext i1 %_7 to i8, !dbg !566
  store i8 %4, ptr %_3, align 1, !dbg !566
  br label %bb3, !dbg !566

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !566
  br label %bb3, !dbg !566

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !566, !range !569, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !566
  br i1 %6, label %bb4, label %bb5, !dbg !566

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !570
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !571
  store ptr %pieces.0, ptr %7, align 8, !dbg !571
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !571
  store i64 %pieces.1, ptr %8, align 8, !dbg !571
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !571
  %10 = load ptr, ptr %9, align 8, !dbg !571, !align !572, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !571
  %12 = load i64, ptr %11, align 8, !dbg !571
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !571
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !571
  store ptr %10, ptr %14, align 8, !dbg !571
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !571
  store i64 %12, ptr %15, align 8, !dbg !571
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !571
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !571
  store ptr %args.0, ptr %17, align 8, !dbg !571
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !571
  store i64 %args.1, ptr %18, align 8, !dbg !571
  ret void, !dbg !573

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !574
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !574
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !574
  store i64 1, ptr %20, align 8, !dbg !574
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !575, metadata !DIExpression()), !dbg !581
  store ptr null, ptr %_16, align 8, !dbg !585
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !586
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !586
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !586
  store i64 1, ptr %22, align 8, !dbg !586
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !586
  %24 = load ptr, ptr %23, align 8, !dbg !586, !align !572, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !586
  %26 = load i64, ptr %25, align 8, !dbg !586
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !586
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !586
  store ptr %24, ptr %28, align 8, !dbg !586
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !586
  store i64 %26, ptr %29, align 8, !dbg !586
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !586
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !586
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !586
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !586
  store i64 0, ptr %32, align 8, !dbg !586
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !587
  unreachable, !dbg !587
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17ha9c672fb335f6946E"(ptr %_1) unnamed_addr #2 !dbg !588 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !597, metadata !DIExpression()), !dbg !602
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !598, metadata !DIExpression()), !dbg !602
  %0 = load ptr, ptr %_1, align 8, !dbg !602, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h32397b9100784b26E(ptr %0), !dbg !602
  ret i32 %_0, !dbg !602
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h32397b9100784b26E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !603 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !607, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !608, metadata !DIExpression()), !dbg !609
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1d577f02a95b50a6E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !609

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !609, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !609
  %4 = load i32, ptr %3, align 8, !dbg !609, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !609
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !609
  resume { ptr, i32 } %6, !dbg !609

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
  ret i32 %_0, !dbg !609
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h73bee19277b3a49cE(ptr %_1) unnamed_addr #2 !dbg !610 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !612, metadata !DIExpression()), !dbg !616
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !613, metadata !DIExpression()), !dbg !616
  call void %_1(), !dbg !616
  ret void, !dbg !616
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17ha46590dc7b552ef8E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !617 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !622, metadata !DIExpression()), !dbg !625
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h14643aeb2649d9c5E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !625

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h1597e8bdbc38e837E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !625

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h1597e8bdbc38e837E"(ptr align 8 %_1), !dbg !625
  ret void, !dbg !625

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !625
  unreachable, !dbg !625

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !625, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !625
  %11 = load i32, ptr %10, align 8, !dbg !625, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !625
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !625
  resume { ptr, i32 } %13, !dbg !625
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h46641266872c67fbE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !626 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !638, metadata !DIExpression()), !dbg !641
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd393460fb4bc8eedE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !641

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h40b07e9ade296427E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !641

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h40b07e9ade296427E"(ptr align 8 %_1), !dbg !641
  ret void, !dbg !641

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !641
  unreachable, !dbg !641

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !641, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !641
  %11 = load i32, ptr %10, align 8, !dbg !641, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !641
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !641
  resume { ptr, i32 } %13, !dbg !641
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h64c1df8199fc6f35E"(ptr align 8 %_1) unnamed_addr #1 !dbg !642 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !647, metadata !DIExpression()), !dbg !650
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17ha46590dc7b552ef8E"(ptr align 8 %_1), !dbg !650
  ret void, !dbg !650
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$core..str..error..Utf8Error$GT$17h39ec1e64ab1fdcf3E"(ptr align 8 %_1) unnamed_addr #2 !dbg !651 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !656, metadata !DIExpression()), !dbg !659
  ret void, !dbg !659
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h1597e8bdbc38e837E"(ptr align 8 %_1) unnamed_addr #1 !dbg !660 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !665, metadata !DIExpression()), !dbg !668
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2c149d968abae37dE"(ptr align 8 %_1), !dbg !668
  ret void, !dbg !668
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h40b07e9ade296427E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !669 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !674, metadata !DIExpression()), !dbg !677
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !677
  %_6.0 = load ptr, ptr %1, align 8, !dbg !677, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !677
  %_6.1 = load i64, ptr %2, align 8, !dbg !677, !noundef !23
  br label %bb3, !dbg !677

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17he790bf4bb0bd0c44E"(ptr align 8 %_1), !dbg !677
  ret void, !dbg !677

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17he790bf4bb0bd0c44E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !677

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !677
  unreachable, !dbg !677

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !677, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !677
  %8 = load i32, ptr %7, align 8, !dbg !677, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !677
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !677
  resume { ptr, i32 } %10, !dbg !677
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h4ec2fd5471e6ea6aE"(ptr align 8 %_1) unnamed_addr #2 !dbg !678 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !682, metadata !DIExpression()), !dbg !685
  ret void, !dbg !685
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h330fcfb53451256cE"(ptr align 8 %self, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !686 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"core::str::error::Utf8Error", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !716, metadata !DIExpression()), !dbg !721
  call void @llvm.dbg.declare(metadata ptr %e, metadata !719, metadata !DIExpression()), !dbg !722
  %_2 = load i64, ptr %self, align 8, !dbg !723, !range !724, !noundef !23
  %2 = icmp eq i64 %_2, 0, !dbg !725
  br i1 %2, label %bb3, label %bb1, !dbg !725

bb3:                                              ; preds = %start
  %3 = getelementptr inbounds %"core::result::Result<&str, core::str::error::Utf8Error>::Ok", ptr %self, i32 0, i32 1, !dbg !726
  %4 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 0, !dbg !726
  %t.0 = load ptr, ptr %4, align 8, !dbg !726, !nonnull !23, !align !345, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %3, i32 0, i32 1, !dbg !726
  %t.1 = load i64, ptr %5, align 8, !dbg !726, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !726
  store ptr %t.0, ptr %6, align 8, !dbg !726
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !726
  store i64 %t.1, ptr %7, align 8, !dbg !726
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !717, metadata !DIExpression()), !dbg !727
  %8 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !728
  %9 = insertvalue { ptr, i64 } %8, i64 %t.1, 1, !dbg !728
  ret { ptr, i64 } %9, !dbg !728

bb1:                                              ; preds = %start
  %10 = getelementptr inbounds %"core::result::Result<&str, core::str::error::Utf8Error>::Err", ptr %self, i32 0, i32 1, !dbg !729
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %10, i64 16, i1 false), !dbg !729
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #10
          to label %unreachable unwind label %cleanup, !dbg !730

bb4:                                              ; preds = %cleanup
  %11 = load ptr, ptr %1, align 8, !dbg !731, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !731
  %13 = load i32, ptr %12, align 8, !dbg !731, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !731
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !731
  resume { ptr, i32 } %15, !dbg !731

cleanup:                                          ; preds = %bb1
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  %18 = extractvalue { ptr, i32 } %16, 1
  %19 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %17, ptr %19, align 8
  %20 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %18, ptr %20, align 8
  br label %bb4

unreachable:                                      ; preds = %bb1
  unreachable

bb2:                                              ; No predecessors!
  unreachable, !dbg !723
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h5cf1f6c6a39e8090E"(ptr align 8 %self, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !732 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !752, metadata !DIExpression()), !dbg !757
  call void @llvm.dbg.declare(metadata ptr %e, metadata !755, metadata !DIExpression()), !dbg !758
  %2 = load ptr, ptr %self, align 8, !dbg !759, !noundef !23
  %3 = ptrtoint ptr %2 to i64, !dbg !759
  %4 = icmp eq i64 %3, 0, !dbg !759
  %_2 = select i1 %4, i64 0, i64 1, !dbg !759
  %5 = icmp eq i64 %_2, 0, !dbg !760
  br i1 %5, label %bb3, label %bb1, !dbg !760

bb3:                                              ; preds = %start
  %6 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !761
  %7 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 0, !dbg !761
  %t.0 = load ptr, ptr %7, align 8, !dbg !761, !nonnull !23, !align !345, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %6, i32 0, i32 1, !dbg !761
  %t.1 = load i64, ptr %8, align 8, !dbg !761, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !761
  store ptr %t.0, ptr %9, align 8, !dbg !761
  %10 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !761
  store i64 %t.1, ptr %10, align 8, !dbg !761
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !753, metadata !DIExpression()), !dbg !762
  %11 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !763
  %12 = insertvalue { ptr, i64 } %11, i64 %t.1, 1, !dbg !763
  ret { ptr, i64 } %12, !dbg !763

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !764
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 @alloc_00ae4b301f7fab8ac9617c03fcbd7274, i64 43, ptr align 1 %e, ptr align 8 @vtable.2, ptr align 8 %0) #10
          to label %unreachable unwind label %cleanup, !dbg !765

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h64c1df8199fc6f35E"(ptr align 8 %e) #11
          to label %bb5 unwind label %terminate, !dbg !766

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
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !767
  unreachable, !dbg !767

bb5:                                              ; preds = %bb4
  %21 = load ptr, ptr %1, align 8, !dbg !767, !noundef !23
  %22 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !767
  %23 = load i32, ptr %22, align 8, !dbg !767, !noundef !23
  %24 = insertvalue { ptr, i32 } poison, ptr %21, 0, !dbg !767
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1, !dbg !767
  resume { ptr, i32 } %25, !dbg !767

bb2:                                              ; No predecessors!
  unreachable, !dbg !759
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h4a48f6c8df0d2412E"() unnamed_addr #2 !dbg !768 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !773, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !774, metadata !DIExpression()), !dbg !775
  ret i8 0, !dbg !776
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17h385ed3dbc91c91eeE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !777 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !784, metadata !DIExpression()), !dbg !785
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !786
  ret void, !dbg !787
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h706e5fddac135b97E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !788 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !821, metadata !DIExpression()), !dbg !828
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !826, metadata !DIExpression()), !dbg !829
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !830, metadata !DIExpression()), !dbg !838
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !849, metadata !DIExpression()), !dbg !860
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !862, metadata !DIExpression()), !dbg !866
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !868, metadata !DIExpression()), !dbg !874
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !876, metadata !DIExpression()), !dbg !879
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !868, metadata !DIExpression()), !dbg !874
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !849, metadata !DIExpression()), !dbg !860
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !862, metadata !DIExpression()), !dbg !866
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !847, metadata !DIExpression()), !dbg !881
  br i1 false, label %bb1, label %bb2, !dbg !882

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !883
  %_4 = load i64, ptr %0, align 8, !dbg !883, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !883
  %1 = zext i1 %_3 to i8, !dbg !882
  store i8 %1, ptr %_2, align 1, !dbg !882
  br label %bb3, !dbg !882

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !882
  br label %bb3, !dbg !882

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !882, !range !569, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !882
  br i1 %3, label %bb4, label %bb5, !dbg !882

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !884
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !822, metadata !DIExpression()), !dbg !891
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !892, metadata !DIExpression()), !dbg !900
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !902, metadata !DIExpression()), !dbg !909
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !911, metadata !DIExpression()), !dbg !920
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !923, metadata !DIExpression()), !dbg !933
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !935, metadata !DIExpression()), !dbg !941
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !943
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !946, metadata !DIExpression()), !dbg !953
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !955
  %rhs = load i64, ptr %4, align 8, !dbg !955, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !955
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !952, metadata !DIExpression()), !dbg !953
  %size = mul nuw i64 1, %rhs, !dbg !953
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !953
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !824, metadata !DIExpression()), !dbg !956
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !899, metadata !DIExpression()), !dbg !957
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !958
  store i64 %size, ptr %5, align 8, !dbg !958
  store i64 1, ptr %layout, align 8, !dbg !958
  %self7 = load ptr, ptr %self, align 8, !dbg !959, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !959
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !847, metadata !DIExpression()), !dbg !881
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !960, metadata !DIExpression()), !dbg !966
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !968, metadata !DIExpression()), !dbg !971
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !973
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !974, metadata !DIExpression()), !dbg !980
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !982, metadata !DIExpression()), !dbg !990
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !993, metadata !DIExpression()), !dbg !1001
  store ptr %self7, ptr %self1, align 8, !dbg !1003
  %_20 = load ptr, ptr %self1, align 8, !dbg !1004, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1005, metadata !DIExpression()), !dbg !1011
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1013, metadata !DIExpression()), !dbg !1016
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1018, metadata !DIExpression()), !dbg !1022
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1025, metadata !DIExpression()), !dbg !1028
  store ptr %_20, ptr %self2, align 8, !dbg !1030
  %_25 = load ptr, ptr %self2, align 8, !dbg !1031, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1031
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1032, metadata !DIExpression()), !dbg !1035
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1037, metadata !DIExpression()), !dbg !1041
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1044, metadata !DIExpression()), !dbg !1047
  store ptr %_25, ptr %_11, align 8, !dbg !1049
  %6 = load ptr, ptr %_11, align 8, !dbg !1050, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1050
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1050
  %8 = load i64, ptr %7, align 8, !dbg !1050, !range !1051, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1050
  %10 = load i64, ptr %9, align 8, !dbg !1050, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1050
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1050
  store i64 %8, ptr %12, align 8, !dbg !1050
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1050
  store i64 %10, ptr %13, align 8, !dbg !1050
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1052
  br label %bb6, !dbg !1053

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1054
  store i64 0, ptr %14, align 8, !dbg !1054
  br label %bb6, !dbg !1053

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1055
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0d214d5f6f1d8ba9E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1056 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1063, metadata !DIExpression()), !dbg !1066
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1064, metadata !DIExpression()), !dbg !1067
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1068, metadata !DIExpression()), !dbg !1071
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1065, metadata !DIExpression()), !dbg !1073
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1074, metadata !DIExpression()), !dbg !1082
  %2 = icmp eq i64 %layout.1, 0, !dbg !1084
  br i1 %2, label %bb2, label %bb1, !dbg !1084

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1085

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1087, metadata !DIExpression()), !dbg !1093
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1092, metadata !DIExpression()), !dbg !1096
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1097, metadata !DIExpression()), !dbg !1100
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1102, metadata !DIExpression()), !dbg !1106
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1092, metadata !DIExpression()), !dbg !1096
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1097, metadata !DIExpression()), !dbg !1100
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1102, metadata !DIExpression()), !dbg !1106
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1108, metadata !DIExpression()), !dbg !1114
  store i64 %layout.0, ptr %_8, align 8, !dbg !1116
  %_9 = load i64, ptr %_8, align 8, !dbg !1116, !range !1051, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1116
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1116
  %_12 = and i1 %_10, %_11, !dbg !1116
  call void @llvm.assume(i1 %_12), !dbg !1116
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1117
  br label %bb3, !dbg !1085

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1118
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd393460fb4bc8eedE"(ptr align 8 %self) unnamed_addr #2 !dbg !1119 {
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
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !1137, metadata !DIExpression()), !dbg !1126
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !1141
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1153, metadata !DIExpression()), !dbg !1141
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !1158
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !1155, metadata !DIExpression()), !dbg !1158
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !1159
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !1166, metadata !DIExpression()), !dbg !1159
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !1170
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !1176, metadata !DIExpression()), !dbg !1170
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !1170
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1125, metadata !DIExpression()), !dbg !1178
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1179
  %_2.0 = load ptr, ptr %0, align 8, !dbg !1179, !nonnull !23, !align !345, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1179
  %_2.1 = load i64, ptr %1, align 8, !dbg !1179, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !1179
  store ptr %_2.0, ptr %2, align 8, !dbg !1179
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !1179
  store i64 %_2.1, ptr %3, align 8, !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1136, metadata !DIExpression()), !dbg !1180
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !1181
  store ptr %_2.0, ptr %4, align 8, !dbg !1181
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !1181
  store i64 %_2.1, ptr %5, align 8, !dbg !1181
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1154, metadata !DIExpression()), !dbg !1182
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1167, metadata !DIExpression()), !dbg !1159
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1183, metadata !DIExpression()), !dbg !1189
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1191, metadata !DIExpression()), !dbg !1196
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !1198
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1175, metadata !DIExpression()), !dbg !1199
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !1200
  store i8 0, ptr %_4, align 1, !dbg !1201
  ret void, !dbg !1202
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17hc0e002d94a790939E"(ptr align 8 %self) unnamed_addr #2 !dbg !1203 {
start:
  %bytes.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1209, metadata !DIExpression()), !dbg !1210
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1211, metadata !DIExpression()), !dbg !1217
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1219
  %_2.0 = load ptr, ptr %0, align 8, !dbg !1219, !nonnull !23, !align !345, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1219
  %_2.1 = load i64, ptr %1, align 8, !dbg !1219, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 0, !dbg !1219
  store ptr %_2.0, ptr %2, align 8, !dbg !1219
  %3 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 1, !dbg !1219
  store i64 %_2.1, ptr %3, align 8, !dbg !1219
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !1220, metadata !DIExpression()), !dbg !1223
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !1225, metadata !DIExpression()), !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !1230, metadata !DIExpression()), !dbg !1233
  %4 = insertvalue { ptr, i64 } poison, ptr %_2.0, 0, !dbg !1235
  %5 = insertvalue { ptr, i64 } %4, i64 %_2.1, 1, !dbg !1235
  ret { ptr, i64 } %5, !dbg !1235
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h14643aeb2649d9c5E"(ptr align 8 %self) unnamed_addr #1 !dbg !1236 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1243, metadata !DIExpression()), !dbg !1244
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1245, metadata !DIExpression()), !dbg !1251
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !572, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1253, metadata !DIExpression()), !dbg !1259
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1261, metadata !DIExpression()), !dbg !1264
  %self2 = load ptr, ptr %self, align 8, !dbg !1266, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1261, metadata !DIExpression()), !dbg !1264
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1267, metadata !DIExpression()), !dbg !1270
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1272
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1273, metadata !DIExpression()), !dbg !1279
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1281, metadata !DIExpression()), !dbg !1287
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1289
  %len = load i64, ptr %1, align 8, !dbg !1289, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1278, metadata !DIExpression()), !dbg !1290
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1291, metadata !DIExpression()), !dbg !1297
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1296, metadata !DIExpression()), !dbg !1300
  store ptr %self2, ptr %_10, align 8, !dbg !1301
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1301
  store i64 %len, ptr %2, align 8, !dbg !1301
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1302
  %4 = load ptr, ptr %3, align 8, !dbg !1302, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1302
  %6 = load i64, ptr %5, align 8, !dbg !1302, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1302
  store ptr %4, ptr %7, align 8, !dbg !1302
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1302
  store i64 %6, ptr %8, align 8, !dbg !1302
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1302
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1302, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1302
  %_2.1 = load i64, ptr %10, align 8, !dbg !1302, !noundef !23
  ret void, !dbg !1303
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17he790bf4bb0bd0c44E"(ptr align 8 %self) unnamed_addr #2 !dbg !1304 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1312, metadata !DIExpression()), !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1323, metadata !DIExpression()), !dbg !1326
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1327, metadata !DIExpression()), !dbg !1330
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1332, metadata !DIExpression()), !dbg !1335
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1344, metadata !DIExpression()), !dbg !1347
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1349, metadata !DIExpression()), !dbg !1352
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1354, metadata !DIExpression()), !dbg !1357
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1349, metadata !DIExpression()), !dbg !1352
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1344, metadata !DIExpression()), !dbg !1347
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1313, metadata !DIExpression()), !dbg !1359
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1360, metadata !DIExpression()), !dbg !1366
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1342, metadata !DIExpression()), !dbg !1368
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1369
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !1369, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1369
  %ptr.1 = load i64, ptr %3, align 8, !dbg !1369, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !1369
  store ptr %ptr.0, ptr %4, align 8, !dbg !1369
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !1369
  store i64 %ptr.1, ptr %5, align 8, !dbg !1369
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1313, metadata !DIExpression()), !dbg !1359
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1360, metadata !DIExpression()), !dbg !1366
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1370, metadata !DIExpression()), !dbg !1376
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1342, metadata !DIExpression()), !dbg !1368
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1378, metadata !DIExpression()), !dbg !1384
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1386, metadata !DIExpression()), !dbg !1389
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !1391
  store ptr %ptr.0, ptr %6, align 8, !dbg !1391
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !1391
  store i64 %ptr.1, ptr %7, align 8, !dbg !1391
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1392, metadata !DIExpression()), !dbg !1401
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1403, metadata !DIExpression()), !dbg !1408
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1410, metadata !DIExpression()), !dbg !1413
  %8 = mul nsw i64 %ptr.1, 1, !dbg !1415
  store i64 %8, ptr %1, align 8, !dbg !1415
  %_10 = load i64, ptr %1, align 8, !dbg !1415, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !1416
  store i64 1, ptr %0, align 8, !dbg !1416
  %_11 = load i64, ptr %0, align 8, !dbg !1416, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1398, metadata !DIExpression()), !dbg !1418
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1419, metadata !DIExpression()), !dbg !1423
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1400, metadata !DIExpression()), !dbg !1425
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1422, metadata !DIExpression()), !dbg !1426
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1427, metadata !DIExpression()), !dbg !1430
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1432, metadata !DIExpression()), !dbg !1436
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1439, metadata !DIExpression()), !dbg !1443
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1445, metadata !DIExpression()), !dbg !1449
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1451
  store i64 %_10, ptr %10, align 8, !dbg !1451
  store i64 %_11, ptr %layout, align 8, !dbg !1451
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1452
  %_5 = load i64, ptr %11, align 8, !dbg !1452, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !1453
  br i1 %12, label %bb3, label %bb1, !dbg !1453

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1454

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !1455
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1456, metadata !DIExpression()), !dbg !1459
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1461, metadata !DIExpression()), !dbg !1465
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1468, metadata !DIExpression()), !dbg !1471
  store ptr %ptr.0, ptr %self1, align 8, !dbg !1473
  %_22 = load ptr, ptr %self1, align 8, !dbg !1474, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1474
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1475, metadata !DIExpression()), !dbg !1478
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1480, metadata !DIExpression()), !dbg !1483
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1485, metadata !DIExpression()), !dbg !1489
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1492, metadata !DIExpression()), !dbg !1495
  store ptr %_22, ptr %unique, align 8, !dbg !1497
  %_27 = load ptr, ptr %unique, align 8, !dbg !1498, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1498
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1499, metadata !DIExpression()), !dbg !1502
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1504, metadata !DIExpression()), !dbg !1508
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1511, metadata !DIExpression()), !dbg !1514
  store ptr %_27, ptr %_8, align 8, !dbg !1516
  %13 = load ptr, ptr %_8, align 8, !dbg !1517, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1517
  %15 = load i64, ptr %14, align 8, !dbg !1517, !range !1051, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1517
  %17 = load i64, ptr %16, align 8, !dbg !1517, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0d214d5f6f1d8ba9E"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !1517
  br label %bb4, !dbg !1454

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1518
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2c149d968abae37dE"(ptr align 8 %self) unnamed_addr #1 !dbg !1519 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1525, metadata !DIExpression()), !dbg !1529
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h706e5fddac135b97E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1530
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1531
  %1 = load i64, ptr %0, align 8, !dbg !1531, !range !1532, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1531
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1531
  %3 = icmp eq i64 %_4, 1, !dbg !1531
  br i1 %3, label %bb2, label %bb4, !dbg !1531

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1533, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1533
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1526, metadata !DIExpression()), !dbg !1533
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1534
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1534
  %layout.0 = load i64, ptr %5, align 8, !dbg !1534, !range !1051, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1534
  %layout.1 = load i64, ptr %6, align 8, !dbg !1534, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1534
  store i64 %layout.0, ptr %7, align 8, !dbg !1534
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1534
  store i64 %layout.1, ptr %8, align 8, !dbg !1534
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1528, metadata !DIExpression()), !dbg !1534
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0d214d5f6f1d8ba9E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1535
  br label %bb4, !dbg !1536

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1537
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN13diff_fn_cargo4main17h13e05b15a2828563E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1538 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %c_str.dbg.spill = alloca ptr, align 8
  %0 = alloca { ptr, i32 }, align 8
  %_17 = alloca %"core::result::Result<&str, core::str::error::Utf8Error>", align 8
  %_16 = alloca { ptr, i64 }, align 8
  %_13 = alloca [1 x { ptr, ptr }], align 8
  %_9 = alloca %"core::fmt::Arguments<'_>", align 8
  %_2 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %rust_str = alloca { ptr, i64 }, align 8
  call void @llvm.dbg.declare(metadata ptr %rust_str, metadata !1542, metadata !DIExpression()), !dbg !1547
  call void @_ZN5alloc3ffi5c_str7CString3new17h385ed3dbc91c91eeE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_2, ptr align 1 @alloc_3c515dff91b4970127dd250203de599a, i64 9), !dbg !1548
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h5cf1f6c6a39e8090E"(ptr align 8 %_2, ptr align 8 @alloc_8636af12ae58924b5af0105e744843ac), !dbg !1548
  store { ptr, i64 } %1, ptr %rust_str, align 8, !dbg !1548
  %2 = invoke { ptr, i64 } @"_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17hc0e002d94a790939E"(ptr align 8 %rust_str)
          to label %bb3 unwind label %cleanup, !dbg !1549

bb14:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h46641266872c67fbE"(ptr align 8 %rust_str) #11
          to label %bb15 unwind label %terminate, !dbg !1550

cleanup:                                          ; preds = %bb11, %bb10, %bb9, %bb7, %bb6, %bb5, %bb4, %bb3, %start
  %3 = landingpad { ptr, i32 }
          cleanup
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %4, ptr %6, align 8
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %5, ptr %7, align 8
  br label %bb14

bb3:                                              ; preds = %start
  %_6.0 = extractvalue { ptr, i64 } %2, 0, !dbg !1549
  %_6.1 = extractvalue { ptr, i64 } %2, 1, !dbg !1549
  %_4 = invoke ptr @_ZN4core3ffi5c_str4CStr6as_ptr17h3bd6eaaad83355adE(ptr align 1 %_6.0, i64 %_6.1)
          to label %bb4 unwind label %cleanup, !dbg !1549

bb4:                                              ; preds = %bb3
  %c_str = invoke ptr @alloc_c_string(ptr %_4)
          to label %bb5 unwind label %cleanup, !dbg !1551

bb5:                                              ; preds = %bb4
  store ptr %c_str, ptr %c_str.dbg.spill, align 8, !dbg !1551
  call void @llvm.dbg.declare(metadata ptr %c_str.dbg.spill, metadata !1544, metadata !DIExpression()), !dbg !1552
  %8 = invoke { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17h29b5294aa906a809E(ptr %c_str)
          to label %bb6 unwind label %cleanup, !dbg !1553

bb6:                                              ; preds = %bb5
  %_19.0 = extractvalue { ptr, i64 } %8, 0, !dbg !1553
  %_19.1 = extractvalue { ptr, i64 } %8, 1, !dbg !1553
  invoke void @_ZN4core3ffi5c_str4CStr6to_str17h9d9b94107c0b6e00E(ptr sret(%"core::result::Result<&str, core::str::error::Utf8Error>") align 8 %_17, ptr align 1 %_19.0, i64 %_19.1)
          to label %bb7 unwind label %cleanup, !dbg !1553

bb7:                                              ; preds = %bb6
  %9 = invoke { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h330fcfb53451256cE"(ptr align 8 %_17, ptr align 8 @alloc_6f5dff99b8a822642bcbc0f7c93d8a20)
          to label %bb8 unwind label %cleanup, !dbg !1553

bb8:                                              ; preds = %bb7
  store { ptr, i64 } %9, ptr %_16, align 8, !dbg !1553
  store ptr %_16, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1554, metadata !DIExpression()), !dbg !1561
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1563, metadata !DIExpression()), !dbg !1571
  store ptr @"_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17h8d7083fb88da80b4E", ptr %f.dbg.spill.i, align 8, !dbg !1573
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1570, metadata !DIExpression()), !dbg !1574
  store ptr %_16, ptr %_0.i, align 8, !dbg !1575
  %10 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1575
  store ptr @"_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17h8d7083fb88da80b4E", ptr %10, align 8, !dbg !1575
  %11 = load ptr, ptr %_0.i, align 8, !dbg !1576, !nonnull !23, !align !345, !noundef !23
  %12 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1576
  %13 = load ptr, ptr %12, align 8, !dbg !1576, !nonnull !23, !noundef !23
  %14 = insertvalue { ptr, ptr } poison, ptr %11, 0, !dbg !1576
  %15 = insertvalue { ptr, ptr } %14, ptr %13, 1, !dbg !1576
  br label %bb9, !dbg !1576

bb9:                                              ; preds = %bb8
  %_14.0 = extractvalue { ptr, ptr } %15, 0, !dbg !1577
  %_14.1 = extractvalue { ptr, ptr } %15, 1, !dbg !1577
  %16 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_13, i64 0, i64 0, !dbg !1577
  %17 = getelementptr inbounds { ptr, ptr }, ptr %16, i32 0, i32 0, !dbg !1577
  store ptr %_14.0, ptr %17, align 8, !dbg !1577
  %18 = getelementptr inbounds { ptr, ptr }, ptr %16, i32 0, i32 1, !dbg !1577
  store ptr %_14.1, ptr %18, align 8, !dbg !1577
  invoke void @_ZN4core3fmt9Arguments6new_v117h31f37f5a4c322c4eE(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_9, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_13, i64 1)
          to label %bb10 unwind label %cleanup, !dbg !1577

bb10:                                             ; preds = %bb9
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_9)
          to label %bb11 unwind label %cleanup, !dbg !1577

bb11:                                             ; preds = %bb10
  invoke void @free_c_string(ptr %c_str)
          to label %bb12 unwind label %cleanup, !dbg !1578

bb12:                                             ; preds = %bb11
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h46641266872c67fbE"(ptr align 8 %rust_str), !dbg !1550
  ret void, !dbg !1579

terminate:                                        ; preds = %bb14
  %19 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1580
  unreachable, !dbg !1580

bb15:                                             ; preds = %bb14
  %22 = load ptr, ptr %0, align 8, !dbg !1580, !noundef !23
  %23 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1580
  %24 = load i32, ptr %23, align 8, !dbg !1580, !noundef !23
  %25 = insertvalue { ptr, i32 } poison, ptr %22, 0, !dbg !1580
  %26 = insertvalue { ptr, i32 } %25, i32 %24, 1, !dbg !1580
  resume { ptr, i32 } %26, !dbg !1580
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17h448a479b8f02be3aE"(ptr align 1, i64, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN4core3ffi5c_str4CStr8from_ptr9strlen_rt17h370cae52b10f9b5dE(ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #5

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #6

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$core..str..error..Utf8Error$u20$as$u20$core..fmt..Debug$GT$3fmt17h8e8b81c08338fa4bE"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1, i64, ptr align 1, ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare ptr @alloc_c_string(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN4core3ffi5c_str4CStr6to_str17h9d9b94107c0b6e00E(ptr sret(%"core::result::Result<&str, core::str::error::Utf8Error>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free_c_string(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h4c1c4b7092c42146E(ptr @_ZN13diff_fn_cargo4main17h13e05b15a2828563E, i64 %3, ptr %1, i8 0)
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

!llvm.module.flags = !{!97, !98, !99, !100, !101}
!llvm.ident = !{!102}
!llvm.dbg.cu = !{!103}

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
!25 = distinct !DIGlobalVariable(name: "<core::str::error::Utf8Error as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<core::str::error::Utf8Error as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "2d3687a4d01c566fae4fdfaa1652d743")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Utf8Error", scope: !33, file: !2, size: 128, align: 64, elements: !36, templateParams: !23, identifier: "79f731dbea4e2d5c46c1853630152986")
!33 = !DINamespace(name: "error", scope: !34)
!34 = !DINamespace(name: "str", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !{!37, !38}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "valid_up_to", scope: !32, file: !2, baseType: !9, size: 64, align: 64)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "error_len", scope: !32, file: !2, baseType: !39, size: 16, align: 8, offset: 64)
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<u8>", scope: !40, file: !2, size: 16, align: 8, elements: !41, templateParams: !23, identifier: "a00c3d4bdd0cd26edd9f55d9a88d8f66")
!40 = !DINamespace(name: "option", scope: !35)
!41 = !{!42}
!42 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !39, file: !2, size: 16, align: 8, elements: !43, templateParams: !23, identifier: "9383e8f1390bee77f5cd21bbeb10f11b", discriminator: !53)
!43 = !{!44, !49}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !42, file: !2, baseType: !45, size: 16, align: 8, extraData: i128 0)
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !39, file: !2, size: 16, align: 8, elements: !23, templateParams: !46, identifier: "6d036eb400cacc34f8673b3c4d95879a")
!46 = !{!47}
!47 = !DITemplateTypeParameter(name: "T", type: !48)
!48 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !42, file: !2, baseType: !50, size: 16, align: 8, extraData: i128 1)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !39, file: !2, size: 16, align: 8, elements: !51, templateParams: !46, identifier: "ad9e4f9eaac49bcd8f8a33c9260a577d")
!51 = !{!52}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !50, file: !2, baseType: !48, size: 8, align: 8, offset: 8)
!53 = !DIDerivedType(tag: DW_TAG_member, scope: !39, file: !2, baseType: !48, size: 8, align: 8, flags: DIFlagArtificial)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !56, isLocal: true, isDefinition: true)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !57, vtableHolder: !62, templateParams: !23, identifier: "37458e2992b891afdfdea30919bf570c")
!57 = !{!58, !59, !60, !61}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !56, file: !2, baseType: !6, size: 64, align: 64)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !56, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !56, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !56, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NulError", scope: !63, file: !2, size: 256, align: 64, elements: !66, templateParams: !23, identifier: "57b79e9a6e948629e4b14dce24213cb6")
!63 = !DINamespace(name: "c_str", scope: !64)
!64 = !DINamespace(name: "ffi", scope: !65)
!65 = !DINamespace(name: "alloc", scope: null)
!66 = !{!67, !68}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !62, file: !2, baseType: !9, size: 64, align: 64, offset: 192)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !62, file: !2, baseType: !69, size: 192, align: 64)
!69 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !70, file: !2, size: 192, align: 64, elements: !71, templateParams: !94, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!70 = !DINamespace(name: "vec", scope: !65)
!71 = !{!72, !96}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !69, file: !2, baseType: !73, size: 128, align: 64)
!73 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !74, file: !2, size: 128, align: 64, elements: !75, templateParams: !94, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!74 = !DINamespace(name: "raw_vec", scope: !65)
!75 = !{!76, !90, !91}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !73, file: !2, baseType: !77, size: 64, align: 64)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !78, file: !2, size: 64, align: 64, elements: !80, templateParams: !46, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!78 = !DINamespace(name: "unique", scope: !79)
!79 = !DINamespace(name: "ptr", scope: !35)
!80 = !{!81, !87}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !77, file: !2, baseType: !82, size: 64, align: 64)
!82 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !83, file: !2, size: 64, align: 64, elements: !84, templateParams: !46, identifier: "90e58bc23055dca9c3925004006e86")
!83 = !DINamespace(name: "non_null", scope: !79)
!84 = !{!85}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !82, file: !2, baseType: !86, size: 64, align: 64)
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !48, size: 64, align: 64, dwarfAddressSpace: 0)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !77, file: !2, baseType: !88, align: 8)
!88 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !89, file: !2, align: 8, elements: !23, templateParams: !46, identifier: "74c925ef05305f202bb19a00dc87a715")
!89 = !DINamespace(name: "marker", scope: !35)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !73, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !73, file: !2, baseType: !92, align: 8)
!92 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !93, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!93 = !DINamespace(name: "alloc", scope: !65)
!94 = !{!47, !95}
!95 = !DITemplateTypeParameter(name: "A", type: !92)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !69, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!97 = !{i32 8, !"PIC Level", i32 2}
!98 = !{i32 7, !"PIE Level", i32 2}
!99 = !{i32 2, !"RtLibUseGOT", i32 1}
!100 = !{i32 2, !"Dwarf Version", i32 4}
!101 = !{i32 2, !"Debug Info Version", i32 3}
!102 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!103 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !104, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !105, globals: !182, splitDebugInlining: false)
!104 = !DIFile(filename: "src/main.rs/@/1f9xxcd0i27f3618", directory: "/tmp/project")
!105 = !{!106, !114}
!106 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "Alignment", scope: !107, file: !2, baseType: !48, size: 8, align: 8, flags: DIFlagEnumClass, elements: !109)
!107 = !DINamespace(name: "rt", scope: !108)
!108 = !DINamespace(name: "fmt", scope: !35)
!109 = !{!110, !111, !112, !113}
!110 = !DIEnumerator(name: "Left", value: 0, isUnsigned: true)
!111 = !DIEnumerator(name: "Right", value: 1, isUnsigned: true)
!112 = !DIEnumerator(name: "Center", value: 2, isUnsigned: true)
!113 = !DIEnumerator(name: "Unknown", value: 3, isUnsigned: true)
!114 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !115, file: !2, baseType: !116, size: 64, align: 64, flags: DIFlagEnumClass, elements: !117)
!115 = !DINamespace(name: "alignment", scope: !79)
!116 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!117 = !{!118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147, !148, !149, !150, !151, !152, !153, !154, !155, !156, !157, !158, !159, !160, !161, !162, !163, !164, !165, !166, !167, !168, !169, !170, !171, !172, !173, !174, !175, !176, !177, !178, !179, !180, !181}
!118 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!122 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!123 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!124 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!125 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!126 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!127 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!128 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!129 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!130 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!131 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!132 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!133 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!134 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!135 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!136 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!137 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!138 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!139 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!140 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!141 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!142 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!143 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!144 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!145 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!146 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!147 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!148 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!149 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!150 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!151 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!152 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!153 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!154 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!155 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!156 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!157 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!158 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!159 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!160 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!161 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!162 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!163 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!164 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!165 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!166 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!167 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!168 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!169 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!170 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!171 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!172 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!173 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!174 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!175 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!176 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!177 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!178 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!179 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!180 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!181 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!182 = !{!0, !24, !54}
!183 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h105248d143cb7953E", scope: !185, file: !184, line: 131, type: !187, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !193, retainedNodes: !189)
!184 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!185 = !DINamespace(name: "backtrace", scope: !186)
!186 = !DINamespace(name: "sys_common", scope: !17)
!187 = !DISubroutineType(types: !188)
!188 = !{null, !20}
!189 = !{!190, !191}
!190 = !DILocalVariable(name: "f", arg: 1, scope: !183, file: !184, line: 131, type: !20)
!191 = !DILocalVariable(name: "result", scope: !192, file: !184, line: 135, type: !7, align: 1)
!192 = distinct !DILexicalBlock(scope: !183, file: !184, line: 135, column: 5)
!193 = !{!194, !195}
!194 = !DITemplateTypeParameter(name: "F", type: !20)
!195 = !DITemplateTypeParameter(name: "T", type: !7)
!196 = !DILocalVariable(name: "dummy", scope: !197, file: !198, line: 292, type: !7, align: 1)
!197 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17he73c1161c9336093E", scope: !199, file: !198, line: 292, type: !200, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !203, retainedNodes: !202)
!198 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!199 = !DINamespace(name: "hint", scope: !35)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !7}
!202 = !{!196}
!203 = !{!195}
!204 = !DILocation(line: 292, column: 27, scope: !197, inlinedAt: !205)
!205 = !DILocation(line: 138, column: 5, scope: !192)
!206 = !DILocation(line: 131, column: 43, scope: !183)
!207 = !DILocation(line: 135, column: 9, scope: !192)
!208 = !DILocation(line: 135, column: 18, scope: !183)
!209 = !DILocation(line: 293, column: 5, scope: !197, inlinedAt: !205)
!210 = !{i32 2510948}
!211 = !DILocation(line: 141, column: 2, scope: !183)
!212 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h4c1c4b7092c42146E", scope: !16, file: !213, line: 159, type: !214, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !203, retainedNodes: !218)
!213 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!214 = !DISubroutineType(types: !215)
!215 = !{!216, !20, !216, !217, !48}
!216 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!217 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !86, size: 64, align: 64, dwarfAddressSpace: 0)
!218 = !{!219, !220, !221, !222, !223}
!219 = !DILocalVariable(name: "main", arg: 1, scope: !212, file: !213, line: 160, type: !20)
!220 = !DILocalVariable(name: "argc", arg: 2, scope: !212, file: !213, line: 161, type: !216)
!221 = !DILocalVariable(name: "argv", arg: 3, scope: !212, file: !213, line: 162, type: !217)
!222 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !212, file: !213, line: 163, type: !48)
!223 = !DILocalVariable(name: "v", scope: !224, file: !213, line: 165, type: !216, align: 8)
!224 = distinct !DILexicalBlock(scope: !212, file: !213, line: 165, column: 5)
!225 = !DILocation(line: 160, column: 5, scope: !212)
!226 = !DILocation(line: 161, column: 5, scope: !212)
!227 = !DILocation(line: 162, column: 5, scope: !212)
!228 = !DILocation(line: 163, column: 5, scope: !212)
!229 = !DILocation(line: 166, column: 10, scope: !212)
!230 = !DILocation(line: 165, column: 17, scope: !212)
!231 = !DILocation(line: 165, column: 12, scope: !212)
!232 = !DILocation(line: 165, column: 12, scope: !224)
!233 = !DILocation(line: 172, column: 2, scope: !212)
!234 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1d577f02a95b50a6E", scope: !15, file: !213, line: 166, type: !235, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !203, retainedNodes: !239)
!235 = !DISubroutineType(types: !236)
!236 = !{!237, !238}
!237 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!239 = !{!240}
!240 = !DILocalVariable(name: "main", scope: !234, file: !213, line: 160, type: !20, align: 8)
!241 = !DILocation(line: 160, column: 5, scope: !234)
!242 = !DILocation(line: 166, column: 77, scope: !234)
!243 = !DILocation(line: 166, column: 18, scope: !234)
!244 = !DILocalVariable(name: "self", arg: 1, scope: !245, file: !246, line: 1888, type: !247)
!245 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h30a8f8e4648297ffE", scope: !247, file: !246, line: 1888, type: !258, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !260, retainedNodes: !261)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !248, file: !2, size: 8, align: 8, elements: !249, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!248 = !DINamespace(name: "process", scope: !17)
!249 = !{!250}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !247, file: !2, baseType: !251, size: 8, align: 8)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !252, file: !2, size: 8, align: 8, elements: !256, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!252 = !DINamespace(name: "process_common", scope: !253)
!253 = !DINamespace(name: "process", scope: !254)
!254 = !DINamespace(name: "unix", scope: !255)
!255 = !DINamespace(name: "sys", scope: !17)
!256 = !{!257}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !251, file: !2, baseType: !48, size: 8, align: 8)
!258 = !DISubroutineType(types: !259)
!259 = !{!237, !247}
!260 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h30a8f8e4648297ffE", scope: !247, file: !246, line: 1888, type: !258, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!261 = !{!244}
!262 = !DILocation(line: 1888, column: 19, scope: !245, inlinedAt: !263)
!263 = !DILocation(line: 166, column: 92, scope: !234)
!264 = !DILocalVariable(name: "self", scope: !265, file: !266, line: 593, type: !272, align: 8)
!265 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hcd234b55861a1007E", scope: !251, file: !266, line: 593, type: !267, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !270, retainedNodes: !271)
!266 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!267 = !DISubroutineType(types: !268)
!268 = !{!237, !269}
!269 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !251, size: 64, align: 64, dwarfAddressSpace: 0)
!270 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hcd234b55861a1007E", scope: !251, file: !266, line: 593, type: !267, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!271 = !{!264}
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !251, size: 64, align: 64, dwarfAddressSpace: 0)
!273 = !DILocation(line: 593, column: 19, scope: !265, inlinedAt: !274)
!274 = !DILocation(line: 1889, column: 16, scope: !245, inlinedAt: !263)
!275 = !DILocation(line: 594, column: 9, scope: !265, inlinedAt: !274)
!276 = !DILocation(line: 166, column: 100, scope: !234)
!277 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17h8d7083fb88da80b4E", scope: !279, file: !278, line: 2268, type: !280, scopeLine: 2268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !339)
!278 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!279 = !DINamespace(name: "{impl#55}", scope: !108)
!280 = !DISubroutineType(types: !281)
!281 = !{!282, !299, !305}
!282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !283, file: !2, size: 8, align: 8, elements: !284, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!283 = !DINamespace(name: "result", scope: !35)
!284 = !{!285}
!285 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !282, file: !2, size: 8, align: 8, elements: !286, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !298)
!286 = !{!287, !294}
!287 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !285, file: !2, baseType: !288, size: 8, align: 8, extraData: i128 0)
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !282, file: !2, size: 8, align: 8, elements: !289, templateParams: !291, identifier: "3ffb1052c90972388064fd146e2f8322")
!289 = !{!290}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !288, file: !2, baseType: !7, align: 8, offset: 8)
!291 = !{!195, !292}
!292 = !DITemplateTypeParameter(name: "E", type: !293)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !108, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!294 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !285, file: !2, baseType: !295, size: 8, align: 8, extraData: i128 1)
!295 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !282, file: !2, size: 8, align: 8, elements: !296, templateParams: !291, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!296 = !{!297}
!297 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !295, file: !2, baseType: !293, align: 8, offset: 8)
!298 = !DIDerivedType(tag: DW_TAG_member, scope: !282, file: !2, baseType: !48, size: 8, align: 8, flags: DIFlagArtificial)
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&str", baseType: !300, size: 64, align: 64, dwarfAddressSpace: 0)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !301, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!301 = !{!302, !304}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !300, file: !2, baseType: !303, size: 64, align: 64)
!303 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64, align: 64, dwarfAddressSpace: 0)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !300, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !306, size: 64, align: 64, dwarfAddressSpace: 0)
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !108, file: !2, size: 512, align: 64, elements: !307, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!307 = !{!308, !310, !312, !313, !327, !328}
!308 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !306, file: !2, baseType: !309, size: 32, align: 32, offset: 416)
!309 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !306, file: !2, baseType: !311, size: 32, align: 32, offset: 384)
!311 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !306, file: !2, baseType: !106, size: 8, align: 8, offset: 448)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !306, file: !2, baseType: !314, size: 128, align: 64)
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !40, file: !2, size: 128, align: 64, elements: !315, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!315 = !{!316}
!316 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !314, file: !2, size: 128, align: 64, elements: !317, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !326)
!317 = !{!318, !322}
!318 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !316, file: !2, baseType: !319, size: 128, align: 64, extraData: i128 0)
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !314, file: !2, size: 128, align: 64, elements: !23, templateParams: !320, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!320 = !{!321}
!321 = !DITemplateTypeParameter(name: "T", type: !9)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !316, file: !2, baseType: !323, size: 128, align: 64, extraData: i128 1)
!323 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !314, file: !2, size: 128, align: 64, elements: !324, templateParams: !320, identifier: "2d2e55d78e19b5a1a3da181652619641")
!324 = !{!325}
!325 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !323, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!326 = !DIDerivedType(tag: DW_TAG_member, scope: !314, file: !2, baseType: !116, size: 64, align: 64, flags: DIFlagArtificial)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !306, file: !2, baseType: !314, size: 128, align: 64, offset: 128)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !306, file: !2, baseType: !329, size: 128, align: 64, offset: 256)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !330, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!330 = !{!331, !334}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !329, file: !2, baseType: !332, size: 64, align: 64)
!332 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !333, size: 64, align: 64, dwarfAddressSpace: 0)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!334 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !329, file: !2, baseType: !335, size: 64, align: 64, offset: 64)
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !336, size: 64, align: 64, dwarfAddressSpace: 0)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 3, lowerBound: 0)
!339 = !{!340, !341}
!340 = !DILocalVariable(name: "self", arg: 1, scope: !277, file: !278, line: 2268, type: !299)
!341 = !DILocalVariable(name: "f", arg: 2, scope: !277, file: !278, line: 2268, type: !305)
!342 = !DILocation(line: 2268, column: 20, scope: !277)
!343 = !DILocation(line: 2268, column: 27, scope: !277)
!344 = !DILocation(line: 2268, column: 71, scope: !277)
!345 = !{i64 1}
!346 = !DILocation(line: 2268, column: 62, scope: !277)
!347 = !DILocation(line: 2268, column: 84, scope: !277)
!348 = distinct !DISubprogram(name: "as_ptr", linkageName: "_ZN4core3ffi5c_str4CStr6as_ptr17h3bd6eaaad83355adE", scope: !350, file: !349, line: 511, type: !356, scopeLine: 511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !364, retainedNodes: !365)
!349 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "26fc1edcac913aa54f3d2a6511959cca")
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CStr", scope: !351, file: !2, align: 8, elements: !353, templateParams: !23, identifier: "33f12900fe7fc18d5015b3c09331f7f5")
!351 = !DINamespace(name: "c_str", scope: !352)
!352 = !DINamespace(name: "ffi", scope: !35)
!353 = !{!354}
!354 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !350, file: !2, baseType: !355, align: 8)
!355 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!356 = !DISubroutineType(types: !357)
!357 = !{!358, !359}
!358 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !355, size: 64, align: 64, dwarfAddressSpace: 0)
!359 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&core::ffi::c_str::CStr", file: !2, size: 128, align: 64, elements: !360, templateParams: !23, identifier: "94d0a5aa888e6e816065f472a4bd9296")
!360 = !{!361, !363}
!361 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !359, file: !2, baseType: !362, size: 64, align: 64)
!362 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !350, size: 64, align: 64, dwarfAddressSpace: 0)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !359, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!364 = !DISubprogram(name: "as_ptr", linkageName: "_ZN4core3ffi5c_str4CStr6as_ptr17h3bd6eaaad83355adE", scope: !350, file: !349, line: 511, type: !356, scopeLine: 511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!365 = !{!366}
!366 = !DILocalVariable(name: "self", arg: 1, scope: !348, file: !349, line: 511, type: !359)
!367 = !DILocation(line: 511, column: 25, scope: !348)
!368 = !DILocalVariable(name: "self", scope: !369, file: !370, line: 735, type: !383, align: 8)
!369 = distinct !DISubprogram(name: "as_ptr<i8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17hc0d8f071766baf23E", scope: !371, file: !370, line: 735, type: !373, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !381, retainedNodes: !380)
!370 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!371 = !DINamespace(name: "{impl#0}", scope: !372)
!372 = !DINamespace(name: "slice", scope: !35)
!373 = !DISubroutineType(types: !374)
!374 = !{!358, !375}
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[i8]", file: !2, size: 128, align: 64, elements: !376, templateParams: !23, identifier: "48c794eb092151cccbcb9e68b1ce60bf")
!376 = !{!377, !379}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !375, file: !2, baseType: !378, size: 64, align: 64)
!378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !355, size: 64, align: 64, dwarfAddressSpace: 0)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !375, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!380 = !{!368}
!381 = !{!382}
!382 = !DITemplateTypeParameter(name: "T", type: !355)
!383 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [i8]", file: !2, size: 128, align: 64, elements: !384, templateParams: !23, identifier: "543a1a03d0e59fca807fc7e6ac3337da")
!384 = !{!385, !386}
!385 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !383, file: !2, baseType: !378, size: 64, align: 64)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !383, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!387 = !DILocation(line: 735, column: 25, scope: !369, inlinedAt: !388)
!388 = !DILocation(line: 512, column: 20, scope: !348)
!389 = !DILocation(line: 513, column: 6, scope: !348)
!390 = distinct !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17h29b5294aa906a809E", scope: !350, file: !349, line: 260, type: !391, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !393, retainedNodes: !394)
!391 = !DISubroutineType(types: !392)
!392 = !{!359, !358}
!393 = !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17h29b5294aa906a809E", scope: !350, file: !349, line: 260, type: !391, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!394 = !{!395, !396}
!395 = !DILocalVariable(name: "ptr", arg: 1, scope: !390, file: !349, line: 260, type: !358)
!396 = !DILocalVariable(name: "len", scope: !397, file: !349, line: 293, type: !9, align: 8)
!397 = distinct !DILexicalBlock(scope: !390, file: !349, line: 293, column: 13)
!398 = !DILocation(line: 260, column: 38, scope: !390)
!399 = !DILocalVariable(name: "self", arg: 1, scope: !400, file: !401, line: 59, type: !358)
!400 = distinct !DISubprogram(name: "cast<i8, u8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h8a1715efd9323659E", scope: !402, file: !401, line: 59, type: !404, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !407, retainedNodes: !406)
!401 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!402 = !DINamespace(name: "{impl#0}", scope: !403)
!403 = !DINamespace(name: "const_ptr", scope: !79)
!404 = !DISubroutineType(types: !405)
!405 = !{!86, !358}
!406 = !{!399}
!407 = !{!382, !408}
!408 = !DITemplateTypeParameter(name: "U", type: !48)
!409 = !DILocation(line: 59, column: 26, scope: !400, inlinedAt: !410)
!410 = !DILocation(line: 294, column: 75, scope: !397)
!411 = !DILocation(line: 293, column: 23, scope: !390)
!412 = !DILocation(line: 293, column: 17, scope: !397)
!413 = !DILocation(line: 60, column: 9, scope: !400, inlinedAt: !410)
!414 = !DILocalVariable(name: "data", arg: 1, scope: !415, file: !416, line: 93, type: !86)
!415 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h56a9ccf0d73cffdcE", scope: !417, file: !416, line: 93, type: !418, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !424)
!416 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!417 = !DINamespace(name: "raw", scope: !372)
!418 = !DISubroutineType(types: !419)
!419 = !{!420, !86, !9}
!420 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !421, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!421 = !{!422, !423}
!422 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !420, file: !2, baseType: !303, size: 64, align: 64)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !420, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!424 = !{!414, !425}
!425 = !DILocalVariable(name: "len", arg: 2, scope: !415, file: !416, line: 93, type: !9)
!426 = !DILocation(line: 93, column: 43, scope: !415, inlinedAt: !427)
!427 = !DILocation(line: 294, column: 49, scope: !397)
!428 = !DILocalVariable(name: "data", arg: 1, scope: !429, file: !430, line: 741, type: !86)
!429 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h36dddd6cda3cb483E", scope: !79, file: !430, line: 741, type: !431, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !437)
!430 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!431 = !DISubroutineType(types: !432)
!432 = !{!433, !86, !9}
!433 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !434, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!434 = !{!435, !436}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !433, file: !2, baseType: !303, size: 64, align: 64)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !433, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!437 = !{!428, !438}
!438 = !DILocalVariable(name: "len", arg: 2, scope: !429, file: !430, line: 741, type: !9)
!439 = !DILocation(line: 741, column: 38, scope: !429, inlinedAt: !440)
!440 = !DILocation(line: 101, column: 11, scope: !415, inlinedAt: !427)
!441 = !DILocalVariable(name: "self", arg: 1, scope: !442, file: !401, line: 59, type: !86)
!442 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hc1d0c7c54d6f7261E", scope: !402, file: !401, line: 59, type: !443, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !446, retainedNodes: !445)
!443 = !DISubroutineType(types: !444)
!444 = !{!6, !86}
!445 = !{!441}
!446 = !{!47, !447}
!447 = !DITemplateTypeParameter(name: "U", type: !7)
!448 = !DILocation(line: 59, column: 26, scope: !442, inlinedAt: !449)
!449 = !DILocation(line: 742, column: 25, scope: !429, inlinedAt: !440)
!450 = !DILocation(line: 294, column: 83, scope: !397)
!451 = !DILocation(line: 93, column: 59, scope: !415, inlinedAt: !427)
!452 = !DILocation(line: 741, column: 54, scope: !429, inlinedAt: !440)
!453 = !DILocalVariable(name: "metadata", arg: 2, scope: !454, file: !455, line: 113, type: !9)
!454 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h1660f214b282a6d9E", scope: !456, file: !455, line: 111, type: !457, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !459)
!455 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!456 = !DINamespace(name: "metadata", scope: !79)
!457 = !DISubroutineType(types: !458)
!458 = !{!433, !6, !9}
!459 = !{!460, !453}
!460 = !DILocalVariable(name: "data_address", arg: 1, scope: !454, file: !455, line: 112, type: !6)
!461 = !DILocation(line: 113, column: 5, scope: !454, inlinedAt: !462)
!462 = !DILocation(line: 742, column: 5, scope: !429, inlinedAt: !440)
!463 = !DILocation(line: 60, column: 9, scope: !442, inlinedAt: !449)
!464 = !DILocation(line: 112, column: 5, scope: !454, inlinedAt: !462)
!465 = !DILocation(line: 118, column: 36, scope: !454, inlinedAt: !462)
!466 = !DILocation(line: 118, column: 14, scope: !454, inlinedAt: !462)
!467 = !DILocalVariable(name: "bytes", arg: 1, scope: !468, file: !349, line: 419, type: !433)
!468 = distinct !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17hf98655cc1fcd9ab1E", scope: !350, file: !349, line: 419, type: !469, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !471, retainedNodes: !472)
!469 = !DISubroutineType(types: !470)
!470 = !{!359, !420}
!471 = !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17hf98655cc1fcd9ab1E", scope: !350, file: !349, line: 419, type: !469, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!472 = !{!467}
!473 = !DILocation(line: 419, column: 55, scope: !468, inlinedAt: !474)
!474 = !DILocation(line: 294, column: 13, scope: !397)
!475 = !DILocalVariable(name: "bytes", arg: 1, scope: !476, file: !349, line: 421, type: !433)
!476 = distinct !DISubprogram(name: "rt_impl", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked7rt_impl17hd3d80c9b8a8c6bb0E", scope: !477, file: !349, line: 421, type: !469, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !479)
!477 = !DINamespace(name: "from_bytes_with_nul_unchecked", scope: !478)
!478 = !DINamespace(name: "{impl#6}", scope: !351)
!479 = !{!475}
!480 = !DILocation(line: 421, column: 20, scope: !476, inlinedAt: !481)
!481 = !DILocation(line: 453, column: 18, scope: !468, inlinedAt: !474)
!482 = !DILocalVariable(name: "self", arg: 1, scope: !483, file: !370, line: 157, type: !433)
!483 = distinct !DISubprogram(name: "is_empty<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8is_empty17h1af11af13a321723E", scope: !371, file: !370, line: 157, type: !484, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !487)
!484 = !DISubroutineType(types: !485)
!485 = !{!486, !420}
!486 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!487 = !{!482}
!488 = !DILocation(line: 157, column: 27, scope: !483, inlinedAt: !489)
!489 = !DILocation(line: 423, column: 34, scope: !476, inlinedAt: !481)
!490 = !DILocation(line: 296, column: 6, scope: !390)
!491 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h31f37f5a4c322c4eE", scope: !492, file: !278, line: 307, type: !558, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !560, retainedNodes: !561)
!492 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !108, file: !2, size: 384, align: 64, elements: !493, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!493 = !{!494, !500, !542}
!494 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !492, file: !2, baseType: !495, size: 128, align: 64)
!495 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !496, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!496 = !{!497, !499}
!497 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !495, file: !2, baseType: !498, size: 64, align: 64)
!498 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !300, size: 64, align: 64, dwarfAddressSpace: 0)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !495, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !492, file: !2, baseType: !501, size: 128, align: 64, offset: 256)
!501 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !40, file: !2, size: 128, align: 64, elements: !502, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!502 = !{!503}
!503 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !501, file: !2, size: 128, align: 64, elements: !504, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !541)
!504 = !{!505, !537}
!505 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !503, file: !2, baseType: !506, size: 128, align: 64, extraData: i128 0)
!506 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !501, file: !2, size: 128, align: 64, elements: !23, templateParams: !507, identifier: "af362d272fbf41cd531991b2065d863d")
!507 = !{!508}
!508 = !DITemplateTypeParameter(name: "T", type: !509)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !510, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!510 = !{!511, !536}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !509, file: !2, baseType: !512, size: 64, align: 64)
!512 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !513, size: 64, align: 64, dwarfAddressSpace: 0)
!513 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !107, file: !2, size: 448, align: 64, elements: !514, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!514 = !{!515, !516, !517, !518, !519, !535}
!515 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !513, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !513, file: !2, baseType: !311, size: 32, align: 32, offset: 320)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !513, file: !2, baseType: !106, size: 8, align: 8, offset: 384)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !513, file: !2, baseType: !309, size: 32, align: 32, offset: 352)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !513, file: !2, baseType: !520, size: 128, align: 64)
!520 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !107, file: !2, size: 128, align: 64, elements: !521, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!521 = !{!522}
!522 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !520, file: !2, size: 128, align: 64, elements: !523, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !534)
!523 = !{!524, !528, !532}
!524 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !522, file: !2, baseType: !525, size: 128, align: 64, extraData: i128 0)
!525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !520, file: !2, size: 128, align: 64, elements: !526, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!526 = !{!527}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !525, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!528 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !522, file: !2, baseType: !529, size: 128, align: 64, extraData: i128 1)
!529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !520, file: !2, size: 128, align: 64, elements: !530, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!530 = !{!531}
!531 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !529, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!532 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !522, file: !2, baseType: !533, size: 128, align: 64, extraData: i128 2)
!533 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !520, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!534 = !DIDerivedType(tag: DW_TAG_member, scope: !520, file: !2, baseType: !116, size: 64, align: 64, flags: DIFlagArtificial)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !513, file: !2, baseType: !520, size: 128, align: 64, offset: 128)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !509, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !503, file: !2, baseType: !538, size: 128, align: 64)
!538 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !501, file: !2, size: 128, align: 64, elements: !539, templateParams: !507, identifier: "f7261d75e4e26656401509bb19c411a")
!539 = !{!540}
!540 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !538, file: !2, baseType: !509, size: 128, align: 64)
!541 = !DIDerivedType(tag: DW_TAG_member, scope: !501, file: !2, baseType: !116, size: 64, align: 64, flags: DIFlagArtificial)
!542 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !492, file: !2, baseType: !543, size: 128, align: 64, offset: 128)
!543 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !544, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!544 = !{!545, !557}
!545 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !543, file: !2, baseType: !546, size: 64, align: 64)
!546 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !547, size: 64, align: 64, dwarfAddressSpace: 0)
!547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !107, file: !2, size: 128, align: 64, elements: !548, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!548 = !{!549, !553}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !547, file: !2, baseType: !550, size: 64, align: 64)
!550 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !551, size: 64, align: 64, dwarfAddressSpace: 0)
!551 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !552, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!552 = !DINamespace(name: "{extern#0}", scope: !107)
!553 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !547, file: !2, baseType: !554, size: 64, align: 64, offset: 64)
!554 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !555, size: 64, align: 64, dwarfAddressSpace: 0)
!555 = !DISubroutineType(types: !556)
!556 = !{!282, !550, !305}
!557 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !543, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!558 = !DISubroutineType(types: !559)
!559 = !{!492, !495, !543}
!560 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h31f37f5a4c322c4eE", scope: !492, file: !278, line: 307, type: !558, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!561 = !{!562, !563}
!562 = !DILocalVariable(name: "pieces", arg: 1, scope: !491, file: !278, line: 307, type: !495)
!563 = !DILocalVariable(name: "args", arg: 2, scope: !491, file: !278, line: 307, type: !543)
!564 = !DILocation(line: 307, column: 19, scope: !491)
!565 = !DILocation(line: 307, column: 47, scope: !491)
!566 = !DILocation(line: 308, column: 12, scope: !491)
!567 = !DILocation(line: 308, column: 56, scope: !491)
!568 = !DILocation(line: 308, column: 41, scope: !491)
!569 = !{i8 0, i8 2}
!570 = !DILocation(line: 311, column: 34, scope: !491)
!571 = !DILocation(line: 311, column: 9, scope: !491)
!572 = !{i64 8}
!573 = !DILocation(line: 312, column: 6, scope: !491)
!574 = !DILocation(line: 309, column: 20, scope: !491)
!575 = !DILocalVariable(name: "pieces", arg: 1, scope: !576, file: !278, line: 297, type: !495)
!576 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h4080d07de0753d50E", scope: !492, file: !278, line: 297, type: !577, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !579, retainedNodes: !580)
!577 = !DISubroutineType(types: !578)
!578 = !{!492, !495}
!579 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17h4080d07de0753d50E", scope: !492, file: !278, line: 297, type: !577, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!580 = !{!575}
!581 = !DILocation(line: 297, column: 28, scope: !576, inlinedAt: !582)
!582 = !DILocation(line: 61, column: 38, scope: !583)
!583 = !DILexicalBlockFile(scope: !491, file: !584, discriminator: 0)
!584 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!585 = !DILocation(line: 301, column: 34, scope: !576, inlinedAt: !582)
!586 = !DILocation(line: 301, column: 9, scope: !576, inlinedAt: !582)
!587 = !DILocation(line: 309, column: 13, scope: !491)
!588 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17ha9c672fb335f6946E", scope: !590, file: !589, line: 250, type: !593, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !599, retainedNodes: !596)
!589 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!590 = !DINamespace(name: "FnOnce", scope: !591)
!591 = !DINamespace(name: "function", scope: !592)
!592 = !DINamespace(name: "ops", scope: !35)
!593 = !DISubroutineType(types: !594)
!594 = !{!237, !595}
!595 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!596 = !{!597, !598}
!597 = !DILocalVariable(arg: 1, scope: !588, file: !589, line: 250, type: !595)
!598 = !DILocalVariable(arg: 2, scope: !588, file: !589, line: 250, type: !7)
!599 = !{!600, !601}
!600 = !DITemplateTypeParameter(name: "Self", type: !14)
!601 = !DITemplateTypeParameter(name: "Args", type: !7)
!602 = !DILocation(line: 250, column: 5, scope: !588)
!603 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h32397b9100784b26E", scope: !590, file: !589, line: 250, type: !604, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !599, retainedNodes: !606)
!604 = !DISubroutineType(types: !605)
!605 = !{!237, !14}
!606 = !{!607, !608}
!607 = !DILocalVariable(arg: 1, scope: !603, file: !589, line: 250, type: !14)
!608 = !DILocalVariable(arg: 2, scope: !603, file: !589, line: 250, type: !7)
!609 = !DILocation(line: 250, column: 5, scope: !603)
!610 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h73bee19277b3a49cE", scope: !590, file: !589, line: 250, type: !187, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !614, retainedNodes: !611)
!611 = !{!612, !613}
!612 = !DILocalVariable(arg: 1, scope: !610, file: !589, line: 250, type: !20)
!613 = !DILocalVariable(arg: 2, scope: !610, file: !589, line: 250, type: !7)
!614 = !{!615, !601}
!615 = !DITemplateTypeParameter(name: "Self", type: !20)
!616 = !DILocation(line: 250, column: 5, scope: !610)
!617 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17ha46590dc7b552ef8E", scope: !79, file: !430, line: 497, type: !618, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !623, retainedNodes: !621)
!618 = !DISubroutineType(types: !619)
!619 = !{null, !620}
!620 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !69, size: 64, align: 64, dwarfAddressSpace: 0)
!621 = !{!622}
!622 = !DILocalVariable(arg: 1, scope: !617, file: !430, line: 497, type: !620)
!623 = !{!624}
!624 = !DITemplateTypeParameter(name: "T", type: !69)
!625 = !DILocation(line: 497, column: 1, scope: !617)
!626 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17h46641266872c67fbE", scope: !79, file: !430, line: 497, type: !627, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !639, retainedNodes: !637)
!627 = !DISubroutineType(types: !628)
!628 = !{null, !629}
!629 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !630, size: 64, align: 64, dwarfAddressSpace: 0)
!630 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !63, file: !2, size: 128, align: 64, elements: !631, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!631 = !{!632}
!632 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !630, file: !2, baseType: !633, size: 128, align: 64)
!633 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !634, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!634 = !{!635, !636}
!635 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !633, file: !2, baseType: !303, size: 64, align: 64)
!636 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !633, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!637 = !{!638}
!638 = !DILocalVariable(arg: 1, scope: !626, file: !430, line: 497, type: !629)
!639 = !{!640}
!640 = !DITemplateTypeParameter(name: "T", type: !630)
!641 = !DILocation(line: 497, column: 1, scope: !626)
!642 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h64c1df8199fc6f35E", scope: !79, file: !430, line: 497, type: !643, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !648, retainedNodes: !646)
!643 = !DISubroutineType(types: !644)
!644 = !{null, !645}
!645 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !62, size: 64, align: 64, dwarfAddressSpace: 0)
!646 = !{!647}
!647 = !DILocalVariable(arg: 1, scope: !642, file: !430, line: 497, type: !645)
!648 = !{!649}
!649 = !DITemplateTypeParameter(name: "T", type: !62)
!650 = !DILocation(line: 497, column: 1, scope: !642)
!651 = distinct !DISubprogram(name: "drop_in_place<core::str::error::Utf8Error>", linkageName: "_ZN4core3ptr48drop_in_place$LT$core..str..error..Utf8Error$GT$17h39ec1e64ab1fdcf3E", scope: !79, file: !430, line: 497, type: !652, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !657, retainedNodes: !655)
!652 = !DISubroutineType(types: !653)
!653 = !{null, !654}
!654 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::str::error::Utf8Error", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!655 = !{!656}
!656 = !DILocalVariable(arg: 1, scope: !651, file: !430, line: 497, type: !654)
!657 = !{!658}
!658 = !DITemplateTypeParameter(name: "T", type: !32)
!659 = !DILocation(line: 497, column: 1, scope: !651)
!660 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h1597e8bdbc38e837E", scope: !79, file: !430, line: 497, type: !661, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !666, retainedNodes: !664)
!661 = !DISubroutineType(types: !662)
!662 = !{null, !663}
!663 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !73, size: 64, align: 64, dwarfAddressSpace: 0)
!664 = !{!665}
!665 = !DILocalVariable(arg: 1, scope: !660, file: !430, line: 497, type: !663)
!666 = !{!667}
!667 = !DITemplateTypeParameter(name: "T", type: !73)
!668 = !DILocation(line: 497, column: 1, scope: !660)
!669 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h40b07e9ade296427E", scope: !79, file: !430, line: 497, type: !670, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !675, retainedNodes: !673)
!670 = !DISubroutineType(types: !671)
!671 = !{null, !672}
!672 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !633, size: 64, align: 64, dwarfAddressSpace: 0)
!673 = !{!674}
!674 = !DILocalVariable(arg: 1, scope: !669, file: !430, line: 497, type: !672)
!675 = !{!676}
!676 = !DITemplateTypeParameter(name: "T", type: !633)
!677 = !DILocation(line: 497, column: 1, scope: !669)
!678 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h4ec2fd5471e6ea6aE", scope: !79, file: !430, line: 497, type: !679, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !683, retainedNodes: !681)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !595}
!681 = !{!682}
!682 = !DILocalVariable(arg: 1, scope: !678, file: !430, line: 497, type: !595)
!683 = !{!684}
!684 = !DITemplateTypeParameter(name: "T", type: !14)
!685 = !DILocation(line: 497, column: 1, scope: !678)
!686 = distinct !DISubprogram(name: "unwrap<&str, core::str::error::Utf8Error>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h330fcfb53451256cE", scope: !688, file: !687, line: 1070, type: !704, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !696, declaration: !714, retainedNodes: !715)
!687 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!688 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<&str, core::str::error::Utf8Error>", scope: !283, file: !2, size: 192, align: 64, elements: !689, templateParams: !23, identifier: "d60d23908fe6a00745aa47dbf68d65ab")
!689 = !{!690}
!690 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !688, file: !2, size: 192, align: 64, elements: !691, templateParams: !23, identifier: "74bb1c31b04edf72c6dc1d4bbc3bc798", discriminator: !703)
!691 = !{!692, !699}
!692 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !690, file: !2, baseType: !693, size: 192, align: 64, extraData: i128 0)
!693 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !688, file: !2, size: 192, align: 64, elements: !694, templateParams: !696, identifier: "ec21a7e90ed4a97473fd283e3aa87ba7")
!694 = !{!695}
!695 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !693, file: !2, baseType: !300, size: 128, align: 64, offset: 64)
!696 = !{!697, !698}
!697 = !DITemplateTypeParameter(name: "T", type: !300)
!698 = !DITemplateTypeParameter(name: "E", type: !32)
!699 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !690, file: !2, baseType: !700, size: 192, align: 64, extraData: i128 1)
!700 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !688, file: !2, size: 192, align: 64, elements: !701, templateParams: !696, identifier: "6871da43a13f453eb2de6754d0aa16eb")
!701 = !{!702}
!702 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !700, file: !2, baseType: !32, size: 128, align: 64, offset: 64)
!703 = !DIDerivedType(tag: DW_TAG_member, scope: !688, file: !2, baseType: !116, size: 64, align: 64, flags: DIFlagArtificial)
!704 = !DISubroutineType(types: !705)
!705 = !{!300, !688, !706}
!706 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !707, size: 64, align: 64, dwarfAddressSpace: 0)
!707 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !708, file: !2, size: 192, align: 64, elements: !710, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!708 = !DINamespace(name: "location", scope: !709)
!709 = !DINamespace(name: "panic", scope: !35)
!710 = !{!711, !712, !713}
!711 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !707, file: !2, baseType: !300, size: 128, align: 64)
!712 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !707, file: !2, baseType: !309, size: 32, align: 32, offset: 128)
!713 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !707, file: !2, baseType: !309, size: 32, align: 32, offset: 160)
!714 = !DISubprogram(name: "unwrap<&str, core::str::error::Utf8Error>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h330fcfb53451256cE", scope: !688, file: !687, line: 1070, type: !704, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !696)
!715 = !{!716, !717, !719}
!716 = !DILocalVariable(name: "self", arg: 1, scope: !686, file: !687, line: 1070, type: !688)
!717 = !DILocalVariable(name: "t", scope: !718, file: !687, line: 1075, type: !300, align: 8)
!718 = distinct !DILexicalBlock(scope: !686, file: !687, line: 1075, column: 13)
!719 = !DILocalVariable(name: "e", scope: !720, file: !687, line: 1076, type: !32, align: 8)
!720 = distinct !DILexicalBlock(scope: !686, file: !687, line: 1076, column: 13)
!721 = !DILocation(line: 1070, column: 19, scope: !686)
!722 = !DILocation(line: 1076, column: 17, scope: !720)
!723 = !DILocation(line: 1074, column: 15, scope: !686)
!724 = !{i64 0, i64 2}
!725 = !DILocation(line: 1074, column: 9, scope: !686)
!726 = !DILocation(line: 1075, column: 16, scope: !686)
!727 = !DILocation(line: 1075, column: 16, scope: !718)
!728 = !DILocation(line: 1078, column: 6, scope: !686)
!729 = !DILocation(line: 1076, column: 17, scope: !686)
!730 = !DILocation(line: 1076, column: 23, scope: !720)
!731 = !DILocation(line: 1070, column: 5, scope: !686)
!732 = distinct !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h5cf1f6c6a39e8090E", scope: !733, file: !687, line: 1070, type: !748, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !741, declaration: !750, retainedNodes: !751)
!733 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !283, file: !2, size: 256, align: 64, elements: !734, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!734 = !{!735}
!735 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !733, file: !2, size: 256, align: 64, elements: !736, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !747)
!736 = !{!737, !743}
!737 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !735, file: !2, baseType: !738, size: 256, align: 64, extraData: i128 0)
!738 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !733, file: !2, size: 256, align: 64, elements: !739, templateParams: !741, identifier: "2a877efd991d226819b8faa0f7fe0501")
!739 = !{!740}
!740 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !738, file: !2, baseType: !630, size: 128, align: 64, offset: 64)
!741 = !{!640, !742}
!742 = !DITemplateTypeParameter(name: "E", type: !62)
!743 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !735, file: !2, baseType: !744, size: 256, align: 64)
!744 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !733, file: !2, size: 256, align: 64, elements: !745, templateParams: !741, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!745 = !{!746}
!746 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !744, file: !2, baseType: !62, size: 256, align: 64)
!747 = !DIDerivedType(tag: DW_TAG_member, scope: !733, file: !2, baseType: !116, size: 64, align: 64, flags: DIFlagArtificial)
!748 = !DISubroutineType(types: !749)
!749 = !{!630, !733, !706}
!750 = !DISubprogram(name: "unwrap<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h5cf1f6c6a39e8090E", scope: !733, file: !687, line: 1070, type: !748, scopeLine: 1070, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !741)
!751 = !{!752, !753, !755}
!752 = !DILocalVariable(name: "self", arg: 1, scope: !732, file: !687, line: 1070, type: !733)
!753 = !DILocalVariable(name: "t", scope: !754, file: !687, line: 1075, type: !630, align: 8)
!754 = distinct !DILexicalBlock(scope: !732, file: !687, line: 1075, column: 13)
!755 = !DILocalVariable(name: "e", scope: !756, file: !687, line: 1076, type: !62, align: 8)
!756 = distinct !DILexicalBlock(scope: !732, file: !687, line: 1076, column: 13)
!757 = !DILocation(line: 1070, column: 19, scope: !732)
!758 = !DILocation(line: 1076, column: 17, scope: !756)
!759 = !DILocation(line: 1074, column: 15, scope: !732)
!760 = !DILocation(line: 1074, column: 9, scope: !732)
!761 = !DILocation(line: 1075, column: 16, scope: !732)
!762 = !DILocation(line: 1075, column: 16, scope: !754)
!763 = !DILocation(line: 1078, column: 6, scope: !732)
!764 = !DILocation(line: 1076, column: 17, scope: !732)
!765 = !DILocation(line: 1076, column: 23, scope: !756)
!766 = !DILocation(line: 1076, column: 86, scope: !732)
!767 = !DILocation(line: 1070, column: 5, scope: !732)
!768 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h4a48f6c8df0d2412E", scope: !769, file: !246, line: 2252, type: !770, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !772)
!769 = !DINamespace(name: "{impl#53}", scope: !248)
!770 = !DISubroutineType(types: !771)
!771 = !{!247, !7}
!772 = !{!773, !774}
!773 = !DILocalVariable(name: "self", scope: !768, file: !246, line: 2252, type: !7, align: 1)
!774 = !DILocalVariable(arg: 1, scope: !768, file: !246, line: 2252, type: !7)
!775 = !DILocation(line: 2252, column: 15, scope: !768)
!776 = !DILocation(line: 2254, column: 6, scope: !768)
!777 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h385ed3dbc91c91eeE", scope: !630, file: !778, line: 261, type: !779, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !782, declaration: !781, retainedNodes: !783)
!778 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!779 = !DISubroutineType(types: !780)
!780 = !{!733, !300}
!781 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h385ed3dbc91c91eeE", scope: !630, file: !778, line: 261, type: !779, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !782)
!782 = !{!697}
!783 = !{!784}
!784 = !DILocalVariable(name: "t", arg: 1, scope: !777, file: !778, line: 261, type: !300)
!785 = !DILocation(line: 261, column: 34, scope: !777)
!786 = !DILocation(line: 316, column: 9, scope: !777)
!787 = !DILocation(line: 317, column: 6, scope: !777)
!788 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h706e5fddac135b97E", scope: !73, file: !789, line: 239, type: !790, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !94, declaration: !819, retainedNodes: !820)
!789 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!790 = !DISubroutineType(types: !791)
!791 = !{!792, !818}
!792 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !40, file: !2, size: 192, align: 64, elements: !793, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!793 = !{!794}
!794 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !792, file: !2, size: 192, align: 64, elements: !795, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !817)
!795 = !{!796, !813}
!796 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !794, file: !2, baseType: !797, size: 192, align: 64, extraData: i128 0)
!797 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !792, file: !2, size: 192, align: 64, elements: !23, templateParams: !798, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!798 = !{!799}
!799 = !DITemplateTypeParameter(name: "T", type: !800)
!800 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !801, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!801 = !{!802, !803}
!802 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !800, file: !2, baseType: !82, size: 64, align: 64)
!803 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !800, file: !2, baseType: !804, size: 128, align: 64, offset: 64)
!804 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !805, file: !2, size: 128, align: 64, elements: !807, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!805 = !DINamespace(name: "layout", scope: !806)
!806 = !DINamespace(name: "alloc", scope: !35)
!807 = !{!808, !809}
!808 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !804, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!809 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !804, file: !2, baseType: !810, size: 64, align: 64)
!810 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !115, file: !2, size: 64, align: 64, elements: !811, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!811 = !{!812}
!812 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !810, file: !2, baseType: !114, size: 64, align: 64)
!813 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !794, file: !2, baseType: !814, size: 192, align: 64)
!814 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !792, file: !2, size: 192, align: 64, elements: !815, templateParams: !798, identifier: "f170977a7efbc917ea4f74f876590a03")
!815 = !{!816}
!816 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !814, file: !2, baseType: !800, size: 192, align: 64)
!817 = !DIDerivedType(tag: DW_TAG_member, scope: !792, file: !2, baseType: !116, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!818 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !73, size: 64, align: 64, dwarfAddressSpace: 0)
!819 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h706e5fddac135b97E", scope: !73, file: !789, line: 239, type: !790, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !94)
!820 = !{!821, !822, !824, !826}
!821 = !DILocalVariable(name: "self", arg: 1, scope: !788, file: !789, line: 239, type: !818)
!822 = !DILocalVariable(name: "align", scope: !823, file: !789, line: 249, type: !9, align: 8)
!823 = distinct !DILexicalBlock(scope: !788, file: !789, line: 249, column: 17)
!824 = !DILocalVariable(name: "size", scope: !825, file: !789, line: 250, type: !9, align: 8)
!825 = distinct !DILexicalBlock(scope: !823, file: !789, line: 250, column: 17)
!826 = !DILocalVariable(name: "layout", scope: !827, file: !789, line: 251, type: !804, align: 8)
!827 = distinct !DILexicalBlock(scope: !825, file: !789, line: 251, column: 17)
!828 = !DILocation(line: 239, column: 23, scope: !788)
!829 = !DILocation(line: 251, column: 21, scope: !827)
!830 = !DILocalVariable(name: "self", arg: 1, scope: !831, file: !832, line: 325, type: !82)
!831 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !837)
!832 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!833 = !DISubroutineType(types: !834)
!834 = !{!835, !82}
!835 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !48, size: 64, align: 64, dwarfAddressSpace: 0)
!836 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!837 = !{!830}
!838 = !DILocation(line: 325, column: 25, scope: !831, inlinedAt: !839)
!839 = !DILocation(line: 142, column: 60, scope: !840, inlinedAt: !848)
!840 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h28ca847618f4edc1E", scope: !77, file: !841, line: 139, type: !842, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !845, declaration: !844, retainedNodes: !846)
!841 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!842 = !DISubroutineType(types: !843)
!843 = !{!77, !77}
!844 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h28ca847618f4edc1E", scope: !77, file: !841, line: 139, type: !842, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !845)
!845 = !{!47, !408}
!846 = !{!847}
!847 = !DILocalVariable(name: "self", scope: !840, file: !841, line: 139, type: !77, align: 8)
!848 = !DILocation(line: 252, column: 32, scope: !827)
!849 = !DILocalVariable(name: "self", scope: !850, file: !851, line: 715, type: !77, align: 8)
!850 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h2798e11108263911E", scope: !852, file: !851, line: 715, type: !854, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !857, retainedNodes: !856)
!851 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!852 = !DINamespace(name: "{impl#3}", scope: !853)
!853 = !DINamespace(name: "convert", scope: !35)
!854 = !DISubroutineType(types: !855)
!855 = !{!82, !77}
!856 = !{!849}
!857 = !{!858, !859}
!858 = !DITemplateTypeParameter(name: "T", type: !77)
!859 = !DITemplateTypeParameter(name: "U", type: !82)
!860 = !DILocation(line: 715, column: 13, scope: !850, inlinedAt: !861)
!861 = !DILocation(line: 252, column: 39, scope: !827)
!862 = !DILocalVariable(name: "unique", scope: !863, file: !832, line: 796, type: !77, align: 8)
!863 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17he4276207b4e4ecafE", scope: !864, file: !832, line: 796, type: !854, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !865)
!864 = !DINamespace(name: "{impl#16}", scope: !83)
!865 = !{!862}
!866 = !DILocation(line: 796, column: 13, scope: !863, inlinedAt: !867)
!867 = !DILocation(line: 716, column: 9, scope: !850, inlinedAt: !861)
!868 = !DILocalVariable(name: "self", scope: !869, file: !841, line: 106, type: !77, align: 8)
!869 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h226da11bd9d89866E", scope: !77, file: !841, line: 106, type: !870, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !872, retainedNodes: !873)
!870 = !DISubroutineType(types: !871)
!871 = !{!835, !77}
!872 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h226da11bd9d89866E", scope: !77, file: !841, line: 106, type: !870, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!873 = !{!868}
!874 = !DILocation(line: 106, column: 25, scope: !869, inlinedAt: !875)
!875 = !DILocation(line: 799, column: 48, scope: !863, inlinedAt: !867)
!876 = !DILocalVariable(name: "self", arg: 1, scope: !877, file: !832, line: 325, type: !82)
!877 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !878)
!878 = !{!876}
!879 = !DILocation(line: 325, column: 25, scope: !877, inlinedAt: !880)
!880 = !DILocation(line: 107, column: 22, scope: !869, inlinedAt: !875)
!881 = !DILocation(line: 139, column: 26, scope: !840, inlinedAt: !848)
!882 = !DILocation(line: 240, column: 12, scope: !788)
!883 = !DILocation(line: 240, column: 25, scope: !788)
!884 = !DILocation(line: 466, column: 5, scope: !885, inlinedAt: !890)
!885 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h522cc49ebb3e6a45E", scope: !887, file: !886, line: 465, type: !888, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !23)
!886 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!887 = !DINamespace(name: "mem", scope: !35)
!888 = !DISubroutineType(types: !889)
!889 = !{!9}
!890 = !DILocation(line: 249, column: 29, scope: !788)
!891 = !DILocation(line: 249, column: 21, scope: !823)
!892 = !DILocalVariable(name: "align", arg: 2, scope: !893, file: !894, line: 118, type: !9)
!893 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4a6db0561d2c7be6E", scope: !804, file: !894, line: 118, type: !895, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !897, retainedNodes: !898)
!894 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!895 = !DISubroutineType(types: !896)
!896 = !{!804, !9, !9}
!897 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4a6db0561d2c7be6E", scope: !804, file: !894, line: 118, type: !895, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!898 = !{!899, !892}
!899 = !DILocalVariable(name: "size", arg: 1, scope: !893, file: !894, line: 118, type: !9)
!900 = !DILocation(line: 118, column: 64, scope: !893, inlinedAt: !901)
!901 = !DILocation(line: 251, column: 30, scope: !825)
!902 = !DILocalVariable(name: "align", arg: 1, scope: !903, file: !904, line: 77, type: !9)
!903 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hc02fd4499b6308c3E", scope: !810, file: !904, line: 77, type: !905, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !907, retainedNodes: !908)
!904 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!905 = !DISubroutineType(types: !906)
!906 = !{!810, !9}
!907 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hc02fd4499b6308c3E", scope: !810, file: !904, line: 77, type: !905, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!908 = !{!902}
!909 = !DILocation(line: 77, column: 39, scope: !903, inlinedAt: !910)
!910 = !DILocation(line: 120, column: 40, scope: !893, inlinedAt: !901)
!911 = !DILocalVariable(name: "align", arg: 1, scope: !912, file: !904, line: 80, type: !9)
!912 = !DILexicalBlockFile(scope: !913, file: !904, discriminator: 0)
!913 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !915, file: !914, line: 2507, type: !917, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !919)
!914 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!915 = !DINamespace(name: "new_unchecked", scope: !916)
!916 = !DINamespace(name: "{impl#0}", scope: !115)
!917 = !DISubroutineType(types: !918)
!918 = !{null, !9}
!919 = !{!911}
!920 = !DILocation(line: 80, column: 13, scope: !912, inlinedAt: !921)
!921 = !DILocation(line: 2519, column: 13, scope: !922, inlinedAt: !910)
!922 = !DILexicalBlockFile(scope: !903, file: !914, discriminator: 0)
!923 = !DILocalVariable(name: "self", arg: 1, scope: !924, file: !925, line: 1267, type: !9)
!924 = !DILexicalBlockFile(scope: !926, file: !925, discriminator: 0)
!925 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!926 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !928, file: !927, line: 2169, type: !930, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !932)
!927 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!928 = !DINamespace(name: "{impl#11}", scope: !929)
!929 = !DINamespace(name: "num", scope: !35)
!930 = !DISubroutineType(types: !931)
!931 = !{!486, !9}
!932 = !{!923}
!933 = !DILocation(line: 1267, column: 5, scope: !924, inlinedAt: !934)
!934 = !DILocation(line: 82, column: 41, scope: !912, inlinedAt: !921)
!935 = !DILocalVariable(name: "self", arg: 1, scope: !936, file: !925, line: 1267, type: !9)
!936 = !DILexicalBlockFile(scope: !937, file: !925, discriminator: 0)
!937 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !928, file: !927, line: 106, type: !938, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !940)
!938 = !DISubroutineType(types: !939)
!939 = !{!309, !9}
!940 = !{!935}
!941 = !DILocation(line: 1267, column: 5, scope: !936, inlinedAt: !942)
!942 = !DILocation(line: 2170, column: 18, scope: !926, inlinedAt: !934)
!943 = !DILocation(line: 313, column: 5, scope: !944, inlinedAt: !945)
!944 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17hd2a62467116e66d7E", scope: !887, file: !886, line: 312, type: !888, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !23)
!945 = !DILocation(line: 250, column: 28, scope: !823)
!946 = !DILocalVariable(name: "self", arg: 1, scope: !947, file: !925, line: 1267, type: !9)
!947 = !DILexicalBlockFile(scope: !948, file: !925, discriminator: 0)
!948 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !928, file: !927, line: 601, type: !949, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !951)
!949 = !DISubroutineType(types: !950)
!950 = !{!9, !9, !9}
!951 = !{!946, !952}
!952 = !DILocalVariable(name: "rhs", arg: 2, scope: !947, file: !925, line: 1267, type: !9)
!953 = !DILocation(line: 1267, column: 5, scope: !947, inlinedAt: !954)
!954 = !DILocation(line: 250, column: 48, scope: !823)
!955 = !DILocation(line: 250, column: 62, scope: !823)
!956 = !DILocation(line: 250, column: 21, scope: !825)
!957 = !DILocation(line: 118, column: 51, scope: !893, inlinedAt: !901)
!958 = !DILocation(line: 120, column: 18, scope: !893, inlinedAt: !901)
!959 = !DILocation(line: 252, column: 23, scope: !827)
!960 = !DILocalVariable(name: "self", arg: 1, scope: !961, file: !832, line: 448, type: !82)
!961 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h47c01b8997ddcd02E", scope: !82, file: !832, line: 448, type: !962, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !845, declaration: !964, retainedNodes: !965)
!962 = !DISubroutineType(types: !963)
!963 = !{!82, !82}
!964 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h47c01b8997ddcd02E", scope: !82, file: !832, line: 448, type: !962, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !845)
!965 = !{!960}
!966 = !DILocation(line: 448, column: 26, scope: !961, inlinedAt: !967)
!967 = !DILocation(line: 142, column: 53, scope: !840, inlinedAt: !848)
!968 = !DILocalVariable(name: "self", arg: 1, scope: !969, file: !832, line: 325, type: !82)
!969 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !970)
!970 = !{!968}
!971 = !DILocation(line: 325, column: 25, scope: !969, inlinedAt: !972)
!972 = !DILocation(line: 450, column: 46, scope: !961, inlinedAt: !967)
!973 = !DILocation(line: 450, column: 41, scope: !961, inlinedAt: !967)
!974 = !DILocalVariable(name: "ptr", arg: 1, scope: !975, file: !832, line: 197, type: !835)
!975 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !978, retainedNodes: !979)
!976 = !DISubroutineType(types: !977)
!977 = !{!82, !835}
!978 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!979 = !{!974}
!980 = !DILocation(line: 197, column: 39, scope: !975, inlinedAt: !981)
!981 = !DILocation(line: 450, column: 18, scope: !961, inlinedAt: !967)
!982 = !DILocalVariable(name: "ptr", arg: 1, scope: !983, file: !832, line: 200, type: !835)
!983 = !DILexicalBlockFile(scope: !984, file: !832, discriminator: 0)
!984 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1825ece6976e43b9E", scope: !985, file: !914, line: 2507, type: !987, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !989)
!985 = !DINamespace(name: "new_unchecked", scope: !986)
!986 = !DINamespace(name: "{impl#3}", scope: !83)
!987 = !DISubroutineType(types: !988)
!988 = !{null, !835}
!989 = !{!982}
!990 = !DILocation(line: 200, column: 13, scope: !983, inlinedAt: !991)
!991 = !DILocation(line: 2519, column: 13, scope: !992, inlinedAt: !981)
!992 = !DILexicalBlockFile(scope: !975, file: !914, discriminator: 0)
!993 = !DILocalVariable(name: "self", arg: 1, scope: !994, file: !995, line: 34, type: !835)
!994 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd913b6baa696c574E", scope: !996, file: !995, line: 34, type: !998, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1000)
!995 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!996 = !DINamespace(name: "{impl#0}", scope: !997)
!997 = !DINamespace(name: "mut_ptr", scope: !79)
!998 = !DISubroutineType(types: !999)
!999 = !{!486, !835}
!1000 = !{!993}
!1001 = !DILocation(line: 34, column: 26, scope: !994, inlinedAt: !1002)
!1002 = !DILocation(line: 200, column: 138, scope: !983, inlinedAt: !991)
!1003 = !DILocation(line: 201, column: 13, scope: !975, inlinedAt: !981)
!1004 = !DILocation(line: 326, column: 9, scope: !831, inlinedAt: !839)
!1005 = !DILocalVariable(name: "ptr", arg: 1, scope: !1006, file: !841, line: 88, type: !835)
!1006 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h37f92599cc221f9dE", scope: !77, file: !841, line: 88, type: !1007, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !1009, retainedNodes: !1010)
!1007 = !DISubroutineType(types: !1008)
!1008 = !{!77, !835}
!1009 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h37f92599cc221f9dE", scope: !77, file: !841, line: 88, type: !1007, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!1010 = !{!1005}
!1011 = !DILocation(line: 88, column: 39, scope: !1006, inlinedAt: !1012)
!1012 = !DILocation(line: 142, column: 18, scope: !840, inlinedAt: !848)
!1013 = !DILocalVariable(name: "ptr", arg: 1, scope: !1014, file: !832, line: 197, type: !835)
!1014 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !978, retainedNodes: !1015)
!1015 = !{!1013}
!1016 = !DILocation(line: 197, column: 39, scope: !1014, inlinedAt: !1017)
!1017 = !DILocation(line: 90, column: 36, scope: !1006, inlinedAt: !1012)
!1018 = !DILocalVariable(name: "ptr", arg: 1, scope: !1019, file: !832, line: 200, type: !835)
!1019 = !DILexicalBlockFile(scope: !1020, file: !832, discriminator: 0)
!1020 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1825ece6976e43b9E", scope: !985, file: !914, line: 2507, type: !987, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1021)
!1021 = !{!1018}
!1022 = !DILocation(line: 200, column: 13, scope: !1019, inlinedAt: !1023)
!1023 = !DILocation(line: 2519, column: 13, scope: !1024, inlinedAt: !1017)
!1024 = !DILexicalBlockFile(scope: !1014, file: !914, discriminator: 0)
!1025 = !DILocalVariable(name: "self", arg: 1, scope: !1026, file: !995, line: 34, type: !835)
!1026 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd913b6baa696c574E", scope: !996, file: !995, line: 34, type: !998, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1027)
!1027 = !{!1025}
!1028 = !DILocation(line: 34, column: 26, scope: !1026, inlinedAt: !1029)
!1029 = !DILocation(line: 200, column: 138, scope: !1019, inlinedAt: !1023)
!1030 = !DILocation(line: 201, column: 13, scope: !1014, inlinedAt: !1017)
!1031 = !DILocation(line: 326, column: 9, scope: !877, inlinedAt: !880)
!1032 = !DILocalVariable(name: "ptr", arg: 1, scope: !1033, file: !832, line: 197, type: !835)
!1033 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !978, retainedNodes: !1034)
!1034 = !{!1032}
!1035 = !DILocation(line: 197, column: 39, scope: !1033, inlinedAt: !1036)
!1036 = !DILocation(line: 799, column: 18, scope: !863, inlinedAt: !867)
!1037 = !DILocalVariable(name: "ptr", arg: 1, scope: !1038, file: !832, line: 200, type: !835)
!1038 = !DILexicalBlockFile(scope: !1039, file: !832, discriminator: 0)
!1039 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1825ece6976e43b9E", scope: !985, file: !914, line: 2507, type: !987, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1040)
!1040 = !{!1037}
!1041 = !DILocation(line: 200, column: 13, scope: !1038, inlinedAt: !1042)
!1042 = !DILocation(line: 2519, column: 13, scope: !1043, inlinedAt: !1036)
!1043 = !DILexicalBlockFile(scope: !1033, file: !914, discriminator: 0)
!1044 = !DILocalVariable(name: "self", arg: 1, scope: !1045, file: !995, line: 34, type: !835)
!1045 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd913b6baa696c574E", scope: !996, file: !995, line: 34, type: !998, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1046)
!1046 = !{!1044}
!1047 = !DILocation(line: 34, column: 26, scope: !1045, inlinedAt: !1048)
!1048 = !DILocation(line: 200, column: 138, scope: !1038, inlinedAt: !1042)
!1049 = !DILocation(line: 201, column: 13, scope: !1033, inlinedAt: !1036)
!1050 = !DILocation(line: 252, column: 22, scope: !827)
!1051 = !{i64 1, i64 -9223372036854775807}
!1052 = !DILocation(line: 252, column: 17, scope: !827)
!1053 = !DILocation(line: 240, column: 9, scope: !788)
!1054 = !DILocation(line: 241, column: 13, scope: !788)
!1055 = !DILocation(line: 255, column: 6, scope: !788)
!1056 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h0d214d5f6f1d8ba9E", scope: !1058, file: !1057, line: 250, type: !1059, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1062)
!1057 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1058 = !DINamespace(name: "{impl#1}", scope: !93)
!1059 = !DISubroutineType(types: !1060)
!1060 = !{null, !1061, !82, !804}
!1061 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !92, size: 64, align: 64, dwarfAddressSpace: 0)
!1062 = !{!1063, !1064, !1065}
!1063 = !DILocalVariable(name: "self", arg: 1, scope: !1056, file: !1057, line: 250, type: !1061)
!1064 = !DILocalVariable(name: "ptr", arg: 2, scope: !1056, file: !1057, line: 250, type: !82)
!1065 = !DILocalVariable(name: "layout", arg: 3, scope: !1056, file: !1057, line: 250, type: !804)
!1066 = !DILocation(line: 250, column: 26, scope: !1056)
!1067 = !DILocation(line: 250, column: 33, scope: !1056)
!1068 = !DILocalVariable(name: "self", arg: 1, scope: !1069, file: !832, line: 325, type: !82)
!1069 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !1070)
!1070 = !{!1068}
!1071 = !DILocation(line: 325, column: 25, scope: !1069, inlinedAt: !1072)
!1072 = !DILocation(line: 254, column: 34, scope: !1056)
!1073 = !DILocation(line: 250, column: 51, scope: !1056)
!1074 = !DILocalVariable(name: "self", arg: 1, scope: !1075, file: !894, line: 128, type: !1081)
!1075 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hcdc4fe6a1eff6d20E", scope: !804, file: !894, line: 128, type: !1076, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !1079, retainedNodes: !1080)
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!9, !1078}
!1078 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !804, size: 64, align: 64, dwarfAddressSpace: 0)
!1079 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hcdc4fe6a1eff6d20E", scope: !804, file: !894, line: 128, type: !1076, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1080 = !{!1074}
!1081 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !804, size: 64, align: 64, dwarfAddressSpace: 0)
!1082 = !DILocation(line: 128, column: 23, scope: !1075, inlinedAt: !1083)
!1083 = !DILocation(line: 251, column: 19, scope: !1056)
!1084 = !DILocation(line: 251, column: 12, scope: !1056)
!1085 = !DILocation(line: 251, column: 9, scope: !1056)
!1086 = !DILocation(line: 326, column: 9, scope: !1069, inlinedAt: !1072)
!1087 = !DILocalVariable(name: "ptr", arg: 1, scope: !1088, file: !1057, line: 116, type: !835)
!1088 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h54f98a93315599faE", scope: !93, file: !1057, line: 116, type: !1089, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1091)
!1089 = !DISubroutineType(types: !1090)
!1090 = !{null, !835, !804}
!1091 = !{!1087, !1092}
!1092 = !DILocalVariable(name: "layout", scope: !1088, file: !1057, line: 116, type: !804, align: 8)
!1093 = !DILocation(line: 116, column: 23, scope: !1088, inlinedAt: !1094)
!1094 = !DILocation(line: 254, column: 22, scope: !1056)
!1095 = !DILocation(line: 254, column: 44, scope: !1056)
!1096 = !DILocation(line: 116, column: 37, scope: !1088, inlinedAt: !1094)
!1097 = !DILocalVariable(name: "self", scope: !1098, file: !894, line: 128, type: !1081, align: 8)
!1098 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hcdc4fe6a1eff6d20E", scope: !804, file: !894, line: 128, type: !1076, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !1079, retainedNodes: !1099)
!1099 = !{!1097}
!1100 = !DILocation(line: 128, column: 23, scope: !1098, inlinedAt: !1101)
!1101 = !DILocation(line: 117, column: 41, scope: !1088, inlinedAt: !1094)
!1102 = !DILocalVariable(name: "self", scope: !1103, file: !894, line: 139, type: !1081, align: 8)
!1103 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd4ce3d5d97087c3dE", scope: !804, file: !894, line: 139, type: !1076, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !1104, retainedNodes: !1105)
!1104 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hd4ce3d5d97087c3dE", scope: !804, file: !894, line: 139, type: !1076, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1105 = !{!1102}
!1106 = !DILocation(line: 139, column: 24, scope: !1103, inlinedAt: !1107)
!1107 = !DILocation(line: 117, column: 56, scope: !1088, inlinedAt: !1094)
!1108 = !DILocalVariable(name: "self", arg: 1, scope: !1109, file: !904, line: 95, type: !810)
!1109 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h7bbb82a4ec1851c5E", scope: !810, file: !904, line: 95, type: !1110, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !1112, retainedNodes: !1113)
!1110 = !DISubroutineType(types: !1111)
!1111 = !{!9, !810}
!1112 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h7bbb82a4ec1851c5E", scope: !810, file: !904, line: 95, type: !1110, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1113 = !{!1108}
!1114 = !DILocation(line: 95, column: 27, scope: !1109, inlinedAt: !1115)
!1115 = !DILocation(line: 140, column: 20, scope: !1103, inlinedAt: !1107)
!1116 = !DILocation(line: 96, column: 9, scope: !1109, inlinedAt: !1115)
!1117 = !DILocation(line: 117, column: 14, scope: !1088, inlinedAt: !1094)
!1118 = !DILocation(line: 256, column: 6, scope: !1056)
!1119 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17hd393460fb4bc8eedE", scope: !1120, file: !778, line: 701, type: !1121, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1124)
!1120 = !DINamespace(name: "{impl#2}", scope: !63)
!1121 = !DISubroutineType(types: !1122)
!1122 = !{null, !1123}
!1123 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !630, size: 64, align: 64, dwarfAddressSpace: 0)
!1124 = !{!1125}
!1125 = !DILocalVariable(name: "self", arg: 1, scope: !1119, file: !778, line: 701, type: !1123)
!1126 = !DILocation(line: 695, column: 51, scope: !1127, inlinedAt: !1140)
!1127 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17h6159d47410a1a537E", scope: !371, file: !370, line: 695, type: !1128, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !1138, retainedNodes: !1135)
!1128 = !DISubroutineType(types: !1129)
!1129 = !{!1130, !1131, !9}
!1130 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !48, size: 64, align: 64, dwarfAddressSpace: 0)
!1131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !1132, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!1132 = !{!1133, !1134}
!1133 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1131, file: !2, baseType: !303, size: 64, align: 64)
!1134 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1131, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1135 = !{!1136, !1137}
!1136 = !DILocalVariable(name: "self", arg: 1, scope: !1127, file: !370, line: 695, type: !433)
!1137 = !DILocalVariable(name: "index", scope: !1127, file: !370, line: 695, type: !9, align: 8)
!1138 = !{!47, !1139}
!1139 = !DITemplateTypeParameter(name: "I", type: !9)
!1140 = !DILocation(line: 703, column: 25, scope: !1119)
!1141 = !DILocation(line: 246, column: 33, scope: !1142, inlinedAt: !1157)
!1142 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17h47b68ce1e25fa69aE", scope: !1144, file: !1143, line: 246, type: !1146, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1152)
!1143 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!1144 = !DINamespace(name: "{impl#2}", scope: !1145)
!1145 = !DINamespace(name: "index", scope: !372)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!835, !9, !1148}
!1148 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !1149, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!1149 = !{!1150, !1151}
!1150 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1148, file: !2, baseType: !303, size: 64, align: 64)
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1148, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1152 = !{!1153, !1154, !1155}
!1153 = !DILocalVariable(name: "self", scope: !1142, file: !1143, line: 246, type: !9, align: 8)
!1154 = !DILocalVariable(name: "slice", arg: 2, scope: !1142, file: !1143, line: 246, type: !1148)
!1155 = !DILocalVariable(name: "this", scope: !1156, file: !1143, line: 247, type: !9, align: 8)
!1156 = distinct !DILexicalBlock(scope: !1142, file: !1143, line: 247, column: 9)
!1157 = !DILocation(line: 702, column: 30, scope: !1127, inlinedAt: !1140)
!1158 = !DILocation(line: 247, column: 13, scope: !1156, inlinedAt: !1157)
!1159 = !DILocation(line: 250, column: 13, scope: !1160, inlinedAt: !1168)
!1160 = !DILexicalBlockFile(scope: !1161, file: !1143, discriminator: 0)
!1161 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17hce9a5a3d04f831aeE", scope: !1162, file: !914, line: 2507, type: !1163, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1165)
!1162 = !DINamespace(name: "get_unchecked_mut", scope: !1144)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{null, !9, !1148}
!1165 = !{!1166, !1167}
!1166 = !DILocalVariable(name: "this", scope: !1160, file: !1143, line: 250, type: !9, align: 8)
!1167 = !DILocalVariable(name: "slice", arg: 2, scope: !1160, file: !1143, line: 250, type: !1148)
!1168 = !DILocation(line: 2519, column: 13, scope: !1169, inlinedAt: !1157)
!1169 = !DILexicalBlockFile(scope: !1156, file: !914, discriminator: 0)
!1170 = !DILocation(line: 1016, column: 35, scope: !1171, inlinedAt: !1177)
!1171 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17h4438e5fbe554207aE", scope: !996, file: !995, line: 1016, type: !1172, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1174)
!1172 = !DISubroutineType(types: !1173)
!1173 = !{!835, !835, !9}
!1174 = !{!1175, !1176}
!1175 = !DILocalVariable(name: "self", arg: 1, scope: !1171, file: !995, line: 1016, type: !835)
!1176 = !DILocalVariable(name: "count", scope: !1171, file: !995, line: 1016, type: !9, align: 8)
!1177 = !DILocation(line: 254, column: 32, scope: !1156, inlinedAt: !1157)
!1178 = !DILocation(line: 701, column: 13, scope: !1119)
!1179 = !DILocation(line: 703, column: 14, scope: !1119)
!1180 = !DILocation(line: 695, column: 40, scope: !1127, inlinedAt: !1140)
!1181 = !DILocation(line: 702, column: 48, scope: !1127, inlinedAt: !1140)
!1182 = !DILocation(line: 246, column: 39, scope: !1142, inlinedAt: !1157)
!1183 = !DILocalVariable(name: "self", arg: 1, scope: !1184, file: !995, line: 1879, type: !1148)
!1184 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17h9014dfc954308f21E", scope: !1185, file: !995, line: 1879, type: !1186, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1188)
!1185 = !DINamespace(name: "{impl#1}", scope: !997)
!1186 = !DISubroutineType(types: !1187)
!1187 = !{!9, !1148}
!1188 = !{!1183}
!1189 = !DILocation(line: 1879, column: 22, scope: !1184, inlinedAt: !1190)
!1190 = !DILocation(line: 252, column: 67, scope: !1160, inlinedAt: !1168)
!1191 = !DILocalVariable(name: "self", arg: 1, scope: !1192, file: !995, line: 2015, type: !1148)
!1192 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hbca36ae278cd4108E", scope: !1185, file: !995, line: 2015, type: !1193, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1195)
!1193 = !DISubroutineType(types: !1194)
!1194 = !{!835, !1148}
!1195 = !{!1191}
!1196 = !DILocation(line: 2015, column: 29, scope: !1192, inlinedAt: !1197)
!1197 = !DILocation(line: 254, column: 19, scope: !1156, inlinedAt: !1157)
!1198 = !DILocation(line: 2016, column: 9, scope: !1192, inlinedAt: !1197)
!1199 = !DILocation(line: 1016, column: 29, scope: !1171, inlinedAt: !1177)
!1200 = !DILocation(line: 1021, column: 18, scope: !1171, inlinedAt: !1177)
!1201 = !DILocation(line: 703, column: 13, scope: !1119)
!1202 = !DILocation(line: 705, column: 6, scope: !1119)
!1203 = distinct !DISubprogram(name: "deref", linkageName: "_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17hc0e002d94a790939E", scope: !1204, file: !778, line: 713, type: !1205, scopeLine: 713, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1208)
!1204 = !DINamespace(name: "{impl#3}", scope: !63)
!1205 = !DISubroutineType(types: !1206)
!1206 = !{!359, !1207}
!1207 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !630, size: 64, align: 64, dwarfAddressSpace: 0)
!1208 = !{!1209}
!1209 = !DILocalVariable(name: "self", arg: 1, scope: !1203, file: !778, line: 713, type: !1207)
!1210 = !DILocation(line: 713, column: 14, scope: !1203)
!1211 = !DILocalVariable(name: "self", arg: 1, scope: !1212, file: !778, line: 561, type: !1207)
!1212 = distinct !DISubprogram(name: "as_bytes_with_nul", linkageName: "_ZN5alloc3ffi5c_str7CString17as_bytes_with_nul17h2e6e1adb351bbb8cE", scope: !630, file: !778, line: 561, type: !1213, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !1215, retainedNodes: !1216)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{!420, !1207}
!1215 = !DISubprogram(name: "as_bytes_with_nul", linkageName: "_ZN5alloc3ffi5c_str7CString17as_bytes_with_nul17h2e6e1adb351bbb8cE", scope: !630, file: !778, line: 561, type: !1213, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1216 = !{!1211}
!1217 = !DILocation(line: 561, column: 30, scope: !1212, inlinedAt: !1218)
!1218 = !DILocation(line: 714, column: 59, scope: !1203)
!1219 = !DILocation(line: 562, column: 9, scope: !1212, inlinedAt: !1218)
!1220 = !DILocalVariable(name: "bytes", arg: 1, scope: !1221, file: !349, line: 419, type: !433)
!1221 = distinct !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17hf98655cc1fcd9ab1E", scope: !350, file: !349, line: 419, type: !469, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !471, retainedNodes: !1222)
!1222 = !{!1220}
!1223 = !DILocation(line: 419, column: 55, scope: !1221, inlinedAt: !1224)
!1224 = !DILocation(line: 714, column: 18, scope: !1203)
!1225 = !DILocalVariable(name: "bytes", arg: 1, scope: !1226, file: !349, line: 421, type: !433)
!1226 = distinct !DISubprogram(name: "rt_impl", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked7rt_impl17hd3d80c9b8a8c6bb0E", scope: !477, file: !349, line: 421, type: !469, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1227)
!1227 = !{!1225}
!1228 = !DILocation(line: 421, column: 20, scope: !1226, inlinedAt: !1229)
!1229 = !DILocation(line: 453, column: 18, scope: !1221, inlinedAt: !1224)
!1230 = !DILocalVariable(name: "self", arg: 1, scope: !1231, file: !370, line: 157, type: !433)
!1231 = distinct !DISubprogram(name: "is_empty<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8is_empty17h1af11af13a321723E", scope: !371, file: !370, line: 157, type: !484, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1232)
!1232 = !{!1230}
!1233 = !DILocation(line: 157, column: 27, scope: !1231, inlinedAt: !1234)
!1234 = !DILocation(line: 423, column: 34, scope: !1226, inlinedAt: !1229)
!1235 = !DILocation(line: 715, column: 6, scope: !1203)
!1236 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h14643aeb2649d9c5E", scope: !1238, file: !1237, line: 3008, type: !1239, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !94, retainedNodes: !1242)
!1237 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!1238 = !DINamespace(name: "{impl#24}", scope: !70)
!1239 = !DISubroutineType(types: !1240)
!1240 = !{null, !1241}
!1241 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !69, size: 64, align: 64, dwarfAddressSpace: 0)
!1242 = !{!1243}
!1243 = !DILocalVariable(name: "self", arg: 1, scope: !1236, file: !1237, line: 3008, type: !1241)
!1244 = !DILocation(line: 3008, column: 13, scope: !1236)
!1245 = !DILocalVariable(name: "self", arg: 1, scope: !1246, file: !1237, line: 1270, type: !1241)
!1246 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h73f1c9e7583ff8f7E", scope: !69, file: !1237, line: 1270, type: !1247, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !94, declaration: !1249, retainedNodes: !1250)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{!835, !1241}
!1249 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h73f1c9e7583ff8f7E", scope: !69, file: !1237, line: 1270, type: !1247, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !94)
!1250 = !{!1245}
!1251 = !DILocation(line: 1270, column: 23, scope: !1246, inlinedAt: !1252)
!1252 = !DILocation(line: 3013, column: 67, scope: !1236)
!1253 = !DILocalVariable(name: "self", scope: !1254, file: !789, line: 222, type: !663, align: 8)
!1254 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h7dbce0025185c227E", scope: !73, file: !789, line: 222, type: !1255, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !94, declaration: !1257, retainedNodes: !1258)
!1255 = !DISubroutineType(types: !1256)
!1256 = !{!835, !818}
!1257 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h7dbce0025185c227E", scope: !73, file: !789, line: 222, type: !1255, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !94)
!1258 = !{!1253}
!1259 = !DILocation(line: 222, column: 16, scope: !1254, inlinedAt: !1260)
!1260 = !DILocation(line: 1273, column: 18, scope: !1246, inlinedAt: !1252)
!1261 = !DILocalVariable(name: "self", scope: !1262, file: !841, line: 106, type: !77, align: 8)
!1262 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h226da11bd9d89866E", scope: !77, file: !841, line: 106, type: !870, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !872, retainedNodes: !1263)
!1263 = !{!1261}
!1264 = !DILocation(line: 106, column: 25, scope: !1262, inlinedAt: !1265)
!1265 = !DILocation(line: 223, column: 18, scope: !1254, inlinedAt: !1260)
!1266 = !DILocation(line: 223, column: 9, scope: !1254, inlinedAt: !1260)
!1267 = !DILocalVariable(name: "self", arg: 1, scope: !1268, file: !832, line: 325, type: !82)
!1268 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !1269)
!1269 = !{!1267}
!1270 = !DILocation(line: 325, column: 25, scope: !1268, inlinedAt: !1271)
!1271 = !DILocation(line: 107, column: 22, scope: !1262, inlinedAt: !1265)
!1272 = !DILocation(line: 326, column: 9, scope: !1268, inlinedAt: !1271)
!1273 = !DILocalVariable(name: "data", arg: 1, scope: !1274, file: !430, line: 773, type: !835)
!1274 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h2c9d291047acf21aE", scope: !79, file: !430, line: 773, type: !1275, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1277)
!1275 = !DISubroutineType(types: !1276)
!1276 = !{!1148, !835, !9}
!1277 = !{!1273, !1278}
!1278 = !DILocalVariable(name: "len", arg: 2, scope: !1274, file: !430, line: 773, type: !9)
!1279 = !DILocation(line: 773, column: 42, scope: !1274, inlinedAt: !1280)
!1280 = !DILocation(line: 3013, column: 32, scope: !1236)
!1281 = !DILocalVariable(name: "self", arg: 1, scope: !1282, file: !995, line: 58, type: !835)
!1282 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcc174100523ba780E", scope: !996, file: !995, line: 58, type: !1283, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !446, retainedNodes: !1286)
!1283 = !DISubroutineType(types: !1284)
!1284 = !{!1285, !835}
!1285 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!1286 = !{!1281}
!1287 = !DILocation(line: 58, column: 26, scope: !1282, inlinedAt: !1288)
!1288 = !DILocation(line: 774, column: 29, scope: !1274, inlinedAt: !1280)
!1289 = !DILocation(line: 3013, column: 81, scope: !1236)
!1290 = !DILocation(line: 773, column: 56, scope: !1274, inlinedAt: !1280)
!1291 = !DILocalVariable(name: "metadata", arg: 2, scope: !1292, file: !455, line: 130, type: !9)
!1292 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h2001b8d1ab211454E", scope: !456, file: !455, line: 128, type: !1293, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1295)
!1293 = !DISubroutineType(types: !1294)
!1294 = !{!1148, !1285, !9}
!1295 = !{!1296, !1291}
!1296 = !DILocalVariable(name: "data_address", arg: 1, scope: !1292, file: !455, line: 129, type: !1285)
!1297 = !DILocation(line: 130, column: 5, scope: !1292, inlinedAt: !1298)
!1298 = !DILocation(line: 774, column: 5, scope: !1274, inlinedAt: !1280)
!1299 = !DILocation(line: 59, column: 9, scope: !1282, inlinedAt: !1288)
!1300 = !DILocation(line: 129, column: 5, scope: !1292, inlinedAt: !1298)
!1301 = !DILocation(line: 135, column: 36, scope: !1292, inlinedAt: !1298)
!1302 = !DILocation(line: 135, column: 14, scope: !1292, inlinedAt: !1298)
!1303 = !DILocation(line: 3016, column: 6, scope: !1236)
!1304 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17he790bf4bb0bd0c44E", scope: !1306, file: !1305, line: 1227, type: !1308, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !94, retainedNodes: !1311)
!1305 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1306 = !DINamespace(name: "{impl#8}", scope: !1307)
!1307 = !DINamespace(name: "boxed", scope: !65)
!1308 = !DISubroutineType(types: !1309)
!1309 = !{null, !1310}
!1310 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !633, size: 64, align: 64, dwarfAddressSpace: 0)
!1311 = !{!1312, !1313, !1323}
!1312 = !DILocalVariable(name: "self", arg: 1, scope: !1304, file: !1305, line: 1227, type: !1310)
!1313 = !DILocalVariable(name: "ptr", scope: !1314, file: !1305, line: 1230, type: !1315, align: 8)
!1314 = distinct !DILexicalBlock(scope: !1304, file: !1305, line: 1230, column: 9)
!1315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !78, file: !2, size: 128, align: 64, elements: !1316, templateParams: !46, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!1316 = !{!1317, !1321}
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1315, file: !2, baseType: !1318, size: 128, align: 64)
!1318 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !83, file: !2, size: 128, align: 64, elements: !1319, templateParams: !46, identifier: "ea95251820f559e0bdd42ec243da4f79")
!1319 = !{!1320}
!1320 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1318, file: !2, baseType: !433, size: 128, align: 64)
!1321 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1315, file: !2, baseType: !1322, align: 8)
!1322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !89, file: !2, align: 8, elements: !23, templateParams: !46, identifier: "15efd8fb975c51a9da858377d68720a6")
!1323 = !DILocalVariable(name: "layout", scope: !1324, file: !1305, line: 1233, type: !804, align: 8)
!1324 = distinct !DILexicalBlock(scope: !1314, file: !1305, line: 1233, column: 13)
!1325 = !DILocation(line: 1227, column: 13, scope: !1304)
!1326 = !DILocation(line: 1233, column: 17, scope: !1324)
!1327 = !DILocalVariable(name: "self", arg: 1, scope: !1328, file: !894, line: 128, type: !1081)
!1328 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hcdc4fe6a1eff6d20E", scope: !804, file: !894, line: 128, type: !1076, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !1079, retainedNodes: !1329)
!1329 = !{!1327}
!1330 = !DILocation(line: 128, column: 23, scope: !1328, inlinedAt: !1331)
!1331 = !DILocation(line: 1234, column: 23, scope: !1324)
!1332 = !DILocalVariable(name: "self", arg: 1, scope: !1333, file: !832, line: 325, type: !82)
!1333 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !1334)
!1334 = !{!1332}
!1335 = !DILocation(line: 325, column: 25, scope: !1333, inlinedAt: !1336)
!1336 = !DILocation(line: 142, column: 60, scope: !1337, inlinedAt: !1343)
!1337 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h188a5ad1748f4a09E", scope: !1315, file: !841, line: 139, type: !1338, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !845, declaration: !1340, retainedNodes: !1341)
!1338 = !DISubroutineType(types: !1339)
!1339 = !{!77, !1315}
!1340 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h188a5ad1748f4a09E", scope: !1315, file: !841, line: 139, type: !1338, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !845)
!1341 = !{!1342}
!1342 = !DILocalVariable(name: "self", scope: !1337, file: !841, line: 139, type: !1315, align: 8)
!1343 = !DILocation(line: 1235, column: 50, scope: !1324)
!1344 = !DILocalVariable(name: "unique", scope: !1345, file: !832, line: 796, type: !77, align: 8)
!1345 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17he4276207b4e4ecafE", scope: !864, file: !832, line: 796, type: !854, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1346)
!1346 = !{!1344}
!1347 = !DILocation(line: 796, column: 13, scope: !1345, inlinedAt: !1348)
!1348 = !DILocation(line: 1235, column: 35, scope: !1324)
!1349 = !DILocalVariable(name: "self", scope: !1350, file: !841, line: 106, type: !77, align: 8)
!1350 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h226da11bd9d89866E", scope: !77, file: !841, line: 106, type: !870, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !872, retainedNodes: !1351)
!1351 = !{!1349}
!1352 = !DILocation(line: 106, column: 25, scope: !1350, inlinedAt: !1353)
!1353 = !DILocation(line: 799, column: 48, scope: !1345, inlinedAt: !1348)
!1354 = !DILocalVariable(name: "self", arg: 1, scope: !1355, file: !832, line: 325, type: !82)
!1355 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1f35ce0c748d4099E", scope: !82, file: !832, line: 325, type: !833, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !836, retainedNodes: !1356)
!1356 = !{!1354}
!1357 = !DILocation(line: 325, column: 25, scope: !1355, inlinedAt: !1358)
!1358 = !DILocation(line: 107, column: 22, scope: !1350, inlinedAt: !1353)
!1359 = !DILocation(line: 1230, column: 13, scope: !1314)
!1360 = !DILocalVariable(name: "self", scope: !1361, file: !841, line: 106, type: !1315, align: 8)
!1361 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h98f0f671cb73d4d1E", scope: !1315, file: !841, line: 106, type: !1362, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !1364, retainedNodes: !1365)
!1362 = !DISubroutineType(types: !1363)
!1363 = !{!1148, !1315}
!1364 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h98f0f671cb73d4d1E", scope: !1315, file: !841, line: 106, type: !1362, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!1365 = !{!1360}
!1366 = !DILocation(line: 106, column: 25, scope: !1361, inlinedAt: !1367)
!1367 = !DILocation(line: 1233, column: 52, scope: !1314)
!1368 = !DILocation(line: 139, column: 26, scope: !1337, inlinedAt: !1343)
!1369 = !DILocation(line: 1230, column: 19, scope: !1304)
!1370 = !DILocalVariable(name: "self", arg: 1, scope: !1371, file: !832, line: 325, type: !1318)
!1371 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haef12d81e9197139E", scope: !1318, file: !832, line: 325, type: !1372, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !1374, retainedNodes: !1375)
!1372 = !DISubroutineType(types: !1373)
!1373 = !{!1148, !1318}
!1374 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haef12d81e9197139E", scope: !1318, file: !832, line: 325, type: !1372, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!1375 = !{!1370}
!1376 = !DILocation(line: 325, column: 25, scope: !1371, inlinedAt: !1377)
!1377 = !DILocation(line: 107, column: 22, scope: !1361, inlinedAt: !1367)
!1378 = !DILocalVariable(name: "self", arg: 1, scope: !1379, file: !832, line: 448, type: !1318)
!1379 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he29ca20e7306cdf3E", scope: !1318, file: !832, line: 448, type: !1380, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !845, declaration: !1382, retainedNodes: !1383)
!1380 = !DISubroutineType(types: !1381)
!1381 = !{!82, !1318}
!1382 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17he29ca20e7306cdf3E", scope: !1318, file: !832, line: 448, type: !1380, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !845)
!1383 = !{!1378}
!1384 = !DILocation(line: 448, column: 26, scope: !1379, inlinedAt: !1385)
!1385 = !DILocation(line: 142, column: 53, scope: !1337, inlinedAt: !1343)
!1386 = !DILocalVariable(name: "self", arg: 1, scope: !1387, file: !832, line: 325, type: !1318)
!1387 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17haef12d81e9197139E", scope: !1318, file: !832, line: 325, type: !1372, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !1374, retainedNodes: !1388)
!1388 = !{!1386}
!1389 = !DILocation(line: 325, column: 25, scope: !1387, inlinedAt: !1390)
!1390 = !DILocation(line: 450, column: 46, scope: !1379, inlinedAt: !1385)
!1391 = !DILocation(line: 1233, column: 48, scope: !1314)
!1392 = !DILocalVariable(name: "t", arg: 1, scope: !1393, file: !894, line: 197, type: !433)
!1393 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h55aed926722325b0E", scope: !804, file: !894, line: 197, type: !1394, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !1396, retainedNodes: !1397)
!1394 = !DISubroutineType(types: !1395)
!1395 = !{!804, !433}
!1396 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h55aed926722325b0E", scope: !804, file: !894, line: 197, type: !1394, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !46)
!1397 = !{!1392, !1398, !1400}
!1398 = !DILocalVariable(name: "size", scope: !1399, file: !894, line: 199, type: !9, align: 8)
!1399 = distinct !DILexicalBlock(scope: !1393, file: !894, line: 199, column: 9)
!1400 = !DILocalVariable(name: "align", scope: !1399, file: !894, line: 199, type: !9, align: 8)
!1401 = !DILocation(line: 197, column: 50, scope: !1393, inlinedAt: !1402)
!1402 = !DILocation(line: 1233, column: 26, scope: !1314)
!1403 = !DILocalVariable(name: "val", arg: 1, scope: !1404, file: !886, line: 392, type: !433)
!1404 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h4822209eb5f75301E", scope: !887, file: !886, line: 392, type: !1405, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1407)
!1405 = !DISubroutineType(types: !1406)
!1406 = !{!9, !433}
!1407 = !{!1403}
!1408 = !DILocation(line: 392, column: 48, scope: !1404, inlinedAt: !1409)
!1409 = !DILocation(line: 199, column: 39, scope: !1393, inlinedAt: !1402)
!1410 = !DILocalVariable(name: "val", arg: 1, scope: !1411, file: !886, line: 534, type: !433)
!1411 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h5265af984d2e81f2E", scope: !887, file: !886, line: 534, type: !1405, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1412)
!1412 = !{!1410}
!1413 = !DILocation(line: 534, column: 49, scope: !1411, inlinedAt: !1414)
!1414 = !DILocation(line: 199, column: 64, scope: !1393, inlinedAt: !1402)
!1415 = !DILocation(line: 394, column: 14, scope: !1404, inlinedAt: !1409)
!1416 = !DILocation(line: 536, column: 14, scope: !1411, inlinedAt: !1414)
!1417 = !DILocation(line: 199, column: 38, scope: !1393, inlinedAt: !1402)
!1418 = !DILocation(line: 199, column: 14, scope: !1399, inlinedAt: !1402)
!1419 = !DILocalVariable(name: "size", arg: 1, scope: !1420, file: !894, line: 118, type: !9)
!1420 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4a6db0561d2c7be6E", scope: !804, file: !894, line: 118, type: !895, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !897, retainedNodes: !1421)
!1421 = !{!1419, !1422}
!1422 = !DILocalVariable(name: "align", arg: 2, scope: !1420, file: !894, line: 118, type: !9)
!1423 = !DILocation(line: 118, column: 51, scope: !1420, inlinedAt: !1424)
!1424 = !DILocation(line: 201, column: 18, scope: !1399, inlinedAt: !1402)
!1425 = !DILocation(line: 199, column: 20, scope: !1399, inlinedAt: !1402)
!1426 = !DILocation(line: 118, column: 64, scope: !1420, inlinedAt: !1424)
!1427 = !DILocalVariable(name: "align", arg: 1, scope: !1428, file: !904, line: 77, type: !9)
!1428 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hc02fd4499b6308c3E", scope: !810, file: !904, line: 77, type: !905, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, declaration: !907, retainedNodes: !1429)
!1429 = !{!1427}
!1430 = !DILocation(line: 77, column: 39, scope: !1428, inlinedAt: !1431)
!1431 = !DILocation(line: 120, column: 40, scope: !1420, inlinedAt: !1424)
!1432 = !DILocalVariable(name: "align", arg: 1, scope: !1433, file: !904, line: 80, type: !9)
!1433 = !DILexicalBlockFile(scope: !1434, file: !904, discriminator: 0)
!1434 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !915, file: !914, line: 2507, type: !917, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1435)
!1435 = !{!1432}
!1436 = !DILocation(line: 80, column: 13, scope: !1433, inlinedAt: !1437)
!1437 = !DILocation(line: 2519, column: 13, scope: !1438, inlinedAt: !1431)
!1438 = !DILexicalBlockFile(scope: !1428, file: !914, discriminator: 0)
!1439 = !DILocalVariable(name: "self", arg: 1, scope: !1440, file: !925, line: 1267, type: !9)
!1440 = !DILexicalBlockFile(scope: !1441, file: !925, discriminator: 0)
!1441 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !928, file: !927, line: 2169, type: !930, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1442)
!1442 = !{!1439}
!1443 = !DILocation(line: 1267, column: 5, scope: !1440, inlinedAt: !1444)
!1444 = !DILocation(line: 82, column: 41, scope: !1433, inlinedAt: !1437)
!1445 = !DILocalVariable(name: "self", arg: 1, scope: !1446, file: !925, line: 1267, type: !9)
!1446 = !DILexicalBlockFile(scope: !1447, file: !925, discriminator: 0)
!1447 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !928, file: !927, line: 106, type: !938, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !23, retainedNodes: !1448)
!1448 = !{!1445}
!1449 = !DILocation(line: 1267, column: 5, scope: !1446, inlinedAt: !1450)
!1450 = !DILocation(line: 2170, column: 18, scope: !1441, inlinedAt: !1444)
!1451 = !DILocation(line: 120, column: 18, scope: !1420, inlinedAt: !1424)
!1452 = !DILocation(line: 129, column: 9, scope: !1328, inlinedAt: !1331)
!1453 = !DILocation(line: 1234, column: 16, scope: !1324)
!1454 = !DILocation(line: 1234, column: 13, scope: !1324)
!1455 = !DILocation(line: 450, column: 41, scope: !1379, inlinedAt: !1385)
!1456 = !DILocalVariable(name: "ptr", arg: 1, scope: !1457, file: !832, line: 197, type: !835)
!1457 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !978, retainedNodes: !1458)
!1458 = !{!1456}
!1459 = !DILocation(line: 197, column: 39, scope: !1457, inlinedAt: !1460)
!1460 = !DILocation(line: 450, column: 18, scope: !1379, inlinedAt: !1385)
!1461 = !DILocalVariable(name: "ptr", arg: 1, scope: !1462, file: !832, line: 200, type: !835)
!1462 = !DILexicalBlockFile(scope: !1463, file: !832, discriminator: 0)
!1463 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1825ece6976e43b9E", scope: !985, file: !914, line: 2507, type: !987, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1464)
!1464 = !{!1461}
!1465 = !DILocation(line: 200, column: 13, scope: !1462, inlinedAt: !1466)
!1466 = !DILocation(line: 2519, column: 13, scope: !1467, inlinedAt: !1460)
!1467 = !DILexicalBlockFile(scope: !1457, file: !914, discriminator: 0)
!1468 = !DILocalVariable(name: "self", arg: 1, scope: !1469, file: !995, line: 34, type: !835)
!1469 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd913b6baa696c574E", scope: !996, file: !995, line: 34, type: !998, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1470)
!1470 = !{!1468}
!1471 = !DILocation(line: 34, column: 26, scope: !1469, inlinedAt: !1472)
!1472 = !DILocation(line: 200, column: 138, scope: !1462, inlinedAt: !1466)
!1473 = !DILocation(line: 201, column: 13, scope: !1457, inlinedAt: !1460)
!1474 = !DILocation(line: 326, column: 9, scope: !1333, inlinedAt: !1336)
!1475 = !DILocalVariable(name: "ptr", arg: 1, scope: !1476, file: !841, line: 88, type: !835)
!1476 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h37f92599cc221f9dE", scope: !77, file: !841, line: 88, type: !1007, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !1009, retainedNodes: !1477)
!1477 = !{!1475}
!1478 = !DILocation(line: 88, column: 39, scope: !1476, inlinedAt: !1479)
!1479 = !DILocation(line: 142, column: 18, scope: !1337, inlinedAt: !1343)
!1480 = !DILocalVariable(name: "ptr", arg: 1, scope: !1481, file: !832, line: 197, type: !835)
!1481 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !978, retainedNodes: !1482)
!1482 = !{!1480}
!1483 = !DILocation(line: 197, column: 39, scope: !1481, inlinedAt: !1484)
!1484 = !DILocation(line: 90, column: 36, scope: !1476, inlinedAt: !1479)
!1485 = !DILocalVariable(name: "ptr", arg: 1, scope: !1486, file: !832, line: 200, type: !835)
!1486 = !DILexicalBlockFile(scope: !1487, file: !832, discriminator: 0)
!1487 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1825ece6976e43b9E", scope: !985, file: !914, line: 2507, type: !987, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1488)
!1488 = !{!1485}
!1489 = !DILocation(line: 200, column: 13, scope: !1486, inlinedAt: !1490)
!1490 = !DILocation(line: 2519, column: 13, scope: !1491, inlinedAt: !1484)
!1491 = !DILexicalBlockFile(scope: !1481, file: !914, discriminator: 0)
!1492 = !DILocalVariable(name: "self", arg: 1, scope: !1493, file: !995, line: 34, type: !835)
!1493 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd913b6baa696c574E", scope: !996, file: !995, line: 34, type: !998, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1494)
!1494 = !{!1492}
!1495 = !DILocation(line: 34, column: 26, scope: !1493, inlinedAt: !1496)
!1496 = !DILocation(line: 200, column: 138, scope: !1486, inlinedAt: !1490)
!1497 = !DILocation(line: 201, column: 13, scope: !1481, inlinedAt: !1484)
!1498 = !DILocation(line: 326, column: 9, scope: !1355, inlinedAt: !1358)
!1499 = !DILocalVariable(name: "ptr", arg: 1, scope: !1500, file: !832, line: 197, type: !835)
!1500 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7b36f3eff8c87058E", scope: !82, file: !832, line: 197, type: !976, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, declaration: !978, retainedNodes: !1501)
!1501 = !{!1499}
!1502 = !DILocation(line: 197, column: 39, scope: !1500, inlinedAt: !1503)
!1503 = !DILocation(line: 799, column: 18, scope: !1345, inlinedAt: !1348)
!1504 = !DILocalVariable(name: "ptr", arg: 1, scope: !1505, file: !832, line: 200, type: !835)
!1505 = !DILexicalBlockFile(scope: !1506, file: !832, discriminator: 0)
!1506 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1825ece6976e43b9E", scope: !985, file: !914, line: 2507, type: !987, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1507)
!1507 = !{!1504}
!1508 = !DILocation(line: 200, column: 13, scope: !1505, inlinedAt: !1509)
!1509 = !DILocation(line: 2519, column: 13, scope: !1510, inlinedAt: !1503)
!1510 = !DILexicalBlockFile(scope: !1500, file: !914, discriminator: 0)
!1511 = !DILocalVariable(name: "self", arg: 1, scope: !1512, file: !995, line: 34, type: !835)
!1512 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd913b6baa696c574E", scope: !996, file: !995, line: 34, type: !998, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !46, retainedNodes: !1513)
!1513 = !{!1511}
!1514 = !DILocation(line: 34, column: 26, scope: !1512, inlinedAt: !1515)
!1515 = !DILocation(line: 200, column: 138, scope: !1505, inlinedAt: !1509)
!1516 = !DILocation(line: 201, column: 13, scope: !1500, inlinedAt: !1503)
!1517 = !DILocation(line: 1235, column: 17, scope: !1324)
!1518 = !DILocation(line: 1238, column: 6, scope: !1304)
!1519 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h2c149d968abae37dE", scope: !1520, file: !789, line: 493, type: !1521, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !94, retainedNodes: !1524)
!1520 = !DINamespace(name: "{impl#3}", scope: !74)
!1521 = !DISubroutineType(types: !1522)
!1522 = !{null, !1523}
!1523 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !73, size: 64, align: 64, dwarfAddressSpace: 0)
!1524 = !{!1525, !1526, !1528}
!1525 = !DILocalVariable(name: "self", arg: 1, scope: !1519, file: !789, line: 493, type: !1523)
!1526 = !DILocalVariable(name: "ptr", scope: !1527, file: !789, line: 494, type: !82, align: 8)
!1527 = distinct !DILexicalBlock(scope: !1519, file: !789, line: 494, column: 60)
!1528 = !DILocalVariable(name: "layout", scope: !1527, file: !789, line: 494, type: !804, align: 8)
!1529 = !DILocation(line: 493, column: 13, scope: !1519)
!1530 = !DILocation(line: 494, column: 38, scope: !1527)
!1531 = !DILocation(line: 494, column: 16, scope: !1527)
!1532 = !{i64 0, i64 -9223372036854775807}
!1533 = !DILocation(line: 494, column: 22, scope: !1527)
!1534 = !DILocation(line: 494, column: 27, scope: !1527)
!1535 = !DILocation(line: 495, column: 22, scope: !1527)
!1536 = !DILocation(line: 494, column: 9, scope: !1519)
!1537 = !DILocation(line: 497, column: 6, scope: !1519)
!1538 = distinct !DISubprogram(name: "main", linkageName: "_ZN13diff_fn_cargo4main17h13e05b15a2828563E", scope: !1540, file: !1539, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !103, templateParams: !23, retainedNodes: !1541)
!1539 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "5b002893629a496675d4159373b44da6")
!1540 = !DINamespace(name: "diff_fn_cargo", scope: null)
!1541 = !{!1542, !1544}
!1542 = !DILocalVariable(name: "rust_str", scope: !1543, file: !1539, line: 10, type: !630, align: 8)
!1543 = distinct !DILexicalBlock(scope: !1538, file: !1539, line: 10, column: 5)
!1544 = !DILocalVariable(name: "c_str", scope: !1545, file: !1539, line: 13, type: !1546, align: 8)
!1545 = distinct !DILexicalBlock(scope: !1543, file: !1539, line: 13, column: 9)
!1546 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !355, size: 64, align: 64, dwarfAddressSpace: 0)
!1547 = !DILocation(line: 10, column: 9, scope: !1543)
!1548 = !DILocation(line: 10, column: 20, scope: !1538)
!1549 = !DILocation(line: 13, column: 36, scope: !1543)
!1550 = !DILocation(line: 17, column: 1, scope: !1538)
!1551 = !DILocation(line: 13, column: 21, scope: !1543)
!1552 = !DILocation(line: 13, column: 13, scope: !1545)
!1553 = !DILocation(line: 14, column: 24, scope: !1545)
!1554 = !DILocalVariable(name: "x", arg: 1, scope: !1555, file: !1556, line: 96, type: !299)
!1555 = distinct !DISubprogram(name: "new_display<&str>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17hf771adcac75ba062E", scope: !547, file: !1556, line: 96, type: !1557, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !782, declaration: !1559, retainedNodes: !1560)
!1556 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1557 = !DISubroutineType(types: !1558)
!1558 = !{!547, !299}
!1559 = !DISubprogram(name: "new_display<&str>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17hf771adcac75ba062E", scope: !547, file: !1556, line: 96, type: !1557, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !782)
!1560 = !{!1554}
!1561 = !DILocation(line: 96, column: 40, scope: !1555, inlinedAt: !1562)
!1562 = distinct !DILocation(line: 14, column: 9, scope: !1545)
!1563 = !DILocalVariable(name: "x", arg: 1, scope: !1564, file: !1556, line: 83, type: !299)
!1564 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN4core3fmt2rt8Argument3new17h768d0ee284adff44E", scope: !547, file: !1556, line: 83, type: !1565, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !103, templateParams: !782, declaration: !1568, retainedNodes: !1569)
!1565 = !DISubroutineType(types: !1566)
!1566 = !{!547, !299, !1567}
!1567 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&&str, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !280, size: 64, align: 64, dwarfAddressSpace: 0)
!1568 = !DISubprogram(name: "new<&str>", linkageName: "_ZN4core3fmt2rt8Argument3new17h768d0ee284adff44E", scope: !547, file: !1556, line: 83, type: !1565, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !782)
!1569 = !{!1563, !1570}
!1570 = !DILocalVariable(name: "f", arg: 2, scope: !1564, file: !1556, line: 83, type: !1567)
!1571 = !DILocation(line: 83, column: 19, scope: !1564, inlinedAt: !1572)
!1572 = distinct !DILocation(line: 97, column: 9, scope: !1555, inlinedAt: !1562)
!1573 = !DILocation(line: 97, column: 22, scope: !1555, inlinedAt: !1562)
!1574 = !DILocation(line: 83, column: 29, scope: !1564, inlinedAt: !1572)
!1575 = !DILocation(line: 92, column: 18, scope: !1564, inlinedAt: !1572)
!1576 = !DILocation(line: 98, column: 6, scope: !1555, inlinedAt: !1562)
!1577 = !DILocation(line: 14, column: 9, scope: !1545)
!1578 = !DILocation(line: 15, column: 9, scope: !1545)
!1579 = !DILocation(line: 17, column: 2, scope: !1538)
!1580 = !DILocation(line: 9, column: 1, scope: !1538)
