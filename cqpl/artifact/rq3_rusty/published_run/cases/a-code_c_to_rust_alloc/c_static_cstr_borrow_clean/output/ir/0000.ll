; ModuleID = '/tmp/project/target/debug/deps/c_static_cstr_borrow_clean-2515390cd48f564a.ll'
source_filename = "3g6gag8wzbmvqulp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<u8>" = type {}
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"alloc::borrow::Cow<'_, str>::Borrowed" = type { [1 x i64], { ptr, i64 } }
%"alloc::borrow::Cow<'_, str>" = type { ptr, [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h33a1b137bb30afa7E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h081bbf964b98881eE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf140bd98f7a25b34E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf140bd98f7a25b34E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h937d0f1def246ac1E(ptr %f) unnamed_addr #0 !dbg !113 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !134
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !134
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !120, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !121, metadata !DIExpression()), !dbg !137
  call void @_ZN4core3ops8function6FnOnce9call_once17h3d92fa690717f360E(ptr %f), !dbg !138
  call void asm sideeffect "", "~{memory}"(), !dbg !139, !srcloc !140
  ret void, !dbg !141
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h593b0507c61e503aE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !142 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !150, metadata !DIExpression()), !dbg !156
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !151, metadata !DIExpression()), !dbg !157
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !152, metadata !DIExpression()), !dbg !158
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !153, metadata !DIExpression()), !dbg !159
  store ptr %main, ptr %_8, align 8, !dbg !160
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !161
  store i64 %0, ptr %_5, align 8, !dbg !161
  %v = load i64, ptr %_5, align 8, !dbg !162, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !162
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !154, metadata !DIExpression()), !dbg !163
  ret i64 %v, !dbg !164
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf140bd98f7a25b34E"(ptr align 8 %_1) unnamed_addr #2 !dbg !165 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !171, metadata !DIExpression(DW_OP_deref)), !dbg !172
  %_4 = load ptr, ptr %_1, align 8, !dbg !173, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h937d0f1def246ac1E(ptr %_4), !dbg !174
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h261ba822213de83aE"(), !dbg !174
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !175, metadata !DIExpression()), !dbg !193
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !195, metadata !DIExpression()), !dbg !204
  %_0 = zext i8 %self to i32, !dbg !206
  ret i32 %_0, !dbg !207
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17hb66397cf45568bc6E(ptr %ptr) unnamed_addr #2 !dbg !208 {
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
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !226, metadata !DIExpression()), !dbg !229
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !241
  %len = call i64 @_ZN4core3ffi5c_str4CStr8from_ptr9strlen_rt17h370cae52b10f9b5dE(ptr %ptr), !dbg !243
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !243
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !227, metadata !DIExpression()), !dbg !244
  store ptr %ptr, ptr %data.dbg.spill, align 8, !dbg !245
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !246, metadata !DIExpression()), !dbg !262
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !264, metadata !DIExpression()), !dbg !275
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !284
  %len1 = add i64 %len, 1, !dbg !286
  store i64 %len1, ptr %len.dbg.spill2, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !259, metadata !DIExpression()), !dbg !287
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !274, metadata !DIExpression()), !dbg !288
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill2, metadata !289, metadata !DIExpression()), !dbg !297
  store ptr %ptr, ptr %data_address.dbg.spill, align 8, !dbg !299
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !296, metadata !DIExpression()), !dbg !300
  store ptr %ptr, ptr %_9, align 8, !dbg !301
  %0 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !301
  store i64 %len1, ptr %0, align 8, !dbg !301
  %1 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !302
  %2 = load ptr, ptr %1, align 8, !dbg !302, !noundef !23
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !302
  %4 = load i64, ptr %3, align 8, !dbg !302, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !302
  store ptr %2, ptr %5, align 8, !dbg !302
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !302
  store i64 %4, ptr %6, align 8, !dbg !302
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 0, !dbg !302
  %bytes.0 = load ptr, ptr %7, align 8, !dbg !302, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_8, i32 0, i32 1, !dbg !302
  %bytes.1 = load i64, ptr %8, align 8, !dbg !302, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 0, !dbg !302
  store ptr %bytes.0, ptr %9, align 8, !dbg !302
  %10 = getelementptr inbounds { ptr, i64 }, ptr %bytes.dbg.spill, i32 0, i32 1, !dbg !302
  store i64 %bytes.1, ptr %10, align 8, !dbg !302
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !303, metadata !DIExpression()), !dbg !309
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !311, metadata !DIExpression()), !dbg !316
  call void @llvm.dbg.declare(metadata ptr %bytes.dbg.spill, metadata !318, metadata !DIExpression()), !dbg !326
  %11 = insertvalue { ptr, i64 } poison, ptr %bytes.0, 0, !dbg !328
  %12 = insertvalue { ptr, i64 } %11, i64 %bytes.1, 1, !dbg !328
  ret { ptr, i64 } %12, !dbg !328
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117hb6c40208048cd3b8E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !329 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !457, metadata !DIExpression()), !dbg !459
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !458, metadata !DIExpression()), !dbg !460
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !461
  br i1 %_4, label %bb1, label %bb2, !dbg !461

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !462
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !463
  %4 = zext i1 %_7 to i8, !dbg !461
  store i8 %4, ptr %_3, align 1, !dbg !461
  br label %bb3, !dbg !461

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !461
  br label %bb3, !dbg !461

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !461, !range !464, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !461
  br i1 %6, label %bb4, label %bb5, !dbg !461

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !465
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !466
  store ptr %pieces.0, ptr %7, align 8, !dbg !466
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !466
  store i64 %pieces.1, ptr %8, align 8, !dbg !466
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !466
  %10 = load ptr, ptr %9, align 8, !dbg !466, !align !467, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !466
  %12 = load i64, ptr %11, align 8, !dbg !466
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !466
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !466
  store ptr %10, ptr %14, align 8, !dbg !466
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !466
  store i64 %12, ptr %15, align 8, !dbg !466
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !466
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !466
  store ptr %args.0, ptr %17, align 8, !dbg !466
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !466
  store i64 %args.1, ptr %18, align 8, !dbg !466
  ret void, !dbg !468

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !469
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !469
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !469
  store i64 1, ptr %20, align 8, !dbg !469
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !470, metadata !DIExpression()), !dbg !476
  store ptr null, ptr %_16, align 8, !dbg !480
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !481
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !481
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !481
  store i64 1, ptr %22, align 8, !dbg !481
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !481
  %24 = load ptr, ptr %23, align 8, !dbg !481, !align !467, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !481
  %26 = load i64, ptr %25, align 8, !dbg !481
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !481
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !481
  store ptr %24, ptr %28, align 8, !dbg !481
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !481
  store i64 %26, ptr %29, align 8, !dbg !481
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !481
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !481
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !481
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !481
  store i64 0, ptr %32, align 8, !dbg !481
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !482
  unreachable, !dbg !482
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h081bbf964b98881eE"(ptr %_1) unnamed_addr #2 !dbg !483 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !492, metadata !DIExpression()), !dbg !497
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !493, metadata !DIExpression()), !dbg !497
  %0 = load ptr, ptr %_1, align 8, !dbg !497, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h38e6b47eaef95603E(ptr %0), !dbg !497
  ret i32 %_0, !dbg !497
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h38e6b47eaef95603E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !498 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !502, metadata !DIExpression()), !dbg !504
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !503, metadata !DIExpression()), !dbg !504
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf140bd98f7a25b34E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !504

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !504, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !504
  %4 = load i32, ptr %3, align 8, !dbg !504, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !504
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !504
  resume { ptr, i32 } %6, !dbg !504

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
  ret i32 %_0, !dbg !504
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h3d92fa690717f360E(ptr %_1) unnamed_addr #2 !dbg !505 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !507, metadata !DIExpression()), !dbg !511
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !508, metadata !DIExpression()), !dbg !511
  call void %_1(), !dbg !511
  ret void, !dbg !511
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h218ad58bfc7dc53aE"(ptr align 8 %_1) unnamed_addr #1 !dbg !512 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !548, metadata !DIExpression()), !dbg !551
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hbdbcf295cbf8ac53E"(ptr align 8 %_1), !dbg !551
  ret void, !dbg !551
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hbdbcf295cbf8ac53E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !552 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !557, metadata !DIExpression()), !dbg !560
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0fb071a2d12adeb0E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !560

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h4d87af40b6853251E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !560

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h4d87af40b6853251E"(ptr align 8 %_1), !dbg !560
  ret void, !dbg !560

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !560
  unreachable, !dbg !560

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !560, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !560
  %11 = load i32, ptr %10, align 8, !dbg !560, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !560
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !560
  resume { ptr, i32 } %13, !dbg !560
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17h4f2e75d50f323537E"(ptr align 8 %_1) unnamed_addr #1 !dbg !561 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !582, metadata !DIExpression()), !dbg !585
  %0 = load ptr, ptr %_1, align 8, !dbg !585, !noundef !23
  %1 = ptrtoint ptr %0 to i64, !dbg !585
  %2 = icmp eq i64 %1, 0, !dbg !585
  %_2 = select i1 %2, i64 0, i64 1, !dbg !585
  %3 = icmp eq i64 %_2, 0, !dbg !585
  br i1 %3, label %bb1, label %bb2, !dbg !585

bb1:                                              ; preds = %bb2, %start
  ret void, !dbg !585

bb2:                                              ; preds = %start
  call void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h218ad58bfc7dc53aE"(ptr align 8 %_1), !dbg !585
  br label %bb1, !dbg !585
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h4d87af40b6853251E"(ptr align 8 %_1) unnamed_addr #1 !dbg !586 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !591, metadata !DIExpression()), !dbg !594
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h33611c85ad874dbfE"(ptr align 8 %_1), !dbg !594
  ret void, !dbg !594
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h33a1b137bb30afa7E"(ptr align 8 %_1) unnamed_addr #2 !dbg !595 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !599, metadata !DIExpression()), !dbg !602
  ret void, !dbg !602
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$7is_null17h0dd09a482784d3fdE"(ptr %self) unnamed_addr #2 !dbg !603 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !607, metadata !DIExpression()), !dbg !609
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !610
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !619, metadata !DIExpression()), !dbg !624
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !626, metadata !DIExpression()), !dbg !629
  %_3 = ptrtoint ptr %self to i64, !dbg !631
  %_0 = icmp eq i64 %_3, 0, !dbg !632
  ret i1 %_0, !dbg !633
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h261ba822213de83aE"() unnamed_addr #2 !dbg !634 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !640, metadata !DIExpression()), !dbg !641
  ret i8 0, !dbg !642
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd2df9624e8762861E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !643 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !676, metadata !DIExpression()), !dbg !683
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !681, metadata !DIExpression()), !dbg !684
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !685, metadata !DIExpression()), !dbg !693
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !704, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !717, metadata !DIExpression()), !dbg !721
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !723, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !731, metadata !DIExpression()), !dbg !734
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !723, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !704, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !717, metadata !DIExpression()), !dbg !721
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !702, metadata !DIExpression()), !dbg !736
  br i1 false, label %bb1, label %bb2, !dbg !737

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !738
  %_4 = load i64, ptr %0, align 8, !dbg !738, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !738
  %1 = zext i1 %_3 to i8, !dbg !737
  store i8 %1, ptr %_2, align 1, !dbg !737
  br label %bb3, !dbg !737

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !737
  br label %bb3, !dbg !737

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !737, !range !464, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !737
  br i1 %3, label %bb4, label %bb5, !dbg !737

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !739
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !677, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !747, metadata !DIExpression()), !dbg !755
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !757, metadata !DIExpression()), !dbg !764
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !766, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !778, metadata !DIExpression()), !dbg !788
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !790, metadata !DIExpression()), !dbg !796
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !801, metadata !DIExpression()), !dbg !808
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !810
  %rhs = load i64, ptr %4, align 8, !dbg !810, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !807, metadata !DIExpression()), !dbg !808
  %size = mul nuw i64 1, %rhs, !dbg !808
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !808
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !679, metadata !DIExpression()), !dbg !811
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !754, metadata !DIExpression()), !dbg !812
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !813
  store i64 %size, ptr %5, align 8, !dbg !813
  store i64 1, ptr %layout, align 8, !dbg !813
  %self7 = load ptr, ptr %self, align 8, !dbg !814, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !702, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !815, metadata !DIExpression()), !dbg !821
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !823, metadata !DIExpression()), !dbg !826
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !829, metadata !DIExpression()), !dbg !835
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !837, metadata !DIExpression()), !dbg !845
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !848, metadata !DIExpression()), !dbg !856
  store ptr %self7, ptr %self1, align 8, !dbg !858
  %_20 = load ptr, ptr %self1, align 8, !dbg !859, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !859
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !860, metadata !DIExpression()), !dbg !866
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !868, metadata !DIExpression()), !dbg !871
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !873, metadata !DIExpression()), !dbg !877
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !880, metadata !DIExpression()), !dbg !883
  store ptr %_20, ptr %self2, align 8, !dbg !885
  %_25 = load ptr, ptr %self2, align 8, !dbg !886, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !886
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !887, metadata !DIExpression()), !dbg !890
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !892, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !899, metadata !DIExpression()), !dbg !902
  store ptr %_25, ptr %_11, align 8, !dbg !904
  %6 = load ptr, ptr %_11, align 8, !dbg !905, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !905
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !905
  %8 = load i64, ptr %7, align 8, !dbg !905, !range !906, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !905
  %10 = load i64, ptr %9, align 8, !dbg !905, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !905
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !905
  store i64 %8, ptr %12, align 8, !dbg !905
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !905
  store i64 %10, ptr %13, align 8, !dbg !905
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !907
  br label %bb6, !dbg !908

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !909
  store i64 0, ptr %14, align 8, !dbg !909
  br label %bb6, !dbg !908

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !910
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h49109d5c39603bf4E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !dbg !911 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !918, metadata !DIExpression()), !dbg !920
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !921, metadata !DIExpression()), !dbg !927
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !929, metadata !DIExpression()), !dbg !937
  %1 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  store ptr %1, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !939, metadata !DIExpression()), !dbg !945
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  store ptr %2, ptr %self.ref0.dbg.spill2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !947, metadata !DIExpression()), !dbg !953
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !919, metadata !DIExpression()), !dbg !955
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !956, metadata !DIExpression()), !dbg !959
  %self4 = load ptr, ptr %self, align 8, !dbg !961, !nonnull !23, !noundef !23
  store ptr %self4, ptr %self.dbg.spill5, align 8, !dbg !961
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !956, metadata !DIExpression()), !dbg !959
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !962, metadata !DIExpression()), !dbg !965
  store ptr %self4, ptr %data.dbg.spill, align 8, !dbg !967
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !968, metadata !DIExpression()), !dbg !972
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !974, metadata !DIExpression()), !dbg !978
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !980, metadata !DIExpression()), !dbg !983
  %3 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !985
  %len = load i64, ptr %3, align 8, !dbg !985, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !985
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !971, metadata !DIExpression()), !dbg !986
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !977, metadata !DIExpression()), !dbg !987
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !988, metadata !DIExpression()), !dbg !992
  store ptr %self4, ptr %data_address.dbg.spill, align 8, !dbg !994
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !991, metadata !DIExpression()), !dbg !995
  store ptr %self4, ptr %_14, align 8, !dbg !996
  %4 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !996
  store i64 %len, ptr %4, align 8, !dbg !996
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !997
  %6 = load ptr, ptr %5, align 8, !dbg !997, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !997
  %8 = load i64, ptr %7, align 8, !dbg !997, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !997
  store ptr %6, ptr %9, align 8, !dbg !997
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !997
  store i64 %8, ptr %10, align 8, !dbg !997
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !997
  %v.0 = load ptr, ptr %11, align 8, !dbg !997, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !997
  %v.1 = load i64, ptr %12, align 8, !dbg !997, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 0, !dbg !997
  store ptr %v.0, ptr %13, align 8, !dbg !997
  %14 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 1, !dbg !997
  store i64 %v.1, ptr %14, align 8, !dbg !997
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !998, metadata !DIExpression()), !dbg !1006
  %_0 = call zeroext i1 @"_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17h448a479b8f02be3aE"(ptr align 1 %v.0, i64 %v.1, ptr align 8 %f), !dbg !1008
  ret i1 %_0, !dbg !1009
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2c16e8843f023544E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1010 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1017, metadata !DIExpression()), !dbg !1020
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1018, metadata !DIExpression()), !dbg !1021
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1022, metadata !DIExpression()), !dbg !1025
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1019, metadata !DIExpression()), !dbg !1027
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1028, metadata !DIExpression()), !dbg !1036
  %2 = icmp eq i64 %layout.1, 0, !dbg !1038
  br i1 %2, label %bb2, label %bb1, !dbg !1038

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1039

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1040
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1041, metadata !DIExpression()), !dbg !1047
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1046, metadata !DIExpression()), !dbg !1050
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1051, metadata !DIExpression()), !dbg !1054
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1056, metadata !DIExpression()), !dbg !1060
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1046, metadata !DIExpression()), !dbg !1050
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1051, metadata !DIExpression()), !dbg !1054
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1056, metadata !DIExpression()), !dbg !1060
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1062, metadata !DIExpression()), !dbg !1068
  store i64 %layout.0, ptr %_8, align 8, !dbg !1070
  %_9 = load i64, ptr %_8, align 8, !dbg !1070, !range !906, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1070
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1070
  %_12 = and i1 %_10, %_11, !dbg !1070
  call void @llvm.assume(i1 %_12), !dbg !1070
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1071
  br label %bb3, !dbg !1039

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1072
}

