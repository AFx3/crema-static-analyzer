; ModuleID = '/tmp/project/target/debug/deps/cstr_cargo-6d397e4115a152c0.ll'
source_filename = "4nasa9z5ambfh9hq"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::ffi::c_str::NulError" = type { %"alloc::vec::Vec<u8>", i64 }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok" = type { [1 x i64], { ptr, i64 } }
%"core::marker::PhantomData<u8>" = type {}
%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }
%"core::marker::PhantomData<[u8]>" = type {}
%"alloc::alloc::Global" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"alloc::borrow::Cow<'_, str>::Borrowed" = type { [1 x i64], { ptr, i64 } }
%"alloc::borrow::Cow<'_, str>" = type { ptr, [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8625306d68929b05E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hcb9b25a828559e9cE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_d65ebdf8306dd67fb4f343077c936b28 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"ciao" }>, align 1
@alloc_91116b45b7d4227e843436099aefbd88 = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"nisba" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_015b730b9d6eef8919c63eda5a3c9492 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00&\00\00\00)\00\00\00" }>, align 8
@alloc_0bbb496b83fb485b04d63c894cb7d8f9 = private unnamed_addr constant <{ [23 x i8] }> <{ [23 x i8] c"Stringa vista in Rust: " }>, align 1
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_25ed1d066fcda7cdd93015c7f5e486d1 = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_0bbb496b83fb485b04d63c894cb7d8f9, [8 x i8] c"\17\00\00\00\00\00\00\00", ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2eb73c7137444960E(ptr %f) unnamed_addr #0 !dbg !157 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !178
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !178
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !164, metadata !DIExpression()), !dbg !180
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !165, metadata !DIExpression()), !dbg !181
  call void @_ZN4core3ops8function6FnOnce9call_once17hd2820b987ad298deE(ptr %f), !dbg !182
  call void asm sideeffect "", "~{memory}"(), !dbg !183, !srcloc !184
  ret void, !dbg !185
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h8cf98d67d3a98975E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !186 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E"(ptr align 8 %_1) unnamed_addr #2 !dbg !208 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !214, metadata !DIExpression(DW_OP_deref)), !dbg !215
  %_4 = load ptr, ptr %_1, align 8, !dbg !216, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2eb73c7137444960E(ptr %_4), !dbg !217
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h32ccef046a02d066E"(), !dbg !217
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !236
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !238, metadata !DIExpression()), !dbg !247
  %_0 = zext i8 %self to i32, !dbg !249
  ret i32 %_0, !dbg !250
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E(ptr %ptr) unnamed_addr #2 !dbg !251 {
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
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !269, metadata !DIExpression()), !dbg !272
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !273, metadata !DIExpression()), !dbg !284
  %len = call i64 @_ZN4core3ffi5c_str4CStr8from_ptr9strlen_rt17h370cae52b10f9b5dE(ptr %ptr), !dbg !286
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !270, metadata !DIExpression()), !dbg !287
  store ptr %ptr, ptr %data.dbg.spill, align 8, !dbg !288
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !289, metadata !DIExpression()), !dbg !303
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !305, metadata !DIExpression()), !dbg !316
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !318, metadata !DIExpression()), !dbg !325
  %len1 = add i64 %len, 1, !dbg !327
  store i64 %len1, ptr %len.dbg.spill2, align 8, !dbg !327
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !302, metadata !DIExpression()), !dbg !328
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !315, metadata !DIExpression()), !dbg !329
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !330, metadata !DIExpression()), !dbg !338
  store ptr %ptr, ptr %data_address.dbg.spill, align 8, !dbg !340
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !341
  store ptr %ptr, ptr %_9, align 8, !dbg !342
  %0 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !342
  store i64 %len1, ptr %0, align 8, !dbg !342
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !343
  %2 = load ptr, ptr %1, align 8, !dbg !343, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !343
  %4 = load i64, ptr %3, align 8, !dbg !343, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !343
  store ptr %2, ptr %5, align 8, !dbg !343
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !343
  store i64 %4, ptr %6, align 8, !dbg !343
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !343
  %bytes.0 = load ptr, ptr %7, align 8, !dbg !343, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !343
  %bytes.1 = load i64, ptr %8, align 8, !dbg !343, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 0, !dbg !343
  store ptr %bytes.0, ptr %9, align 8, !dbg !343
  %10 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 1, !dbg !343
  store i64 %bytes.1, ptr %10, align 8, !dbg !343
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !344, metadata !DIExpression()), !dbg !350
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !352, metadata !DIExpression()), !dbg !357
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !359, metadata !DIExpression()), !dbg !367
  %11 = insertvalue { ptr, i64 } poison, ptr %bytes.0, 0, !dbg !369
  %12 = insertvalue { ptr, i64 } %11, i64 %bytes.1, 1, !dbg !369
  ret { ptr, i64 } %12, !dbg !369
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !370 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !500
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !499, metadata !DIExpression()), !dbg !501
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !502
  br i1 %_4, label %bb1, label %bb2, !dbg !502

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !503
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !504
  %4 = zext i1 %_7 to i8, !dbg !502
  store i8 %4, ptr %_3, align 1, !dbg !502
  br label %bb3, !dbg !502

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !502
  br label %bb3, !dbg !502

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !502, !range !505, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !502
  br i1 %6, label %bb4, label %bb5, !dbg !502

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !506
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !507
  store ptr %pieces.0, ptr %7, align 8, !dbg !507
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !507
  store i64 %pieces.1, ptr %8, align 8, !dbg !507
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !507
  %10 = load ptr, ptr %9, align 8, !dbg !507, !align !508, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !507
  %12 = load i64, ptr %11, align 8, !dbg !507
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !507
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !507
  store ptr %10, ptr %14, align 8, !dbg !507
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !507
  store i64 %12, ptr %15, align 8, !dbg !507
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !507
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !507
  store ptr %args.0, ptr %17, align 8, !dbg !507
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !507
  store i64 %args.1, ptr %18, align 8, !dbg !507
  ret void, !dbg !509

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !510
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !510
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !510
  store i64 1, ptr %20, align 8, !dbg !510
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !511, metadata !DIExpression()), !dbg !517
  store ptr null, ptr %_16, align 8, !dbg !521
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !522
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !522
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !522
  store i64 1, ptr %22, align 8, !dbg !522
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !522
  %24 = load ptr, ptr %23, align 8, !dbg !522, !align !508, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !522
  %26 = load i64, ptr %25, align 8, !dbg !522
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !522
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !522
  store ptr %24, ptr %28, align 8, !dbg !522
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !522
  store i64 %26, ptr %29, align 8, !dbg !522
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !522
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !522
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !522
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !522
  store i64 0, ptr %32, align 8, !dbg !522
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !523
  unreachable, !dbg !523
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hcb9b25a828559e9cE"(ptr %_1) unnamed_addr #2 !dbg !524 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !534, metadata !DIExpression()), !dbg !538
  %0 = load ptr, ptr %_1, align 8, !dbg !538, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hdbf60757cdc264edE(ptr %0), !dbg !538
  ret i32 %_0, !dbg !538
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hd2820b987ad298deE(ptr %_1) unnamed_addr #2 !dbg !539 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !541, metadata !DIExpression()), !dbg !545
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !542, metadata !DIExpression()), !dbg !545
  call void %_1(), !dbg !545
  ret void, !dbg !545
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hdbf60757cdc264edE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !546 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !550, metadata !DIExpression()), !dbg !552
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !551, metadata !DIExpression()), !dbg !552
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !552

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !552, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !552
  %4 = load i32, ptr %3, align 8, !dbg !552, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !552
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !552
  resume { ptr, i32 } %6, !dbg !552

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
  ret i32 %_0, !dbg !552
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h25a6b3f1c28a514cE"(ptr align 8 %_1) unnamed_addr #1 !dbg !553 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !562, metadata !DIExpression()), !dbg !565
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE"(ptr align 8 %_1), !dbg !565
  ret void, !dbg !565
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !566 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !571, metadata !DIExpression()), !dbg !574
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44514aca75d5881aE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !574

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !574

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E"(ptr align 8 %_1), !dbg !574
  ret void, !dbg !574

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !574
  unreachable, !dbg !574

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !574, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !574
  %11 = load i32, ptr %10, align 8, !dbg !574, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !574
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !574
  resume { ptr, i32 } %13, !dbg !574
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hab50e57d6927a4b7E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !575 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !587, metadata !DIExpression()), !dbg !590
  invoke void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17he9470f9a49249e0dE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !590

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h1c9c9a81b908475cE"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !590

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
  call void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h1c9c9a81b908475cE"(ptr align 8 %_1), !dbg !590
  ret void, !dbg !590

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !590
  unreachable, !dbg !590

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !590, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !590
  %11 = load i32, ptr %10, align 8, !dbg !590, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !590
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !590
  resume { ptr, i32 } %13, !dbg !590
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE"(ptr align 8 %_1) unnamed_addr #1 !dbg !591 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !596, metadata !DIExpression()), !dbg !599
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE"(ptr align 8 %_1), !dbg !599
  ret void, !dbg !599
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE"(ptr align 8 %_1) unnamed_addr #1 !dbg !600 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !621, metadata !DIExpression()), !dbg !624
  %0 = load ptr, ptr %_1, align 8, !dbg !624, !noundef !23
  %1 = ptrtoint ptr %0 to i64, !dbg !624
  %2 = icmp eq i64 %1, 0, !dbg !624
  %_2 = select i1 %2, i64 0, i64 1, !dbg !624
  %3 = icmp eq i64 %_2, 0, !dbg !624
  br i1 %3, label %bb1, label %bb2, !dbg !624

bb1:                                              ; preds = %bb2, %start
  ret void, !dbg !624

bb2:                                              ; preds = %start
  call void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h25a6b3f1c28a514cE"(ptr align 8 %_1), !dbg !624
  br label %bb1, !dbg !624
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E"(ptr align 8 %_1) unnamed_addr #1 !dbg !625 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !630, metadata !DIExpression()), !dbg !633
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h59b29fe10420b00fE"(ptr align 8 %_1), !dbg !633
  ret void, !dbg !633
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h1c9c9a81b908475cE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !634 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !642
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 0, !dbg !642
  %_6.0 = load ptr, ptr %1, align 8, !dbg !642, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_1, i32 0, i32 1, !dbg !642
  %_6.1 = load i64, ptr %2, align 8, !dbg !642, !noundef !23
  br label %bb3, !dbg !642

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h948afa8a68c05c4dE"(ptr align 8 %_1), !dbg !642
  ret void, !dbg !642

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h948afa8a68c05c4dE"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !642

terminate:                                        ; preds = %bb4
  %3 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !642
  unreachable, !dbg !642

bb1:                                              ; preds = %bb4
  %6 = load ptr, ptr %0, align 8, !dbg !642, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !642
  %8 = load i32, ptr %7, align 8, !dbg !642, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !642
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !642
  resume { ptr, i32 } %10, !dbg !642
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8625306d68929b05E"(ptr align 8 %_1) unnamed_addr #2 !dbg !643 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !647, metadata !DIExpression()), !dbg !650
  ret void, !dbg !650
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE"(ptr align 8 %self, ptr align 1 %msg.0, i64 %msg.1, ptr align 8 %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !651 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %msg.dbg.spill = alloca { ptr, i64 }, align 8
  %e = alloca %"alloc::ffi::c_str::NulError", align 8
  call void @llvm.dbg.declare(metadata ptr %self, metadata !680, metadata !DIExpression()), !dbg !686
  %2 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 0
  store ptr %msg.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %msg.dbg.spill, i32 0, i32 1
  store i64 %msg.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %msg.dbg.spill, metadata !681, metadata !DIExpression()), !dbg !687
  call void @llvm.dbg.declare(metadata ptr %e, metadata !684, metadata !DIExpression()), !dbg !688
  %4 = load ptr, ptr %self, align 8, !dbg !689, !noundef !23
  %5 = ptrtoint ptr %4 to i64, !dbg !689
  %6 = icmp eq i64 %5, 0, !dbg !689
  %_3 = select i1 %6, i64 0, i64 1, !dbg !689
  %7 = icmp eq i64 %_3, 0, !dbg !690
  br i1 %7, label %bb3, label %bb1, !dbg !690

bb3:                                              ; preds = %start
  %8 = getelementptr inbounds %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>::Ok", ptr %self, i32 0, i32 1, !dbg !691
  %9 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 0, !dbg !691
  %t.0 = load ptr, ptr %9, align 8, !dbg !691, !nonnull !23, !align !692, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %8, i32 0, i32 1, !dbg !691
  %t.1 = load i64, ptr %10, align 8, !dbg !691, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !691
  store ptr %t.0, ptr %11, align 8, !dbg !691
  %12 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !691
  store i64 %t.1, ptr %12, align 8, !dbg !691
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !682, metadata !DIExpression()), !dbg !693
  %13 = insertvalue { ptr, i64 } poison, ptr %t.0, 0, !dbg !694
  %14 = insertvalue { ptr, i64 } %13, i64 %t.1, 1, !dbg !694
  ret { ptr, i64 } %14, !dbg !694

bb1:                                              ; preds = %start
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %e, ptr align 8 %self, i64 32, i1 false), !dbg !695
  invoke void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1 %msg.0, i64 %msg.1, ptr align 1 %e, ptr align 8 @vtable.1, ptr align 8 %0) #10
          to label %unreachable unwind label %cleanup, !dbg !696

bb4:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE"(ptr align 8 %e) #11
          to label %bb5 unwind label %terminate, !dbg !697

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
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !698
  unreachable, !dbg !698

bb5:                                              ; preds = %bb4
  %23 = load ptr, ptr %1, align 8, !dbg !698, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !698
  %25 = load i32, ptr %24, align 8, !dbg !698, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !698
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !698
  resume { ptr, i32 } %27, !dbg !698

bb2:                                              ; No predecessors!
  unreachable, !dbg !689
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h32ccef046a02d066E"() unnamed_addr #2 !dbg !699 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !704, metadata !DIExpression()), !dbg !706
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !705, metadata !DIExpression()), !dbg !706
  ret i8 0, !dbg !707
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Debug$GT$3fmt17hf80a9b0967fff266E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !dbg !708 {
start:
  %v.dbg.spill = alloca { ptr, i64 }, align 8
  %data_address.dbg.spill = alloca ptr, align 8
  %len.dbg.spill = alloca i64, align 8
  %data.dbg.spill = alloca ptr, align 8
  %self.dbg.spill5 = alloca ptr, align 8
  %self.dbg.spill3 = alloca %"core::marker::PhantomData<u8>", align 1
  %f.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill2 = alloca ptr, align 8
  %self.ref0.dbg.spill1 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_14 = alloca { ptr, i64 }, align 8
  %_13 = alloca %"core::ptr::metadata::PtrRepr<[u8]>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !715, metadata !DIExpression()), !dbg !717
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !718, metadata !DIExpression()), !dbg !724
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !726, metadata !DIExpression()), !dbg !734
  %1 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %1, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !736, metadata !DIExpression()), !dbg !742
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %2, ptr %self.ref0.dbg.spill2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !744, metadata !DIExpression()), !dbg !753
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !716, metadata !DIExpression()), !dbg !755
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !756, metadata !DIExpression()), !dbg !763
  %self4 = load ptr, ptr %self, align 8, !dbg !765, !nonnull !23, !noundef !23
  store ptr %self4, ptr %self.dbg.spill5, align 8, !dbg !765
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !756, metadata !DIExpression()), !dbg !763
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !766, metadata !DIExpression()), !dbg !773
  store ptr %self4, ptr %data.dbg.spill, align 8, !dbg !775
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !776, metadata !DIExpression()), !dbg !780
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !782, metadata !DIExpression()), !dbg !786
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !788, metadata !DIExpression()), !dbg !791
  %3 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !793
  %len = load i64, ptr %3, align 8, !dbg !793, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !793
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !779, metadata !DIExpression()), !dbg !794
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !785, metadata !DIExpression()), !dbg !795
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !796, metadata !DIExpression()), !dbg !800
  store ptr %self4, ptr %data_address.dbg.spill, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !799, metadata !DIExpression()), !dbg !803
  store ptr %self4, ptr %_14, align 8, !dbg !804
  %4 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !804
  store i64 %len, ptr %4, align 8, !dbg !804
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !805
  %6 = load ptr, ptr %5, align 8, !dbg !805, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !805
  %8 = load i64, ptr %7, align 8, !dbg !805, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !805
  store ptr %6, ptr %9, align 8, !dbg !805
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !805
  store i64 %8, ptr %10, align 8, !dbg !805
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !805
  %v.0 = load ptr, ptr %11, align 8, !dbg !805, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !805
  %v.1 = load i64, ptr %12, align 8, !dbg !805, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 0, !dbg !805
  store ptr %v.0, ptr %13, align 8, !dbg !805
  %14 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 1, !dbg !805
  store i64 %v.1, ptr %14, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !806, metadata !DIExpression()), !dbg !814
  %_0 = call zeroext i1 @"_ZN40_$LT$str$u20$as$u20$core..fmt..Debug$GT$3fmt17h3b5ee477b7c6e0c7E"(ptr align 1 %v.0, i64 %v.1, ptr align 8 %f), !dbg !816
  ret i1 %_0, !dbg !817
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1) unnamed_addr #1 !dbg !818 {
start:
  %t.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0
  store ptr %t.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1
  store i64 %t.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !826, metadata !DIExpression()), !dbg !827
  call void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_0, ptr align 1 %t.0, i64 %t.1), !dbg !828
  ret void, !dbg !829
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E(ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !830 {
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
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !837, metadata !DIExpression()), !dbg !864
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !872, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !885, metadata !DIExpression()), !dbg !894
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !894
  store ptr %self.0, ptr %0, align 8, !dbg !894
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !894
  store i64 %self.1, ptr %1, align 8, !dbg !894
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !836, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !897, metadata !DIExpression()), !dbg !910
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !912, metadata !DIExpression()), !dbg !919
  call void @llvm.dbg.declare(metadata ptr %this, metadata !903, metadata !DIExpression()), !dbg !921
  store ptr %this, ptr %self.ref0.dbg.spill, align 8, !dbg !894
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !922, metadata !DIExpression()), !dbg !931
  store ptr %this, ptr %src.ref0.dbg.spill, align 8, !dbg !894
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !933, metadata !DIExpression()), !dbg !939
  store ptr %self, ptr %self.ref0.dbg.spill2, align 8, !dbg !894
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !941, metadata !DIExpression()), !dbg !952
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !964, metadata !DIExpression()), !dbg !970
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !855, metadata !DIExpression()), !dbg !972
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !973, metadata !DIExpression()), !dbg !979
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !988, metadata !DIExpression()), !dbg !991
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !993, metadata !DIExpression()), !dbg !999
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !855, metadata !DIExpression()), !dbg !972
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !988, metadata !DIExpression()), !dbg !991
  %2 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !1001
  store ptr %self.0, ptr %2, align 8, !dbg !1001
  %3 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !1001
  store i64 %self.1, ptr %3, align 8, !dbg !1001
  %4 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 0, !dbg !1002
  %b.0 = load ptr, ptr %4, align 8, !dbg !1002, !nonnull !23, !align !692, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %this, i32 0, i32 1, !dbg !1002
  %b.1 = load i64, ptr %5, align 8, !dbg !1002, !noundef !23
  %6 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 0, !dbg !1002
  store ptr %b.0, ptr %6, align 8, !dbg !1002
  %7 = getelementptr inbounds { ptr, i64 }, ptr %b.dbg.spill, i32 0, i32 1, !dbg !1002
  store i64 %b.1, ptr %7, align 8, !dbg !1002
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !870, metadata !DIExpression()), !dbg !1003
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !854, metadata !DIExpression()), !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !882, metadata !DIExpression()), !dbg !1005
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !962, metadata !DIExpression()), !dbg !1006
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1007, metadata !DIExpression()), !dbg !1013
  %8 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1014
  store ptr %b.0, ptr %8, align 8, !dbg !1014
  %9 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1014
  store i64 %b.1, ptr %9, align 8, !dbg !1014
  %10 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !953
  %self.04 = load ptr, ptr %10, align 8, !dbg !953, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !953
  %self.15 = load i64, ptr %11, align 8, !dbg !953, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 0, !dbg !953
  store ptr %self.04, ptr %12, align 8, !dbg !953
  %13 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill6, i32 0, i32 1, !dbg !953
  store i64 %self.15, ptr %13, align 8, !dbg !953
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !964, metadata !DIExpression()), !dbg !970
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1015, metadata !DIExpression()), !dbg !1018
  %14 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 0, !dbg !1020
  store ptr %self.04, ptr %14, align 8, !dbg !1020
  %15 = getelementptr inbounds { ptr, i64 }, ptr %reference.dbg.spill, i32 0, i32 1, !dbg !1020
  store i64 %self.15, ptr %15, align 8, !dbg !1020
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !986, metadata !DIExpression()), !dbg !1021
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1022, metadata !DIExpression()), !dbg !1028
  %16 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1030
  store ptr %self.04, ptr %16, align 8, !dbg !1030
  %17 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1030
  store i64 %self.15, ptr %17, align 8, !dbg !1030
  %18 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 0, !dbg !1031
  %_13.0 = load ptr, ptr %18, align 8, !dbg !1031, !noundef !23
  %19 = getelementptr inbounds { ptr, i64 }, ptr %leaked, i32 0, i32 1, !dbg !1031
  %_13.1 = load i64, ptr %19, align 8, !dbg !1031, !noundef !23
  ret ptr %_13.0, !dbg !1032
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1033 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1064, metadata !DIExpression()), !dbg !1071
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1069, metadata !DIExpression()), !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1073, metadata !DIExpression()), !dbg !1076
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1086, metadata !DIExpression()), !dbg !1097
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1099, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1105, metadata !DIExpression()), !dbg !1108
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !1110, metadata !DIExpression()), !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1105, metadata !DIExpression()), !dbg !1108
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1086, metadata !DIExpression()), !dbg !1097
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1099, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !1084, metadata !DIExpression()), !dbg !1115
  br i1 false, label %bb1, label %bb2, !dbg !1116

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1117
  %_4 = load i64, ptr %0, align 8, !dbg !1117, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !1117
  %1 = zext i1 %_3 to i8, !dbg !1116
  store i8 %1, ptr %_2, align 1, !dbg !1116
  br label %bb3, !dbg !1116

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !1116
  br label %bb3, !dbg !1116

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !1116, !range !505, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !1116
  br i1 %3, label %bb4, label %bb5, !dbg !1116

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1065, metadata !DIExpression()), !dbg !1124
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1125, metadata !DIExpression()), !dbg !1133
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1135, metadata !DIExpression()), !dbg !1142
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1144, metadata !DIExpression()), !dbg !1153
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1156, metadata !DIExpression()), !dbg !1166
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1168, metadata !DIExpression()), !dbg !1174
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !1176
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !1179, metadata !DIExpression()), !dbg !1186
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1188
  %rhs = load i64, ptr %4, align 8, !dbg !1188, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !1188
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !1185, metadata !DIExpression()), !dbg !1186
  %size = mul nuw i64 1, %rhs, !dbg !1186
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !1186
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1067, metadata !DIExpression()), !dbg !1189
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1132, metadata !DIExpression()), !dbg !1190
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1191
  store i64 %size, ptr %5, align 8, !dbg !1191
  store i64 1, ptr %layout, align 8, !dbg !1191
  %self7 = load ptr, ptr %self, align 8, !dbg !1192, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1084, metadata !DIExpression()), !dbg !1115
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1193, metadata !DIExpression()), !dbg !1199
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1201, metadata !DIExpression()), !dbg !1204
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !1206
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1207, metadata !DIExpression()), !dbg !1213
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1215, metadata !DIExpression()), !dbg !1223
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1226, metadata !DIExpression()), !dbg !1234
  store ptr %self7, ptr %self1, align 8, !dbg !1236
  %_20 = load ptr, ptr %self1, align 8, !dbg !1237, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !1237
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1238, metadata !DIExpression()), !dbg !1244
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1246, metadata !DIExpression()), !dbg !1249
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1251, metadata !DIExpression()), !dbg !1255
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1258, metadata !DIExpression()), !dbg !1261
  store ptr %_20, ptr %self2, align 8, !dbg !1263
  %_25 = load ptr, ptr %self2, align 8, !dbg !1264, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !1264
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1265, metadata !DIExpression()), !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1270, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !1277, metadata !DIExpression()), !dbg !1280
  store ptr %_25, ptr %_11, align 8, !dbg !1282
  %6 = load ptr, ptr %_11, align 8, !dbg !1283, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !1283
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1283
  %8 = load i64, ptr %7, align 8, !dbg !1283, !range !1284, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1283
  %10 = load i64, ptr %9, align 8, !dbg !1283, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !1283
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !1283
  store i64 %8, ptr %12, align 8, !dbg !1283
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !1283
  store i64 %10, ptr %13, align 8, !dbg !1283
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !1285
  br label %bb6, !dbg !1286

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !1287
  store i64 0, ptr %14, align 8, !dbg !1287
  br label %bb6, !dbg !1286

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !1288
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1289 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1296, metadata !DIExpression()), !dbg !1299
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1297, metadata !DIExpression()), !dbg !1300
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1301, metadata !DIExpression()), !dbg !1304
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1298, metadata !DIExpression()), !dbg !1306
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1307, metadata !DIExpression()), !dbg !1315
  %2 = icmp eq i64 %layout.1, 0, !dbg !1317
  br i1 %2, label %bb2, label %bb1, !dbg !1317

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1318

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1319
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1320, metadata !DIExpression()), !dbg !1326
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1325, metadata !DIExpression()), !dbg !1329
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1330, metadata !DIExpression()), !dbg !1333
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1335, metadata !DIExpression()), !dbg !1339
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1325, metadata !DIExpression()), !dbg !1329
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1330, metadata !DIExpression()), !dbg !1333
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1335, metadata !DIExpression()), !dbg !1339
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1341, metadata !DIExpression()), !dbg !1347
  store i64 %layout.0, ptr %_8, align 8, !dbg !1349
  %_9 = load i64, ptr %_8, align 8, !dbg !1349, !range !1284, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1349
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1349
  %_12 = and i1 %_10, %_11, !dbg !1349
  call void @llvm.assume(i1 %_12), !dbg !1349
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1350
  br label %bb3, !dbg !1318

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1351
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !1352 {
start:
  %f.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %o.ref0.dbg.spill = alloca ptr, align 8
  %b.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_0 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1359, metadata !DIExpression()), !dbg !1366
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  %1 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %0, i32 0, i32 1
  store ptr %1, ptr %b.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.ref0.dbg.spill, metadata !1361, metadata !DIExpression()), !dbg !1367
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %2, ptr %o.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %o.ref0.dbg.spill, metadata !1364, metadata !DIExpression()), !dbg !1368
  %3 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  %4 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %3, i32 0, i32 1
  store ptr %4, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1369, metadata !DIExpression()), !dbg !1377
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1360, metadata !DIExpression()), !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1376, metadata !DIExpression()), !dbg !1377
  %5 = load ptr, ptr %self, align 8, !dbg !1380, !noundef !23
  %6 = ptrtoint ptr %5 to i64, !dbg !1380
  %7 = icmp eq i64 %6, 0, !dbg !1380
  %_3 = select i1 %7, i64 0, i64 1, !dbg !1380
  %8 = icmp eq i64 %_3, 0, !dbg !1381
  br i1 %8, label %bb3, label %bb1, !dbg !1381