; Function Attrs: nonlazybind uwtable
define internal zeroext i1 @"_ZN66_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Display$GT$3fmt17h41312dbd9611084fE"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #1 !dbg !1073 {
start:
  %f.dbg.spill = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %o.ref0.dbg.spill = alloca ptr, align 8
  %b.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_0 = alloca i8, align 1
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1080, metadata !DIExpression()), !dbg !1087
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  %1 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %0, i32 0, i32 1
  store ptr %1, ptr %b.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.ref0.dbg.spill, metadata !1082, metadata !DIExpression()), !dbg !1088
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  store ptr %2, ptr %o.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %o.ref0.dbg.spill, metadata !1085, metadata !DIExpression()), !dbg !1089
  %3 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  %4 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %3, i32 0, i32 1
  store ptr %4, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1090, metadata !DIExpression()), !dbg !1098
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1081, metadata !DIExpression()), !dbg !1100
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !1097, metadata !DIExpression()), !dbg !1098
  %5 = load ptr, ptr %self, align 8, !dbg !1101, !noundef !23
  %6 = ptrtoint ptr %5 to i64, !dbg !1101
  %7 = icmp eq i64 %6, 0, !dbg !1101
  %_3 = select i1 %7, i64 0, i64 1, !dbg !1101
  %8 = icmp eq i64 %_3, 0, !dbg !1102
  br i1 %8, label %bb3, label %bb1, !dbg !1102

bb3:                                              ; preds = %start
  %9 = getelementptr inbounds %"alloc::borrow::Cow<'_, str>::Borrowed", ptr %self, i32 0, i32 1, !dbg !1098
  %10 = getelementptr inbounds { ptr, i64 }, ptr %9, i32 0, i32 0, !dbg !1098
  %_5.0 = load ptr, ptr %10, align 8, !dbg !1098, !nonnull !23, !align !1103, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %9, i32 0, i32 1, !dbg !1098
  %_5.1 = load i64, ptr %11, align 8, !dbg !1098, !noundef !23
  %12 = call zeroext i1 @"_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17h448a479b8f02be3aE"(ptr align 1 %_5.0, i64 %_5.1, ptr align 8 %f), !dbg !1098
  %13 = zext i1 %12 to i8, !dbg !1098
  store i8 %13, ptr %_0, align 1, !dbg !1098
  br label %bb5, !dbg !1098

bb1:                                              ; preds = %start
  %14 = call zeroext i1 @"_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h49109d5c39603bf4E"(ptr align 8 %self, ptr align 8 %f), !dbg !1104
  %15 = zext i1 %14 to i8, !dbg !1104
  store i8 %15, ptr %_0, align 1, !dbg !1104
  br label %bb5, !dbg !1105

bb5:                                              ; preds = %bb1, %bb3
  %16 = load i8, ptr %_0, align 1, !dbg !1106, !range !464, !noundef !23
  %17 = trunc i8 %16 to i1, !dbg !1106
  ret i1 %17, !dbg !1106

bb2:                                              ; No predecessors!
  unreachable, !dbg !1101
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0fb071a2d12adeb0E"(ptr align 8 %self) unnamed_addr #1 !dbg !1107 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1113, metadata !DIExpression()), !dbg !1114
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1121
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !467, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1123, metadata !DIExpression()), !dbg !1126
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1128, metadata !DIExpression()), !dbg !1131
  %self2 = load ptr, ptr %self, align 8, !dbg !1133, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1133
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1128, metadata !DIExpression()), !dbg !1131
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1134, metadata !DIExpression()), !dbg !1137
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1139
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1140, metadata !DIExpression()), !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1152, metadata !DIExpression()), !dbg !1158
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1160
  %len = load i64, ptr %1, align 8, !dbg !1160, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1160
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1149, metadata !DIExpression()), !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1162, metadata !DIExpression()), !dbg !1168
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1170
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1167, metadata !DIExpression()), !dbg !1171
  store ptr %self2, ptr %_10, align 8, !dbg !1172
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1172
  store i64 %len, ptr %2, align 8, !dbg !1172
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1173
  %4 = load ptr, ptr %3, align 8, !dbg !1173, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1173
  %6 = load i64, ptr %5, align 8, !dbg !1173, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1173
  store ptr %4, ptr %7, align 8, !dbg !1173
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1173
  store i64 %6, ptr %8, align 8, !dbg !1173
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1173
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1173, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1173
  %_2.1 = load i64, ptr %10, align 8, !dbg !1173, !noundef !23
  ret void, !dbg !1174
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h33611c85ad874dbfE"(ptr align 8 %self) unnamed_addr #1 !dbg !1175 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1185
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd2df9624e8762861E"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1186
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1187
  %1 = load i64, ptr %0, align 8, !dbg !1187, !range !1188, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1187
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1187
  %3 = icmp eq i64 %_4, 1, !dbg !1187
  br i1 %3, label %bb2, label %bb4, !dbg !1187

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1189, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1189
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1182, metadata !DIExpression()), !dbg !1189
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1190
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1190
  %layout.0 = load i64, ptr %5, align 8, !dbg !1190, !range !906, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1190
  %layout.1 = load i64, ptr %6, align 8, !dbg !1190, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1190
  store i64 %layout.0, ptr %7, align 8, !dbg !1190
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1190
  store i64 %layout.1, ptr %8, align 8, !dbg !1190
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1184, metadata !DIExpression()), !dbg !1190
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2c16e8843f023544E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1191
  br label %bb4, !dbg !1192

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1193
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN26c_static_cstr_borrow_clean4main17h55f5a416a2a9d7abE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1194 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_12 = alloca %"alloc::borrow::Cow<'_, str>", align 8
  %_9 = alloca [1 x { ptr, ptr }], align 8
  %_5 = alloca %"core::fmt::Arguments<'_>", align 8
  %p = call ptr @c_static_string(), !dbg !1200
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1200
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1198, metadata !DIExpression()), !dbg !1201
  %_2 = call zeroext i1 @"_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$7is_null17h0dd09a482784d3fdE"(ptr %p), !dbg !1202
  br i1 %_2, label %bb9, label %bb3, !dbg !1202

bb3:                                              ; preds = %start
  %1 = call { ptr, i64 } @_ZN4core3ffi5c_str4CStr8from_ptr17hb66397cf45568bc6E(ptr %p), !dbg !1203
  %_14.0 = extractvalue { ptr, i64 } %1, 0, !dbg !1203
  %_14.1 = extractvalue { ptr, i64 } %1, 1, !dbg !1203
  call void @"_ZN5alloc3ffi5c_str40_$LT$impl$u20$core..ffi..c_str..CStr$GT$15to_string_lossy17hf1f7811123a1ee53E"(ptr sret(%"alloc::borrow::Cow<'_, str>") align 8 %_12, ptr align 1 %_14.0, i64 %_14.1), !dbg !1203
  store ptr %_12, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1204, metadata !DIExpression()), !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1213, metadata !DIExpression()), !dbg !1221
  store ptr @"_ZN66_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Display$GT$3fmt17h41312dbd9611084fE", ptr %f.dbg.spill.i, align 8, !dbg !1223
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1220, metadata !DIExpression()), !dbg !1224
  store ptr %_12, ptr %_0.i, align 8, !dbg !1225
  %2 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1225
  store ptr @"_ZN66_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Display$GT$3fmt17h41312dbd9611084fE", ptr %2, align 8, !dbg !1225
  %3 = load ptr, ptr %_0.i, align 8, !dbg !1226, !nonnull !23, !align !1103, !noundef !23
  %4 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1226
  %5 = load ptr, ptr %4, align 8, !dbg !1226, !nonnull !23, !noundef !23
  %6 = insertvalue { ptr, ptr } poison, ptr %3, 0, !dbg !1226
  %7 = insertvalue { ptr, ptr } %6, ptr %5, 1, !dbg !1226
  br label %bb6, !dbg !1226

bb9:                                              ; preds = %bb8, %start
  ret void, !dbg !1227

bb10:                                             ; preds = %cleanup
  invoke void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17h4f2e75d50f323537E"(ptr align 8 %_12) #11
          to label %bb11 unwind label %terminate, !dbg !1228

cleanup:                                          ; preds = %bb7, %bb6
  %8 = landingpad { ptr, i32 }
          cleanup
  %9 = extractvalue { ptr, i32 } %8, 0
  %10 = extractvalue { ptr, i32 } %8, 1
  %11 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %9, ptr %11, align 8
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %10, ptr %12, align 8
  br label %bb10

bb6:                                              ; preds = %bb3
  %_10.0 = extractvalue { ptr, ptr } %7, 0, !dbg !1228
  %_10.1 = extractvalue { ptr, ptr } %7, 1, !dbg !1228
  %13 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_9, i64 0, i64 0, !dbg !1228
  %14 = getelementptr inbounds { ptr, ptr }, ptr %13, i32 0, i32 0, !dbg !1228
  store ptr %_10.0, ptr %14, align 8, !dbg !1228
  %15 = getelementptr inbounds { ptr, ptr }, ptr %13, i32 0, i32 1, !dbg !1228
  store ptr %_10.1, ptr %15, align 8, !dbg !1228
  invoke void @_ZN4core3fmt9Arguments6new_v117hb6c40208048cd3b8E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_5, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_9, i64 1)
          to label %bb7 unwind label %cleanup, !dbg !1228

bb7:                                              ; preds = %bb6
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_5)
          to label %bb8 unwind label %cleanup, !dbg !1228

bb8:                                              ; preds = %bb7
  call void @"_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17h4f2e75d50f323537E"(ptr align 8 %_12), !dbg !1228
  br label %bb9, !dbg !1228

terminate:                                        ; preds = %bb10
  %16 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %17 = extractvalue { ptr, i32 } %16, 0
  %18 = extractvalue { ptr, i32 } %16, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1229
  unreachable, !dbg !1229

bb11:                                             ; preds = %bb10
  %19 = load ptr, ptr %0, align 8, !dbg !1229, !noundef !23
  %20 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1229
  %21 = load i32, ptr %20, align 8, !dbg !1229, !noundef !23
  %22 = insertvalue { ptr, i32 } poison, ptr %19, 0, !dbg !1229
  %23 = insertvalue { ptr, i32 } %22, i32 %21, 1, !dbg !1229
  resume { ptr, i32 } %23, !dbg !1229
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
declare zeroext i1 @"_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17h448a479b8f02be3aE"(ptr align 1, i64, ptr align 8) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #7

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #8