bb3:                                              ; preds = %start
  %9 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %self, i32 0, i32 1, !dbg !1377
  %10 = getelementptr inbounds { ptr, i64 }, ptr %9, i32 0, i32 0, !dbg !1377
  %_5.0 = load ptr, ptr %10, align 8, !dbg !1377, !nonnull !23, !align !692, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %9, i32 0, i32 1, !dbg !1377
  %_5.1 = load i64, ptr %11, align 8, !dbg !1377, !noundef !23
  %12 = call zeroext i1 @"_ZN40_$LT$str$u20$as$u20$core..fmt..Debug$GT$3fmt17h3b5ee477b7c6e0c7E"(ptr align 1 %_5.0, i64 %_5.1, ptr align 8 %f), !dbg !1377
  %13 = zext i1 %12 to i8, !dbg !1377
  store i8 %13, ptr %_0, align 1, !dbg !1377
  br label %bb5, !dbg !1377

bb1:                                              ; preds = %start
  %14 = call zeroext i1 @"_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Debug$GT$3fmt17hf80a9b0967fff266E"(ptr align 8 %self, ptr align 8 %f), !dbg !1382
  %15 = zext i1 %14 to i8, !dbg !1382
  store i8 %15, ptr %_0, align 1, !dbg !1382
  br label %bb5, !dbg !1383

bb5:                                              ; preds = %bb1, %bb3
  %16 = load i8, ptr %_0, align 1, !dbg !1384, !range !505, !noundef !23
  %17 = trunc i8 %16 to i1, !dbg !1384
  ret i1 %17, !dbg !1384

bb2:                                              ; No predecessors!
  unreachable, !dbg !1380
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17he9470f9a49249e0dE"(ptr align 8 %self) unnamed_addr #2 !dbg !1385 {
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
  store i64 0, ptr %index.dbg.spill, align 8, !dbg !1392
  call void @llvm.dbg.declare(metadata ptr %index.dbg.spill, metadata !1399, metadata !DIExpression()), !dbg !1392
  store i64 0, ptr %self.dbg.spill, align 8, !dbg !1403
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1411, metadata !DIExpression()), !dbg !1403
  store i64 0, ptr %this.dbg.spill, align 8, !dbg !1416
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill, metadata !1413, metadata !DIExpression()), !dbg !1416
  store i64 0, ptr %this.dbg.spill1, align 8, !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %this.dbg.spill1, metadata !1424, metadata !DIExpression()), !dbg !1417
  store i64 0, ptr %count.dbg.spill, align 8, !dbg !1428
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !1434, metadata !DIExpression()), !dbg !1428
  store ptr %self, ptr %self.dbg.spill2, align 8, !dbg !1428
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1391, metadata !DIExpression()), !dbg !1436
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1437
  %_2.0 = load ptr, ptr %0, align 8, !dbg !1437, !nonnull !23, !align !692, !noundef !23
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1437
  %_2.1 = load i64, ptr %1, align 8, !dbg !1437, !noundef !23
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 0, !dbg !1437
  store ptr %_2.0, ptr %2, align 8, !dbg !1437
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill3, i32 0, i32 1, !dbg !1437
  store i64 %_2.1, ptr %3, align 8, !dbg !1437
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1398, metadata !DIExpression()), !dbg !1438
  %4 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 0, !dbg !1439
  store ptr %_2.0, ptr %4, align 8, !dbg !1439
  %5 = getelementptr inbounds { ptr, i64 }, ptr %slice.dbg.spill, i32 0, i32 1, !dbg !1439
  store i64 %_2.1, ptr %5, align 8, !dbg !1439
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1412, metadata !DIExpression()), !dbg !1440
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1425, metadata !DIExpression()), !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1441, metadata !DIExpression()), !dbg !1447
  call void @llvm.dbg.declare(metadata ptr %slice.dbg.spill, metadata !1449, metadata !DIExpression()), !dbg !1454
  store ptr %_2.0, ptr %self.dbg.spill4, align 8, !dbg !1456
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !1433, metadata !DIExpression()), !dbg !1457
  %_4 = getelementptr inbounds i8, ptr %_2.0, i64 0, !dbg !1458
  store i8 0, ptr %_4, align 1, !dbg !1459
  ret void, !dbg !1460
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44514aca75d5881aE"(ptr align 8 %self) unnamed_addr #1 !dbg !1461 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1467, metadata !DIExpression()), !dbg !1468
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1469, metadata !DIExpression()), !dbg !1475
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !508, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1477, metadata !DIExpression()), !dbg !1480
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1482, metadata !DIExpression()), !dbg !1485
  %self2 = load ptr, ptr %self, align 8, !dbg !1487, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1487
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1482, metadata !DIExpression()), !dbg !1485
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1488, metadata !DIExpression()), !dbg !1491
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1493
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1494, metadata !DIExpression()), !dbg !1500
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1502, metadata !DIExpression()), !dbg !1508
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1510
  %len = load i64, ptr %1, align 8, !dbg !1510, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1510
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1499, metadata !DIExpression()), !dbg !1511
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1512, metadata !DIExpression()), !dbg !1518
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1520
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1517, metadata !DIExpression()), !dbg !1521
  store ptr %self2, ptr %_10, align 8, !dbg !1522
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1522
  store i64 %len, ptr %2, align 8, !dbg !1522
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1523
  %4 = load ptr, ptr %3, align 8, !dbg !1523, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1523
  %6 = load i64, ptr %5, align 8, !dbg !1523, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1523
  store ptr %4, ptr %7, align 8, !dbg !1523
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1523
  store i64 %6, ptr %8, align 8, !dbg !1523
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1523
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1523, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1523
  %_2.1 = load i64, ptr %10, align 8, !dbg !1523, !noundef !23
  ret void, !dbg !1524
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h948afa8a68c05c4dE"(ptr align 8 %self) unnamed_addr #2 !dbg !1525 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1531, metadata !DIExpression()), !dbg !1536
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1534, metadata !DIExpression()), !dbg !1537
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1538, metadata !DIExpression()), !dbg !1541
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1543, metadata !DIExpression()), !dbg !1546
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1555, metadata !DIExpression()), !dbg !1558
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1560, metadata !DIExpression()), !dbg !1563
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1565, metadata !DIExpression()), !dbg !1568
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1560, metadata !DIExpression()), !dbg !1563
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1555, metadata !DIExpression()), !dbg !1558
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1532, metadata !DIExpression()), !dbg !1570
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1571, metadata !DIExpression()), !dbg !1574
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1553, metadata !DIExpression()), !dbg !1576
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 0, !dbg !1577
  %ptr.0 = load ptr, ptr %2, align 8, !dbg !1577, !nonnull !23, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !1577
  %ptr.1 = load i64, ptr %3, align 8, !dbg !1577, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 0, !dbg !1577
  store ptr %ptr.0, ptr %4, align 8, !dbg !1577
  %5 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill3, i32 0, i32 1, !dbg !1577
  store i64 %ptr.1, ptr %5, align 8, !dbg !1577
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1532, metadata !DIExpression()), !dbg !1570
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1571, metadata !DIExpression()), !dbg !1574
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1578, metadata !DIExpression()), !dbg !1581
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1553, metadata !DIExpression()), !dbg !1576
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1583, metadata !DIExpression()), !dbg !1589
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1591, metadata !DIExpression()), !dbg !1594
  %6 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 0, !dbg !1596
  store ptr %ptr.0, ptr %6, align 8, !dbg !1596
  %7 = getelementptr inbounds { ptr, i64 }, ptr %t.dbg.spill, i32 0, i32 1, !dbg !1596
  store i64 %ptr.1, ptr %7, align 8, !dbg !1596
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1597, metadata !DIExpression()), !dbg !1606
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1608, metadata !DIExpression()), !dbg !1613
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1615, metadata !DIExpression()), !dbg !1618
  %8 = mul nsw i64 %ptr.1, 1, !dbg !1620
  store i64 %8, ptr %1, align 8, !dbg !1620
  %_10 = load i64, ptr %1, align 8, !dbg !1620, !noundef !23
  %9 = mul nsw i64 %ptr.1, 1, !dbg !1621
  store i64 1, ptr %0, align 8, !dbg !1621
  %_11 = load i64, ptr %0, align 8, !dbg !1621, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1622
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1603, metadata !DIExpression()), !dbg !1623
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1624, metadata !DIExpression()), !dbg !1628
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1622
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1605, metadata !DIExpression()), !dbg !1630
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1627, metadata !DIExpression()), !dbg !1631
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1632, metadata !DIExpression()), !dbg !1635
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1637, metadata !DIExpression()), !dbg !1641
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1644, metadata !DIExpression()), !dbg !1648
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1650, metadata !DIExpression()), !dbg !1654
  %10 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1656
  store i64 %_10, ptr %10, align 8, !dbg !1656
  store i64 %_11, ptr %layout, align 8, !dbg !1656
  %11 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1657
  %_5 = load i64, ptr %11, align 8, !dbg !1657, !noundef !23
  %12 = icmp eq i64 %_5, 0, !dbg !1658
  br i1 %12, label %bb3, label %bb1, !dbg !1658

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1659

bb1:                                              ; preds = %start
  store ptr %ptr.0, ptr %ptr.dbg.spill4, align 8, !dbg !1660
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1661, metadata !DIExpression()), !dbg !1664
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1666, metadata !DIExpression()), !dbg !1670
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1673, metadata !DIExpression()), !dbg !1676
  store ptr %ptr.0, ptr %self1, align 8, !dbg !1678
  %_22 = load ptr, ptr %self1, align 8, !dbg !1679, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1679
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1680, metadata !DIExpression()), !dbg !1683
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1685, metadata !DIExpression()), !dbg !1688
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1690, metadata !DIExpression()), !dbg !1694
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1697, metadata !DIExpression()), !dbg !1700
  store ptr %_22, ptr %unique, align 8, !dbg !1702
  %_27 = load ptr, ptr %unique, align 8, !dbg !1703, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1703
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1704, metadata !DIExpression()), !dbg !1707
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1709, metadata !DIExpression()), !dbg !1713
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1716, metadata !DIExpression()), !dbg !1719
  store ptr %_27, ptr %_8, align 8, !dbg !1721
  %13 = load ptr, ptr %_8, align 8, !dbg !1722, !nonnull !23, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1722
  %15 = load i64, ptr %14, align 8, !dbg !1722, !range !1284, !noundef !23
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1722
  %17 = load i64, ptr %16, align 8, !dbg !1722, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E"(ptr align 1 %self, ptr %13, i64 %15, i64 %17), !dbg !1722
  br label %bb4, !dbg !1659

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1723
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h59b29fe10420b00fE"(ptr align 8 %self) unnamed_addr #1 !dbg !1724 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1730, metadata !DIExpression()), !dbg !1734
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1735
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1736
  %1 = load i64, ptr %0, align 8, !dbg !1736, !range !1737, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1736
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1736
  %3 = icmp eq i64 %_4, 1, !dbg !1736
  br i1 %3, label %bb2, label %bb4, !dbg !1736

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1738, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1738
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1731, metadata !DIExpression()), !dbg !1738
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1739
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1739
  %layout.0 = load i64, ptr %5, align 8, !dbg !1739, !range !1284, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1739
  %layout.1 = load i64, ptr %6, align 8, !dbg !1739, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1739
  store i64 %layout.0, ptr %7, align 8, !dbg !1739
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1739
  store i64 %layout.1, ptr %8, align 8, !dbg !1739
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1733, metadata !DIExpression()), !dbg !1739
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1740
  br label %bb4, !dbg !1741

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1742
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN10cstr_cargo4main17hef59152ad8270c22E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1743 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %original.dbg.spill = alloca { ptr, i64 }, align 8
  %c1 = alloca { ptr, i64 }, align 8
  %_16 = alloca [1 x { ptr, ptr }], align 8
  %_12 = alloca %"core::fmt::Arguments<'_>", align 8
  %rust_str = alloca %"alloc::borrow::Cow<'_, str>", align 8
  %_2 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  call void @llvm.dbg.declare(metadata ptr %rust_str, metadata !1751, metadata !DIExpression()), !dbg !1755
  call void @llvm.dbg.declare(metadata ptr %c1, metadata !1753, metadata !DIExpression()), !dbg !1756
  call void @_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_2, ptr align 1 @alloc_d65ebdf8306dd67fb4f343077c936b28, i64 4), !dbg !1757
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE"(ptr align 8 %_2, ptr align 1 @alloc_91116b45b7d4227e843436099aefbd88, i64 5, ptr align 8 @alloc_015b730b9d6eef8919c63eda5a3c9492), !dbg !1757
  %original.0 = extractvalue { ptr, i64 } %1, 0, !dbg !1757
  %original.1 = extractvalue { ptr, i64 } %1, 1, !dbg !1757
  %2 = getelementptr inbounds { ptr, i64 }, ptr %original.dbg.spill, i32 0, i32 0, !dbg !1757
  store ptr %original.0, ptr %2, align 8, !dbg !1757
  %3 = getelementptr inbounds { ptr, i64 }, ptr %original.dbg.spill, i32 0, i32 1, !dbg !1757
  store i64 %original.1, ptr %3, align 8, !dbg !1757
  call void @llvm.dbg.declare(metadata ptr %original.dbg.spill, metadata !1747, metadata !DIExpression()), !dbg !1758
  %ptr = call ptr @_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E(ptr align 1 %original.0, i64 %original.1), !dbg !1759
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1759
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1749, metadata !DIExpression()), !dbg !1760
  %4 = call { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E(ptr %ptr), !dbg !1761
  %_8.0 = extractvalue { ptr, i64 } %4, 0, !dbg !1761
  %_8.1 = extractvalue { ptr, i64 } %4, 1, !dbg !1761
  call void @"_ZN5alloc3ffi5c_str40_$LT$impl$u20$core..ffi..c_str..CStr$GT$15to_string_lossy17hf1f7811123a1ee53E"(ptr sret(%"alloc::borrow::Cow<'_, str>") align 8 %rust_str, ptr align 1 %_8.0, i64 %_8.1), !dbg !1761
  store ptr %rust_str, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1762, metadata !DIExpression()), !dbg !1769
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1771, metadata !DIExpression()), !dbg !1779
  store ptr @"_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE", ptr %f.dbg.spill.i, align 8, !dbg !1781
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1778, metadata !DIExpression()), !dbg !1782
  store ptr %rust_str, ptr %_0.i, align 8, !dbg !1783
  %5 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1783
  store ptr @"_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE", ptr %5, align 8, !dbg !1783
  %6 = load ptr, ptr %_0.i, align 8, !dbg !1784, !nonnull !23, !align !692, !noundef !23
  %7 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1784
  %8 = load ptr, ptr %7, align 8, !dbg !1784, !nonnull !23, !noundef !23
  %9 = insertvalue { ptr, ptr } poison, ptr %6, 0, !dbg !1784
  %10 = insertvalue { ptr, ptr } %9, ptr %8, 1, !dbg !1784
  br label %bb6, !dbg !1784

bb13:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE"(ptr align 8 %rust_str) #11
          to label %bb14 unwind label %terminate, !dbg !1785

cleanup:                                          ; preds = %bb7, %bb6
  %11 = landingpad { ptr, i32 }
          cleanup
  %12 = extractvalue { ptr, i32 } %11, 0
  %13 = extractvalue { ptr, i32 } %11, 1
  %14 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %12, ptr %14, align 8
  %15 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %13, ptr %15, align 8
  br label %bb13

bb6:                                              ; preds = %start
  %_17.0 = extractvalue { ptr, ptr } %10, 0, !dbg !1786
  %_17.1 = extractvalue { ptr, ptr } %10, 1, !dbg !1786
  %16 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_16, i64 0, i64 0, !dbg !1786
  %17 = getelementptr inbounds { ptr, ptr }, ptr %16, i32 0, i32 0, !dbg !1786
  store ptr %_17.0, ptr %17, align 8, !dbg !1786
  %18 = getelementptr inbounds { ptr, ptr }, ptr %16, i32 0, i32 1, !dbg !1786
  store ptr %_17.1, ptr %18, align 8, !dbg !1786
  invoke void @_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_12, ptr align 8 @alloc_25ed1d066fcda7cdd93015c7f5e486d1, i64 2, ptr align 8 %_16, i64 1)
          to label %bb7 unwind label %cleanup, !dbg !1786

bb7:                                              ; preds = %bb6
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_12)
          to label %bb8 unwind label %cleanup, !dbg !1786

bb8:                                              ; preds = %bb7
  call void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE"(ptr align 8 %rust_str), !dbg !1785
  call void @print_e_free(ptr %ptr), !dbg !1787
  %19 = call { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr %ptr), !dbg !1788
  store { ptr, i64 } %19, ptr %c1, align 8, !dbg !1788
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hab50e57d6927a4b7E"(ptr align 8 %c1), !dbg !1789
  ret void, !dbg !1790

terminate:                                        ; preds = %bb13
  %20 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %21 = extractvalue { ptr, i32 } %20, 0
  %22 = extractvalue { ptr, i32 } %20, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1791
  unreachable, !dbg !1791