; Function Attrs: nonlazybind uwtable
declare ptr @c_static_string() unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @"_ZN5alloc3ffi5c_str40_$LT$impl$u20$core..ffi..c_str..CStr$GT$15to_string_lossy17hf1f7811123a1ee53E"(ptr sret(%"alloc::borrow::Cow<'_, str>") align 8, ptr align 1, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h593b0507c61e503aE(ptr @_ZN26c_static_cstr_borrow_clean4main17h55f5a416a2a9d7abE, i64 %3, ptr %1, i8 0)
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !112, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/3g6gag8wzbmvqulp", directory: "/tmp/project")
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
!43 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !44, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagEnumClass, elements: !47)
!44 = !DINamespace(name: "alignment", scope: !45)
!45 = !DINamespace(name: "ptr", scope: !36)
!46 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!47 = !{!48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111}
!48 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!112 = !{!0}
!113 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h937d0f1def246ac1E", scope: !115, file: !114, line: 131, type: !117, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !123, retainedNodes: !119)
!114 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!115 = !DINamespace(name: "backtrace", scope: !116)
!116 = !DINamespace(name: "sys_common", scope: !17)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !20}
!119 = !{!120, !121}
!120 = !DILocalVariable(name: "f", arg: 1, scope: !113, file: !114, line: 131, type: !20)
!121 = !DILocalVariable(name: "result", scope: !122, file: !114, line: 135, type: !7, align: 1)
!122 = distinct !DILexicalBlock(scope: !113, file: !114, line: 135, column: 5)
!123 = !{!124, !125}
!124 = !DITemplateTypeParameter(name: "F", type: !20)
!125 = !DITemplateTypeParameter(name: "T", type: !7)
!126 = !DILocalVariable(name: "dummy", scope: !127, file: !128, line: 292, type: !7, align: 1)
!127 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h033de6b3615d9827E", scope: !129, file: !128, line: 292, type: !130, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !132)
!128 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!129 = !DINamespace(name: "hint", scope: !36)
!130 = !DISubroutineType(types: !131)
!131 = !{null, !7}
!132 = !{!126}
!133 = !{!125}
!134 = !DILocation(line: 292, column: 27, scope: !127, inlinedAt: !135)
!135 = !DILocation(line: 138, column: 5, scope: !122)
!136 = !DILocation(line: 131, column: 43, scope: !113)
!137 = !DILocation(line: 135, column: 9, scope: !122)
!138 = !DILocation(line: 135, column: 18, scope: !113)
!139 = !DILocation(line: 293, column: 5, scope: !127, inlinedAt: !135)
!140 = !{i32 2631095}
!141 = !DILocation(line: 141, column: 2, scope: !113)
!142 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h593b0507c61e503aE", scope: !16, file: !143, line: 159, type: !144, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !149)
!143 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!144 = !DISubroutineType(types: !145)
!145 = !{!146, !20, !146, !147, !37}
!146 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !148, size: 64, align: 64, dwarfAddressSpace: 0)
!148 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!149 = !{!150, !151, !152, !153, !154}
!150 = !DILocalVariable(name: "main", arg: 1, scope: !142, file: !143, line: 160, type: !20)
!151 = !DILocalVariable(name: "argc", arg: 2, scope: !142, file: !143, line: 161, type: !146)
!152 = !DILocalVariable(name: "argv", arg: 3, scope: !142, file: !143, line: 162, type: !147)
!153 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !142, file: !143, line: 163, type: !37)
!154 = !DILocalVariable(name: "v", scope: !155, file: !143, line: 165, type: !146, align: 8)
!155 = distinct !DILexicalBlock(scope: !142, file: !143, line: 165, column: 5)
!156 = !DILocation(line: 160, column: 5, scope: !142)
!157 = !DILocation(line: 161, column: 5, scope: !142)
!158 = !DILocation(line: 162, column: 5, scope: !142)
!159 = !DILocation(line: 163, column: 5, scope: !142)
!160 = !DILocation(line: 166, column: 10, scope: !142)
!161 = !DILocation(line: 165, column: 17, scope: !142)
!162 = !DILocation(line: 165, column: 12, scope: !142)
!163 = !DILocation(line: 165, column: 12, scope: !155)
!164 = !DILocation(line: 172, column: 2, scope: !142)
!165 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf140bd98f7a25b34E", scope: !15, file: !143, line: 166, type: !166, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !170)
!166 = !DISubroutineType(types: !167)
!167 = !{!168, !169}
!168 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!170 = !{!171}
!171 = !DILocalVariable(name: "main", scope: !165, file: !143, line: 160, type: !20, align: 8)
!172 = !DILocation(line: 160, column: 5, scope: !165)
!173 = !DILocation(line: 166, column: 77, scope: !165)
!174 = !DILocation(line: 166, column: 18, scope: !165)
!175 = !DILocalVariable(name: "self", arg: 1, scope: !176, file: !177, line: 1888, type: !178)
!176 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7fe8cd994c3f81aeE", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !191, retainedNodes: !192)
!177 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!178 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !179, file: !2, size: 8, align: 8, elements: !180, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!179 = !DINamespace(name: "process", scope: !17)
!180 = !{!181}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !178, file: !2, baseType: !182, size: 8, align: 8)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !183, file: !2, size: 8, align: 8, elements: !187, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!183 = !DINamespace(name: "process_common", scope: !184)
!184 = !DINamespace(name: "process", scope: !185)
!185 = !DINamespace(name: "unix", scope: !186)
!186 = !DINamespace(name: "sys", scope: !17)
!187 = !{!188}
!188 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !182, file: !2, baseType: !37, size: 8, align: 8)
!189 = !DISubroutineType(types: !190)
!190 = !{!168, !178}
!191 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h7fe8cd994c3f81aeE", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!192 = !{!175}
!193 = !DILocation(line: 1888, column: 19, scope: !176, inlinedAt: !194)
!194 = !DILocation(line: 166, column: 92, scope: !165)
!195 = !DILocalVariable(name: "self", scope: !196, file: !197, line: 593, type: !203, align: 8)
!196 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h2c54cf4f4da0a6b9E", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !201, retainedNodes: !202)
!197 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!198 = !DISubroutineType(types: !199)
!199 = !{!168, !200}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h2c54cf4f4da0a6b9E", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!202 = !{!195}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!204 = !DILocation(line: 593, column: 19, scope: !196, inlinedAt: !205)
!205 = !DILocation(line: 1889, column: 16, scope: !176, inlinedAt: !194)
!206 = !DILocation(line: 594, column: 9, scope: !196, inlinedAt: !205)
!207 = !DILocation(line: 166, column: 100, scope: !165)
!208 = distinct !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17hb66397cf45568bc6E", scope: !210, file: !209, line: 260, type: !216, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !224, retainedNodes: !225)
!209 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "26fc1edcac913aa54f3d2a6511959cca")
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CStr", scope: !211, file: !2, align: 8, elements: !213, templateParams: !23, identifier: "33f12900fe7fc18d5015b3c09331f7f5")
!211 = !DINamespace(name: "c_str", scope: !212)
!212 = !DINamespace(name: "ffi", scope: !36)
!213 = !{!214}
!214 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !210, file: !2, baseType: !215, align: 8)
!215 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!216 = !DISubroutineType(types: !217)
!217 = !{!218, !223}
!218 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&core::ffi::c_str::CStr", file: !2, size: 128, align: 64, elements: !219, templateParams: !23, identifier: "94d0a5aa888e6e816065f472a4bd9296")
!219 = !{!220, !222}
!220 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !218, file: !2, baseType: !221, size: 64, align: 64)
!221 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !218, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !215, size: 64, align: 64, dwarfAddressSpace: 0)
!224 = !DISubprogram(name: "from_ptr", linkageName: "_ZN4core3ffi5c_str4CStr8from_ptr17hb66397cf45568bc6E", scope: !210, file: !209, line: 260, type: !216, scopeLine: 260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!225 = !{!226, !227}
!226 = !DILocalVariable(name: "ptr", arg: 1, scope: !208, file: !209, line: 260, type: !223)
!227 = !DILocalVariable(name: "len", scope: !228, file: !209, line: 293, type: !9, align: 8)
!228 = distinct !DILexicalBlock(scope: !208, file: !209, line: 293, column: 13)
!229 = !DILocation(line: 260, column: 38, scope: !208)
!230 = !DILocalVariable(name: "self", arg: 1, scope: !231, file: !232, line: 59, type: !223)
!231 = distinct !DISubprogram(name: "cast<i8, u8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17ha6afa671f009c524E", scope: !233, file: !232, line: 59, type: !235, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !238, retainedNodes: !237)
!232 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!233 = !DINamespace(name: "{impl#0}", scope: !234)
!234 = !DINamespace(name: "const_ptr", scope: !45)
!235 = !DISubroutineType(types: !236)
!236 = !{!148, !223}
!237 = !{!230}
!238 = !{!239, !240}
!239 = !DITemplateTypeParameter(name: "T", type: !215)
!240 = !DITemplateTypeParameter(name: "U", type: !37)
!241 = !DILocation(line: 59, column: 26, scope: !231, inlinedAt: !242)
!242 = !DILocation(line: 294, column: 75, scope: !228)
!243 = !DILocation(line: 293, column: 23, scope: !208)
!244 = !DILocation(line: 293, column: 17, scope: !228)
!245 = !DILocation(line: 60, column: 9, scope: !231, inlinedAt: !242)
!246 = !DILocalVariable(name: "data", arg: 1, scope: !247, file: !248, line: 93, type: !148)
!247 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h418805b816d13fe5E", scope: !249, file: !248, line: 93, type: !251, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !258)
!248 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!249 = !DINamespace(name: "raw", scope: !250)
!250 = !DINamespace(name: "slice", scope: !36)
!251 = !DISubroutineType(types: !252)
!252 = !{!253, !148, !9}
!253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !254, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!254 = !{!255, !257}
!255 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !253, file: !2, baseType: !256, size: 64, align: 64)
!256 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !253, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!258 = !{!246, !259}
!259 = !DILocalVariable(name: "len", arg: 2, scope: !247, file: !248, line: 93, type: !9)
!260 = !{!261}
!261 = !DITemplateTypeParameter(name: "T", type: !37)
!262 = !DILocation(line: 93, column: 43, scope: !247, inlinedAt: !263)
!263 = !DILocation(line: 294, column: 49, scope: !228)
!264 = !DILocalVariable(name: "data", arg: 1, scope: !265, file: !266, line: 741, type: !148)
!265 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h592a588b8260cd23E", scope: !45, file: !266, line: 741, type: !267, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !273)
!266 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!267 = !DISubroutineType(types: !268)
!268 = !{!269, !148, !9}
!269 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !270, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!270 = !{!271, !272}
!271 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !269, file: !2, baseType: !256, size: 64, align: 64)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !269, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!273 = !{!264, !274}
!274 = !DILocalVariable(name: "len", arg: 2, scope: !265, file: !266, line: 741, type: !9)
!275 = !DILocation(line: 741, column: 38, scope: !265, inlinedAt: !276)
!276 = !DILocation(line: 101, column: 11, scope: !247, inlinedAt: !263)
!277 = !DILocalVariable(name: "self", arg: 1, scope: !278, file: !232, line: 59, type: !148)
!278 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h781f4820262eba8eE", scope: !233, file: !232, line: 59, type: !279, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !281)
!279 = !DISubroutineType(types: !280)
!280 = !{!6, !148}
!281 = !{!277}
!282 = !{!261, !283}
!283 = !DITemplateTypeParameter(name: "U", type: !7)
!284 = !DILocation(line: 59, column: 26, scope: !278, inlinedAt: !285)
!285 = !DILocation(line: 742, column: 25, scope: !265, inlinedAt: !276)
!286 = !DILocation(line: 294, column: 83, scope: !228)
!287 = !DILocation(line: 93, column: 59, scope: !247, inlinedAt: !263)
!288 = !DILocation(line: 741, column: 54, scope: !265, inlinedAt: !276)
!289 = !DILocalVariable(name: "metadata", arg: 2, scope: !290, file: !291, line: 113, type: !9)
!290 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17hfd9b11796316dfe4E", scope: !292, file: !291, line: 111, type: !293, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !295)
!291 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!292 = !DINamespace(name: "metadata", scope: !45)
!293 = !DISubroutineType(types: !294)
!294 = !{!269, !6, !9}
!295 = !{!296, !289}
!296 = !DILocalVariable(name: "data_address", arg: 1, scope: !290, file: !291, line: 112, type: !6)
!297 = !DILocation(line: 113, column: 5, scope: !290, inlinedAt: !298)
!298 = !DILocation(line: 742, column: 5, scope: !265, inlinedAt: !276)
!299 = !DILocation(line: 60, column: 9, scope: !278, inlinedAt: !285)
!300 = !DILocation(line: 112, column: 5, scope: !290, inlinedAt: !298)
!301 = !DILocation(line: 118, column: 36, scope: !290, inlinedAt: !298)
!302 = !DILocation(line: 118, column: 14, scope: !290, inlinedAt: !298)
!303 = !DILocalVariable(name: "bytes", arg: 1, scope: !304, file: !209, line: 419, type: !269)
!304 = distinct !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17h33f1318e8ca7fb0bE", scope: !210, file: !209, line: 419, type: !305, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !307, retainedNodes: !308)
!305 = !DISubroutineType(types: !306)
!306 = !{!218, !253}
!307 = !DISubprogram(name: "from_bytes_with_nul_unchecked", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked17h33f1318e8ca7fb0bE", scope: !210, file: !209, line: 419, type: !305, scopeLine: 419, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!308 = !{!303}
!309 = !DILocation(line: 419, column: 55, scope: !304, inlinedAt: !310)
!310 = !DILocation(line: 294, column: 13, scope: !228)
!311 = !DILocalVariable(name: "bytes", arg: 1, scope: !312, file: !209, line: 421, type: !269)
!312 = distinct !DISubprogram(name: "rt_impl", linkageName: "_ZN4core3ffi5c_str4CStr29from_bytes_with_nul_unchecked7rt_impl17hfbf68ba91ee33e65E", scope: !313, file: !209, line: 421, type: !305, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !315)
!313 = !DINamespace(name: "from_bytes_with_nul_unchecked", scope: !314)
!314 = !DINamespace(name: "{impl#6}", scope: !211)
!315 = !{!311}
!316 = !DILocation(line: 421, column: 20, scope: !312, inlinedAt: !317)
!317 = !DILocation(line: 453, column: 18, scope: !304, inlinedAt: !310)
!318 = !DILocalVariable(name: "self", arg: 1, scope: !319, file: !320, line: 157, type: !269)
!319 = distinct !DISubprogram(name: "is_empty<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$8is_empty17hda01e1cd14a62b05E", scope: !321, file: !320, line: 157, type: !322, scopeLine: 157, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !325)
!320 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!321 = !DINamespace(name: "{impl#0}", scope: !250)
!322 = !DISubroutineType(types: !323)
!323 = !{!324, !253}
!324 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!325 = !{!318}
!326 = !DILocation(line: 157, column: 27, scope: !319, inlinedAt: !327)
!327 = !DILocation(line: 423, column: 34, scope: !312, inlinedAt: !317)
!328 = !DILocation(line: 296, column: 6, scope: !208)
!329 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117hb6c40208048cd3b8E", scope: !331, file: !330, line: 307, type: !453, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !455, retainedNodes: !456)
!330 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !35, file: !2, size: 384, align: 64, elements: !332, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!332 = !{!333, !343, !388}
!333 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !331, file: !2, baseType: !334, size: 128, align: 64)
!334 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !335, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!335 = !{!336, !342}
!336 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !334, file: !2, baseType: !337, size: 64, align: 64)
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 64, align: 64, dwarfAddressSpace: 0)
!338 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !339, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!339 = !{!340, !341}
!340 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !338, file: !2, baseType: !256, size: 64, align: 64)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !338, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !334, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !331, file: !2, baseType: !344, size: 128, align: 64, offset: 256)
!344 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !345, file: !2, size: 128, align: 64, elements: !346, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!345 = !DINamespace(name: "option", scope: !36)
!346 = !{!347}
!347 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !344, file: !2, size: 128, align: 64, elements: !348, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !387)
!348 = !{!349, !383}
!349 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !347, file: !2, baseType: !350, size: 128, align: 64, extraData: i128 0)
!350 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !344, file: !2, size: 128, align: 64, elements: !23, templateParams: !351, identifier: "af362d272fbf41cd531991b2065d863d")
!351 = !{!352}
!352 = !DITemplateTypeParameter(name: "T", type: !353)
!353 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !354, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!354 = !{!355, !382}
!355 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !353, file: !2, baseType: !356, size: 64, align: 64)
!356 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !357, size: 64, align: 64, dwarfAddressSpace: 0)
!357 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !34, file: !2, size: 448, align: 64, elements: !358, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!358 = !{!359, !360, !362, !363, !365, !381}
!359 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !357, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !357, file: !2, baseType: !361, size: 32, align: 32, offset: 320)
!361 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !357, file: !2, baseType: !33, size: 8, align: 8, offset: 384)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !357, file: !2, baseType: !364, size: 32, align: 32, offset: 352)
!364 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !357, file: !2, baseType: !366, size: 128, align: 64)
!366 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !34, file: !2, size: 128, align: 64, elements: !367, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!367 = !{!368}
!368 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !366, file: !2, size: 128, align: 64, elements: !369, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !380)
!369 = !{!370, !374, !378}
!370 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !368, file: !2, baseType: !371, size: 128, align: 64, extraData: i128 0)
!371 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !366, file: !2, size: 128, align: 64, elements: !372, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!372 = !{!373}
!373 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !371, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!374 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !368, file: !2, baseType: !375, size: 128, align: 64, extraData: i128 1)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !366, file: !2, size: 128, align: 64, elements: !376, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!376 = !{!377}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !375, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !368, file: !2, baseType: !379, size: 128, align: 64, extraData: i128 2)
!379 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !366, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!380 = !DIDerivedType(tag: DW_TAG_member, scope: !366, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !357, file: !2, baseType: !366, size: 128, align: 64, offset: 128)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !353, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !347, file: !2, baseType: !384, size: 128, align: 64)
!384 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !344, file: !2, size: 128, align: 64, elements: !385, templateParams: !351, identifier: "f7261d75e4e26656401509bb19c411a")
!385 = !{!386}
!386 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !384, file: !2, baseType: !353, size: 128, align: 64)
!387 = !DIDerivedType(tag: DW_TAG_member, scope: !344, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !331, file: !2, baseType: !389, size: 128, align: 64, offset: 128)
!389 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !390, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!390 = !{!391, !452}
!391 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !389, file: !2, baseType: !392, size: 64, align: 64)
!392 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !393, size: 64, align: 64, dwarfAddressSpace: 0)
!393 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !34, file: !2, size: 128, align: 64, elements: !394, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!394 = !{!395, !399}
!395 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !393, file: !2, baseType: !396, size: 64, align: 64)
!396 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!397 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !398, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!398 = !DINamespace(name: "{extern#0}", scope: !34)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !393, file: !2, baseType: !400, size: 64, align: 64, offset: 64)
!400 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !401, size: 64, align: 64, dwarfAddressSpace: 0)
!401 = !DISubroutineType(types: !402)
!402 = !{!403, !396, !420}
!403 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !404, file: !2, size: 8, align: 8, elements: !405, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!404 = !DINamespace(name: "result", scope: !36)
!405 = !{!406}
!406 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !403, file: !2, size: 8, align: 8, elements: !407, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !419)
!407 = !{!408, !415}
!408 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !406, file: !2, baseType: !409, size: 8, align: 8, extraData: i128 0)
!409 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !403, file: !2, size: 8, align: 8, elements: !410, templateParams: !412, identifier: "3ffb1052c90972388064fd146e2f8322")
!410 = !{!411}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !409, file: !2, baseType: !7, align: 8, offset: 8)
!412 = !{!125, !413}
!413 = !DITemplateTypeParameter(name: "E", type: !414)
!414 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !35, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!415 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !406, file: !2, baseType: !416, size: 8, align: 8, extraData: i128 1)
!416 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !403, file: !2, size: 8, align: 8, elements: !417, templateParams: !412, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!417 = !{!418}
!418 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !416, file: !2, baseType: !414, align: 8, offset: 8)
!419 = !DIDerivedType(tag: DW_TAG_member, scope: !403, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagArtificial)
!420 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !421, size: 64, align: 64, dwarfAddressSpace: 0)
!421 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !35, file: !2, size: 512, align: 64, elements: !422, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!422 = !{!423, !424, !425, !426, !440, !441}
!423 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !421, file: !2, baseType: !364, size: 32, align: 32, offset: 416)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !421, file: !2, baseType: !361, size: 32, align: 32, offset: 384)
!425 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !421, file: !2, baseType: !33, size: 8, align: 8, offset: 448)
!426 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !421, file: !2, baseType: !427, size: 128, align: 64)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !345, file: !2, size: 128, align: 64, elements: !428, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!428 = !{!429}
!429 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !427, file: !2, size: 128, align: 64, elements: !430, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !439)
!430 = !{!431, !435}
!431 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !429, file: !2, baseType: !432, size: 128, align: 64, extraData: i128 0)
!432 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !427, file: !2, size: 128, align: 64, elements: !23, templateParams: !433, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!433 = !{!434}
!434 = !DITemplateTypeParameter(name: "T", type: !9)
!435 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !429, file: !2, baseType: !436, size: 128, align: 64, extraData: i128 1)
!436 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !427, file: !2, size: 128, align: 64, elements: !437, templateParams: !433, identifier: "2d2e55d78e19b5a1a3da181652619641")
!437 = !{!438}
!438 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !436, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!439 = !DIDerivedType(tag: DW_TAG_member, scope: !427, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !421, file: !2, baseType: !427, size: 128, align: 64, offset: 128)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !421, file: !2, baseType: !442, size: 128, align: 64, offset: 256)
!442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !443, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!443 = !{!444, !447}
!444 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !442, file: !2, baseType: !445, size: 64, align: 64)
!445 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !446, size: 64, align: 64, dwarfAddressSpace: 0)
!446 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!447 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !442, file: !2, baseType: !448, size: 64, align: 64, offset: 64)
!448 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !449, size: 64, align: 64, dwarfAddressSpace: 0)
!449 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !450)
!450 = !{!451}
!451 = !DISubrange(count: 3, lowerBound: 0)
!452 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !389, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!453 = !DISubroutineType(types: !454)
!454 = !{!331, !334, !389}
!455 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117hb6c40208048cd3b8E", scope: !331, file: !330, line: 307, type: !453, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!456 = !{!457, !458}
!457 = !DILocalVariable(name: "pieces", arg: 1, scope: !329, file: !330, line: 307, type: !334)
!458 = !DILocalVariable(name: "args", arg: 2, scope: !329, file: !330, line: 307, type: !389)
!459 = !DILocation(line: 307, column: 19, scope: !329)
!460 = !DILocation(line: 307, column: 47, scope: !329)
!461 = !DILocation(line: 308, column: 12, scope: !329)
!462 = !DILocation(line: 308, column: 56, scope: !329)
!463 = !DILocation(line: 308, column: 41, scope: !329)
!464 = !{i8 0, i8 2}
!465 = !DILocation(line: 311, column: 34, scope: !329)
!466 = !DILocation(line: 311, column: 9, scope: !329)
!467 = !{i64 8}
!468 = !DILocation(line: 312, column: 6, scope: !329)
!469 = !DILocation(line: 309, column: 20, scope: !329)
!470 = !DILocalVariable(name: "pieces", arg: 1, scope: !471, file: !330, line: 297, type: !334)
!471 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17ha45738315e951e51E", scope: !331, file: !330, line: 297, type: !472, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !474, retainedNodes: !475)
!472 = !DISubroutineType(types: !473)
!473 = !{!331, !334}
!474 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17ha45738315e951e51E", scope: !331, file: !330, line: 297, type: !472, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!475 = !{!470}
!476 = !DILocation(line: 297, column: 28, scope: !471, inlinedAt: !477)
!477 = !DILocation(line: 61, column: 38, scope: !478)
!478 = !DILexicalBlockFile(scope: !329, file: !479, discriminator: 0)
!479 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!480 = !DILocation(line: 301, column: 34, scope: !471, inlinedAt: !477)
!481 = !DILocation(line: 301, column: 9, scope: !471, inlinedAt: !477)
!482 = !DILocation(line: 309, column: 13, scope: !329)
!483 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h081bbf964b98881eE", scope: !485, file: !484, line: 250, type: !488, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !494, retainedNodes: !491)
!484 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!485 = !DINamespace(name: "FnOnce", scope: !486)
!486 = !DINamespace(name: "function", scope: !487)
!487 = !DINamespace(name: "ops", scope: !36)
!488 = !DISubroutineType(types: !489)
!489 = !{!168, !490}
!490 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!491 = !{!492, !493}
!492 = !DILocalVariable(arg: 1, scope: !483, file: !484, line: 250, type: !490)
!493 = !DILocalVariable(arg: 2, scope: !483, file: !484, line: 250, type: !7)
!494 = !{!495, !496}
!495 = !DITemplateTypeParameter(name: "Self", type: !14)
!496 = !DITemplateTypeParameter(name: "Args", type: !7)
!497 = !DILocation(line: 250, column: 5, scope: !483)
!498 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h38e6b47eaef95603E", scope: !485, file: !484, line: 250, type: !499, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !494, retainedNodes: !501)
!499 = !DISubroutineType(types: !500)
!500 = !{!168, !14}
!501 = !{!502, !503}
!502 = !DILocalVariable(arg: 1, scope: !498, file: !484, line: 250, type: !14)
!503 = !DILocalVariable(arg: 2, scope: !498, file: !484, line: 250, type: !7)
!504 = !DILocation(line: 250, column: 5, scope: !498)
!505 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h3d92fa690717f360E", scope: !485, file: !484, line: 250, type: !117, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !509, retainedNodes: !506)
!506 = !{!507, !508}
!507 = !DILocalVariable(arg: 1, scope: !505, file: !484, line: 250, type: !20)
!508 = !DILocalVariable(arg: 2, scope: !505, file: !484, line: 250, type: !7)
!509 = !{!510, !496}
!510 = !DITemplateTypeParameter(name: "Self", type: !20)
!511 = !DILocation(line: 250, column: 5, scope: !505)
!512 = distinct !DISubprogram(name: "drop_in_place<alloc::string::String>", linkageName: "_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17h218ad58bfc7dc53aE", scope: !45, file: !266, line: 497, type: !513, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !549, retainedNodes: !547)
!513 = !DISubroutineType(types: !514)
!514 = !{null, !515}
!515 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::string::String", baseType: !516, size: 64, align: 64, dwarfAddressSpace: 0)
!516 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "String", scope: !517, file: !2, size: 192, align: 64, elements: !519, templateParams: !23, identifier: "12aad70613dca8324061db976742e07")
!517 = !DINamespace(name: "string", scope: !518)
!518 = !DINamespace(name: "alloc", scope: null)
!519 = !{!520}
!520 = !DIDerivedType(tag: DW_TAG_member, name: "vec", scope: !516, file: !2, baseType: !521, size: 192, align: 64)
!521 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !522, file: !2, size: 192, align: 64, elements: !523, templateParams: !544, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!522 = !DINamespace(name: "vec", scope: !518)
!523 = !{!524, !546}
!524 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !521, file: !2, baseType: !525, size: 128, align: 64)
!525 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !526, file: !2, size: 128, align: 64, elements: !527, templateParams: !544, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!526 = !DINamespace(name: "raw_vec", scope: !518)
!527 = !{!528, !540, !541}
!528 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !525, file: !2, baseType: !529, size: 64, align: 64)
!529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !530, file: !2, size: 64, align: 64, elements: !531, templateParams: !260, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!530 = !DINamespace(name: "unique", scope: !45)
!531 = !{!532, !537}
!532 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !529, file: !2, baseType: !533, size: 64, align: 64)
!533 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !534, file: !2, size: 64, align: 64, elements: !535, templateParams: !260, identifier: "90e58bc23055dca9c3925004006e86")
!534 = !DINamespace(name: "non_null", scope: !45)
!535 = !{!536}
!536 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !533, file: !2, baseType: !148, size: 64, align: 64)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !529, file: !2, baseType: !538, align: 8)
!538 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !539, file: !2, align: 8, elements: !23, templateParams: !260, identifier: "74c925ef05305f202bb19a00dc87a715")
!539 = !DINamespace(name: "marker", scope: !36)
!540 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !525, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!541 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !525, file: !2, baseType: !542, align: 8)
!542 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !543, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!543 = !DINamespace(name: "alloc", scope: !518)
!544 = !{!261, !545}
!545 = !DITemplateTypeParameter(name: "A", type: !542)
!546 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !521, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!547 = !{!548}
!548 = !DILocalVariable(arg: 1, scope: !512, file: !266, line: 497, type: !515)
!549 = !{!550}
!550 = !DITemplateTypeParameter(name: "T", type: !516)
!551 = !DILocation(line: 497, column: 1, scope: !512)
!552 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17hbdbcf295cbf8ac53E", scope: !45, file: !266, line: 497, type: !553, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !558, retainedNodes: !556)
!553 = !DISubroutineType(types: !554)
!554 = !{null, !555}
!555 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !521, size: 64, align: 64, dwarfAddressSpace: 0)
!556 = !{!557}
!557 = !DILocalVariable(arg: 1, scope: !552, file: !266, line: 497, type: !555)
!558 = !{!559}
!559 = !DITemplateTypeParameter(name: "T", type: !521)
!560 = !DILocation(line: 497, column: 1, scope: !552)
!561 = distinct !DISubprogram(name: "drop_in_place<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3ptr50drop_in_place$LT$alloc..borrow..Cow$LT$str$GT$$GT$17h4f2e75d50f323537E", scope: !45, file: !266, line: 497, type: !562, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !583, retainedNodes: !581)
!562 = !DISubroutineType(types: !563)
!563 = !{null, !564}
!564 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::borrow::Cow<str>", baseType: !565, size: 64, align: 64, dwarfAddressSpace: 0)
!565 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Cow<str>", scope: !566, file: !2, size: 192, align: 64, elements: !567, templateParams: !23, identifier: "c45f8a473ed0f47d1e1f3279814d7c88")
!566 = !DINamespace(name: "borrow", scope: !518)
!567 = !{!568}
!568 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !565, file: !2, size: 192, align: 64, elements: !569, templateParams: !23, identifier: "abd305d96a1874c93716353365fb7f4e", discriminator: !580)
!569 = !{!570, !576}
!570 = !DIDerivedType(tag: DW_TAG_member, name: "Borrowed", scope: !568, file: !2, baseType: !571, size: 192, align: 64, extraData: i128 0)
!571 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Borrowed", scope: !565, file: !2, size: 192, align: 64, elements: !572, templateParams: !574, identifier: "9f1a1e5f83a022e3e0791433597cc36e")
!572 = !{!573}
!573 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !571, file: !2, baseType: !338, size: 128, align: 64, offset: 64)
!574 = !{!575}
!575 = !DITemplateTypeParameter(name: "B", type: !37)
!576 = !DIDerivedType(tag: DW_TAG_member, name: "Owned", scope: !568, file: !2, baseType: !577, size: 192, align: 64)
!577 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Owned", scope: !565, file: !2, size: 192, align: 64, elements: !578, templateParams: !574, identifier: "976a40ca3fde1c4dbc0f1756cbc694ed")
!578 = !{!579}
!579 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !577, file: !2, baseType: !516, size: 192, align: 64)
!580 = !DIDerivedType(tag: DW_TAG_member, scope: !565, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!581 = !{!582}
!582 = !DILocalVariable(arg: 1, scope: !561, file: !266, line: 497, type: !564)
!583 = !{!584}
!584 = !DITemplateTypeParameter(name: "T", type: !565)
!585 = !DILocation(line: 497, column: 1, scope: !561)
!586 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17h4d87af40b6853251E", scope: !45, file: !266, line: 497, type: !587, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !592, retainedNodes: !590)
!587 = !DISubroutineType(types: !588)
!588 = !{null, !589}
!589 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !525, size: 64, align: 64, dwarfAddressSpace: 0)
!590 = !{!591}
!591 = !DILocalVariable(arg: 1, scope: !586, file: !266, line: 497, type: !589)
!592 = !{!593}
!593 = !DITemplateTypeParameter(name: "T", type: !525)
!594 = !DILocation(line: 497, column: 1, scope: !586)
!595 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h33a1b137bb30afa7E", scope: !45, file: !266, line: 497, type: !596, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !600, retainedNodes: !598)
!596 = !DISubroutineType(types: !597)
!597 = !{null, !490}
!598 = !{!599}
!599 = !DILocalVariable(arg: 1, scope: !595, file: !266, line: 497, type: !490)
!600 = !{!601}
!601 = !DITemplateTypeParameter(name: "T", type: !14)
!602 = !DILocation(line: 497, column: 1, scope: !595)
!603 = distinct !DISubprogram(name: "is_null<i8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$7is_null17h0dd09a482784d3fdE", scope: !233, file: !232, line: 35, type: !604, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !608, retainedNodes: !606)
!604 = !DISubroutineType(types: !605)
!605 = !{!324, !223}
!606 = !{!607}
!607 = !DILocalVariable(name: "self", arg: 1, scope: !603, file: !232, line: 35, type: !223)
!608 = !{!239}
!609 = !DILocation(line: 35, column: 26, scope: !603)
!610 = !DILocation(line: 52, column: 37, scope: !603)
!611 = !DILocalVariable(name: "ptr", arg: 1, scope: !612, file: !232, line: 37, type: !148)
!612 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$7is_null12runtime_impl17h71072f5dd60b1d0bE", scope: !613, file: !232, line: 37, type: !614, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !616)
!613 = !DINamespace(name: "is_null", scope: !233)
!614 = !DISubroutineType(types: !615)
!615 = !{!324, !148}
!616 = !{!611}
!617 = !DILocation(line: 37, column: 25, scope: !612, inlinedAt: !618)
!618 = !DILocation(line: 52, column: 18, scope: !603)
!619 = !DILocalVariable(name: "self", arg: 1, scope: !620, file: !232, line: 205, type: !148)
!620 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4addr17h7e98ccd6fea045faE", scope: !233, file: !232, line: 205, type: !621, scopeLine: 205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !623)
!621 = !DISubroutineType(types: !622)
!622 = !{!9, !148}
!623 = !{!619}
!624 = !DILocation(line: 205, column: 17, scope: !620, inlinedAt: !625)
!625 = !DILocation(line: 38, column: 17, scope: !612, inlinedAt: !618)
!626 = !DILocalVariable(name: "self", arg: 1, scope: !627, file: !232, line: 59, type: !148)
!627 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h781f4820262eba8eE", scope: !233, file: !232, line: 59, type: !279, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !628)
!628 = !{!626}
!629 = !DILocation(line: 59, column: 26, scope: !627, inlinedAt: !630)
!630 = !DILocation(line: 209, column: 38, scope: !620, inlinedAt: !625)
!631 = !DILocation(line: 209, column: 18, scope: !620, inlinedAt: !625)
!632 = !DILocation(line: 38, column: 13, scope: !612, inlinedAt: !618)
!633 = !DILocation(line: 53, column: 6, scope: !603)
!634 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h261ba822213de83aE", scope: !635, file: !177, line: 2252, type: !636, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !638)
!635 = !DINamespace(name: "{impl#53}", scope: !179)
!636 = !DISubroutineType(types: !637)
!637 = !{!178, !7}
!638 = !{!639, !640}
!639 = !DILocalVariable(name: "self", scope: !634, file: !177, line: 2252, type: !7, align: 1)
!640 = !DILocalVariable(arg: 1, scope: !634, file: !177, line: 2252, type: !7)
!641 = !DILocation(line: 2252, column: 15, scope: !634)
!642 = !DILocation(line: 2254, column: 6, scope: !634)
!643 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd2df9624e8762861E", scope: !525, file: !644, line: 239, type: !645, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, declaration: !674, retainedNodes: !675)
!644 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!645 = !DISubroutineType(types: !646)
!646 = !{!647, !673}
!647 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !345, file: !2, size: 192, align: 64, elements: !648, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!648 = !{!649}
!649 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !647, file: !2, size: 192, align: 64, elements: !650, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !672)
!650 = !{!651, !668}
!651 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !649, file: !2, baseType: !652, size: 192, align: 64, extraData: i128 0)
!652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !647, file: !2, size: 192, align: 64, elements: !23, templateParams: !653, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!653 = !{!654}
!654 = !DITemplateTypeParameter(name: "T", type: !655)
!655 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !656, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!656 = !{!657, !658}
!657 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !655, file: !2, baseType: !533, size: 64, align: 64)
!658 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !655, file: !2, baseType: !659, size: 128, align: 64, offset: 64)
!659 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !660, file: !2, size: 128, align: 64, elements: !662, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!660 = !DINamespace(name: "layout", scope: !661)
!661 = !DINamespace(name: "alloc", scope: !36)
!662 = !{!663, !664}
!663 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !659, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!664 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !659, file: !2, baseType: !665, size: 64, align: 64)
!665 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !44, file: !2, size: 64, align: 64, elements: !666, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!666 = !{!667}
!667 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !665, file: !2, baseType: !43, size: 64, align: 64)
!668 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !649, file: !2, baseType: !669, size: 192, align: 64)
!669 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !647, file: !2, size: 192, align: 64, elements: !670, templateParams: !653, identifier: "f170977a7efbc917ea4f74f876590a03")
!670 = !{!671}
!671 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !669, file: !2, baseType: !655, size: 192, align: 64)
!672 = !DIDerivedType(tag: DW_TAG_member, scope: !647, file: !2, baseType: !46, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!673 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !525, size: 64, align: 64, dwarfAddressSpace: 0)
!674 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17hd2df9624e8762861E", scope: !525, file: !644, line: 239, type: !645, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !544)
!675 = !{!676, !677, !679, !681}
!676 = !DILocalVariable(name: "self", arg: 1, scope: !643, file: !644, line: 239, type: !673)
!677 = !DILocalVariable(name: "align", scope: !678, file: !644, line: 249, type: !9, align: 8)
!678 = distinct !DILexicalBlock(scope: !643, file: !644, line: 249, column: 17)
!679 = !DILocalVariable(name: "size", scope: !680, file: !644, line: 250, type: !9, align: 8)
!680 = distinct !DILexicalBlock(scope: !678, file: !644, line: 250, column: 17)
!681 = !DILocalVariable(name: "layout", scope: !682, file: !644, line: 251, type: !659, align: 8)
!682 = distinct !DILexicalBlock(scope: !680, file: !644, line: 251, column: 17)
!683 = !DILocation(line: 239, column: 23, scope: !643)
!684 = !DILocation(line: 251, column: 21, scope: !682)
!685 = !DILocalVariable(name: "self", arg: 1, scope: !686, file: !687, line: 325, type: !533)
!686 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !691, retainedNodes: !692)
!687 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!688 = !DISubroutineType(types: !689)
!689 = !{!690, !533}
!690 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!691 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !260)
!692 = !{!685}
!693 = !DILocation(line: 325, column: 25, scope: !686, inlinedAt: !694)
!694 = !DILocation(line: 142, column: 60, scope: !695, inlinedAt: !703)
!695 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hbcdf72d55a0d4e8cE", scope: !529, file: !696, line: 139, type: !697, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !700, declaration: !699, retainedNodes: !701)
!696 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!697 = !DISubroutineType(types: !698)
!698 = !{!529, !529}
!699 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hbcdf72d55a0d4e8cE", scope: !529, file: !696, line: 139, type: !697, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !700)
!700 = !{!261, !240}
!701 = !{!702}
!702 = !DILocalVariable(name: "self", scope: !695, file: !696, line: 139, type: !529, align: 8)
!703 = !DILocation(line: 252, column: 32, scope: !682)
!704 = !DILocalVariable(name: "self", scope: !705, file: !706, line: 715, type: !529, align: 8)
!705 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h1a12b1c28975bebcE", scope: !707, file: !706, line: 715, type: !709, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !712, retainedNodes: !711)
!706 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!707 = !DINamespace(name: "{impl#3}", scope: !708)
!708 = !DINamespace(name: "convert", scope: !36)
!709 = !DISubroutineType(types: !710)
!710 = !{!533, !529}
!711 = !{!704}
!712 = !{!713, !714}
!713 = !DITemplateTypeParameter(name: "T", type: !529)
!714 = !DITemplateTypeParameter(name: "U", type: !533)
!715 = !DILocation(line: 715, column: 13, scope: !705, inlinedAt: !716)
!716 = !DILocation(line: 252, column: 39, scope: !682)
!717 = !DILocalVariable(name: "unique", scope: !718, file: !687, line: 796, type: !529, align: 8)
!718 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h7a541ff930b56597E", scope: !719, file: !687, line: 796, type: !709, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !720)
!719 = !DINamespace(name: "{impl#16}", scope: !534)
!720 = !{!717}
!721 = !DILocation(line: 796, column: 13, scope: !718, inlinedAt: !722)
!722 = !DILocation(line: 716, column: 9, scope: !705, inlinedAt: !716)
!723 = !DILocalVariable(name: "self", scope: !724, file: !696, line: 106, type: !529, align: 8)
!724 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6b410f53e989197bE", scope: !529, file: !696, line: 106, type: !725, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !727, retainedNodes: !728)
!725 = !DISubroutineType(types: !726)
!726 = !{!690, !529}
!727 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6b410f53e989197bE", scope: !529, file: !696, line: 106, type: !725, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !260)
!728 = !{!723}
!729 = !DILocation(line: 106, column: 25, scope: !724, inlinedAt: !730)
!730 = !DILocation(line: 799, column: 48, scope: !718, inlinedAt: !722)
!731 = !DILocalVariable(name: "self", arg: 1, scope: !732, file: !687, line: 325, type: !533)
!732 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !691, retainedNodes: !733)
!733 = !{!731}
!734 = !DILocation(line: 325, column: 25, scope: !732, inlinedAt: !735)
!735 = !DILocation(line: 107, column: 22, scope: !724, inlinedAt: !730)
!736 = !DILocation(line: 139, column: 26, scope: !695, inlinedAt: !703)
!737 = !DILocation(line: 240, column: 12, scope: !643)
!738 = !DILocation(line: 240, column: 25, scope: !643)
!739 = !DILocation(line: 466, column: 5, scope: !740, inlinedAt: !745)
!740 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h6d2e37040934b94bE", scope: !742, file: !741, line: 465, type: !743, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !23)
!741 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!742 = !DINamespace(name: "mem", scope: !36)
!743 = !DISubroutineType(types: !744)
!744 = !{!9}
!745 = !DILocation(line: 249, column: 29, scope: !643)
!746 = !DILocation(line: 249, column: 21, scope: !678)
!747 = !DILocalVariable(name: "align", arg: 2, scope: !748, file: !749, line: 118, type: !9)
!748 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hf3c8922bd6c5b254E", scope: !659, file: !749, line: 118, type: !750, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !752, retainedNodes: !753)
!749 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!750 = !DISubroutineType(types: !751)
!751 = !{!659, !9, !9}
!752 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hf3c8922bd6c5b254E", scope: !659, file: !749, line: 118, type: !750, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!753 = !{!754, !747}
!754 = !DILocalVariable(name: "size", arg: 1, scope: !748, file: !749, line: 118, type: !9)
!755 = !DILocation(line: 118, column: 64, scope: !748, inlinedAt: !756)
!756 = !DILocation(line: 251, column: 30, scope: !680)
!757 = !DILocalVariable(name: "align", arg: 1, scope: !758, file: !759, line: 77, type: !9)
!758 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd975fb7cf1203289E", scope: !665, file: !759, line: 77, type: !760, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !762, retainedNodes: !763)
!759 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!760 = !DISubroutineType(types: !761)
!761 = !{!665, !9}
!762 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd975fb7cf1203289E", scope: !665, file: !759, line: 77, type: !760, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!763 = !{!757}
!764 = !DILocation(line: 77, column: 39, scope: !758, inlinedAt: !765)
!765 = !DILocation(line: 120, column: 40, scope: !748, inlinedAt: !756)
!766 = !DILocalVariable(name: "align", arg: 1, scope: !767, file: !759, line: 80, type: !9)
!767 = !DILexicalBlockFile(scope: !768, file: !759, discriminator: 0)
!768 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !770, file: !769, line: 2507, type: !772, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !774)
!769 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!770 = !DINamespace(name: "new_unchecked", scope: !771)
!771 = !DINamespace(name: "{impl#0}", scope: !44)
!772 = !DISubroutineType(types: !773)
!773 = !{null, !9}
!774 = !{!766}
!775 = !DILocation(line: 80, column: 13, scope: !767, inlinedAt: !776)
!776 = !DILocation(line: 2519, column: 13, scope: !777, inlinedAt: !765)
!777 = !DILexicalBlockFile(scope: !758, file: !769, discriminator: 0)
!778 = !DILocalVariable(name: "self", arg: 1, scope: !779, file: !780, line: 1267, type: !9)
!779 = !DILexicalBlockFile(scope: !781, file: !780, discriminator: 0)
!780 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!781 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !783, file: !782, line: 2169, type: !785, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !787)
!782 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!783 = !DINamespace(name: "{impl#11}", scope: !784)
!784 = !DINamespace(name: "num", scope: !36)
!785 = !DISubroutineType(types: !786)
!786 = !{!324, !9}
!787 = !{!778}
!788 = !DILocation(line: 1267, column: 5, scope: !779, inlinedAt: !789)
!789 = !DILocation(line: 82, column: 41, scope: !767, inlinedAt: !776)
!790 = !DILocalVariable(name: "self", arg: 1, scope: !791, file: !780, line: 1267, type: !9)
!791 = !DILexicalBlockFile(scope: !792, file: !780, discriminator: 0)
!792 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !783, file: !782, line: 106, type: !793, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !795)
!793 = !DISubroutineType(types: !794)
!794 = !{!364, !9}
!795 = !{!790}
!796 = !DILocation(line: 1267, column: 5, scope: !791, inlinedAt: !797)
!797 = !DILocation(line: 2170, column: 18, scope: !781, inlinedAt: !789)
!798 = !DILocation(line: 313, column: 5, scope: !799, inlinedAt: !800)
!799 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17hab5ab4bb1548fc7aE", scope: !742, file: !741, line: 312, type: !743, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !23)
!800 = !DILocation(line: 250, column: 28, scope: !678)
!801 = !DILocalVariable(name: "self", arg: 1, scope: !802, file: !780, line: 1267, type: !9)
!802 = !DILexicalBlockFile(scope: !803, file: !780, discriminator: 0)
!803 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !783, file: !782, line: 601, type: !804, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !806)
!804 = !DISubroutineType(types: !805)
!805 = !{!9, !9, !9}
!806 = !{!801, !807}
!807 = !DILocalVariable(name: "rhs", arg: 2, scope: !802, file: !780, line: 1267, type: !9)
!808 = !DILocation(line: 1267, column: 5, scope: !802, inlinedAt: !809)
!809 = !DILocation(line: 250, column: 48, scope: !678)
!810 = !DILocation(line: 250, column: 62, scope: !678)
!811 = !DILocation(line: 250, column: 21, scope: !680)
!812 = !DILocation(line: 118, column: 51, scope: !748, inlinedAt: !756)
!813 = !DILocation(line: 120, column: 18, scope: !748, inlinedAt: !756)
!814 = !DILocation(line: 252, column: 23, scope: !682)
!815 = !DILocalVariable(name: "self", arg: 1, scope: !816, file: !687, line: 448, type: !533)
!816 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h803529147d896996E", scope: !533, file: !687, line: 448, type: !817, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !700, declaration: !819, retainedNodes: !820)
!817 = !DISubroutineType(types: !818)
!818 = !{!533, !533}
!819 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h803529147d896996E", scope: !533, file: !687, line: 448, type: !817, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !700)
!820 = !{!815}
!821 = !DILocation(line: 448, column: 26, scope: !816, inlinedAt: !822)
!822 = !DILocation(line: 142, column: 53, scope: !695, inlinedAt: !703)
!823 = !DILocalVariable(name: "self", arg: 1, scope: !824, file: !687, line: 325, type: !533)
!824 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !691, retainedNodes: !825)
!825 = !{!823}
!826 = !DILocation(line: 325, column: 25, scope: !824, inlinedAt: !827)
!827 = !DILocation(line: 450, column: 46, scope: !816, inlinedAt: !822)
!828 = !DILocation(line: 450, column: 41, scope: !816, inlinedAt: !822)
!829 = !DILocalVariable(name: "ptr", arg: 1, scope: !830, file: !687, line: 197, type: !690)
!830 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h28f1a83ef81a278fE", scope: !533, file: !687, line: 197, type: !831, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !833, retainedNodes: !834)
!831 = !DISubroutineType(types: !832)
!832 = !{!533, !690}
!833 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h28f1a83ef81a278fE", scope: !533, file: !687, line: 197, type: !831, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !260)
!834 = !{!829}
!835 = !DILocation(line: 197, column: 39, scope: !830, inlinedAt: !836)
!836 = !DILocation(line: 450, column: 18, scope: !816, inlinedAt: !822)
!837 = !DILocalVariable(name: "ptr", arg: 1, scope: !838, file: !687, line: 200, type: !690)
!838 = !DILexicalBlockFile(scope: !839, file: !687, discriminator: 0)
!839 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h946fa0b4b39ec3b4E", scope: !840, file: !769, line: 2507, type: !842, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !844)
!840 = !DINamespace(name: "new_unchecked", scope: !841)
!841 = !DINamespace(name: "{impl#3}", scope: !534)
!842 = !DISubroutineType(types: !843)
!843 = !{null, !690}
!844 = !{!837}
!845 = !DILocation(line: 200, column: 13, scope: !838, inlinedAt: !846)
!846 = !DILocation(line: 2519, column: 13, scope: !847, inlinedAt: !836)
!847 = !DILexicalBlockFile(scope: !830, file: !769, discriminator: 0)
!848 = !DILocalVariable(name: "self", arg: 1, scope: !849, file: !850, line: 34, type: !690)
!849 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h042345c8f16c8817E", scope: !851, file: !850, line: 34, type: !853, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !855)
!850 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!851 = !DINamespace(name: "{impl#0}", scope: !852)
!852 = !DINamespace(name: "mut_ptr", scope: !45)
!853 = !DISubroutineType(types: !854)
!854 = !{!324, !690}
!855 = !{!848}
!856 = !DILocation(line: 34, column: 26, scope: !849, inlinedAt: !857)
!857 = !DILocation(line: 200, column: 138, scope: !838, inlinedAt: !846)
!858 = !DILocation(line: 201, column: 13, scope: !830, inlinedAt: !836)
!859 = !DILocation(line: 326, column: 9, scope: !686, inlinedAt: !694)
!860 = !DILocalVariable(name: "ptr", arg: 1, scope: !861, file: !696, line: 88, type: !690)
!861 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h0f577b6ce79270beE", scope: !529, file: !696, line: 88, type: !862, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !864, retainedNodes: !865)
!862 = !DISubroutineType(types: !863)
!863 = !{!529, !690}
!864 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h0f577b6ce79270beE", scope: !529, file: !696, line: 88, type: !862, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !260)
!865 = !{!860}
!866 = !DILocation(line: 88, column: 39, scope: !861, inlinedAt: !867)
!867 = !DILocation(line: 142, column: 18, scope: !695, inlinedAt: !703)
!868 = !DILocalVariable(name: "ptr", arg: 1, scope: !869, file: !687, line: 197, type: !690)
!869 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h28f1a83ef81a278fE", scope: !533, file: !687, line: 197, type: !831, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !833, retainedNodes: !870)
!870 = !{!868}
!871 = !DILocation(line: 197, column: 39, scope: !869, inlinedAt: !872)
!872 = !DILocation(line: 90, column: 36, scope: !861, inlinedAt: !867)
!873 = !DILocalVariable(name: "ptr", arg: 1, scope: !874, file: !687, line: 200, type: !690)
!874 = !DILexicalBlockFile(scope: !875, file: !687, discriminator: 0)
!875 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h946fa0b4b39ec3b4E", scope: !840, file: !769, line: 2507, type: !842, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !876)
!876 = !{!873}
!877 = !DILocation(line: 200, column: 13, scope: !874, inlinedAt: !878)
!878 = !DILocation(line: 2519, column: 13, scope: !879, inlinedAt: !872)
!879 = !DILexicalBlockFile(scope: !869, file: !769, discriminator: 0)
!880 = !DILocalVariable(name: "self", arg: 1, scope: !881, file: !850, line: 34, type: !690)
!881 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h042345c8f16c8817E", scope: !851, file: !850, line: 34, type: !853, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !882)
!882 = !{!880}
!883 = !DILocation(line: 34, column: 26, scope: !881, inlinedAt: !884)
!884 = !DILocation(line: 200, column: 138, scope: !874, inlinedAt: !878)
!885 = !DILocation(line: 201, column: 13, scope: !869, inlinedAt: !872)
!886 = !DILocation(line: 326, column: 9, scope: !732, inlinedAt: !735)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !687, line: 197, type: !690)
!888 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h28f1a83ef81a278fE", scope: !533, file: !687, line: 197, type: !831, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !833, retainedNodes: !889)
!889 = !{!887}
!890 = !DILocation(line: 197, column: 39, scope: !888, inlinedAt: !891)
!891 = !DILocation(line: 799, column: 18, scope: !718, inlinedAt: !722)
!892 = !DILocalVariable(name: "ptr", arg: 1, scope: !893, file: !687, line: 200, type: !690)
!893 = !DILexicalBlockFile(scope: !894, file: !687, discriminator: 0)
!894 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h946fa0b4b39ec3b4E", scope: !840, file: !769, line: 2507, type: !842, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !895)
!895 = !{!892}
!896 = !DILocation(line: 200, column: 13, scope: !893, inlinedAt: !897)
!897 = !DILocation(line: 2519, column: 13, scope: !898, inlinedAt: !891)
!898 = !DILexicalBlockFile(scope: !888, file: !769, discriminator: 0)
!899 = !DILocalVariable(name: "self", arg: 1, scope: !900, file: !850, line: 34, type: !690)
!900 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h042345c8f16c8817E", scope: !851, file: !850, line: 34, type: !853, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !901)
!901 = !{!899}
!902 = !DILocation(line: 34, column: 26, scope: !900, inlinedAt: !903)
!903 = !DILocation(line: 200, column: 138, scope: !893, inlinedAt: !897)
!904 = !DILocation(line: 201, column: 13, scope: !888, inlinedAt: !891)
!905 = !DILocation(line: 252, column: 22, scope: !682)
!906 = !{i64 1, i64 -9223372036854775807}
!907 = !DILocation(line: 252, column: 17, scope: !682)
!908 = !DILocation(line: 240, column: 9, scope: !643)
!909 = !DILocation(line: 241, column: 13, scope: !643)
!910 = !DILocation(line: 255, column: 6, scope: !643)
!911 = distinct !DISubprogram(name: "fmt", linkageName: "_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h49109d5c39603bf4E", scope: !913, file: !912, line: 2262, type: !914, scopeLine: 2262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !917)
!912 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/string.rs", directory: "", checksumkind: CSK_MD5, checksum: "95eca73ded9509588a664aca9823561e")
!913 = !DINamespace(name: "{impl#21}", scope: !517)
!914 = !DISubroutineType(types: !915)
!915 = !{!403, !916, !420}
!916 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::string::String", baseType: !516, size: 64, align: 64, dwarfAddressSpace: 0)
!917 = !{!918, !919}
!918 = !DILocalVariable(name: "self", arg: 1, scope: !911, file: !912, line: 2262, type: !916)
!919 = !DILocalVariable(name: "f", arg: 2, scope: !911, file: !912, line: 2262, type: !420)
!920 = !DILocation(line: 2262, column: 12, scope: !911)
!921 = !DILocalVariable(name: "self", arg: 1, scope: !922, file: !912, line: 2447, type: !916)
!922 = distinct !DISubprogram(name: "deref", linkageName: "_ZN65_$LT$alloc..string..String$u20$as$u20$core..ops..deref..Deref$GT$5deref17h2e5650484fca9355E", scope: !923, file: !912, line: 2447, type: !924, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !926)
!923 = !DINamespace(name: "{impl#38}", scope: !517)
!924 = !DISubroutineType(types: !925)
!925 = !{!338, !916}
!926 = !{!921}
!927 = !DILocation(line: 2447, column: 14, scope: !922, inlinedAt: !928)
!928 = !DILocation(line: 2263, column: 28, scope: !911)
!929 = !DILocalVariable(name: "self", scope: !930, file: !931, line: 2609, type: !555, align: 8)
!930 = distinct !DISubprogram(name: "deref<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17he3a74606ded0b664E", scope: !932, file: !931, line: 2609, type: !933, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, retainedNodes: !936)
!931 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!932 = !DINamespace(name: "{impl#8}", scope: !522)
!933 = !DISubroutineType(types: !934)
!934 = !{!253, !935}
!935 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !521, size: 64, align: 64, dwarfAddressSpace: 0)
!936 = !{!929}
!937 = !DILocation(line: 2609, column: 14, scope: !930, inlinedAt: !938)
!938 = !DILocation(line: 2448, column: 43, scope: !922, inlinedAt: !928)
!939 = !DILocalVariable(name: "self", scope: !940, file: !931, line: 1237, type: !555, align: 8)
!940 = distinct !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h40674a9df2bccb5aE", scope: !521, file: !931, line: 1237, type: !941, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, declaration: !943, retainedNodes: !944)
!941 = !DISubroutineType(types: !942)
!942 = !{!148, !935}
!943 = !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h40674a9df2bccb5aE", scope: !521, file: !931, line: 1237, type: !941, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !544)
!944 = !{!939}
!945 = !DILocation(line: 1237, column: 19, scope: !940, inlinedAt: !946)
!946 = !DILocation(line: 2610, column: 45, scope: !930, inlinedAt: !938)
!947 = !DILocalVariable(name: "self", scope: !948, file: !644, line: 222, type: !589, align: 8)
!948 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h167515ce63bca097E", scope: !525, file: !644, line: 222, type: !949, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, declaration: !951, retainedNodes: !952)
!949 = !DISubroutineType(types: !950)
!950 = !{!690, !673}
!951 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h167515ce63bca097E", scope: !525, file: !644, line: 222, type: !949, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !544)
!952 = !{!947}
!953 = !DILocation(line: 222, column: 16, scope: !948, inlinedAt: !954)
!954 = !DILocation(line: 1240, column: 18, scope: !940, inlinedAt: !946)
!955 = !DILocation(line: 2262, column: 19, scope: !911)
!956 = !DILocalVariable(name: "self", scope: !957, file: !696, line: 106, type: !529, align: 8)
!957 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6b410f53e989197bE", scope: !529, file: !696, line: 106, type: !725, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !727, retainedNodes: !958)
!958 = !{!956}
!959 = !DILocation(line: 106, column: 25, scope: !957, inlinedAt: !960)
!960 = !DILocation(line: 223, column: 18, scope: !948, inlinedAt: !954)
!961 = !DILocation(line: 223, column: 9, scope: !948, inlinedAt: !954)
!962 = !DILocalVariable(name: "self", arg: 1, scope: !963, file: !687, line: 325, type: !533)
!963 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !691, retainedNodes: !964)
!964 = !{!962}
!965 = !DILocation(line: 325, column: 25, scope: !963, inlinedAt: !966)
!966 = !DILocation(line: 107, column: 22, scope: !957, inlinedAt: !960)
!967 = !DILocation(line: 1240, column: 9, scope: !940, inlinedAt: !946)
!968 = !DILocalVariable(name: "data", arg: 1, scope: !969, file: !248, line: 93, type: !148)
!969 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h418805b816d13fe5E", scope: !249, file: !248, line: 93, type: !251, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !970)
!970 = !{!968, !971}
!971 = !DILocalVariable(name: "len", arg: 2, scope: !969, file: !248, line: 93, type: !9)
!972 = !DILocation(line: 93, column: 43, scope: !969, inlinedAt: !973)
!973 = !DILocation(line: 2610, column: 18, scope: !930, inlinedAt: !938)
!974 = !DILocalVariable(name: "data", arg: 1, scope: !975, file: !266, line: 741, type: !148)
!975 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17h592a588b8260cd23E", scope: !45, file: !266, line: 741, type: !267, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !976)
!976 = !{!974, !977}
!977 = !DILocalVariable(name: "len", arg: 2, scope: !975, file: !266, line: 741, type: !9)
!978 = !DILocation(line: 741, column: 38, scope: !975, inlinedAt: !979)
!979 = !DILocation(line: 101, column: 11, scope: !969, inlinedAt: !973)
!980 = !DILocalVariable(name: "self", arg: 1, scope: !981, file: !232, line: 59, type: !148)
!981 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h781f4820262eba8eE", scope: !233, file: !232, line: 59, type: !279, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !982)
!982 = !{!980}
!983 = !DILocation(line: 59, column: 26, scope: !981, inlinedAt: !984)
!984 = !DILocation(line: 742, column: 25, scope: !975, inlinedAt: !979)
!985 = !DILocation(line: 2610, column: 55, scope: !930, inlinedAt: !938)
!986 = !DILocation(line: 93, column: 59, scope: !969, inlinedAt: !973)
!987 = !DILocation(line: 741, column: 54, scope: !975, inlinedAt: !979)
!988 = !DILocalVariable(name: "metadata", arg: 2, scope: !989, file: !291, line: 113, type: !9)
!989 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17hfd9b11796316dfe4E", scope: !292, file: !291, line: 111, type: !293, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !990)
!990 = !{!991, !988}
!991 = !DILocalVariable(name: "data_address", arg: 1, scope: !989, file: !291, line: 112, type: !6)
!992 = !DILocation(line: 113, column: 5, scope: !989, inlinedAt: !993)
!993 = !DILocation(line: 742, column: 5, scope: !975, inlinedAt: !979)
!994 = !DILocation(line: 60, column: 9, scope: !981, inlinedAt: !984)
!995 = !DILocation(line: 112, column: 5, scope: !989, inlinedAt: !993)
!996 = !DILocation(line: 118, column: 36, scope: !989, inlinedAt: !993)
!997 = !DILocation(line: 118, column: 14, scope: !989, inlinedAt: !993)
!998 = !DILocalVariable(name: "v", arg: 1, scope: !999, file: !1000, line: 173, type: !269)
!999 = distinct !DISubprogram(name: "from_utf8_unchecked", linkageName: "_ZN4core3str8converts19from_utf8_unchecked17heae191137e2a871cE", scope: !1001, file: !1000, line: 173, type: !1003, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1005)
!1000 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/converts.rs", directory: "", checksumkind: CSK_MD5, checksum: "da1fe9292a112b914c758915c9011305")
!1001 = !DINamespace(name: "converts", scope: !1002)
!1002 = !DINamespace(name: "str", scope: !36)
!1003 = !DISubroutineType(types: !1004)
!1004 = !{!338, !253}
!1005 = !{!998}
!1006 = !DILocation(line: 173, column: 41, scope: !999, inlinedAt: !1007)
!1007 = !DILocation(line: 2448, column: 18, scope: !922, inlinedAt: !928)
!1008 = !DILocation(line: 2263, column: 9, scope: !911)
!1009 = !DILocation(line: 2264, column: 6, scope: !911)
!1010 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2c16e8843f023544E", scope: !1012, file: !1011, line: 250, type: !1013, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1016)
!1011 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!1012 = !DINamespace(name: "{impl#1}", scope: !543)
!1013 = !DISubroutineType(types: !1014)
!1014 = !{null, !1015, !533, !659}
!1015 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !542, size: 64, align: 64, dwarfAddressSpace: 0)
!1016 = !{!1017, !1018, !1019}
!1017 = !DILocalVariable(name: "self", arg: 1, scope: !1010, file: !1011, line: 250, type: !1015)
!1018 = !DILocalVariable(name: "ptr", arg: 2, scope: !1010, file: !1011, line: 250, type: !533)
!1019 = !DILocalVariable(name: "layout", arg: 3, scope: !1010, file: !1011, line: 250, type: !659)
!1020 = !DILocation(line: 250, column: 26, scope: !1010)
!1021 = !DILocation(line: 250, column: 33, scope: !1010)
!1022 = !DILocalVariable(name: "self", arg: 1, scope: !1023, file: !687, line: 325, type: !533)
!1023 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !691, retainedNodes: !1024)
!1024 = !{!1022}
!1025 = !DILocation(line: 325, column: 25, scope: !1023, inlinedAt: !1026)
!1026 = !DILocation(line: 254, column: 34, scope: !1010)
!1027 = !DILocation(line: 250, column: 51, scope: !1010)
!1028 = !DILocalVariable(name: "self", arg: 1, scope: !1029, file: !749, line: 128, type: !1035)
!1029 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h6b7ed8f2a4bb7155E", scope: !659, file: !749, line: 128, type: !1030, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1033, retainedNodes: !1034)
!1030 = !DISubroutineType(types: !1031)
!1031 = !{!9, !1032}
!1032 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !659, size: 64, align: 64, dwarfAddressSpace: 0)
!1033 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h6b7ed8f2a4bb7155E", scope: !659, file: !749, line: 128, type: !1030, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1034 = !{!1028}
!1035 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !659, size: 64, align: 64, dwarfAddressSpace: 0)
!1036 = !DILocation(line: 128, column: 23, scope: !1029, inlinedAt: !1037)
!1037 = !DILocation(line: 251, column: 19, scope: !1010)
!1038 = !DILocation(line: 251, column: 12, scope: !1010)
!1039 = !DILocation(line: 251, column: 9, scope: !1010)
!1040 = !DILocation(line: 326, column: 9, scope: !1023, inlinedAt: !1026)
!1041 = !DILocalVariable(name: "ptr", arg: 1, scope: !1042, file: !1011, line: 116, type: !690)
!1042 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h86d647bd62f96ec4E", scope: !543, file: !1011, line: 116, type: !1043, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1045)
!1043 = !DISubroutineType(types: !1044)
!1044 = !{null, !690, !659}
!1045 = !{!1041, !1046}
!1046 = !DILocalVariable(name: "layout", scope: !1042, file: !1011, line: 116, type: !659, align: 8)
!1047 = !DILocation(line: 116, column: 23, scope: !1042, inlinedAt: !1048)
!1048 = !DILocation(line: 254, column: 22, scope: !1010)
!1049 = !DILocation(line: 254, column: 44, scope: !1010)
!1050 = !DILocation(line: 116, column: 37, scope: !1042, inlinedAt: !1048)
!1051 = !DILocalVariable(name: "self", scope: !1052, file: !749, line: 128, type: !1035, align: 8)
!1052 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h6b7ed8f2a4bb7155E", scope: !659, file: !749, line: 128, type: !1030, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1033, retainedNodes: !1053)
!1053 = !{!1051}
!1054 = !DILocation(line: 128, column: 23, scope: !1052, inlinedAt: !1055)
!1055 = !DILocation(line: 117, column: 41, scope: !1042, inlinedAt: !1048)
!1056 = !DILocalVariable(name: "self", scope: !1057, file: !749, line: 139, type: !1035, align: 8)
!1057 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2f18f98c9b0b32b8E", scope: !659, file: !749, line: 139, type: !1030, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1058, retainedNodes: !1059)
!1058 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h2f18f98c9b0b32b8E", scope: !659, file: !749, line: 139, type: !1030, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1059 = !{!1056}
!1060 = !DILocation(line: 139, column: 24, scope: !1057, inlinedAt: !1061)
!1061 = !DILocation(line: 117, column: 56, scope: !1042, inlinedAt: !1048)
!1062 = !DILocalVariable(name: "self", arg: 1, scope: !1063, file: !759, line: 95, type: !665)
!1063 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc461e20d7674d6d4E", scope: !665, file: !759, line: 95, type: !1064, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1066, retainedNodes: !1067)
!1064 = !DISubroutineType(types: !1065)
!1065 = !{!9, !665}
!1066 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc461e20d7674d6d4E", scope: !665, file: !759, line: 95, type: !1064, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1067 = !{!1062}
!1068 = !DILocation(line: 95, column: 27, scope: !1063, inlinedAt: !1069)
!1069 = !DILocation(line: 140, column: 20, scope: !1057, inlinedAt: !1061)
!1070 = !DILocation(line: 96, column: 9, scope: !1063, inlinedAt: !1069)
!1071 = !DILocation(line: 117, column: 14, scope: !1042, inlinedAt: !1048)
!1072 = !DILocation(line: 256, column: 6, scope: !1010)
!1073 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN66_$LT$alloc..borrow..Cow$LT$B$GT$$u20$as$u20$core..fmt..Display$GT$3fmt17h41312dbd9611084fE", scope: !1075, file: !1074, line: 400, type: !1076, scopeLine: 400, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !574, retainedNodes: !1079)
!1074 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/borrow.rs", directory: "", checksumkind: CSK_MD5, checksum: "a232766830a9295f6f51490c129f729a")
!1075 = !DINamespace(name: "{impl#10}", scope: !566)
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!403, !1078, !420}
!1078 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::borrow::Cow<str>", baseType: !565, size: 64, align: 64, dwarfAddressSpace: 0)
!1079 = !{!1080, !1081, !1082, !1085}
!1080 = !DILocalVariable(name: "self", arg: 1, scope: !1073, file: !1074, line: 400, type: !1078)
!1081 = !DILocalVariable(name: "f", arg: 2, scope: !1073, file: !1074, line: 400, type: !420)
!1082 = !DILocalVariable(name: "b", scope: !1083, file: !1074, line: 402, type: !1084, align: 8)
!1083 = distinct !DILexicalBlock(scope: !1073, file: !1074, line: 402, column: 13)
!1084 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut &str", baseType: !338, size: 64, align: 64, dwarfAddressSpace: 0)
!1085 = !DILocalVariable(name: "o", scope: !1086, file: !1074, line: 403, type: !515, align: 8)
!1086 = distinct !DILexicalBlock(scope: !1073, file: !1074, line: 403, column: 13)
!1087 = !DILocation(line: 400, column: 12, scope: !1073)
!1088 = !DILocation(line: 402, column: 22, scope: !1083)
!1089 = !DILocation(line: 403, column: 19, scope: !1086)
!1090 = !DILocalVariable(name: "self", scope: !1091, file: !330, line: 2278, type: !1084, align: 8)
!1091 = distinct !DISubprogram(name: "fmt<str>", linkageName: "_ZN44_$LT$$RF$T$u20$as$u20$core..fmt..Display$GT$3fmt17h5cf3fb0002a213f7E", scope: !1092, file: !330, line: 2268, type: !1093, scopeLine: 2268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !1096)
!1092 = !DINamespace(name: "{impl#55}", scope: !35)
!1093 = !DISubroutineType(types: !1094)
!1094 = !{!403, !1095, !420}
!1095 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&&str", baseType: !338, size: 64, align: 64, dwarfAddressSpace: 0)
!1096 = !{!1090, !1097}
!1097 = !DILocalVariable(name: "f", arg: 2, scope: !1091, file: !330, line: 2278, type: !420)
!1098 = !DILocation(line: 2278, column: 1, scope: !1091, inlinedAt: !1099)
!1099 = !DILocation(line: 402, column: 32, scope: !1083)
!1100 = !DILocation(line: 400, column: 19, scope: !1073)
!1101 = !DILocation(line: 401, column: 15, scope: !1073)
!1102 = !DILocation(line: 401, column: 9, scope: !1073)
!1103 = !{i64 1}
!1104 = !DILocation(line: 403, column: 29, scope: !1086)
!1105 = !DILocation(line: 403, column: 51, scope: !1073)
!1106 = !DILocation(line: 405, column: 6, scope: !1073)
!1107 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0fb071a2d12adeb0E", scope: !1108, file: !931, line: 3008, type: !1109, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, retainedNodes: !1112)
!1108 = !DINamespace(name: "{impl#24}", scope: !522)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{null, !1111}
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !521, size: 64, align: 64, dwarfAddressSpace: 0)
!1112 = !{!1113}
!1113 = !DILocalVariable(name: "self", arg: 1, scope: !1107, file: !931, line: 3008, type: !1111)
!1114 = !DILocation(line: 3008, column: 13, scope: !1107)
!1115 = !DILocalVariable(name: "self", arg: 1, scope: !1116, file: !931, line: 1270, type: !1111)
!1116 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h0579c475e93693f9E", scope: !521, file: !931, line: 1270, type: !1117, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, declaration: !1119, retainedNodes: !1120)
!1117 = !DISubroutineType(types: !1118)
!1118 = !{!690, !1111}
!1119 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17h0579c475e93693f9E", scope: !521, file: !931, line: 1270, type: !1117, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !544)
!1120 = !{!1115}
!1121 = !DILocation(line: 1270, column: 23, scope: !1116, inlinedAt: !1122)
!1122 = !DILocation(line: 3013, column: 67, scope: !1107)
!1123 = !DILocalVariable(name: "self", scope: !1124, file: !644, line: 222, type: !589, align: 8)
!1124 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h167515ce63bca097E", scope: !525, file: !644, line: 222, type: !949, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, declaration: !951, retainedNodes: !1125)
!1125 = !{!1123}
!1126 = !DILocation(line: 222, column: 16, scope: !1124, inlinedAt: !1127)
!1127 = !DILocation(line: 1273, column: 18, scope: !1116, inlinedAt: !1122)
!1128 = !DILocalVariable(name: "self", scope: !1129, file: !696, line: 106, type: !529, align: 8)
!1129 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h6b410f53e989197bE", scope: !529, file: !696, line: 106, type: !725, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !727, retainedNodes: !1130)
!1130 = !{!1128}
!1131 = !DILocation(line: 106, column: 25, scope: !1129, inlinedAt: !1132)
!1132 = !DILocation(line: 223, column: 18, scope: !1124, inlinedAt: !1127)
!1133 = !DILocation(line: 223, column: 9, scope: !1124, inlinedAt: !1127)
!1134 = !DILocalVariable(name: "self", arg: 1, scope: !1135, file: !687, line: 325, type: !533)
!1135 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h17a80f3e14b72bddE", scope: !533, file: !687, line: 325, type: !688, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, declaration: !691, retainedNodes: !1136)
!1136 = !{!1134}
!1137 = !DILocation(line: 325, column: 25, scope: !1135, inlinedAt: !1138)
!1138 = !DILocation(line: 107, column: 22, scope: !1129, inlinedAt: !1132)
!1139 = !DILocation(line: 326, column: 9, scope: !1135, inlinedAt: !1138)
!1140 = !DILocalVariable(name: "data", arg: 1, scope: !1141, file: !266, line: 773, type: !690)
!1141 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h7a24d4f49efbdfd6E", scope: !45, file: !266, line: 773, type: !1142, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !1148)
!1142 = !DISubroutineType(types: !1143)
!1143 = !{!1144, !690, !9}
!1144 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !1145, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!1145 = !{!1146, !1147}
!1146 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1144, file: !2, baseType: !256, size: 64, align: 64)
!1147 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1144, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1148 = !{!1140, !1149}
!1149 = !DILocalVariable(name: "len", arg: 2, scope: !1141, file: !266, line: 773, type: !9)
!1150 = !DILocation(line: 773, column: 42, scope: !1141, inlinedAt: !1151)
!1151 = !DILocation(line: 3013, column: 32, scope: !1107)
!1152 = !DILocalVariable(name: "self", arg: 1, scope: !1153, file: !850, line: 58, type: !690)
!1153 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h9c92cb8646c2f911E", scope: !851, file: !850, line: 58, type: !1154, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !1157)
!1154 = !DISubroutineType(types: !1155)
!1155 = !{!1156, !690}
!1156 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!1157 = !{!1152}
!1158 = !DILocation(line: 58, column: 26, scope: !1153, inlinedAt: !1159)
!1159 = !DILocation(line: 774, column: 29, scope: !1141, inlinedAt: !1151)
!1160 = !DILocation(line: 3013, column: 81, scope: !1107)
!1161 = !DILocation(line: 773, column: 56, scope: !1141, inlinedAt: !1151)
!1162 = !DILocalVariable(name: "metadata", arg: 2, scope: !1163, file: !291, line: 130, type: !9)
!1163 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h6eec9b762aa563d1E", scope: !292, file: !291, line: 128, type: !1164, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !260, retainedNodes: !1166)
!1164 = !DISubroutineType(types: !1165)
!1165 = !{!1144, !1156, !9}
!1166 = !{!1167, !1162}
!1167 = !DILocalVariable(name: "data_address", arg: 1, scope: !1163, file: !291, line: 129, type: !1156)
!1168 = !DILocation(line: 130, column: 5, scope: !1163, inlinedAt: !1169)
!1169 = !DILocation(line: 774, column: 5, scope: !1141, inlinedAt: !1151)
!1170 = !DILocation(line: 59, column: 9, scope: !1153, inlinedAt: !1159)
!1171 = !DILocation(line: 129, column: 5, scope: !1163, inlinedAt: !1169)
!1172 = !DILocation(line: 135, column: 36, scope: !1163, inlinedAt: !1169)
!1173 = !DILocation(line: 135, column: 14, scope: !1163, inlinedAt: !1169)
!1174 = !DILocation(line: 3016, column: 6, scope: !1107)
!1175 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h33611c85ad874dbfE", scope: !1176, file: !644, line: 493, type: !1177, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !544, retainedNodes: !1180)
!1176 = !DINamespace(name: "{impl#3}", scope: !526)
!1177 = !DISubroutineType(types: !1178)
!1178 = !{null, !1179}
!1179 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !525, size: 64, align: 64, dwarfAddressSpace: 0)
!1180 = !{!1181, !1182, !1184}
!1181 = !DILocalVariable(name: "self", arg: 1, scope: !1175, file: !644, line: 493, type: !1179)
!1182 = !DILocalVariable(name: "ptr", scope: !1183, file: !644, line: 494, type: !533, align: 8)
!1183 = distinct !DILexicalBlock(scope: !1175, file: !644, line: 494, column: 60)
!1184 = !DILocalVariable(name: "layout", scope: !1183, file: !644, line: 494, type: !659, align: 8)
!1185 = !DILocation(line: 493, column: 13, scope: !1175)
!1186 = !DILocation(line: 494, column: 38, scope: !1183)
!1187 = !DILocation(line: 494, column: 16, scope: !1183)
!1188 = !{i64 0, i64 -9223372036854775807}
!1189 = !DILocation(line: 494, column: 22, scope: !1183)
!1190 = !DILocation(line: 494, column: 27, scope: !1183)
!1191 = !DILocation(line: 495, column: 22, scope: !1183)
!1192 = !DILocation(line: 494, column: 9, scope: !1175)
!1193 = !DILocation(line: 497, column: 6, scope: !1175)
!1194 = distinct !DISubprogram(name: "main", linkageName: "_ZN26c_static_cstr_borrow_clean4main17h55f5a416a2a9d7abE", scope: !1196, file: !1195, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1197)
!1195 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "612d998982ab3eced71c42d964467b11")
!1196 = !DINamespace(name: "c_static_cstr_borrow_clean", scope: null)
!1197 = !{!1198}
!1198 = !DILocalVariable(name: "p", scope: !1199, file: !1195, line: 10, type: !223, align: 8)
!1199 = distinct !DILexicalBlock(scope: !1194, file: !1195, line: 10, column: 9)
!1200 = !DILocation(line: 10, column: 17, scope: !1194)
!1201 = !DILocation(line: 10, column: 13, scope: !1199)
!1202 = !DILocation(line: 11, column: 12, scope: !1199)
!1203 = !DILocation(line: 12, column: 24, scope: !1199)
!1204 = !DILocalVariable(name: "x", arg: 1, scope: !1205, file: !1206, line: 96, type: !1078)
!1205 = distinct !DISubprogram(name: "new_display<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17hafafeb994f6be1a8E", scope: !393, file: !1206, line: 96, type: !1207, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !583, declaration: !1209, retainedNodes: !1210)
!1206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1207 = !DISubroutineType(types: !1208)
!1208 = !{!393, !1078}
!1209 = !DISubprogram(name: "new_display<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17hafafeb994f6be1a8E", scope: !393, file: !1206, line: 96, type: !1207, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !583)
!1210 = !{!1204}
!1211 = !DILocation(line: 96, column: 40, scope: !1205, inlinedAt: !1212)
!1212 = distinct !DILocation(line: 12, column: 9, scope: !1199)
!1213 = !DILocalVariable(name: "x", arg: 1, scope: !1214, file: !1206, line: 83, type: !1078)
!1214 = distinct !DISubprogram(name: "new<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument3new17h96349da46e45d7e5E", scope: !393, file: !1206, line: 83, type: !1215, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !583, declaration: !1218, retainedNodes: !1219)
!1215 = !DISubroutineType(types: !1216)
!1216 = !{!393, !1078, !1217}
!1217 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::borrow::Cow<str>, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !1076, size: 64, align: 64, dwarfAddressSpace: 0)
!1218 = !DISubprogram(name: "new<alloc::borrow::Cow<str>>", linkageName: "_ZN4core3fmt2rt8Argument3new17h96349da46e45d7e5E", scope: !393, file: !1206, line: 83, type: !1215, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !583)
!1219 = !{!1213, !1220}
!1220 = !DILocalVariable(name: "f", arg: 2, scope: !1214, file: !1206, line: 83, type: !1217)
!1221 = !DILocation(line: 83, column: 19, scope: !1214, inlinedAt: !1222)
!1222 = distinct !DILocation(line: 97, column: 9, scope: !1205, inlinedAt: !1212)
!1223 = !DILocation(line: 97, column: 22, scope: !1205, inlinedAt: !1212)
!1224 = !DILocation(line: 83, column: 29, scope: !1214, inlinedAt: !1222)
!1225 = !DILocation(line: 92, column: 18, scope: !1214, inlinedAt: !1222)
!1226 = !DILocation(line: 98, column: 6, scope: !1205, inlinedAt: !1212)
!1227 = !DILocation(line: 14, column: 2, scope: !1194)
!1228 = !DILocation(line: 12, column: 9, scope: !1199)
!1229 = !DILocation(line: 8, column: 1, scope: !1194)