bb14:                                             ; preds = %bb13
  %23 = load ptr, ptr %0, align 8, !dbg !1791, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1791
  %25 = load i32, ptr %24, align 8, !dbg !1791, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !1791
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !1791
  resume { ptr, i32 } %27, !dbg !1791
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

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
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #1

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core6result13unwrap_failed17h33339fab97dc5db7E(ptr align 1, i64, ptr align 1, ptr align 8, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN40_$LT$str$u20$as$u20$core..fmt..Debug$GT$3fmt17h3b5ee477b7c6e0c7E"(ptr align 1, i64, ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN72_$LT$$RF$str$u20$as$u20$alloc..ffi..c_str..CString..new..SpecNewImpl$GT$13spec_new_impl17h881cfc9fee206543E"(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare void @"_ZN5alloc3ffi5c_str40_$LT$impl$u20$core..ffi..c_str..CStr$GT$15to_string_lossy17hf1f7811123a1ee53E"(ptr sret(%"alloc::borrow::Cow<'_, str>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @print_e_free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare { ptr, i64 } @_ZN5alloc3ffi5c_str7CString8from_raw17h4ea09e1ddaab47f4E(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h8cf98d67d3a98975E(ptr @_ZN10cstr_cargo4main17hef59152ad8270c22E, i64 %3, ptr %1, i8 0)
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
!78 = !DIFile(filename: "src/main.rs/@/4nasa9z5ambfh9hq", directory: "/tmp/project")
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
!157 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2eb73c7137444960E", scope: !159, file: !158, line: 131, type: !161, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !167, retainedNodes: !163)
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
!171 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h6b14ecef39cc1190E", scope: !173, file: !172, line: 292, type: !174, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !176)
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
!184 = !{i32 2568466}
!185 = !DILocation(line: 141, column: 2, scope: !157)
!186 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h8cf98d67d3a98975E", scope: !16, file: !187, line: 159, type: !188, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !192)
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
!208 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h48d71e00121ea182E", scope: !15, file: !187, line: 166, type: !209, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !177, retainedNodes: !213)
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
!219 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h83ea73c9a2f14021E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !234, retainedNodes: !235)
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
!234 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h83ea73c9a2f14021E", scope: !221, file: !220, line: 1888, type: !232, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!235 = !{!218}
!236 = !DILocation(line: 1888, column: 19, scope: !219, inlinedAt: !237)
!237 = !DILocation(line: 166, column: 92, scope: !208)
!238 = !DILocalVariable(name: "self", scope: !239, file: !240, line: 593, type: !246, align: 8)
!239 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hfb7b858918323bb2E", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !244, retainedNodes: !245)
!240 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!241 = !DISubroutineType(types: !242)
!242 = !{!211, !243}
!243 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!244 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hfb7b858918323bb2E", scope: !225, file: !240, line: 593, type: !241, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!245 = !{!238}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !225, size: 64, align: 64, dwarfAddressSpace: 0)
!247 = !DILocation(line: 593, column: 19, scope: !239, inlinedAt: !248)
!248 = !DILocation(line: 1889, column: 16, scope: !219, inlinedAt: !237)
!249 = !DILocation(line: 594, column: 9, scope: !239, inlinedAt: !248)
!250 = !DILocation(line: 166, column: 100, scope: !208)
!251 = distinct !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E", scope: !253, file: !252, line: 260, type: !259, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !267, retainedNodes: !268)
!252 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "26fc1edcac913aa54f3d2a6511959cca")
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CStr", scope: !254, file: !2, align: 8, elements: !256, templateParams: !23, identifier: "33f12900fe7fc18d5015b3c09331f7f5")
!254 = !DINamespace(name: "c_str", scope: !255)
!255 = !DINamespace(name: "ffi", scope: !50)
!256 = !{!257}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !253, file: !2, baseType: !258, align: 8)
!258 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!259 = !DISubroutineType(types: !260)
!260 = !{!261, !266}
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&core::ffi::c_str::CStr", file: !2, size: 128, align: 64, elements: !262, templateParams: !23, identifier: "94d0a5aa888e6e816065f472a4bd9296")
!262 = !{!263, !265}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !261, file: !2, baseType: !264, size: 64, align: 64)
!264 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !253, size: 64, align: 64, dwarfAddressSpace: 0)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !261, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!266 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !258, size: 64, align: 64, dwarfAddressSpace: 0)
!267 = !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17h52fd7b38a1fef809E", scope: !253, file: !252, line: 260, type: !259, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!268 = !{!269, !270}
!269 = !DILocalVariable(name: "ptr", arg: 1, scope: !251, file: !252, line: 260, type: !266)
!270 = !DILocalVariable(name: "len", scope: !271, file: !252, line: 293, type: !9, align: 8)
!271 = distinct !DILexicalBlock(scope: !251, file: !252, line: 293, column: 13)
!272 = !DILocation(line: 260, column: 38, scope: !251)
!273 = !DILocalVariable(name: "self", arg: 1, scope: !274, file: !275, line: 59, type: !266)
!274 = distinct !DISubprogram(name: "cast<i8, u8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hd429049da3fda6ebE", scope: !276, file: !275, line: 59, type: !278, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !281, retainedNodes: !280)
!275 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!276 = !DINamespace(name: "{impl#0}", scope: !277)
!277 = !DINamespace(name: "const_ptr", scope: !49)
!278 = !DISubroutineType(types: !279)
!279 = !{!57, !266}
!280 = !{!273}
!281 = !{!282, !283}
!282 = !DITemplateTypeParameter(name: "T", type: !258)
!283 = !DITemplateTypeParameter(name: "U", type: !58)
!284 = !DILocation(line: 59, column: 26, scope: !274, inlinedAt: !285)
!285 = !DILocation(line: 294, column: 75, scope: !271)
!286 = !DILocation(line: 293, column: 23, scope: !251)
!287 = !DILocation(line: 293, column: 17, scope: !271)
!288 = !DILocation(line: 60, column: 9, scope: !274, inlinedAt: !285)
!289 = !DILocalVariable(name: "data", arg: 1, scope: !290, file: !291, line: 93, type: !57)
!290 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h93a6eeed9b268014E", scope: !292, file: !291, line: 93, type: !294, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !301)
!291 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!292 = !DINamespace(name: "raw", scope: !293)
!293 = !DINamespace(name: "slice", scope: !50)
!294 = !DISubroutineType(types: !295)
!295 = !{!296, !57, !9}
!296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !297, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!297 = !{!298, !300}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !296, file: !2, baseType: !299, size: 64, align: 64)
!299 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !296, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!301 = !{!289, !302}
!302 = !DILocalVariable(name: "len", arg: 2, scope: !290, file: !291, line: 93, type: !9)
!303 = !DILocation(line: 93, column: 43, scope: !290, inlinedAt: !304)
!304 = !DILocation(line: 294, column: 49, scope: !271)
!305 = !DILocalVariable(name: "data", arg: 1, scope: !306, file: !307, line: 741, type: !57)
!306 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h1b006ee8b2666b94E", scope: !49, file: !307, line: 741, type: !308, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !314)
!307 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!308 = !DISubroutineType(types: !309)
!309 = !{!310, !57, !9}
!310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !311, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!311 = !{!312, !313}
!312 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !310, file: !2, baseType: !299, size: 64, align: 64)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !310, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!314 = !{!305, !315}
!315 = !DILocalVariable(name: "len", arg: 2, scope: !306, file: !307, line: 741, type: !9)
!316 = !DILocation(line: 741, column: 38, scope: !306, inlinedAt: !317)
!317 = !DILocation(line: 101, column: 11, scope: !290, inlinedAt: !304)
!318 = !DILocalVariable(name: "self", arg: 1, scope: !319, file: !275, line: 59, type: !57)
!319 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hee49fc165bf262fcE", scope: !276, file: !275, line: 59, type: !320, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !322)
!320 = !DISubroutineType(types: !321)
!321 = !{!6, !57}
!322 = !{!318}
!323 = !{!60, !324}
!324 = !DITemplateTypeParameter(name: "U", type: !7)
!325 = !DILocation(line: 59, column: 26, scope: !319, inlinedAt: !326)
!326 = !DILocation(line: 742, column: 25, scope: !306, inlinedAt: !317)
!327 = !DILocation(line: 294, column: 83, scope: !271)
!328 = !DILocation(line: 93, column: 59, scope: !290, inlinedAt: !304)
!329 = !DILocation(line: 741, column: 54, scope: !306, inlinedAt: !317)
!330 = !DILocalVariable(name: "metadata", arg: 2, scope: !331, file: !332, line: 113, type: !9)
!331 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h797ac34cc92e22c3E", scope: !333, file: !332, line: 111, type: !334, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !336)
!332 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!333 = !DINamespace(name: "metadata", scope: !49)
!334 = !DISubroutineType(types: !335)
!335 = !{!310, !6, !9}
!336 = !{!337, !330}
!337 = !DILocalVariable(name: "data_address", arg: 1, scope: !331, file: !332, line: 112, type: !6)
!338 = !DILocation(line: 113, column: 5, scope: !331, inlinedAt: !339)
!339 = !DILocation(line: 742, column: 5, scope: !306, inlinedAt: !317)
!340 = !DILocation(line: 60, column: 9, scope: !319, inlinedAt: !326)
!341 = !DILocation(line: 112, column: 5, scope: !331, inlinedAt: !339)
!342 = !DILocation(line: 118, column: 36, scope: !331, inlinedAt: !339)
!343 = !DILocation(line: 118, column: 14, scope: !331, inlinedAt: !339)
!344 = !DILocalVariable(name: "bytes", arg: 1, scope: !345, file: !252, line: 419, type: !310)
!345 = distinct !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17h870c778ef74acd2dE", scope: !253, file: !252, line: 419, type: !346, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !348, retainedNodes: !349)
!346 = !DISubroutineType(types: !347)
!347 = !{!261, !296}
!348 = !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17h870c778ef74acd2dE", scope: !253, file: !252, line: 419, type: !346, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!349 = !{!344}
!350 = !DILocation(line: 419, column: 55, scope: !345, inlinedAt: !351)
!351 = !DILocation(line: 294, column: 13, scope: !271)
!352 = !DILocalVariable(name: "bytes", arg: 1, scope: !353, file: !252, line: 421, type: !310)
!353 = distinct !DISubprogram(name: "rt_impl", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked7rt_impl17hb384345fcc873386E", scope: !354, file: !252, line: 421, type: !346, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !356)
!354 = !DINamespace(name: "from_bytes_with_nul_unchecked", scope: !355)
!355 = !DINamespace(name: "{impl#6}", scope: !254)
!356 = !{!352}
!357 = !DILocation(line: 421, column: 20, scope: !353, inlinedAt: !358)
!358 = !DILocation(line: 453, column: 18, scope: !345, inlinedAt: !351)
!359 = !DILocalVariable(name: "self", arg: 1, scope: !360, file: !361, line: 157, type: !310)
!360 = distinct !DISubprogram(name: "is_empty<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8is_empty17h2c0fddf33d5aca6eE", scope: !362, file: !361, line: 157, type: !363, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !366)
!361 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!362 = !DINamespace(name: "{impl#0}", scope: !293)
!363 = !DISubroutineType(types: !364)
!364 = !{!365, !296}
!365 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!366 = !{!359}
!367 = !DILocation(line: 157, column: 27, scope: !360, inlinedAt: !368)
!368 = !DILocation(line: 423, column: 34, scope: !353, inlinedAt: !358)
!369 = !DILocation(line: 296, column: 6, scope: !251)
!370 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E", scope: !372, file: !371, line: 307, type: !494, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !496, retainedNodes: !497)
!371 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!372 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !82, file: !2, size: 384, align: 64, elements: !373, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!373 = !{!374, !384, !429}
!374 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !372, file: !2, baseType: !375, size: 128, align: 64)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !376, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!376 = !{!377, !383}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !375, file: !2, baseType: !378, size: 64, align: 64)
!378 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !380, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!380 = !{!381, !382}
!381 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !379, file: !2, baseType: !299, size: 64, align: 64)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !379, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !375, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !372, file: !2, baseType: !385, size: 128, align: 64, offset: 256)
!385 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !386, file: !2, size: 128, align: 64, elements: !387, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!386 = !DINamespace(name: "option", scope: !50)
!387 = !{!388}
!388 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !385, file: !2, size: 128, align: 64, elements: !389, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !428)
!389 = !{!390, !424}
!390 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !388, file: !2, baseType: !391, size: 128, align: 64, extraData: i128 0)
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !385, file: !2, size: 128, align: 64, elements: !23, templateParams: !392, identifier: "af362d272fbf41cd531991b2065d863d")
!392 = !{!393}
!393 = !DITemplateTypeParameter(name: "T", type: !394)
!394 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !395, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!395 = !{!396, !423}
!396 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !394, file: !2, baseType: !397, size: 64, align: 64)
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 64, align: 64, dwarfAddressSpace: 0)
!398 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !81, file: !2, size: 448, align: 64, elements: !399, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!399 = !{!400, !401, !403, !404, !406, !422}
!400 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !398, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!401 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !398, file: !2, baseType: !402, size: 32, align: 32, offset: 320)
!402 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !398, file: !2, baseType: !80, size: 8, align: 8, offset: 384)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !398, file: !2, baseType: !405, size: 32, align: 32, offset: 352)
!405 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !398, file: !2, baseType: !407, size: 128, align: 64)
!407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !81, file: !2, size: 128, align: 64, elements: !408, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!408 = !{!409}
!409 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !407, file: !2, size: 128, align: 64, elements: !410, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !421)
!410 = !{!411, !415, !419}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !409, file: !2, baseType: !412, size: 128, align: 64, extraData: i128 0)
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !407, file: !2, size: 128, align: 64, elements: !413, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!413 = !{!414}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !412, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !409, file: !2, baseType: !416, size: 128, align: 64, extraData: i128 1)
!416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !407, file: !2, size: 128, align: 64, elements: !417, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!417 = !{!418}
!418 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !416, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !409, file: !2, baseType: !420, size: 128, align: 64, extraData: i128 2)
!420 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !407, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!421 = !DIDerivedType(tag: DW_TAG_member, scope: !407, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !398, file: !2, baseType: !407, size: 128, align: 64, offset: 128)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !394, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !388, file: !2, baseType: !425, size: 128, align: 64)
!425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !385, file: !2, size: 128, align: 64, elements: !426, templateParams: !392, identifier: "f7261d75e4e26656401509bb19c411a")
!426 = !{!427}
!427 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !425, file: !2, baseType: !394, size: 128, align: 64)
!428 = !DIDerivedType(tag: DW_TAG_member, scope: !385, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !372, file: !2, baseType: !430, size: 128, align: 64, offset: 128)
!430 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !431, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!431 = !{!432, !493}
!432 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !430, file: !2, baseType: !433, size: 64, align: 64)
!433 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !434, size: 64, align: 64, dwarfAddressSpace: 0)
!434 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !81, file: !2, size: 128, align: 64, elements: !435, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!435 = !{!436, !440}
!436 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !434, file: !2, baseType: !437, size: 64, align: 64)
!437 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !438, size: 64, align: 64, dwarfAddressSpace: 0)
!438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !439, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!439 = !DINamespace(name: "{extern#0}", scope: !81)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !434, file: !2, baseType: !441, size: 64, align: 64, offset: 64)
!441 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !442, size: 64, align: 64, dwarfAddressSpace: 0)
!442 = !DISubroutineType(types: !443)
!443 = !{!444, !437, !461}
!444 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !445, file: !2, size: 8, align: 8, elements: !446, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!445 = !DINamespace(name: "result", scope: !50)
!446 = !{!447}
!447 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !444, file: !2, size: 8, align: 8, elements: !448, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !460)
!448 = !{!449, !456}
!449 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !447, file: !2, baseType: !450, size: 8, align: 8, extraData: i128 0)
!450 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !444, file: !2, size: 8, align: 8, elements: !451, templateParams: !453, identifier: "3ffb1052c90972388064fd146e2f8322")
!451 = !{!452}
!452 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !450, file: !2, baseType: !7, align: 8, offset: 8)
!453 = !{!169, !454}
!454 = !DITemplateTypeParameter(name: "E", type: !455)
!455 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !82, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!456 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !447, file: !2, baseType: !457, size: 8, align: 8, extraData: i128 1)
!457 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !444, file: !2, size: 8, align: 8, elements: !458, templateParams: !453, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!458 = !{!459}
!459 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !457, file: !2, baseType: !455, align: 8, offset: 8)
!460 = !DIDerivedType(tag: DW_TAG_member, scope: !444, file: !2, baseType: !58, size: 8, align: 8, flags: DIFlagArtificial)
!461 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !462, size: 64, align: 64, dwarfAddressSpace: 0)
!462 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !82, file: !2, size: 512, align: 64, elements: !463, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!463 = !{!464, !465, !466, !467, !481, !482}
!464 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !462, file: !2, baseType: !405, size: 32, align: 32, offset: 416)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !462, file: !2, baseType: !402, size: 32, align: 32, offset: 384)
!466 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !462, file: !2, baseType: !80, size: 8, align: 8, offset: 448)
!467 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !462, file: !2, baseType: !468, size: 128, align: 64)
!468 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !386, file: !2, size: 128, align: 64, elements: !469, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!469 = !{!470}
!470 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !468, file: !2, size: 128, align: 64, elements: !471, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !480)
!471 = !{!472, !476}
!472 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !470, file: !2, baseType: !473, size: 128, align: 64, extraData: i128 0)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !468, file: !2, size: 128, align: 64, elements: !23, templateParams: !474, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!474 = !{!475}
!475 = !DITemplateTypeParameter(name: "T", type: !9)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !470, file: !2, baseType: !477, size: 128, align: 64, extraData: i128 1)
!477 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !468, file: !2, size: 128, align: 64, elements: !478, templateParams: !474, identifier: "2d2e55d78e19b5a1a3da181652619641")
!478 = !{!479}
!479 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !477, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!480 = !DIDerivedType(tag: DW_TAG_member, scope: !468, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !462, file: !2, baseType: !468, size: 128, align: 64, offset: 128)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !462, file: !2, baseType: !483, size: 128, align: 64, offset: 256)
!483 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !484, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!484 = !{!485, !488}
!485 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !483, file: !2, baseType: !486, size: 64, align: 64)
!486 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !487, size: 64, align: 64, dwarfAddressSpace: 0)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!488 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !483, file: !2, baseType: !489, size: 64, align: 64, offset: 64)
!489 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !490, size: 64, align: 64, dwarfAddressSpace: 0)
!490 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !491)
!491 = !{!492}
!492 = !DISubrange(count: 3, lowerBound: 0)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !430, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!494 = !DISubroutineType(types: !495)
!495 = !{!372, !375, !430}
!496 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117haf05f047cf203e40E", scope: !372, file: !371, line: 307, type: !494, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!497 = !{!498, !499}
!498 = !DILocalVariable(name: "pieces", arg: 1, scope: !370, file: !371, line: 307, type: !375)
!499 = !DILocalVariable(name: "args", arg: 2, scope: !370, file: !371, line: 307, type: !430)
!500 = !DILocation(line: 307, column: 19, scope: !370)
!501 = !DILocation(line: 307, column: 47, scope: !370)
!502 = !DILocation(line: 308, column: 12, scope: !370)
!503 = !DILocation(line: 308, column: 56, scope: !370)
!504 = !DILocation(line: 308, column: 41, scope: !370)
!505 = !{i8 0, i8 2}
!506 = !DILocation(line: 311, column: 34, scope: !370)
!507 = !DILocation(line: 311, column: 9, scope: !370)
!508 = !{i64 8}
!509 = !DILocation(line: 312, column: 6, scope: !370)
!510 = !DILocation(line: 309, column: 20, scope: !370)
!511 = !DILocalVariable(name: "pieces", arg: 1, scope: !512, file: !371, line: 297, type: !375)
!512 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hdef35eaedd292500E", scope: !372, file: !371, line: 297, type: !513, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !515, retainedNodes: !516)
!513 = !DISubroutineType(types: !514)
!514 = !{!372, !375}
!515 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17hdef35eaedd292500E", scope: !372, file: !371, line: 297, type: !513, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!516 = !{!511}
!517 = !DILocation(line: 297, column: 28, scope: !512, inlinedAt: !518)
!518 = !DILocation(line: 61, column: 38, scope: !519)
!519 = !DILexicalBlockFile(scope: !370, file: !520, discriminator: 0)
!520 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!521 = !DILocation(line: 301, column: 34, scope: !512, inlinedAt: !518)
!522 = !DILocation(line: 301, column: 9, scope: !512, inlinedAt: !518)
!523 = !DILocation(line: 309, column: 13, scope: !370)
!524 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hcb9b25a828559e9cE", scope: !526, file: !525, line: 250, type: !529, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !535, retainedNodes: !532)
!525 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!526 = !DINamespace(name: "FnOnce", scope: !527)
!527 = !DINamespace(name: "function", scope: !528)
!528 = !DINamespace(name: "ops", scope: !50)
!529 = !DISubroutineType(types: !530)
!530 = !{!211, !531}
!531 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!532 = !{!533, !534}
!533 = !DILocalVariable(arg: 1, scope: !524, file: !525, line: 250, type: !531)
!534 = !DILocalVariable(arg: 2, scope: !524, file: !525, line: 250, type: !7)
!535 = !{!536, !537}
!536 = !DITemplateTypeParameter(name: "Self", type: !14)
!537 = !DITemplateTypeParameter(name: "Args", type: !7)
!538 = !DILocation(line: 250, column: 5, scope: !524)
!539 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hd2820b987ad298deE", scope: !526, file: !525, line: 250, type: !161, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !543, retainedNodes: !540)
!540 = !{!541, !542}
!541 = !DILocalVariable(arg: 1, scope: !539, file: !525, line: 250, type: !20)
!542 = !DILocalVariable(arg: 2, scope: !539, file: !525, line: 250, type: !7)
!543 = !{!544, !537}
!544 = !DITemplateTypeParameter(name: "Self", type: !20)
!545 = !DILocation(line: 250, column: 5, scope: !539)
!546 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hdbf60757cdc264edE", scope: !526, file: !525, line: 250, type: !547, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !535, retainedNodes: !549)
!547 = !DISubroutineType(types: !548)
!548 = !{!211, !14}
!549 = !{!550, !551}
!550 = !DILocalVariable(arg: 1, scope: !546, file: !525, line: 250, type: !14)
!551 = !DILocalVariable(arg: 2, scope: !546, file: !525, line: 250, type: !7)
!552 = !DILocation(line: 250, column: 5, scope: !546)
!553 = distinct !DISubprogram(name: "drop_in_place<alloc::string::String>", linkageName: "_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h25a6b3f1c28a514cE", scope: !49, file: !307, line: 497, type: !554, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !563, retainedNodes: !561)
!554 = !DISubroutineType(types: !555)
!555 = !{null, !556}
!556 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::string::String", baseType: !557, size: 64, align: 64, dwarfAddressSpace: 0)
!557 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "String", scope: !558, file: !2, size: 192, align: 64, elements: !559, templateParams: !23, identifier: "12aad70613dca8324061db976742e07")
!558 = !DINamespace(name: "string", scope: !35)
!559 = !{!560}
!560 = !DIDerivedType(tag: DW_TAG_member, name: "vec", scope: !557, file: !2, baseType: !39, size: 192, align: 64)
!561 = !{!562}
!562 = !DILocalVariable(arg: 1, scope: !553, file: !307, line: 497, type: !556)
!563 = !{!564}
!564 = !DITemplateTypeParameter(name: "T", type: !557)
!565 = !DILocation(line: 497, column: 1, scope: !553)
!566 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0625a18e324ff20bE", scope: !49, file: !307, line: 497, type: !567, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !572, retainedNodes: !570)
!567 = !DISubroutineType(types: !568)
!568 = !{null, !569}
!569 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!570 = !{!571}
!571 = !DILocalVariable(arg: 1, scope: !566, file: !307, line: 497, type: !569)
!572 = !{!573}
!573 = !DITemplateTypeParameter(name: "T", type: !39)
!574 = !DILocation(line: 497, column: 1, scope: !566)
!575 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hab50e57d6927a4b7E", scope: !49, file: !307, line: 497, type: !576, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !588, retainedNodes: !586)
!576 = !DISubroutineType(types: !577)
!577 = !{null, !578}
!578 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::CString", baseType: !579, size: 64, align: 64, dwarfAddressSpace: 0)
!579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !580, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!580 = !{!581}
!581 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !579, file: !2, baseType: !582, size: 128, align: 64)
!582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !583, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!583 = !{!584, !585}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !582, file: !2, baseType: !299, size: 64, align: 64)
!585 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !582, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!586 = !{!587}
!587 = !DILocalVariable(arg: 1, scope: !575, file: !307, line: 497, type: !578)
!588 = !{!589}
!589 = !DITemplateTypeParameter(name: "T", type: !579)
!590 = !DILocation(line: 497, column: 1, scope: !575)
!591 = distinct !DISubprogram(name: "drop_in_place<alloc::ffi::c_str::NulError>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h35d07e3e3aa4a43cE", scope: !49, file: !307, line: 497, type: !592, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !597, retainedNodes: !595)
!592 = !DISubroutineType(types: !593)
!593 = !{null, !594}
!594 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::ffi::c_str::NulError", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!595 = !{!596}
!596 = !DILocalVariable(arg: 1, scope: !591, file: !307, line: 497, type: !594)
!597 = !{!598}
!598 = !DITemplateTypeParameter(name: "T", type: !32)
!599 = !DILocation(line: 497, column: 1, scope: !591)
!600 = distinct !DISubprogram(name: "drop_in_place<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17hf53a940025115e5eE", scope: !49, file: !307, line: 497, type: !601, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !622, retainedNodes: !620)
!601 = !DISubroutineType(types: !602)
!602 = !{null, !603}
!603 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::borrow::Cow<str>", baseType: !604, size: 64, align: 64, dwarfAddressSpace: 0)
!604 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Cow<str>", scope: !605, file: !2, size: 192, align: 64, elements: !606, templateParams: !23, identifier: "c45f8a473ed0f47d1e1f3279814d7c88")
!605 = !DINamespace(name: "borrow", scope: !35)
!606 = !{!607}
!607 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !604, file: !2, size: 192, align: 64, elements: !608, templateParams: !23, identifier: "abd305d96a1874c93716353365fb7f4e", discriminator: !619)
!608 = !{!609, !615}
!609 = !DIDerivedType(tag: DW_TAG_member, name: "Borrowed", scope: !607, file: !2, baseType: !610, size: 192, align: 64, extraData: i128 0)
!610 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Borrowed", scope: !604, file: !2, size: 192, align: 64, elements: !611, templateParams: !613, identifier: "9f1a1e5f83a022e3e0791433597cc36e")
!611 = !{!612}
!612 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !610, file: !2, baseType: !379, size: 128, align: 64, offset: 64)
!613 = !{!614}
!614 = !DITemplateTypeParameter(name: "B", type: !58)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "Owned", scope: !607, file: !2, baseType: !616, size: 192, align: 64)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Owned", scope: !604, file: !2, size: 192, align: 64, elements: !617, templateParams: !613, identifier: "976a40ca3fde1c4dbc0f1756cbc694ed")
!617 = !{!618}
!618 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !616, file: !2, baseType: !557, size: 192, align: 64)
!619 = !DIDerivedType(tag: DW_TAG_member, scope: !604, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!620 = !{!621}
!621 = !DILocalVariable(arg: 1, scope: !600, file: !307, line: 497, type: !603)
!622 = !{!623}
!623 = !DITemplateTypeParameter(name: "T", type: !604)
!624 = !DILocation(line: 497, column: 1, scope: !600)
!625 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h8b86d39701a91979E", scope: !49, file: !307, line: 497, type: !626, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !631, retainedNodes: !629)
!626 = !DISubroutineType(types: !627)
!627 = !{null, !628}
!628 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!629 = !{!630}
!630 = !DILocalVariable(arg: 1, scope: !625, file: !307, line: 497, type: !628)
!631 = !{!632}
!632 = !DITemplateTypeParameter(name: "T", type: !43)
!633 = !DILocation(line: 497, column: 1, scope: !625)
!634 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr58drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u5d$$GT$$GT$17h1c9c9a81b908475cE", scope: !49, file: !307, line: 497, type: !635, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !640, retainedNodes: !638)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !637}
!637 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !582, size: 64, align: 64, dwarfAddressSpace: 0)
!638 = !{!639}
!639 = !DILocalVariable(arg: 1, scope: !634, file: !307, line: 497, type: !637)
!640 = !{!641}
!641 = !DITemplateTypeParameter(name: "T", type: !582)
!642 = !DILocation(line: 497, column: 1, scope: !634)
!643 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8625306d68929b05E", scope: !49, file: !307, line: 497, type: !644, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !648, retainedNodes: !646)
!644 = !DISubroutineType(types: !645)
!645 = !{null, !531}
!646 = !{!647}
!647 = !DILocalVariable(arg: 1, scope: !643, file: !307, line: 497, type: !531)
!648 = !{!649}
!649 = !DITemplateTypeParameter(name: "T", type: !14)
!650 = !DILocation(line: 497, column: 1, scope: !643)
!651 = distinct !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE", scope: !653, file: !652, line: 1027, type: !668, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !661, declaration: !678, retainedNodes: !679)
!652 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!653 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", scope: !445, file: !2, size: 256, align: 64, elements: !654, templateParams: !23, identifier: "279c08265fe148cabcc7b3e64f0d8abd")
!654 = !{!655}
!655 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !653, file: !2, size: 256, align: 64, elements: !656, templateParams: !23, identifier: "f8f4a73ade9970f868299f66e8be0762", discriminator: !667)
!656 = !{!657, !663}
!657 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !655, file: !2, baseType: !658, size: 256, align: 64, extraData: i128 0)
!658 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !653, file: !2, size: 256, align: 64, elements: !659, templateParams: !661, identifier: "2a877efd991d226819b8faa0f7fe0501")
!659 = !{!660}
!660 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !658, file: !2, baseType: !579, size: 128, align: 64, offset: 64)
!661 = !{!589, !662}
!662 = !DITemplateTypeParameter(name: "E", type: !32)
!663 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !655, file: !2, baseType: !664, size: 256, align: 64)
!664 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !653, file: !2, size: 256, align: 64, elements: !665, templateParams: !661, identifier: "654d313ff24ca66f5f31aa631da7ede2")
!665 = !{!666}
!666 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !664, file: !2, baseType: !32, size: 256, align: 64)
!667 = !DIDerivedType(tag: DW_TAG_member, scope: !653, file: !2, baseType: !90, size: 64, align: 64, flags: DIFlagArtificial)
!668 = !DISubroutineType(types: !669)
!669 = !{!579, !653, !379, !670}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !671, size: 64, align: 64, dwarfAddressSpace: 0)
!671 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !672, file: !2, size: 192, align: 64, elements: !674, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!672 = !DINamespace(name: "location", scope: !673)
!673 = !DINamespace(name: "panic", scope: !50)
!674 = !{!675, !676, !677}
!675 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !671, file: !2, baseType: !379, size: 128, align: 64)
!676 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !671, file: !2, baseType: !405, size: 32, align: 32, offset: 128)
!677 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !671, file: !2, baseType: !405, size: 32, align: 32, offset: 160)
!678 = !DISubprogram(name: "expect<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", linkageName: "_ZN4core6result19Result$LT$T$C$E$GT$6expect17h466ee2b34e01a9fcE", scope: !653, file: !652, line: 1027, type: !668, scopeLine: 1027, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !661)
!679 = !{!680, !681, !682, !684}
!680 = !DILocalVariable(name: "self", arg: 1, scope: !651, file: !652, line: 1027, type: !653)
!681 = !DILocalVariable(name: "msg", arg: 2, scope: !651, file: !652, line: 1027, type: !379)
!682 = !DILocalVariable(name: "t", scope: !683, file: !652, line: 1032, type: !579, align: 8)
!683 = distinct !DILexicalBlock(scope: !651, file: !652, line: 1032, column: 13)
!684 = !DILocalVariable(name: "e", scope: !685, file: !652, line: 1033, type: !32, align: 8)
!685 = distinct !DILexicalBlock(scope: !651, file: !652, line: 1033, column: 13)
!686 = !DILocation(line: 1027, column: 19, scope: !651)
!687 = !DILocation(line: 1027, column: 25, scope: !651)
!688 = !DILocation(line: 1033, column: 17, scope: !685)
!689 = !DILocation(line: 1031, column: 15, scope: !651)
!690 = !DILocation(line: 1031, column: 9, scope: !651)
!691 = !DILocation(line: 1032, column: 16, scope: !651)
!692 = !{i64 1}
!693 = !DILocation(line: 1032, column: 16, scope: !683)
!694 = !DILocation(line: 1035, column: 6, scope: !651)
!695 = !DILocation(line: 1033, column: 17, scope: !651)
!696 = !DILocation(line: 1033, column: 23, scope: !685)
!697 = !DILocation(line: 1033, column: 44, scope: !651)
!698 = !DILocation(line: 1027, column: 5, scope: !651)
!699 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h32ccef046a02d066E", scope: !700, file: !220, line: 2252, type: !701, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !703)
!700 = !DINamespace(name: "{impl#53}", scope: !222)
!701 = !DISubroutineType(types: !702)
!702 = !{!221, !7}
!703 = !{!704, !705}
!704 = !DILocalVariable(name: "self", scope: !699, file: !220, line: 2252, type: !7, align: 1)
!705 = !DILocalVariable(arg: 1, scope: !699, file: !220, line: 2252, type: !7)
!706 = !DILocation(line: 2252, column: 15, scope: !699)
!707 = !DILocation(line: 2254, column: 6, scope: !699)
!708 = distinct !DISubprogram(name: "fmt", linkageName: "_ZN58_$LT$alloc..string..String$u20$as$u20$core..fmt..Debug$GT$3fmt17hf80a9b0967fff266E", scope: !710, file: !709, line: 2270, type: !711, scopeLine: 2270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !714)
!709 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/string.rs", directory: "", checksumkind: CSK_MD5, checksum: "95eca73ded9509588a664aca9823561e")
!710 = !DINamespace(name: "{impl#22}", scope: !558)
!711 = !DISubroutineType(types: !712)
!712 = !{!444, !713, !461}
!713 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::string::String", baseType: !557, size: 64, align: 64, dwarfAddressSpace: 0)
!714 = !{!715, !716}
!715 = !DILocalVariable(name: "self", arg: 1, scope: !708, file: !709, line: 2270, type: !713)
!716 = !DILocalVariable(name: "f", arg: 2, scope: !708, file: !709, line: 2270, type: !461)
!717 = !DILocation(line: 2270, column: 12, scope: !708)
!718 = !DILocalVariable(name: "self", arg: 1, scope: !719, file: !709, line: 2447, type: !713)
!719 = distinct !DISubprogram(name: "deref", linkageName: "_ZN65_$LT$alloc..string..String$u20$as$u20$core..ops..deref..Deref$GT$5deref17h55a6143d9b5a61e3E", scope: !720, file: !709, line: 2447, type: !721, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !723)
!720 = !DINamespace(name: "{impl#38}", scope: !558)
!721 = !DISubroutineType(types: !722)
!722 = !{!379, !713}
!723 = !{!718}
!724 = !DILocation(line: 2447, column: 14, scope: !719, inlinedAt: !725)
!725 = !DILocation(line: 2271, column: 26, scope: !708)
!726 = !DILocalVariable(name: "self", scope: !727, file: !728, line: 2609, type: !569, align: 8)
!727 = distinct !DISubprogram(name: "deref<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hab5d96fa8d9c5ab8E", scope: !729, file: !728, line: 2609, type: !730, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !733)
!728 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!729 = !DINamespace(name: "{impl#8}", scope: !40)
!730 = !DISubroutineType(types: !731)
!731 = !{!296, !732}
!732 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!733 = !{!726}
!734 = !DILocation(line: 2609, column: 14, scope: !727, inlinedAt: !735)
!735 = !DILocation(line: 2448, column: 43, scope: !719, inlinedAt: !725)
!736 = !DILocalVariable(name: "self", scope: !737, file: !728, line: 1237, type: !569, align: 8)
!737 = distinct !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17hdc20d7e4aa6439ccE", scope: !39, file: !728, line: 1237, type: !738, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !740, retainedNodes: !741)
!738 = !DISubroutineType(types: !739)
!739 = !{!57, !732}
!740 = !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17hdc20d7e4aa6439ccE", scope: !39, file: !728, line: 1237, type: !738, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!741 = !{!736}
!742 = !DILocation(line: 1237, column: 19, scope: !737, inlinedAt: !743)
!743 = !DILocation(line: 2610, column: 45, scope: !727, inlinedAt: !735)
!744 = !DILocalVariable(name: "self", scope: !745, file: !746, line: 222, type: !628, align: 8)
!745 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17he1c1f8a7a597d63aE", scope: !43, file: !746, line: 222, type: !747, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !751, retainedNodes: !752)
!746 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!747 = !DISubroutineType(types: !748)
!748 = !{!749, !750}
!749 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!751 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17he1c1f8a7a597d63aE", scope: !43, file: !746, line: 222, type: !747, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!752 = !{!744}
!753 = !DILocation(line: 222, column: 16, scope: !745, inlinedAt: !754)
!754 = !DILocation(line: 1240, column: 18, scope: !737, inlinedAt: !743)
!755 = !DILocation(line: 2270, column: 19, scope: !708)
!756 = !DILocalVariable(name: "self", scope: !757, file: !758, line: 106, type: !47, align: 8)
!757 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !758, line: 106, type: !759, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !761, retainedNodes: !762)
!758 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!759 = !DISubroutineType(types: !760)
!760 = !{!749, !47}
!761 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !758, line: 106, type: !759, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!762 = !{!756}
!763 = !DILocation(line: 106, column: 25, scope: !757, inlinedAt: !764)
!764 = !DILocation(line: 223, column: 18, scope: !745, inlinedAt: !754)
!765 = !DILocation(line: 223, column: 9, scope: !745, inlinedAt: !754)
!766 = !DILocalVariable(name: "self", arg: 1, scope: !767, file: !768, line: 325, type: !53)
!767 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !772)
!768 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!769 = !DISubroutineType(types: !770)
!770 = !{!749, !53}
!771 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!772 = !{!766}
!773 = !DILocation(line: 325, column: 25, scope: !767, inlinedAt: !774)
!774 = !DILocation(line: 107, column: 22, scope: !757, inlinedAt: !764)
!775 = !DILocation(line: 1240, column: 9, scope: !737, inlinedAt: !743)
!776 = !DILocalVariable(name: "data", arg: 1, scope: !777, file: !291, line: 93, type: !57)
!777 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h93a6eeed9b268014E", scope: !292, file: !291, line: 93, type: !294, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !778)
!778 = !{!776, !779}
!779 = !DILocalVariable(name: "len", arg: 2, scope: !777, file: !291, line: 93, type: !9)
!780 = !DILocation(line: 93, column: 43, scope: !777, inlinedAt: !781)
!781 = !DILocation(line: 2610, column: 18, scope: !727, inlinedAt: !735)
!782 = !DILocalVariable(name: "data", arg: 1, scope: !783, file: !307, line: 741, type: !57)
!783 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h1b006ee8b2666b94E", scope: !49, file: !307, line: 741, type: !308, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !784)
!784 = !{!782, !785}
!785 = !DILocalVariable(name: "len", arg: 2, scope: !783, file: !307, line: 741, type: !9)
!786 = !DILocation(line: 741, column: 38, scope: !783, inlinedAt: !787)
!787 = !DILocation(line: 101, column: 11, scope: !777, inlinedAt: !781)
!788 = !DILocalVariable(name: "self", arg: 1, scope: !789, file: !275, line: 59, type: !57)
!789 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hee49fc165bf262fcE", scope: !276, file: !275, line: 59, type: !320, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !790)
!790 = !{!788}
!791 = !DILocation(line: 59, column: 26, scope: !789, inlinedAt: !792)
!792 = !DILocation(line: 742, column: 25, scope: !783, inlinedAt: !787)
!793 = !DILocation(line: 2610, column: 55, scope: !727, inlinedAt: !735)
!794 = !DILocation(line: 93, column: 59, scope: !777, inlinedAt: !781)
!795 = !DILocation(line: 741, column: 54, scope: !783, inlinedAt: !787)
!796 = !DILocalVariable(name: "metadata", arg: 2, scope: !797, file: !332, line: 113, type: !9)
!797 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h797ac34cc92e22c3E", scope: !333, file: !332, line: 111, type: !334, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !798)
!798 = !{!799, !796}
!799 = !DILocalVariable(name: "data_address", arg: 1, scope: !797, file: !332, line: 112, type: !6)
!800 = !DILocation(line: 113, column: 5, scope: !797, inlinedAt: !801)
!801 = !DILocation(line: 742, column: 5, scope: !783, inlinedAt: !787)
!802 = !DILocation(line: 60, column: 9, scope: !789, inlinedAt: !792)
!803 = !DILocation(line: 112, column: 5, scope: !797, inlinedAt: !801)
!804 = !DILocation(line: 118, column: 36, scope: !797, inlinedAt: !801)
!805 = !DILocation(line: 118, column: 14, scope: !797, inlinedAt: !801)
!806 = !DILocalVariable(name: "v", arg: 1, scope: !807, file: !808, line: 173, type: !310)
!807 = distinct !DISubprogram(name: "from_utf8_unchecked", linkageName: "_ZN4core3str8converts19from_utf8_unchecked17hfd3f94d3b147ff80E", scope: !809, file: !808, line: 173, type: !811, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !813)
!808 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/converts.rs", directory: "", checksumkind: CSK_MD5, checksum: "da1fe9292a112b914c758915c9011305")
!809 = !DINamespace(name: "converts", scope: !810)
!810 = !DINamespace(name: "str", scope: !50)
!811 = !DISubroutineType(types: !812)
!812 = !{!379, !296}
!813 = !{!806}
!814 = !DILocation(line: 173, column: 41, scope: !807, inlinedAt: !815)
!815 = !DILocation(line: 2448, column: 18, scope: !719, inlinedAt: !725)
!816 = !DILocation(line: 2271, column: 9, scope: !708)
!817 = !DILocation(line: 2272, column: 6, scope: !708)
!818 = distinct !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE", scope: !579, file: !819, line: 261, type: !820, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !823, declaration: !822, retainedNodes: !825)
!819 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "6077afbc47f42db6dd4d4ab1ce5fcb00")
!820 = !DISubroutineType(types: !821)
!821 = !{!653, !379}
!822 = !DISubprogram(name: "new<&str>", linkageName: "_ZN5alloc3ffi5c_str7CString3new17h9c9aab13dd29e27dE", scope: !579, file: !819, line: 261, type: !820, scopeLine: 261, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !823)
!823 = !{!824}
!824 = !DITemplateTypeParameter(name: "T", type: !379)
!825 = !{!826}
!826 = !DILocalVariable(name: "t", arg: 1, scope: !818, file: !819, line: 261, type: !379)
!827 = !DILocation(line: 261, column: 34, scope: !818)
!828 = !DILocation(line: 316, column: 9, scope: !818)
!829 = !DILocation(line: 317, column: 6, scope: !818)
!830 = distinct !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E", scope: !579, file: !819, line: 450, type: !831, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !834, retainedNodes: !835)
!831 = !DISubroutineType(types: !832)
!832 = !{!833, !579}
!833 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !258, size: 64, align: 64, dwarfAddressSpace: 0)
!834 = !DISubprogram(name: "into_raw", linkageName: "_ZN5alloc3ffi5c_str7CString8into_raw17h057da91845677656E", scope: !579, file: !819, line: 450, type: !831, scopeLine: 450, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!835 = !{!836}
!836 = !DILocalVariable(name: "self", arg: 1, scope: !830, file: !819, line: 450, type: !579)
!837 = !DILocalVariable(name: "alloc", scope: !838, file: !839, line: 1104, type: !66, align: 1)
!838 = distinct !DILexicalBlock(scope: !840, file: !839, line: 1104, column: 9)
!839 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!840 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hdd908a958bb8bb4bE", scope: !841, file: !839, line: 1103, type: !843, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !853)
!841 = !DINamespace(name: "{impl#7}", scope: !842)
!842 = !DINamespace(name: "boxed", scope: !35)
!843 = !DISubroutineType(types: !844)
!844 = !{!845, !582}
!845 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8], alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !846, templateParams: !23, identifier: "cc8ffaf098c71a7acbea01616406d416")
!846 = !{!847, !852}
!847 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !845, file: !2, baseType: !848, size: 128, align: 64)
!848 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !849, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!849 = !{!850, !851}
!850 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !848, file: !2, baseType: !299, size: 64, align: 64)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !848, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!852 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !845, file: !2, baseType: !66, align: 8, offset: 128)
!853 = !{!854, !855, !837}
!854 = !DILocalVariable(name: "b", arg: 1, scope: !840, file: !839, line: 1103, type: !582)
!855 = !DILocalVariable(name: "leaked", scope: !838, file: !839, line: 1104, type: !856, align: 8)
!856 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8]>", scope: !48, file: !2, size: 128, align: 64, elements: !857, templateParams: !59, identifier: "988068c9b30508d1abe994f98ad2c9d2")
!857 = !{!858, !862}
!858 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !856, file: !2, baseType: !859, size: 128, align: 64)
!859 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !54, file: !2, size: 128, align: 64, elements: !860, templateParams: !59, identifier: "ea95251820f559e0bdd42ec243da4f79")
!860 = !{!861}
!861 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !859, file: !2, baseType: !310, size: 128, align: 64)
!862 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !856, file: !2, baseType: !863, align: 8)
!863 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8]>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "15efd8fb975c51a9da858377d68720a6")
!864 = !DILocation(line: 1104, column: 22, scope: !838, inlinedAt: !865)
!865 = !DILocation(line: 1052, column: 9, scope: !866, inlinedAt: !871)
!866 = distinct !DISubprogram(name: "into_raw<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8ea0c2bb0cec7b37E", scope: !841, file: !839, line: 1051, type: !867, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !869)
!867 = !DISubroutineType(types: !868)
!868 = !{!848, !582}
!869 = !{!870}
!870 = !DILocalVariable(name: "b", arg: 1, scope: !866, file: !839, line: 1051, type: !582)
!871 = !DILocation(line: 451, column: 9, scope: !830)
!872 = !DILocalVariable(name: "alloc", scope: !873, file: !839, line: 1121, type: !66, align: 1)
!873 = distinct !DILexicalBlock(scope: !874, file: !839, line: 1121, column: 9)
!874 = distinct !DISubprogram(name: "into_unique<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h011bd7222e0b3602E", scope: !841, file: !839, line: 1115, type: !875, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !881)
!875 = !DISubroutineType(types: !876)
!876 = !{!877, !582}
!877 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8]>, alloc::alloc::Global)", file: !2, size: 128, align: 64, elements: !878, templateParams: !23, identifier: "5c6a52449c877252da3b8bca76988aee")
!878 = !{!879, !880}
!879 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !877, file: !2, baseType: !856, size: 128, align: 64)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !877, file: !2, baseType: !66, align: 8, offset: 128)
!881 = !{!882, !872}
!882 = !DILocalVariable(name: "b", arg: 1, scope: !874, file: !839, line: 1115, type: !582)
!883 = !DILocation(line: 1121, column: 13, scope: !873, inlinedAt: !884)
!884 = !DILocation(line: 1104, column: 31, scope: !840, inlinedAt: !865)
!885 = !DILocalVariable(name: "src", scope: !886, file: !307, line: 1146, type: !893, align: 8)
!886 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h38a3c7ec81c6d740E", scope: !49, file: !307, line: 1146, type: !887, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !891, retainedNodes: !890)
!887 = !DISubroutineType(types: !888)
!888 = !{null, !889}
!889 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!890 = !{!885}
!891 = !{!892}
!892 = !DITemplateTypeParameter(name: "T", type: !66)
!893 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!894 = !DILocation(line: 1146, column: 29, scope: !886, inlinedAt: !895)
!895 = !DILocation(line: 1121, column: 30, scope: !874, inlinedAt: !884)
!896 = !DILocation(line: 450, column: 21, scope: !830)
!897 = !DILocalVariable(name: "self", arg: 1, scope: !898, file: !819, line: 604, type: !579)
!898 = distinct !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h89bc778442885099E", scope: !579, file: !819, line: 604, type: !899, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !901, retainedNodes: !902)
!899 = !DISubroutineType(types: !900)
!900 = !{!582, !579}
!901 = !DISubprogram(name: "into_inner", linkageName: "_ZN5alloc3ffi5c_str7CString10into_inner17h89bc778442885099E", scope: !579, file: !819, line: 604, type: !899, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!902 = !{!897, !903}
!903 = !DILocalVariable(name: "this", scope: !904, file: !819, line: 609, type: !905, align: 8)
!904 = distinct !DILexicalBlock(scope: !898, file: !819, line: 609, column: 9)
!905 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::ffi::c_str::CString>", scope: !906, file: !2, size: 128, align: 64, elements: !908, templateParams: !588, identifier: "3ede710c11c23e03d3d6bc37900ec2c5")
!906 = !DINamespace(name: "manually_drop", scope: !907)
!907 = !DINamespace(name: "mem", scope: !50)
!908 = !{!909}
!909 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !905, file: !2, baseType: !579, size: 128, align: 64)
!910 = !DILocation(line: 604, column: 19, scope: !898, inlinedAt: !911)
!911 = !DILocation(line: 451, column: 28, scope: !830)
!912 = !DILocalVariable(name: "value", arg: 1, scope: !913, file: !914, line: 70, type: !579)
!913 = distinct !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb6e8e059b46b4ce6E", scope: !905, file: !914, line: 70, type: !915, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !588, declaration: !917, retainedNodes: !918)
!914 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!915 = !DISubroutineType(types: !916)
!916 = !{!905, !579}
!917 = !DISubprogram(name: "new<alloc::ffi::c_str::CString>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb6e8e059b46b4ce6E", scope: !905, file: !914, line: 70, type: !915, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !588)
!918 = !{!912}
!919 = !DILocation(line: 70, column: 22, scope: !913, inlinedAt: !920)
!920 = !DILocation(line: 609, column: 20, scope: !898, inlinedAt: !911)
!921 = !DILocation(line: 609, column: 13, scope: !904, inlinedAt: !911)
!922 = !DILocalVariable(name: "self", arg: 1, scope: !923, file: !914, line: 152, type: !930)
!923 = distinct !DISubprogram(name: "deref<alloc::ffi::c_str::CString>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17he66d9bf5d8c24cb0E", scope: !924, file: !914, line: 152, type: !925, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !588, retainedNodes: !929)
!924 = !DINamespace(name: "{impl#2}", scope: !906)
!925 = !DISubroutineType(types: !926)
!926 = !{!927, !928}
!927 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::ffi::c_str::CString", baseType: !579, size: 64, align: 64, dwarfAddressSpace: 0)
!928 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !905, size: 64, align: 64, dwarfAddressSpace: 0)
!929 = !{!922}
!930 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::ffi::c_str::CString>", baseType: !905, size: 64, align: 64, dwarfAddressSpace: 0)
!931 = !DILocation(line: 152, column: 14, scope: !923, inlinedAt: !932)
!932 = !DILocation(line: 610, column: 29, scope: !904, inlinedAt: !911)
!933 = !DILocalVariable(name: "src", scope: !934, file: !307, line: 1146, type: !637, align: 8)
!934 = distinct !DISubprogram(name: "read<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr4read17hd92385cd51df4bdeE", scope: !49, file: !307, line: 1146, type: !935, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !640, retainedNodes: !938)
!935 = !DISubroutineType(types: !936)
!936 = !{!582, !937}
!937 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !582, size: 64, align: 64, dwarfAddressSpace: 0)
!938 = !{!933}
!939 = !DILocation(line: 1146, column: 29, scope: !934, inlinedAt: !940)
!940 = !DILocation(line: 610, column: 18, scope: !904, inlinedAt: !911)
!941 = !DILocalVariable(name: "self", arg: 1, scope: !942, file: !914, line: 152, type: !951)
!942 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hbfc25e6eae47f8f9E", scope: !924, file: !914, line: 152, type: !943, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !640, retainedNodes: !950)
!943 = !DISubroutineType(types: !944)
!944 = !{!945, !946}
!945 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !582, size: 64, align: 64, dwarfAddressSpace: 0)
!946 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !947, size: 64, align: 64, dwarfAddressSpace: 0)
!947 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", scope: !906, file: !2, size: 128, align: 64, elements: !948, templateParams: !640, identifier: "83d5423577e9bf6753c8ca84fb69a39")
!948 = !{!949}
!949 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !947, file: !2, baseType: !582, size: 128, align: 64)
!950 = !{!941}
!951 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8], alloc::alloc::Global>>", baseType: !947, size: 64, align: 64, dwarfAddressSpace: 0)
!952 = !DILocation(line: 152, column: 14, scope: !942, inlinedAt: !953)
!953 = !DILocation(line: 1178, column: 24, scope: !954, inlinedAt: !963)
!954 = distinct !DISubprogram(name: "leak<[u8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h3f44b5f590fded3aE", scope: !841, file: !839, line: 1174, type: !955, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !961)
!955 = !DISubroutineType(types: !956)
!956 = !{!957, !582}
!957 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !958, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!958 = !{!959, !960}
!959 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !957, file: !2, baseType: !299, size: 64, align: 64)
!960 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !957, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!961 = !{!962}
!962 = !DILocalVariable(name: "b", arg: 1, scope: !954, file: !839, line: 1174, type: !582)
!963 = !DILocation(line: 1122, column: 23, scope: !873, inlinedAt: !884)
!964 = !DILocalVariable(name: "self", scope: !965, file: !758, line: 106, type: !856, align: 8)
!965 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !856, file: !758, line: 106, type: !966, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !968, retainedNodes: !969)
!966 = !DISubroutineType(types: !967)
!967 = !{!848, !856}
!968 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !856, file: !758, line: 106, type: !966, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!969 = !{!964}
!970 = !DILocation(line: 106, column: 25, scope: !965, inlinedAt: !971)
!971 = !DILocation(line: 1178, column: 52, scope: !954, inlinedAt: !963)
!972 = !DILocation(line: 1104, column: 14, scope: !838, inlinedAt: !865)
!973 = !DILocalVariable(name: "pointer", arg: 1, scope: !974, file: !758, line: 194, type: !859)
!974 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h168ce4b6d88031bcE", scope: !975, file: !758, line: 194, type: !976, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !978)
!975 = !DINamespace(name: "{impl#11}", scope: !48)
!976 = !DISubroutineType(types: !977)
!977 = !{!856, !859}
!978 = !{!973}
!979 = !DILocation(line: 194, column: 13, scope: !974, inlinedAt: !980)
!980 = !DILocation(line: 184, column: 9, scope: !981, inlinedAt: !987)
!981 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hd508fed38e4c820cE", scope: !982, file: !758, line: 183, type: !983, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !985)
!982 = !DINamespace(name: "{impl#10}", scope: !48)
!983 = !DISubroutineType(types: !984)
!984 = !{!856, !957}
!985 = !{!986}
!986 = !DILocalVariable(name: "reference", arg: 1, scope: !981, file: !758, line: 183, type: !848)
!987 = !DILocation(line: 1122, column: 10, scope: !873, inlinedAt: !884)
!988 = !DILocalVariable(name: "self", scope: !989, file: !758, line: 106, type: !856, align: 8)
!989 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !856, file: !758, line: 106, type: !966, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !968, retainedNodes: !990)
!990 = !{!988}
!991 = !DILocation(line: 106, column: 25, scope: !989, inlinedAt: !992)
!992 = !DILocation(line: 1105, column: 17, scope: !838, inlinedAt: !865)
!993 = !DILocalVariable(name: "self", arg: 1, scope: !994, file: !768, line: 325, type: !859)
!994 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !859, file: !768, line: 325, type: !995, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !997, retainedNodes: !998)
!995 = !DISubroutineType(types: !996)
!996 = !{!848, !859}
!997 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !859, file: !768, line: 325, type: !995, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!998 = !{!993}
!999 = !DILocation(line: 325, column: 25, scope: !994, inlinedAt: !1000)
!1000 = !DILocation(line: 107, column: 22, scope: !989, inlinedAt: !992)
!1001 = !DILocation(line: 71, column: 9, scope: !913, inlinedAt: !920)
!1002 = !DILocation(line: 1179, column: 9, scope: !934, inlinedAt: !940)
!1003 = !DILocation(line: 1051, column: 21, scope: !866, inlinedAt: !871)
!1004 = !DILocation(line: 1103, column: 36, scope: !840, inlinedAt: !865)
!1005 = !DILocation(line: 1115, column: 24, scope: !874, inlinedAt: !884)
!1006 = !DILocation(line: 1174, column: 21, scope: !954, inlinedAt: !963)
!1007 = !DILocalVariable(name: "value", arg: 1, scope: !1008, file: !914, line: 70, type: !582)
!1008 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h74f09a19760af575E", scope: !947, file: !914, line: 70, type: !1009, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !640, declaration: !1011, retainedNodes: !1012)
!1009 = !DISubroutineType(types: !1010)
!1010 = !{!947, !582}
!1011 = !DISubprogram(name: "new<alloc::boxed::Box<[u8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h74f09a19760af575E", scope: !947, file: !914, line: 70, type: !1009, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !640)
!1012 = !{!1007}
!1013 = !DILocation(line: 70, column: 22, scope: !1008, inlinedAt: !953)
!1014 = !DILocation(line: 71, column: 9, scope: !1008, inlinedAt: !953)
!1015 = !DILocalVariable(name: "self", arg: 1, scope: !1016, file: !768, line: 325, type: !859)
!1016 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !859, file: !768, line: 325, type: !995, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !997, retainedNodes: !1017)
!1017 = !{!1015}
!1018 = !DILocation(line: 325, column: 25, scope: !1016, inlinedAt: !1019)
!1019 = !DILocation(line: 107, column: 22, scope: !965, inlinedAt: !971)
!1020 = !DILocation(line: 326, column: 9, scope: !1016, inlinedAt: !1019)
!1021 = !DILocation(line: 183, column: 13, scope: !981, inlinedAt: !987)
!1022 = !DILocalVariable(name: "reference", arg: 1, scope: !1023, file: !768, line: 809, type: !848)
!1023 = distinct !DISubprogram(name: "from<[u8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h6346c3a3afa532c3E", scope: !1024, file: !768, line: 809, type: !1025, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1027)
!1024 = !DINamespace(name: "{impl#17}", scope: !54)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{!859, !957}
!1027 = !{!1022}
!1028 = !DILocation(line: 809, column: 13, scope: !1023, inlinedAt: !1029)
!1029 = !DILocation(line: 184, column: 20, scope: !981, inlinedAt: !987)
!1030 = !DILocation(line: 811, column: 18, scope: !1023, inlinedAt: !1029)
!1031 = !DILocation(line: 326, column: 9, scope: !994, inlinedAt: !1000)
!1032 = !DILocation(line: 452, column: 6, scope: !830)
!1033 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E", scope: !43, file: !746, line: 239, type: !1034, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1062, retainedNodes: !1063)
!1034 = !DISubroutineType(types: !1035)
!1035 = !{!1036, !750}
!1036 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !386, file: !2, size: 192, align: 64, elements: !1037, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!1037 = !{!1038}
!1038 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1036, file: !2, size: 192, align: 64, elements: !1039, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !1061)
!1039 = !{!1040, !1057}
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !1038, file: !2, baseType: !1041, size: 192, align: 64, extraData: i128 0)
!1041 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !1036, file: !2, size: 192, align: 64, elements: !23, templateParams: !1042, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!1042 = !{!1043}
!1043 = !DITemplateTypeParameter(name: "T", type: !1044)
!1044 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !1045, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!1045 = !{!1046, !1047}
!1046 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1044, file: !2, baseType: !53, size: 64, align: 64)
!1047 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1044, file: !2, baseType: !1048, size: 128, align: 64, offset: 64)
!1048 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !1049, file: !2, size: 128, align: 64, elements: !1051, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!1049 = !DINamespace(name: "layout", scope: !1050)
!1050 = !DINamespace(name: "alloc", scope: !50)
!1051 = !{!1052, !1053}
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1048, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !1048, file: !2, baseType: !1054, size: 64, align: 64)
!1054 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !89, file: !2, size: 64, align: 64, elements: !1055, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!1055 = !{!1056}
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1054, file: !2, baseType: !88, size: 64, align: 64)
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !1038, file: !2, baseType: !1058, size: 192, align: 64)
!1058 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !1036, file: !2, size: 192, align: 64, elements: !1059, templateParams: !1042, identifier: "f170977a7efbc917ea4f74f876590a03")
!1059 = !{!1060}
!1060 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1058, file: !2, baseType: !1044, size: 192, align: 64)
!1061 = !DIDerivedType(tag: DW_TAG_member, scope: !1036, file: !2, baseType: !90, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!1062 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h5f659868775e12b7E", scope: !43, file: !746, line: 239, type: !1034, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1063 = !{!1064, !1065, !1067, !1069}
!1064 = !DILocalVariable(name: "self", arg: 1, scope: !1033, file: !746, line: 239, type: !750)
!1065 = !DILocalVariable(name: "align", scope: !1066, file: !746, line: 249, type: !9, align: 8)
!1066 = distinct !DILexicalBlock(scope: !1033, file: !746, line: 249, column: 17)
!1067 = !DILocalVariable(name: "size", scope: !1068, file: !746, line: 250, type: !9, align: 8)
!1068 = distinct !DILexicalBlock(scope: !1066, file: !746, line: 250, column: 17)
!1069 = !DILocalVariable(name: "layout", scope: !1070, file: !746, line: 251, type: !1048, align: 8)
!1070 = distinct !DILexicalBlock(scope: !1068, file: !746, line: 251, column: 17)
!1071 = !DILocation(line: 239, column: 23, scope: !1033)
!1072 = !DILocation(line: 251, column: 21, scope: !1070)
!1073 = !DILocalVariable(name: "self", arg: 1, scope: !1074, file: !768, line: 325, type: !53)
!1074 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1075)
!1075 = !{!1073}
!1076 = !DILocation(line: 325, column: 25, scope: !1074, inlinedAt: !1077)
!1077 = !DILocation(line: 142, column: 60, scope: !1078, inlinedAt: !1085)
!1078 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h41068880cdf51149E", scope: !47, file: !758, line: 139, type: !1079, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1082, declaration: !1081, retainedNodes: !1083)
!1079 = !DISubroutineType(types: !1080)
!1080 = !{!47, !47}
!1081 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h41068880cdf51149E", scope: !47, file: !758, line: 139, type: !1079, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1082)
!1082 = !{!60, !283}
!1083 = !{!1084}
!1084 = !DILocalVariable(name: "self", scope: !1078, file: !758, line: 139, type: !47, align: 8)
!1085 = !DILocation(line: 252, column: 32, scope: !1070)
!1086 = !DILocalVariable(name: "self", scope: !1087, file: !1088, line: 715, type: !47, align: 8)
!1087 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h70d0f53e7595c2e8E", scope: !1089, file: !1088, line: 715, type: !1091, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1094, retainedNodes: !1093)
!1088 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!1089 = !DINamespace(name: "{impl#3}", scope: !1090)
!1090 = !DINamespace(name: "convert", scope: !50)
!1091 = !DISubroutineType(types: !1092)
!1092 = !{!53, !47}
!1093 = !{!1086}
!1094 = !{!1095, !1096}
!1095 = !DITemplateTypeParameter(name: "T", type: !47)
!1096 = !DITemplateTypeParameter(name: "U", type: !53)
!1097 = !DILocation(line: 715, column: 13, scope: !1087, inlinedAt: !1098)
!1098 = !DILocation(line: 252, column: 39, scope: !1070)
!1099 = !DILocalVariable(name: "unique", scope: !1100, file: !768, line: 796, type: !47, align: 8)
!1100 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h3dd8199ef1f5c025E", scope: !1101, file: !768, line: 796, type: !1091, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1102)
!1101 = !DINamespace(name: "{impl#16}", scope: !54)
!1102 = !{!1099}
!1103 = !DILocation(line: 796, column: 13, scope: !1100, inlinedAt: !1104)
!1104 = !DILocation(line: 716, column: 9, scope: !1087, inlinedAt: !1098)
!1105 = !DILocalVariable(name: "self", scope: !1106, file: !758, line: 106, type: !47, align: 8)
!1106 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !758, line: 106, type: !759, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !761, retainedNodes: !1107)
!1107 = !{!1105}
!1108 = !DILocation(line: 106, column: 25, scope: !1106, inlinedAt: !1109)
!1109 = !DILocation(line: 799, column: 48, scope: !1100, inlinedAt: !1104)
!1110 = !DILocalVariable(name: "self", arg: 1, scope: !1111, file: !768, line: 325, type: !53)
!1111 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1112)
!1112 = !{!1110}
!1113 = !DILocation(line: 325, column: 25, scope: !1111, inlinedAt: !1114)
!1114 = !DILocation(line: 107, column: 22, scope: !1106, inlinedAt: !1109)
!1115 = !DILocation(line: 139, column: 26, scope: !1078, inlinedAt: !1085)
!1116 = !DILocation(line: 240, column: 12, scope: !1033)
!1117 = !DILocation(line: 240, column: 25, scope: !1033)
!1118 = !DILocation(line: 466, column: 5, scope: !1119, inlinedAt: !1123)
!1119 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17hf15aa9606b0823e5E", scope: !907, file: !1120, line: 465, type: !1121, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1120 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1121 = !DISubroutineType(types: !1122)
!1122 = !{!9}
!1123 = !DILocation(line: 249, column: 29, scope: !1033)
!1124 = !DILocation(line: 249, column: 21, scope: !1066)
!1125 = !DILocalVariable(name: "align", arg: 2, scope: !1126, file: !1127, line: 118, type: !9)
!1126 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6d9706a96dda15a6E", scope: !1048, file: !1127, line: 118, type: !1128, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1130, retainedNodes: !1131)
!1127 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!1128 = !DISubroutineType(types: !1129)
!1129 = !{!1048, !9, !9}
!1130 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6d9706a96dda15a6E", scope: !1048, file: !1127, line: 118, type: !1128, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1131 = !{!1132, !1125}
!1132 = !DILocalVariable(name: "size", arg: 1, scope: !1126, file: !1127, line: 118, type: !9)
!1133 = !DILocation(line: 118, column: 64, scope: !1126, inlinedAt: !1134)
!1134 = !DILocation(line: 251, column: 30, scope: !1068)
!1135 = !DILocalVariable(name: "align", arg: 1, scope: !1136, file: !1137, line: 77, type: !9)
!1136 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hebcb952ac896c2d0E", scope: !1054, file: !1137, line: 77, type: !1138, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1140, retainedNodes: !1141)
!1137 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!1138 = !DISubroutineType(types: !1139)
!1139 = !{!1054, !9}
!1140 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hebcb952ac896c2d0E", scope: !1054, file: !1137, line: 77, type: !1138, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1141 = !{!1135}
!1142 = !DILocation(line: 77, column: 39, scope: !1136, inlinedAt: !1143)
!1143 = !DILocation(line: 120, column: 40, scope: !1126, inlinedAt: !1134)
!1144 = !DILocalVariable(name: "align", arg: 1, scope: !1145, file: !1137, line: 80, type: !9)
!1145 = !DILexicalBlockFile(scope: !1146, file: !1137, discriminator: 0)
!1146 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !1148, file: !1147, line: 2507, type: !1150, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1152)
!1147 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!1148 = !DINamespace(name: "new_unchecked", scope: !1149)
!1149 = !DINamespace(name: "{impl#0}", scope: !89)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{null, !9}
!1152 = !{!1144}
!1153 = !DILocation(line: 80, column: 13, scope: !1145, inlinedAt: !1154)
!1154 = !DILocation(line: 2519, column: 13, scope: !1155, inlinedAt: !1143)
!1155 = !DILexicalBlockFile(scope: !1136, file: !1147, discriminator: 0)
!1156 = !DILocalVariable(name: "self", arg: 1, scope: !1157, file: !1158, line: 1267, type: !9)
!1157 = !DILexicalBlockFile(scope: !1159, file: !1158, discriminator: 0)
!1158 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!1159 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !1161, file: !1160, line: 2169, type: !1163, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1165)
!1160 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!1161 = !DINamespace(name: "{impl#11}", scope: !1162)
!1162 = !DINamespace(name: "num", scope: !50)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{!365, !9}
!1165 = !{!1156}
!1166 = !DILocation(line: 1267, column: 5, scope: !1157, inlinedAt: !1167)
!1167 = !DILocation(line: 82, column: 41, scope: !1145, inlinedAt: !1154)
!1168 = !DILocalVariable(name: "self", arg: 1, scope: !1169, file: !1158, line: 1267, type: !9)
!1169 = !DILexicalBlockFile(scope: !1170, file: !1158, discriminator: 0)
!1170 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !1161, file: !1160, line: 106, type: !1171, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1173)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{!405, !9}
!1173 = !{!1168}
!1174 = !DILocation(line: 1267, column: 5, scope: !1169, inlinedAt: !1175)
!1175 = !DILocation(line: 2170, column: 18, scope: !1159, inlinedAt: !1167)
!1176 = !DILocation(line: 313, column: 5, scope: !1177, inlinedAt: !1178)
!1177 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h8f1b8c073b82eec3E", scope: !907, file: !1120, line: 312, type: !1121, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !23)
!1178 = !DILocation(line: 250, column: 28, scope: !1066)
!1179 = !DILocalVariable(name: "self", arg: 1, scope: !1180, file: !1158, line: 1267, type: !9)
!1180 = !DILexicalBlockFile(scope: !1181, file: !1158, discriminator: 0)
!1181 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !1161, file: !1160, line: 601, type: !1182, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1184)
!1182 = !DISubroutineType(types: !1183)
!1183 = !{!9, !9, !9}
!1184 = !{!1179, !1185}
!1185 = !DILocalVariable(name: "rhs", arg: 2, scope: !1180, file: !1158, line: 1267, type: !9)
!1186 = !DILocation(line: 1267, column: 5, scope: !1180, inlinedAt: !1187)
!1187 = !DILocation(line: 250, column: 48, scope: !1066)
!1188 = !DILocation(line: 250, column: 62, scope: !1066)
!1189 = !DILocation(line: 250, column: 21, scope: !1068)
!1190 = !DILocation(line: 118, column: 51, scope: !1126, inlinedAt: !1134)
!1191 = !DILocation(line: 120, column: 18, scope: !1126, inlinedAt: !1134)
!1192 = !DILocation(line: 252, column: 23, scope: !1070)
!1193 = !DILocalVariable(name: "self", arg: 1, scope: !1194, file: !768, line: 448, type: !53)
!1194 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h2c8db63c5577a0efE", scope: !53, file: !768, line: 448, type: !1195, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1082, declaration: !1197, retainedNodes: !1198)
!1195 = !DISubroutineType(types: !1196)
!1196 = !{!53, !53}
!1197 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h2c8db63c5577a0efE", scope: !53, file: !768, line: 448, type: !1195, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1082)
!1198 = !{!1193}
!1199 = !DILocation(line: 448, column: 26, scope: !1194, inlinedAt: !1200)
!1200 = !DILocation(line: 142, column: 53, scope: !1078, inlinedAt: !1085)
!1201 = !DILocalVariable(name: "self", arg: 1, scope: !1202, file: !768, line: 325, type: !53)
!1202 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1203)
!1203 = !{!1201}
!1204 = !DILocation(line: 325, column: 25, scope: !1202, inlinedAt: !1205)
!1205 = !DILocation(line: 450, column: 46, scope: !1194, inlinedAt: !1200)
!1206 = !DILocation(line: 450, column: 41, scope: !1194, inlinedAt: !1200)
!1207 = !DILocalVariable(name: "ptr", arg: 1, scope: !1208, file: !768, line: 197, type: !749)
!1208 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1211, retainedNodes: !1212)
!1209 = !DISubroutineType(types: !1210)
!1210 = !{!53, !749}
!1211 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1212 = !{!1207}
!1213 = !DILocation(line: 197, column: 39, scope: !1208, inlinedAt: !1214)
!1214 = !DILocation(line: 450, column: 18, scope: !1194, inlinedAt: !1200)
!1215 = !DILocalVariable(name: "ptr", arg: 1, scope: !1216, file: !768, line: 200, type: !749)
!1216 = !DILexicalBlockFile(scope: !1217, file: !768, discriminator: 0)
!1217 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1218, file: !1147, line: 2507, type: !1220, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1222)
!1218 = !DINamespace(name: "new_unchecked", scope: !1219)
!1219 = !DINamespace(name: "{impl#3}", scope: !54)
!1220 = !DISubroutineType(types: !1221)
!1221 = !{null, !749}
!1222 = !{!1215}
!1223 = !DILocation(line: 200, column: 13, scope: !1216, inlinedAt: !1224)
!1224 = !DILocation(line: 2519, column: 13, scope: !1225, inlinedAt: !1214)
!1225 = !DILexicalBlockFile(scope: !1208, file: !1147, discriminator: 0)
!1226 = !DILocalVariable(name: "self", arg: 1, scope: !1227, file: !1228, line: 34, type: !749)
!1227 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1229, file: !1228, line: 34, type: !1231, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1233)
!1228 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!1229 = !DINamespace(name: "{impl#0}", scope: !1230)
!1230 = !DINamespace(name: "mut_ptr", scope: !49)
!1231 = !DISubroutineType(types: !1232)
!1232 = !{!365, !749}
!1233 = !{!1226}
!1234 = !DILocation(line: 34, column: 26, scope: !1227, inlinedAt: !1235)
!1235 = !DILocation(line: 200, column: 138, scope: !1216, inlinedAt: !1224)
!1236 = !DILocation(line: 201, column: 13, scope: !1208, inlinedAt: !1214)
!1237 = !DILocation(line: 326, column: 9, scope: !1074, inlinedAt: !1077)
!1238 = !DILocalVariable(name: "ptr", arg: 1, scope: !1239, file: !758, line: 88, type: !749)
!1239 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc9d288229c35405aE", scope: !47, file: !758, line: 88, type: !1240, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1242, retainedNodes: !1243)
!1240 = !DISubroutineType(types: !1241)
!1241 = !{!47, !749}
!1242 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc9d288229c35405aE", scope: !47, file: !758, line: 88, type: !1240, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1243 = !{!1238}
!1244 = !DILocation(line: 88, column: 39, scope: !1239, inlinedAt: !1245)
!1245 = !DILocation(line: 142, column: 18, scope: !1078, inlinedAt: !1085)
!1246 = !DILocalVariable(name: "ptr", arg: 1, scope: !1247, file: !768, line: 197, type: !749)
!1247 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1211, retainedNodes: !1248)
!1248 = !{!1246}
!1249 = !DILocation(line: 197, column: 39, scope: !1247, inlinedAt: !1250)
!1250 = !DILocation(line: 90, column: 36, scope: !1239, inlinedAt: !1245)
!1251 = !DILocalVariable(name: "ptr", arg: 1, scope: !1252, file: !768, line: 200, type: !749)
!1252 = !DILexicalBlockFile(scope: !1253, file: !768, discriminator: 0)
!1253 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1218, file: !1147, line: 2507, type: !1220, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1254)
!1254 = !{!1251}
!1255 = !DILocation(line: 200, column: 13, scope: !1252, inlinedAt: !1256)
!1256 = !DILocation(line: 2519, column: 13, scope: !1257, inlinedAt: !1250)
!1257 = !DILexicalBlockFile(scope: !1247, file: !1147, discriminator: 0)
!1258 = !DILocalVariable(name: "self", arg: 1, scope: !1259, file: !1228, line: 34, type: !749)
!1259 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1229, file: !1228, line: 34, type: !1231, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1260)
!1260 = !{!1258}
!1261 = !DILocation(line: 34, column: 26, scope: !1259, inlinedAt: !1262)
!1262 = !DILocation(line: 200, column: 138, scope: !1252, inlinedAt: !1256)
!1263 = !DILocation(line: 201, column: 13, scope: !1247, inlinedAt: !1250)
!1264 = !DILocation(line: 326, column: 9, scope: !1111, inlinedAt: !1114)
!1265 = !DILocalVariable(name: "ptr", arg: 1, scope: !1266, file: !768, line: 197, type: !749)
!1266 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1211, retainedNodes: !1267)
!1267 = !{!1265}
!1268 = !DILocation(line: 197, column: 39, scope: !1266, inlinedAt: !1269)
!1269 = !DILocation(line: 799, column: 18, scope: !1100, inlinedAt: !1104)
!1270 = !DILocalVariable(name: "ptr", arg: 1, scope: !1271, file: !768, line: 200, type: !749)
!1271 = !DILexicalBlockFile(scope: !1272, file: !768, discriminator: 0)
!1272 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1218, file: !1147, line: 2507, type: !1220, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1273)
!1273 = !{!1270}
!1274 = !DILocation(line: 200, column: 13, scope: !1271, inlinedAt: !1275)
!1275 = !DILocation(line: 2519, column: 13, scope: !1276, inlinedAt: !1269)
!1276 = !DILexicalBlockFile(scope: !1266, file: !1147, discriminator: 0)
!1277 = !DILocalVariable(name: "self", arg: 1, scope: !1278, file: !1228, line: 34, type: !749)
!1278 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1229, file: !1228, line: 34, type: !1231, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1279)
!1279 = !{!1277}
!1280 = !DILocation(line: 34, column: 26, scope: !1278, inlinedAt: !1281)
!1281 = !DILocation(line: 200, column: 138, scope: !1271, inlinedAt: !1275)
!1282 = !DILocation(line: 201, column: 13, scope: !1266, inlinedAt: !1269)
!1283 = !DILocation(line: 252, column: 22, scope: !1070)
!1284 = !{i64 1, i64 -9223372036854775807}
!1285 = !DILocation(line: 252, column: 17, scope: !1070)
!1286 = !DILocation(line: 240, column: 9, scope: !1033)
!1287 = !DILocation(line: 241, column: 13, scope: !1033)
!1288 = !DILocation(line: 255, column: 6, scope: !1033)
!1289 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he9ab2dba697873f4E", scope: !1291, file: !1290, line: 250, type: !1292, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1295)
!1290 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1291 = !DINamespace(name: "{impl#1}", scope: !67)
!1292 = !DISubroutineType(types: !1293)
!1293 = !{null, !1294, !53, !1048}
!1294 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !66, size: 64, align: 64, dwarfAddressSpace: 0)
!1295 = !{!1296, !1297, !1298}
!1296 = !DILocalVariable(name: "self", arg: 1, scope: !1289, file: !1290, line: 250, type: !1294)
!1297 = !DILocalVariable(name: "ptr", arg: 2, scope: !1289, file: !1290, line: 250, type: !53)
!1298 = !DILocalVariable(name: "layout", arg: 3, scope: !1289, file: !1290, line: 250, type: !1048)
!1299 = !DILocation(line: 250, column: 26, scope: !1289)
!1300 = !DILocation(line: 250, column: 33, scope: !1289)
!1301 = !DILocalVariable(name: "self", arg: 1, scope: !1302, file: !768, line: 325, type: !53)
!1302 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1303)
!1303 = !{!1301}
!1304 = !DILocation(line: 325, column: 25, scope: !1302, inlinedAt: !1305)
!1305 = !DILocation(line: 254, column: 34, scope: !1289)
!1306 = !DILocation(line: 250, column: 51, scope: !1289)
!1307 = !DILocalVariable(name: "self", arg: 1, scope: !1308, file: !1127, line: 128, type: !1314)
!1308 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1048, file: !1127, line: 128, type: !1309, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1312, retainedNodes: !1313)
!1309 = !DISubroutineType(types: !1310)
!1310 = !{!9, !1311}
!1311 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !1048, size: 64, align: 64, dwarfAddressSpace: 0)
!1312 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1048, file: !1127, line: 128, type: !1309, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1313 = !{!1307}
!1314 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !1048, size: 64, align: 64, dwarfAddressSpace: 0)
!1315 = !DILocation(line: 128, column: 23, scope: !1308, inlinedAt: !1316)
!1316 = !DILocation(line: 251, column: 19, scope: !1289)
!1317 = !DILocation(line: 251, column: 12, scope: !1289)
!1318 = !DILocation(line: 251, column: 9, scope: !1289)
!1319 = !DILocation(line: 326, column: 9, scope: !1302, inlinedAt: !1305)
!1320 = !DILocalVariable(name: "ptr", arg: 1, scope: !1321, file: !1290, line: 116, type: !749)
!1321 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17he02b59cd81e8cc84E", scope: !67, file: !1290, line: 116, type: !1322, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1324)
!1322 = !DISubroutineType(types: !1323)
!1323 = !{null, !749, !1048}
!1324 = !{!1320, !1325}
!1325 = !DILocalVariable(name: "layout", scope: !1321, file: !1290, line: 116, type: !1048, align: 8)
!1326 = !DILocation(line: 116, column: 23, scope: !1321, inlinedAt: !1327)
!1327 = !DILocation(line: 254, column: 22, scope: !1289)
!1328 = !DILocation(line: 254, column: 44, scope: !1289)
!1329 = !DILocation(line: 116, column: 37, scope: !1321, inlinedAt: !1327)
!1330 = !DILocalVariable(name: "self", scope: !1331, file: !1127, line: 128, type: !1314, align: 8)
!1331 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1048, file: !1127, line: 128, type: !1309, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1312, retainedNodes: !1332)
!1332 = !{!1330}
!1333 = !DILocation(line: 128, column: 23, scope: !1331, inlinedAt: !1334)
!1334 = !DILocation(line: 117, column: 41, scope: !1321, inlinedAt: !1327)
!1335 = !DILocalVariable(name: "self", scope: !1336, file: !1127, line: 139, type: !1314, align: 8)
!1336 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7059263f260fa4c0E", scope: !1048, file: !1127, line: 139, type: !1309, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1337, retainedNodes: !1338)
!1337 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7059263f260fa4c0E", scope: !1048, file: !1127, line: 139, type: !1309, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1338 = !{!1335}
!1339 = !DILocation(line: 139, column: 24, scope: !1336, inlinedAt: !1340)
!1340 = !DILocation(line: 117, column: 56, scope: !1321, inlinedAt: !1327)
!1341 = !DILocalVariable(name: "self", arg: 1, scope: !1342, file: !1137, line: 95, type: !1054)
!1342 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he82c22a5c51ee2adE", scope: !1054, file: !1137, line: 95, type: !1343, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1345, retainedNodes: !1346)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{!9, !1054}
!1345 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he82c22a5c51ee2adE", scope: !1054, file: !1137, line: 95, type: !1343, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1346 = !{!1341}
!1347 = !DILocation(line: 95, column: 27, scope: !1342, inlinedAt: !1348)
!1348 = !DILocation(line: 140, column: 20, scope: !1336, inlinedAt: !1340)
!1349 = !DILocation(line: 96, column: 9, scope: !1342, inlinedAt: !1348)
!1350 = !DILocation(line: 117, column: 14, scope: !1321, inlinedAt: !1327)
!1351 = !DILocation(line: 256, column: 6, scope: !1289)
!1352 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN64_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Debug$GT$3fmt17h2c04623c428c369aE", scope: !1354, file: !1353, line: 387, type: !1355, scopeLine: 387, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !613, retainedNodes: !1358)
!1353 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/borrow.rs", directory: "", checksumkind: CSK_MD5, checksum: "a232766830a9295f6f51490c129f729a")
!1354 = !DINamespace(name: "{impl#9}", scope: !605)
!1355 = !DISubroutineType(types: !1356)
!1356 = !{!444, !1357, !461}
!1357 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::borrow::Cow<str>", baseType: !604, size: 64, align: 64, dwarfAddressSpace: 0)
!1358 = !{!1359, !1360, !1361, !1364}
!1359 = !DILocalVariable(name: "self", arg: 1, scope: !1352, file: !1353, line: 387, type: !1357)
!1360 = !DILocalVariable(name: "f", arg: 2, scope: !1352, file: !1353, line: 387, type: !461)
!1361 = !DILocalVariable(name: "b", scope: !1362, file: !1353, line: 389, type: !1363, align: 8)
!1362 = distinct !DILexicalBlock(scope: !1352, file: !1353, line: 389, column: 13)
!1363 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut &str", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!1364 = !DILocalVariable(name: "o", scope: !1365, file: !1353, line: 390, type: !556, align: 8)
!1365 = distinct !DILexicalBlock(scope: !1352, file: !1353, line: 390, column: 13)
!1366 = !DILocation(line: 387, column: 12, scope: !1352)
!1367 = !DILocation(line: 389, column: 22, scope: !1362)
!1368 = !DILocation(line: 390, column: 19, scope: !1365)
!1369 = !DILocalVariable(name: "self", scope: !1370, file: !371, line: 2278, type: !1363, align: 8)
!1370 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN42_$LT$$RF$T$u20$as$u20$core..fmt..Debug$GT$3fmt17h7b604f944ebb3deaE", scope: !1371, file: !371, line: 2268, type: !1372, scopeLine: 2268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1375)
!1371 = !DINamespace(name: "{impl#53}", scope: !82)
!1372 = !DISubroutineType(types: !1373)
!1373 = !{!444, !1374, !461}
!1374 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&str", baseType: !379, size: 64, align: 64, dwarfAddressSpace: 0)
!1375 = !{!1369, !1376}
!1376 = !DILocalVariable(name: "f", arg: 2, scope: !1370, file: !371, line: 2278, type: !461)
!1377 = !DILocation(line: 2278, column: 1, scope: !1370, inlinedAt: !1378)
!1378 = !DILocation(line: 389, column: 32, scope: !1362)
!1379 = !DILocation(line: 387, column: 19, scope: !1352)
!1380 = !DILocation(line: 388, column: 15, scope: !1352)
!1381 = !DILocation(line: 388, column: 9, scope: !1352)
!1382 = !DILocation(line: 390, column: 29, scope: !1365)
!1383 = !DILocation(line: 390, column: 49, scope: !1352)
!1384 = !DILocation(line: 392, column: 6, scope: !1352)
!1385 = distinct !DISubprogram(name: "drop", linkageName: "_ZN68_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..drop..Drop$GT$4drop17he9470f9a49249e0dE", scope: !1386, file: !819, line: 701, type: !1387, scopeLine: 701, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1390)
!1386 = !DINamespace(name: "{impl#2}", scope: !33)
!1387 = !DISubroutineType(types: !1388)
!1388 = !{null, !1389}
!1389 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::ffi::c_str::CString", baseType: !579, size: 64, align: 64, dwarfAddressSpace: 0)
!1390 = !{!1391}
!1391 = !DILocalVariable(name: "self", arg: 1, scope: !1385, file: !819, line: 701, type: !1389)
!1392 = !DILocation(line: 695, column: 51, scope: !1393, inlinedAt: !1402)
!1393 = distinct !DISubprogram(name: "get_unchecked_mut<u8, usize>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$17get_unchecked_mut17h006af8f0cfe09314E", scope: !362, file: !361, line: 695, type: !1394, scopeLine: 695, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1400, retainedNodes: !1397)
!1394 = !DISubroutineType(types: !1395)
!1395 = !{!1396, !957, !9}
!1396 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!1397 = !{!1398, !1399}
!1398 = !DILocalVariable(name: "self", arg: 1, scope: !1393, file: !361, line: 695, type: !310)
!1399 = !DILocalVariable(name: "index", scope: !1393, file: !361, line: 695, type: !9, align: 8)
!1400 = !{!60, !1401}
!1401 = !DITemplateTypeParameter(name: "I", type: !9)
!1402 = !DILocation(line: 703, column: 25, scope: !1385)
!1403 = !DILocation(line: 246, column: 33, scope: !1404, inlinedAt: !1415)
!1404 = distinct !DISubprogram(name: "get_unchecked_mut<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut17h70ece4e7f83744adE", scope: !1406, file: !1405, line: 246, type: !1408, scopeLine: 246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1410)
!1405 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/index.rs", directory: "", checksumkind: CSK_MD5, checksum: "2d8902f47e6e51d421a0aa3542006c3f")
!1406 = !DINamespace(name: "{impl#2}", scope: !1407)
!1407 = !DINamespace(name: "index", scope: !293)
!1408 = !DISubroutineType(types: !1409)
!1409 = !{!749, !9, !848}
!1410 = !{!1411, !1412, !1413}
!1411 = !DILocalVariable(name: "self", scope: !1404, file: !1405, line: 246, type: !9, align: 8)
!1412 = !DILocalVariable(name: "slice", arg: 2, scope: !1404, file: !1405, line: 246, type: !848)
!1413 = !DILocalVariable(name: "this", scope: !1414, file: !1405, line: 247, type: !9, align: 8)
!1414 = distinct !DILexicalBlock(scope: !1404, file: !1405, line: 247, column: 9)
!1415 = !DILocation(line: 702, column: 30, scope: !1393, inlinedAt: !1402)
!1416 = !DILocation(line: 247, column: 13, scope: !1414, inlinedAt: !1415)
!1417 = !DILocation(line: 250, column: 13, scope: !1418, inlinedAt: !1426)
!1418 = !DILexicalBlockFile(scope: !1419, file: !1405, discriminator: 0)
!1419 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN75_$LT$usize$u20$as$u20$core..slice..index..SliceIndex$LT$$u5b$T$u5d$$GT$$GT$17get_unchecked_mut7runtime17h30176fa7f9e4e424E", scope: !1420, file: !1147, line: 2507, type: !1421, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1423)
!1420 = !DINamespace(name: "get_unchecked_mut", scope: !1406)
!1421 = !DISubroutineType(types: !1422)
!1422 = !{null, !9, !848}
!1423 = !{!1424, !1425}
!1424 = !DILocalVariable(name: "this", scope: !1418, file: !1405, line: 250, type: !9, align: 8)
!1425 = !DILocalVariable(name: "slice", arg: 2, scope: !1418, file: !1405, line: 250, type: !848)
!1426 = !DILocation(line: 2519, column: 13, scope: !1427, inlinedAt: !1415)
!1427 = !DILexicalBlockFile(scope: !1414, file: !1147, discriminator: 0)
!1428 = !DILocation(line: 1016, column: 35, scope: !1429, inlinedAt: !1435)
!1429 = distinct !DISubprogram(name: "add<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$3add17hf3840de69d5abc71E", scope: !1229, file: !1228, line: 1016, type: !1430, scopeLine: 1016, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1432)
!1430 = !DISubroutineType(types: !1431)
!1431 = !{!749, !749, !9}
!1432 = !{!1433, !1434}
!1433 = !DILocalVariable(name: "self", arg: 1, scope: !1429, file: !1228, line: 1016, type: !749)
!1434 = !DILocalVariable(name: "count", scope: !1429, file: !1228, line: 1016, type: !9, align: 8)
!1435 = !DILocation(line: 254, column: 32, scope: !1414, inlinedAt: !1415)
!1436 = !DILocation(line: 701, column: 13, scope: !1385)
!1437 = !DILocation(line: 703, column: 14, scope: !1385)
!1438 = !DILocation(line: 695, column: 40, scope: !1393, inlinedAt: !1402)
!1439 = !DILocation(line: 702, column: 48, scope: !1393, inlinedAt: !1402)
!1440 = !DILocation(line: 246, column: 39, scope: !1404, inlinedAt: !1415)
!1441 = !DILocalVariable(name: "self", arg: 1, scope: !1442, file: !1228, line: 1879, type: !848)
!1442 = distinct !DISubprogram(name: "len<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$3len17h618300165347d3ccE", scope: !1443, file: !1228, line: 1879, type: !1444, scopeLine: 1879, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1446)
!1443 = !DINamespace(name: "{impl#1}", scope: !1230)
!1444 = !DISubroutineType(types: !1445)
!1445 = !{!9, !848}
!1446 = !{!1441}
!1447 = !DILocation(line: 1879, column: 22, scope: !1442, inlinedAt: !1448)
!1448 = !DILocation(line: 252, column: 67, scope: !1418, inlinedAt: !1426)
!1449 = !DILocalVariable(name: "self", arg: 1, scope: !1450, file: !1228, line: 2015, type: !848)
!1450 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hd17feb9164fde577E", scope: !1443, file: !1228, line: 2015, type: !1451, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1453)
!1451 = !DISubroutineType(types: !1452)
!1452 = !{!749, !848}
!1453 = !{!1449}
!1454 = !DILocation(line: 2015, column: 29, scope: !1450, inlinedAt: !1455)
!1455 = !DILocation(line: 254, column: 19, scope: !1414, inlinedAt: !1415)
!1456 = !DILocation(line: 2016, column: 9, scope: !1450, inlinedAt: !1455)
!1457 = !DILocation(line: 1016, column: 29, scope: !1429, inlinedAt: !1435)
!1458 = !DILocation(line: 1021, column: 18, scope: !1429, inlinedAt: !1435)
!1459 = !DILocation(line: 703, column: 13, scope: !1385)
!1460 = !DILocation(line: 705, column: 6, scope: !1385)
!1461 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h44514aca75d5881aE", scope: !1462, file: !728, line: 3008, type: !1463, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1466)
!1462 = !DINamespace(name: "{impl#24}", scope: !40)
!1463 = !DISubroutineType(types: !1464)
!1464 = !{null, !1465}
!1465 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !39, size: 64, align: 64, dwarfAddressSpace: 0)
!1466 = !{!1467}
!1467 = !DILocalVariable(name: "self", arg: 1, scope: !1461, file: !728, line: 3008, type: !1465)
!1468 = !DILocation(line: 3008, column: 13, scope: !1461)
!1469 = !DILocalVariable(name: "self", arg: 1, scope: !1470, file: !728, line: 1270, type: !1465)
!1470 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hcc6a28c5024be876E", scope: !39, file: !728, line: 1270, type: !1471, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !1473, retainedNodes: !1474)
!1471 = !DISubroutineType(types: !1472)
!1472 = !{!749, !1465}
!1473 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hcc6a28c5024be876E", scope: !39, file: !728, line: 1270, type: !1471, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !68)
!1474 = !{!1469}
!1475 = !DILocation(line: 1270, column: 23, scope: !1470, inlinedAt: !1476)
!1476 = !DILocation(line: 3013, column: 67, scope: !1461)
!1477 = !DILocalVariable(name: "self", scope: !1478, file: !746, line: 222, type: !628, align: 8)
!1478 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17he1c1f8a7a597d63aE", scope: !43, file: !746, line: 222, type: !747, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, declaration: !751, retainedNodes: !1479)
!1479 = !{!1477}
!1480 = !DILocation(line: 222, column: 16, scope: !1478, inlinedAt: !1481)
!1481 = !DILocation(line: 1273, column: 18, scope: !1470, inlinedAt: !1476)
!1482 = !DILocalVariable(name: "self", scope: !1483, file: !758, line: 106, type: !47, align: 8)
!1483 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !758, line: 106, type: !759, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !761, retainedNodes: !1484)
!1484 = !{!1482}
!1485 = !DILocation(line: 106, column: 25, scope: !1483, inlinedAt: !1486)
!1486 = !DILocation(line: 223, column: 18, scope: !1478, inlinedAt: !1481)
!1487 = !DILocation(line: 223, column: 9, scope: !1478, inlinedAt: !1481)
!1488 = !DILocalVariable(name: "self", arg: 1, scope: !1489, file: !768, line: 325, type: !53)
!1489 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1490)
!1490 = !{!1488}
!1491 = !DILocation(line: 325, column: 25, scope: !1489, inlinedAt: !1492)
!1492 = !DILocation(line: 107, column: 22, scope: !1483, inlinedAt: !1486)
!1493 = !DILocation(line: 326, column: 9, scope: !1489, inlinedAt: !1492)
!1494 = !DILocalVariable(name: "data", arg: 1, scope: !1495, file: !307, line: 773, type: !749)
!1495 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h5fe2ae17ac5dbfd8E", scope: !49, file: !307, line: 773, type: !1496, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1498)
!1496 = !DISubroutineType(types: !1497)
!1497 = !{!848, !749, !9}
!1498 = !{!1494, !1499}
!1499 = !DILocalVariable(name: "len", arg: 2, scope: !1495, file: !307, line: 773, type: !9)
!1500 = !DILocation(line: 773, column: 42, scope: !1495, inlinedAt: !1501)
!1501 = !DILocation(line: 3013, column: 32, scope: !1461)
!1502 = !DILocalVariable(name: "self", arg: 1, scope: !1503, file: !1228, line: 58, type: !749)
!1503 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h27220c455e27265fE", scope: !1229, file: !1228, line: 58, type: !1504, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !323, retainedNodes: !1507)
!1504 = !DISubroutineType(types: !1505)
!1505 = !{!1506, !749}
!1506 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!1507 = !{!1502}
!1508 = !DILocation(line: 58, column: 26, scope: !1503, inlinedAt: !1509)
!1509 = !DILocation(line: 774, column: 29, scope: !1495, inlinedAt: !1501)
!1510 = !DILocation(line: 3013, column: 81, scope: !1461)
!1511 = !DILocation(line: 773, column: 56, scope: !1495, inlinedAt: !1501)
!1512 = !DILocalVariable(name: "metadata", arg: 2, scope: !1513, file: !332, line: 130, type: !9)
!1513 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hcf0008db4a06856fE", scope: !333, file: !332, line: 128, type: !1514, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1516)
!1514 = !DISubroutineType(types: !1515)
!1515 = !{!848, !1506, !9}
!1516 = !{!1517, !1512}
!1517 = !DILocalVariable(name: "data_address", arg: 1, scope: !1513, file: !332, line: 129, type: !1506)
!1518 = !DILocation(line: 130, column: 5, scope: !1513, inlinedAt: !1519)
!1519 = !DILocation(line: 774, column: 5, scope: !1495, inlinedAt: !1501)
!1520 = !DILocation(line: 59, column: 9, scope: !1503, inlinedAt: !1509)
!1521 = !DILocation(line: 129, column: 5, scope: !1513, inlinedAt: !1519)
!1522 = !DILocation(line: 135, column: 36, scope: !1513, inlinedAt: !1519)
!1523 = !DILocation(line: 135, column: 14, scope: !1513, inlinedAt: !1519)
!1524 = !DILocation(line: 3016, column: 6, scope: !1461)
!1525 = distinct !DISubprogram(name: "drop<[u8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h948afa8a68c05c4dE", scope: !1526, file: !839, line: 1227, type: !1527, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1530)
!1526 = !DINamespace(name: "{impl#8}", scope: !842)
!1527 = !DISubroutineType(types: !1528)
!1528 = !{null, !1529}
!1529 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8], alloc::alloc::Global>", baseType: !582, size: 64, align: 64, dwarfAddressSpace: 0)
!1530 = !{!1531, !1532, !1534}
!1531 = !DILocalVariable(name: "self", arg: 1, scope: !1525, file: !839, line: 1227, type: !1529)
!1532 = !DILocalVariable(name: "ptr", scope: !1533, file: !839, line: 1230, type: !856, align: 8)
!1533 = distinct !DILexicalBlock(scope: !1525, file: !839, line: 1230, column: 9)
!1534 = !DILocalVariable(name: "layout", scope: !1535, file: !839, line: 1233, type: !1048, align: 8)
!1535 = distinct !DILexicalBlock(scope: !1533, file: !839, line: 1233, column: 13)
!1536 = !DILocation(line: 1227, column: 13, scope: !1525)
!1537 = !DILocation(line: 1233, column: 17, scope: !1535)
!1538 = !DILocalVariable(name: "self", arg: 1, scope: !1539, file: !1127, line: 128, type: !1314)
!1539 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h793ee691df56ddadE", scope: !1048, file: !1127, line: 128, type: !1309, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1312, retainedNodes: !1540)
!1540 = !{!1538}
!1541 = !DILocation(line: 128, column: 23, scope: !1539, inlinedAt: !1542)
!1542 = !DILocation(line: 1234, column: 23, scope: !1535)
!1543 = !DILocalVariable(name: "self", arg: 1, scope: !1544, file: !768, line: 325, type: !53)
!1544 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1545)
!1545 = !{!1543}
!1546 = !DILocation(line: 325, column: 25, scope: !1544, inlinedAt: !1547)
!1547 = !DILocation(line: 142, column: 60, scope: !1548, inlinedAt: !1554)
!1548 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h32a57348f290dee0E", scope: !856, file: !758, line: 139, type: !1549, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1082, declaration: !1551, retainedNodes: !1552)
!1549 = !DISubroutineType(types: !1550)
!1550 = !{!47, !856}
!1551 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h32a57348f290dee0E", scope: !856, file: !758, line: 139, type: !1549, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1082)
!1552 = !{!1553}
!1553 = !DILocalVariable(name: "self", scope: !1548, file: !758, line: 139, type: !856, align: 8)
!1554 = !DILocation(line: 1235, column: 50, scope: !1535)
!1555 = !DILocalVariable(name: "unique", scope: !1556, file: !768, line: 796, type: !47, align: 8)
!1556 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h3dd8199ef1f5c025E", scope: !1101, file: !768, line: 796, type: !1091, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1557)
!1557 = !{!1555}
!1558 = !DILocation(line: 796, column: 13, scope: !1556, inlinedAt: !1559)
!1559 = !DILocation(line: 1235, column: 35, scope: !1535)
!1560 = !DILocalVariable(name: "self", scope: !1561, file: !758, line: 106, type: !47, align: 8)
!1561 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2c89b526eb52c62aE", scope: !47, file: !758, line: 106, type: !759, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !761, retainedNodes: !1562)
!1562 = !{!1560}
!1563 = !DILocation(line: 106, column: 25, scope: !1561, inlinedAt: !1564)
!1564 = !DILocation(line: 799, column: 48, scope: !1556, inlinedAt: !1559)
!1565 = !DILocalVariable(name: "self", arg: 1, scope: !1566, file: !768, line: 325, type: !53)
!1566 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdd87f3683fb4759bE", scope: !53, file: !768, line: 325, type: !769, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !771, retainedNodes: !1567)
!1567 = !{!1565}
!1568 = !DILocation(line: 325, column: 25, scope: !1566, inlinedAt: !1569)
!1569 = !DILocation(line: 107, column: 22, scope: !1561, inlinedAt: !1564)
!1570 = !DILocation(line: 1230, column: 13, scope: !1533)
!1571 = !DILocalVariable(name: "self", scope: !1572, file: !758, line: 106, type: !856, align: 8)
!1572 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6dbeba4c88a56a45E", scope: !856, file: !758, line: 106, type: !966, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !968, retainedNodes: !1573)
!1573 = !{!1571}
!1574 = !DILocation(line: 106, column: 25, scope: !1572, inlinedAt: !1575)
!1575 = !DILocation(line: 1233, column: 52, scope: !1533)
!1576 = !DILocation(line: 139, column: 26, scope: !1548, inlinedAt: !1554)
!1577 = !DILocation(line: 1230, column: 19, scope: !1525)
!1578 = !DILocalVariable(name: "self", arg: 1, scope: !1579, file: !768, line: 325, type: !859)
!1579 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !859, file: !768, line: 325, type: !995, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !997, retainedNodes: !1580)
!1580 = !{!1578}
!1581 = !DILocation(line: 325, column: 25, scope: !1579, inlinedAt: !1582)
!1582 = !DILocation(line: 107, column: 22, scope: !1572, inlinedAt: !1575)
!1583 = !DILocalVariable(name: "self", arg: 1, scope: !1584, file: !768, line: 448, type: !859)
!1584 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h5a40e3bbad1805e1E", scope: !859, file: !768, line: 448, type: !1585, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !1082, declaration: !1587, retainedNodes: !1588)
!1585 = !DISubroutineType(types: !1586)
!1586 = !{!53, !859}
!1587 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h5a40e3bbad1805e1E", scope: !859, file: !768, line: 448, type: !1585, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1082)
!1588 = !{!1583}
!1589 = !DILocation(line: 448, column: 26, scope: !1584, inlinedAt: !1590)
!1590 = !DILocation(line: 142, column: 53, scope: !1548, inlinedAt: !1554)
!1591 = !DILocalVariable(name: "self", arg: 1, scope: !1592, file: !768, line: 325, type: !859)
!1592 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7fad67ff33a73470E", scope: !859, file: !768, line: 325, type: !995, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !997, retainedNodes: !1593)
!1593 = !{!1591}
!1594 = !DILocation(line: 325, column: 25, scope: !1592, inlinedAt: !1595)
!1595 = !DILocation(line: 450, column: 46, scope: !1584, inlinedAt: !1590)
!1596 = !DILocation(line: 1233, column: 48, scope: !1533)
!1597 = !DILocalVariable(name: "t", arg: 1, scope: !1598, file: !1127, line: 197, type: !310)
!1598 = distinct !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h153997a176eac4d6E", scope: !1048, file: !1127, line: 197, type: !1599, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1601, retainedNodes: !1602)
!1599 = !DISubroutineType(types: !1600)
!1600 = !{!1048, !310}
!1601 = !DISubprogram(name: "for_value_raw<[u8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h153997a176eac4d6E", scope: !1048, file: !1127, line: 197, type: !1599, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !59)
!1602 = !{!1597, !1603, !1605}
!1603 = !DILocalVariable(name: "size", scope: !1604, file: !1127, line: 199, type: !9, align: 8)
!1604 = distinct !DILexicalBlock(scope: !1598, file: !1127, line: 199, column: 9)
!1605 = !DILocalVariable(name: "align", scope: !1604, file: !1127, line: 199, type: !9, align: 8)
!1606 = !DILocation(line: 197, column: 50, scope: !1598, inlinedAt: !1607)
!1607 = !DILocation(line: 1233, column: 26, scope: !1533)
!1608 = !DILocalVariable(name: "val", arg: 1, scope: !1609, file: !1120, line: 392, type: !310)
!1609 = distinct !DISubprogram(name: "size_of_val_raw<[u8]>", linkageName: "_ZN4core3mem15size_of_val_raw17he9377fd5c9c926f3E", scope: !907, file: !1120, line: 392, type: !1610, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1612)
!1610 = !DISubroutineType(types: !1611)
!1611 = !{!9, !310}
!1612 = !{!1608}
!1613 = !DILocation(line: 392, column: 48, scope: !1609, inlinedAt: !1614)
!1614 = !DILocation(line: 199, column: 39, scope: !1598, inlinedAt: !1607)
!1615 = !DILocalVariable(name: "val", arg: 1, scope: !1616, file: !1120, line: 534, type: !310)
!1616 = distinct !DISubprogram(name: "align_of_val_raw<[u8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hbd8fd70ac897ca05E", scope: !907, file: !1120, line: 534, type: !1610, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1617)
!1617 = !{!1615}
!1618 = !DILocation(line: 534, column: 49, scope: !1616, inlinedAt: !1619)
!1619 = !DILocation(line: 199, column: 64, scope: !1598, inlinedAt: !1607)
!1620 = !DILocation(line: 394, column: 14, scope: !1609, inlinedAt: !1614)
!1621 = !DILocation(line: 536, column: 14, scope: !1616, inlinedAt: !1619)
!1622 = !DILocation(line: 199, column: 38, scope: !1598, inlinedAt: !1607)
!1623 = !DILocation(line: 199, column: 14, scope: !1604, inlinedAt: !1607)
!1624 = !DILocalVariable(name: "size", arg: 1, scope: !1625, file: !1127, line: 118, type: !9)
!1625 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h6d9706a96dda15a6E", scope: !1048, file: !1127, line: 118, type: !1128, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1130, retainedNodes: !1626)
!1626 = !{!1624, !1627}
!1627 = !DILocalVariable(name: "align", arg: 2, scope: !1625, file: !1127, line: 118, type: !9)
!1628 = !DILocation(line: 118, column: 51, scope: !1625, inlinedAt: !1629)
!1629 = !DILocation(line: 201, column: 18, scope: !1604, inlinedAt: !1607)
!1630 = !DILocation(line: 199, column: 20, scope: !1604, inlinedAt: !1607)
!1631 = !DILocation(line: 118, column: 64, scope: !1625, inlinedAt: !1629)
!1632 = !DILocalVariable(name: "align", arg: 1, scope: !1633, file: !1137, line: 77, type: !9)
!1633 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hebcb952ac896c2d0E", scope: !1054, file: !1137, line: 77, type: !1138, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, declaration: !1140, retainedNodes: !1634)
!1634 = !{!1632}
!1635 = !DILocation(line: 77, column: 39, scope: !1633, inlinedAt: !1636)
!1636 = !DILocation(line: 120, column: 40, scope: !1625, inlinedAt: !1629)
!1637 = !DILocalVariable(name: "align", arg: 1, scope: !1638, file: !1137, line: 80, type: !9)
!1638 = !DILexicalBlockFile(scope: !1639, file: !1137, discriminator: 0)
!1639 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !1148, file: !1147, line: 2507, type: !1150, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1640)
!1640 = !{!1637}
!1641 = !DILocation(line: 80, column: 13, scope: !1638, inlinedAt: !1642)
!1642 = !DILocation(line: 2519, column: 13, scope: !1643, inlinedAt: !1636)
!1643 = !DILexicalBlockFile(scope: !1633, file: !1147, discriminator: 0)
!1644 = !DILocalVariable(name: "self", arg: 1, scope: !1645, file: !1158, line: 1267, type: !9)
!1645 = !DILexicalBlockFile(scope: !1646, file: !1158, discriminator: 0)
!1646 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !1161, file: !1160, line: 2169, type: !1163, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1647)
!1647 = !{!1644}
!1648 = !DILocation(line: 1267, column: 5, scope: !1645, inlinedAt: !1649)
!1649 = !DILocation(line: 82, column: 41, scope: !1638, inlinedAt: !1642)
!1650 = !DILocalVariable(name: "self", arg: 1, scope: !1651, file: !1158, line: 1267, type: !9)
!1651 = !DILexicalBlockFile(scope: !1652, file: !1158, discriminator: 0)
!1652 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !1161, file: !1160, line: 106, type: !1171, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !23, retainedNodes: !1653)
!1653 = !{!1650}
!1654 = !DILocation(line: 1267, column: 5, scope: !1651, inlinedAt: !1655)
!1655 = !DILocation(line: 2170, column: 18, scope: !1646, inlinedAt: !1649)
!1656 = !DILocation(line: 120, column: 18, scope: !1625, inlinedAt: !1629)
!1657 = !DILocation(line: 129, column: 9, scope: !1539, inlinedAt: !1542)
!1658 = !DILocation(line: 1234, column: 16, scope: !1535)
!1659 = !DILocation(line: 1234, column: 13, scope: !1535)
!1660 = !DILocation(line: 450, column: 41, scope: !1584, inlinedAt: !1590)
!1661 = !DILocalVariable(name: "ptr", arg: 1, scope: !1662, file: !768, line: 197, type: !749)
!1662 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1211, retainedNodes: !1663)
!1663 = !{!1661}
!1664 = !DILocation(line: 197, column: 39, scope: !1662, inlinedAt: !1665)
!1665 = !DILocation(line: 450, column: 18, scope: !1584, inlinedAt: !1590)
!1666 = !DILocalVariable(name: "ptr", arg: 1, scope: !1667, file: !768, line: 200, type: !749)
!1667 = !DILexicalBlockFile(scope: !1668, file: !768, discriminator: 0)
!1668 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1218, file: !1147, line: 2507, type: !1220, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1669)
!1669 = !{!1666}
!1670 = !DILocation(line: 200, column: 13, scope: !1667, inlinedAt: !1671)
!1671 = !DILocation(line: 2519, column: 13, scope: !1672, inlinedAt: !1665)
!1672 = !DILexicalBlockFile(scope: !1662, file: !1147, discriminator: 0)
!1673 = !DILocalVariable(name: "self", arg: 1, scope: !1674, file: !1228, line: 34, type: !749)
!1674 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1229, file: !1228, line: 34, type: !1231, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1675)
!1675 = !{!1673}
!1676 = !DILocation(line: 34, column: 26, scope: !1674, inlinedAt: !1677)
!1677 = !DILocation(line: 200, column: 138, scope: !1667, inlinedAt: !1671)
!1678 = !DILocation(line: 201, column: 13, scope: !1662, inlinedAt: !1665)
!1679 = !DILocation(line: 326, column: 9, scope: !1544, inlinedAt: !1547)
!1680 = !DILocalVariable(name: "ptr", arg: 1, scope: !1681, file: !758, line: 88, type: !749)
!1681 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc9d288229c35405aE", scope: !47, file: !758, line: 88, type: !1240, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1242, retainedNodes: !1682)
!1682 = !{!1680}
!1683 = !DILocation(line: 88, column: 39, scope: !1681, inlinedAt: !1684)
!1684 = !DILocation(line: 142, column: 18, scope: !1548, inlinedAt: !1554)
!1685 = !DILocalVariable(name: "ptr", arg: 1, scope: !1686, file: !768, line: 197, type: !749)
!1686 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1211, retainedNodes: !1687)
!1687 = !{!1685}
!1688 = !DILocation(line: 197, column: 39, scope: !1686, inlinedAt: !1689)
!1689 = !DILocation(line: 90, column: 36, scope: !1681, inlinedAt: !1684)
!1690 = !DILocalVariable(name: "ptr", arg: 1, scope: !1691, file: !768, line: 200, type: !749)
!1691 = !DILexicalBlockFile(scope: !1692, file: !768, discriminator: 0)
!1692 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1218, file: !1147, line: 2507, type: !1220, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1693)
!1693 = !{!1690}
!1694 = !DILocation(line: 200, column: 13, scope: !1691, inlinedAt: !1695)
!1695 = !DILocation(line: 2519, column: 13, scope: !1696, inlinedAt: !1689)
!1696 = !DILexicalBlockFile(scope: !1686, file: !1147, discriminator: 0)
!1697 = !DILocalVariable(name: "self", arg: 1, scope: !1698, file: !1228, line: 34, type: !749)
!1698 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1229, file: !1228, line: 34, type: !1231, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1699)
!1699 = !{!1697}
!1700 = !DILocation(line: 34, column: 26, scope: !1698, inlinedAt: !1701)
!1701 = !DILocation(line: 200, column: 138, scope: !1691, inlinedAt: !1695)
!1702 = !DILocation(line: 201, column: 13, scope: !1686, inlinedAt: !1689)
!1703 = !DILocation(line: 326, column: 9, scope: !1566, inlinedAt: !1569)
!1704 = !DILocalVariable(name: "ptr", arg: 1, scope: !1705, file: !768, line: 197, type: !749)
!1705 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h3958cda2b49e946eE", scope: !53, file: !768, line: 197, type: !1209, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, declaration: !1211, retainedNodes: !1706)
!1706 = !{!1704}
!1707 = !DILocation(line: 197, column: 39, scope: !1705, inlinedAt: !1708)
!1708 = !DILocation(line: 799, column: 18, scope: !1556, inlinedAt: !1559)
!1709 = !DILocalVariable(name: "ptr", arg: 1, scope: !1710, file: !768, line: 200, type: !749)
!1710 = !DILexicalBlockFile(scope: !1711, file: !768, discriminator: 0)
!1711 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h095ffb00448d7129E", scope: !1218, file: !1147, line: 2507, type: !1220, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1712)
!1712 = !{!1709}
!1713 = !DILocation(line: 200, column: 13, scope: !1710, inlinedAt: !1714)
!1714 = !DILocation(line: 2519, column: 13, scope: !1715, inlinedAt: !1708)
!1715 = !DILexicalBlockFile(scope: !1705, file: !1147, discriminator: 0)
!1716 = !DILocalVariable(name: "self", arg: 1, scope: !1717, file: !1228, line: 34, type: !749)
!1717 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5c3e5239a404d0d1E", scope: !1229, file: !1228, line: 34, type: !1231, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !59, retainedNodes: !1718)
!1718 = !{!1716}
!1719 = !DILocation(line: 34, column: 26, scope: !1717, inlinedAt: !1720)
!1720 = !DILocation(line: 200, column: 138, scope: !1710, inlinedAt: !1714)
!1721 = !DILocation(line: 201, column: 13, scope: !1705, inlinedAt: !1708)
!1722 = !DILocation(line: 1235, column: 17, scope: !1535)
!1723 = !DILocation(line: 1238, column: 6, scope: !1525)
!1724 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h59b29fe10420b00fE", scope: !1725, file: !746, line: 493, type: !1726, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !68, retainedNodes: !1729)
!1725 = !DINamespace(name: "{impl#3}", scope: !44)
!1726 = !DISubroutineType(types: !1727)
!1727 = !{null, !1728}
!1728 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !43, size: 64, align: 64, dwarfAddressSpace: 0)
!1729 = !{!1730, !1731, !1733}
!1730 = !DILocalVariable(name: "self", arg: 1, scope: !1724, file: !746, line: 493, type: !1728)
!1731 = !DILocalVariable(name: "ptr", scope: !1732, file: !746, line: 494, type: !53, align: 8)
!1732 = distinct !DILexicalBlock(scope: !1724, file: !746, line: 494, column: 60)
!1733 = !DILocalVariable(name: "layout", scope: !1732, file: !746, line: 494, type: !1048, align: 8)
!1734 = !DILocation(line: 493, column: 13, scope: !1724)
!1735 = !DILocation(line: 494, column: 38, scope: !1732)
!1736 = !DILocation(line: 494, column: 16, scope: !1732)
!1737 = !{i64 0, i64 -9223372036854775807}
!1738 = !DILocation(line: 494, column: 22, scope: !1732)
!1739 = !DILocation(line: 494, column: 27, scope: !1732)
!1740 = !DILocation(line: 495, column: 22, scope: !1732)
!1741 = !DILocation(line: 494, column: 9, scope: !1724)
!1742 = !DILocation(line: 497, column: 6, scope: !1724)
!1743 = distinct !DISubprogram(name: "main", linkageName: "_ZN10cstr_cargo4main17hef59152ad8270c22E", scope: !1745, file: !1744, line: 36, type: !21, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !77, templateParams: !23, retainedNodes: !1746)
!1744 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "60073557153f60814760ed7d2b444714")
!1745 = !DINamespace(name: "cstr_cargo", scope: null)
!1746 = !{!1747, !1749, !1751, !1753}
!1747 = !DILocalVariable(name: "original", scope: !1748, file: !1744, line: 38, type: !579, align: 8)
!1748 = distinct !DILexicalBlock(scope: !1743, file: !1744, line: 38, column: 5)
!1749 = !DILocalVariable(name: "ptr", scope: !1750, file: !1744, line: 40, type: !833, align: 8)
!1750 = distinct !DILexicalBlock(scope: !1748, file: !1744, line: 40, column: 5)
!1751 = !DILocalVariable(name: "rust_str", scope: !1752, file: !1744, line: 43, type: !604, align: 8)
!1752 = distinct !DILexicalBlock(scope: !1750, file: !1744, line: 43, column: 5)
!1753 = !DILocalVariable(name: "c1", scope: !1754, file: !1744, line: 52, type: !579, align: 8)
!1754 = distinct !DILexicalBlock(scope: !1750, file: !1744, line: 52, column: 5)
!1755 = !DILocation(line: 43, column: 9, scope: !1752)
!1756 = !DILocation(line: 52, column: 9, scope: !1754)
!1757 = !DILocation(line: 38, column: 20, scope: !1743)
!1758 = !DILocation(line: 38, column: 9, scope: !1748)
!1759 = !DILocation(line: 40, column: 28, scope: !1748)
!1760 = !DILocation(line: 40, column: 9, scope: !1750)
!1761 = !DILocation(line: 43, column: 20, scope: !1750)
!1762 = !DILocalVariable(name: "x", arg: 1, scope: !1763, file: !1764, line: 100, type: !1357)
!1763 = distinct !DISubprogram(name: "new_debug<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h8e736150ea4c38ecE", scope: !434, file: !1764, line: 100, type: !1765, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !622, declaration: !1767, retainedNodes: !1768)
!1764 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1765 = !DISubroutineType(types: !1766)
!1766 = !{!434, !1357}
!1767 = !DISubprogram(name: "new_debug<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument9new_debug17h8e736150ea4c38ecE", scope: !434, file: !1764, line: 100, type: !1765, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !622)
!1768 = !{!1762}
!1769 = !DILocation(line: 100, column: 36, scope: !1763, inlinedAt: !1770)
!1770 = distinct !DILocation(line: 46, column: 5, scope: !1752)
!1771 = !DILocalVariable(name: "x", arg: 1, scope: !1772, file: !1764, line: 83, type: !1357)
!1772 = distinct !DISubprogram(name: "new<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument3new17hc4d9b6a52245721fE", scope: !434, file: !1764, line: 83, type: !1773, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !77, templateParams: !622, declaration: !1776, retainedNodes: !1777)
!1773 = !DISubroutineType(types: !1774)
!1774 = !{!434, !1357, !1775}
!1775 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::borrow::Cow<str>, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1355, size: 64, align: 64, dwarfAddressSpace: 0)
!1776 = !DISubprogram(name: "new<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument3new17hc4d9b6a52245721fE", scope: !434, file: !1764, line: 83, type: !1773, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !622)
!1777 = !{!1771, !1778}
!1778 = !DILocalVariable(name: "f", arg: 2, scope: !1772, file: !1764, line: 83, type: !1775)
!1779 = !DILocation(line: 83, column: 19, scope: !1772, inlinedAt: !1780)
!1780 = distinct !DILocation(line: 101, column: 9, scope: !1763, inlinedAt: !1770)
!1781 = !DILocation(line: 101, column: 22, scope: !1763, inlinedAt: !1770)
!1782 = !DILocation(line: 83, column: 29, scope: !1772, inlinedAt: !1780)
!1783 = !DILocation(line: 92, column: 18, scope: !1772, inlinedAt: !1780)
!1784 = !DILocation(line: 102, column: 6, scope: !1763, inlinedAt: !1770)
!1785 = !DILocation(line: 47, column: 3, scope: !1750)
!1786 = !DILocation(line: 46, column: 5, scope: !1752)
!1787 = !DILocation(line: 49, column: 5, scope: !1750)
!1788 = !DILocation(line: 52, column: 14, scope: !1750)
!1789 = !DILocation(line: 55, column: 5, scope: !1750)
!1790 = !DILocation(line: 56, column: 2, scope: !1743)
!1791 = !DILocation(line: 36, column: 1, scope: !1743)
