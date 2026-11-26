; ModuleID = '/tmp/project/target/debug/deps/c_malloc_rust_string_from_raw_parts_ub-c714115b8e043ed8.ll'
source_filename = "20f6y40oi79lyy9c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::fmt::Arguments<'_>" = type { { ptr, i64 }, { ptr, i64 }, { ptr, i64 } }
%"alloc::string::String" = type { %"alloc::vec::Vec<u8>" }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"alloc::alloc::Global" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc39b125371263298E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9116f85043dbda46E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h6805c038a9612770E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h6805c038a9612770E" }>, align 8, !dbg !0
@alloc_91c7fa63c3cfeaa3c795652d5cf060e4 = private unnamed_addr constant <{ [12 x i8] }> <{ [12 x i8] c"invalid args" }>, align 1
@alloc_560206a49c61adca6f3f0639a12632eb = private unnamed_addr constant <{ ptr, [8 x i8] }> <{ ptr @alloc_91c7fa63c3cfeaa3c795652d5cf060e4, [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8
@alloc_513570631223a12912d85da2bec3b15a = private unnamed_addr constant <{}> zeroinitializer, align 8
@alloc_33f8616dbd09cdbee3a04bcce5733bbd = private unnamed_addr constant <{ [75 x i8] }> <{ [75 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs" }>, align 1
@alloc_9045ad2aab67df252f84709a62d3063f = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_33f8616dbd09cdbee3a04bcce5733bbd, [16 x i8] c"K\00\00\00\00\00\00\005\01\00\00\0D\00\00\00" }>, align 8
@alloc_49a1e817e911805af64bbc7efb390101 = private unnamed_addr constant <{ [1 x i8] }> <{ [1 x i8] c"\0A" }>, align 1
@alloc_4ed11f17954caf7854f80f02ae34907e = private unnamed_addr constant <{ ptr, [8 x i8], ptr, [8 x i8] }> <{ ptr @alloc_513570631223a12912d85da2bec3b15a, [8 x i8] zeroinitializer, ptr @alloc_49a1e817e911805af64bbc7efb390101, [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6c15b94832aa1f4aE(ptr %f) unnamed_addr #0 !dbg !113 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !126, metadata !DIExpression()), !dbg !134
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !134
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !120, metadata !DIExpression()), !dbg !136
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !121, metadata !DIExpression()), !dbg !137
  call void @_ZN4core3ops8function6FnOnce9call_once17h011cca0402638c69E(ptr %f), !dbg !138
  call void asm sideeffect "", "~{memory}"(), !dbg !139, !srcloc !140
  ret void, !dbg !141
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hcad61be327cf4778E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !142 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h6805c038a9612770E"(ptr align 8 %_1) unnamed_addr #2 !dbg !165 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !171, metadata !DIExpression(DW_OP_deref)), !dbg !172
  %_4 = load ptr, ptr %_1, align 8, !dbg !173, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6c15b94832aa1f4aE(ptr %_4), !dbg !174
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hc76cc85082f281ceE"(), !dbg !174
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !175, metadata !DIExpression()), !dbg !193
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !174
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !195, metadata !DIExpression()), !dbg !204
  %_0 = zext i8 %self to i32, !dbg !206
  ret i32 %_0, !dbg !207
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3fmt9Arguments6new_v117h060e90d86bdb8a40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_0, ptr align 8 %pieces.0, i64 %pieces.1, ptr align 8 %args.0, i64 %args.1) unnamed_addr #2 !dbg !208 {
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
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !339
  %2 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 0
  store ptr %args.0, ptr %2, align 8
  %3 = getelementptr inbounds { ptr, i64 }, ptr %args.dbg.spill, i32 0, i32 1
  store i64 %args.1, ptr %3, align 8
  call void @llvm.dbg.declare(metadata ptr %args.dbg.spill, metadata !338, metadata !DIExpression()), !dbg !340
  %_4 = icmp ult i64 %pieces.1, %args.1, !dbg !341
  br i1 %_4, label %bb1, label %bb2, !dbg !341

bb2:                                              ; preds = %start
  %_9 = add i64 %args.1, 1, !dbg !342
  %_7 = icmp ugt i64 %pieces.1, %_9, !dbg !343
  %4 = zext i1 %_7 to i8, !dbg !341
  store i8 %4, ptr %_3, align 1, !dbg !341
  br label %bb3, !dbg !341

bb1:                                              ; preds = %start
  store i8 1, ptr %_3, align 1, !dbg !341
  br label %bb3, !dbg !341

bb3:                                              ; preds = %bb1, %bb2
  %5 = load i8, ptr %_3, align 1, !dbg !341, !range !344, !noundef !23
  %6 = trunc i8 %5 to i1, !dbg !341
  br i1 %6, label %bb4, label %bb5, !dbg !341

bb5:                                              ; preds = %bb3
  store ptr null, ptr %_14, align 8, !dbg !345
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !346
  store ptr %pieces.0, ptr %7, align 8, !dbg !346
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !346
  store i64 %pieces.1, ptr %8, align 8, !dbg !346
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !346
  %10 = load ptr, ptr %9, align 8, !dbg !346, !align !347, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !346
  %12 = load i64, ptr %11, align 8, !dbg !346
  %13 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 2, !dbg !346
  %14 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 0, !dbg !346
  store ptr %10, ptr %14, align 8, !dbg !346
  %15 = getelementptr inbounds { ptr, i64 }, ptr %13, i32 0, i32 1, !dbg !346
  store i64 %12, ptr %15, align 8, !dbg !346
  %16 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_0, i32 0, i32 1, !dbg !346
  %17 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 0, !dbg !346
  store ptr %args.0, ptr %17, align 8, !dbg !346
  %18 = getelementptr inbounds { ptr, i64 }, ptr %16, i32 0, i32 1, !dbg !346
  store i64 %args.1, ptr %18, align 8, !dbg !346
  ret void, !dbg !348

bb4:                                              ; preds = %bb3
  %19 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 0, !dbg !349
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %19, align 8, !dbg !349
  %20 = getelementptr inbounds { ptr, i64 }, ptr %pieces.dbg.spill1, i32 0, i32 1, !dbg !349
  store i64 1, ptr %20, align 8, !dbg !349
  call void @llvm.dbg.declare(metadata ptr %pieces.dbg.spill1, metadata !350, metadata !DIExpression()), !dbg !356
  store ptr null, ptr %_16, align 8, !dbg !360
  %21 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 0, !dbg !361
  store ptr @alloc_560206a49c61adca6f3f0639a12632eb, ptr %21, align 8, !dbg !361
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_12, i32 0, i32 1, !dbg !361
  store i64 1, ptr %22, align 8, !dbg !361
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 0, !dbg !361
  %24 = load ptr, ptr %23, align 8, !dbg !361, !align !347, !noundef !23
  %25 = getelementptr inbounds { ptr, i64 }, ptr %_16, i32 0, i32 1, !dbg !361
  %26 = load i64, ptr %25, align 8, !dbg !361
  %27 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 2, !dbg !361
  %28 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 0, !dbg !361
  store ptr %24, ptr %28, align 8, !dbg !361
  %29 = getelementptr inbounds { ptr, i64 }, ptr %27, i32 0, i32 1, !dbg !361
  store i64 %26, ptr %29, align 8, !dbg !361
  %30 = getelementptr inbounds %"core::fmt::Arguments<'_>", ptr %_12, i32 0, i32 1, !dbg !361
  %31 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 0, !dbg !361
  store ptr @alloc_513570631223a12912d85da2bec3b15a, ptr %31, align 8, !dbg !361
  %32 = getelementptr inbounds { ptr, i64 }, ptr %30, i32 0, i32 1, !dbg !361
  store i64 0, ptr %32, align 8, !dbg !361
  call void @_ZN4core9panicking9panic_fmt17he18bda85bf9a5cefE(ptr align 8 %_12, ptr align 8 @alloc_9045ad2aab67df252f84709a62d3063f) #10, !dbg !362
  unreachable, !dbg !362
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9116f85043dbda46E"(ptr %_1) unnamed_addr #2 !dbg !363 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !372, metadata !DIExpression()), !dbg !377
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !373, metadata !DIExpression()), !dbg !377
  %0 = load ptr, ptr %_1, align 8, !dbg !377, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h5123b64be7df02faE(ptr %0), !dbg !377
  ret i32 %_0, !dbg !377
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h011cca0402638c69E(ptr %_1) unnamed_addr #2 !dbg !378 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !384
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !381, metadata !DIExpression()), !dbg !384
  call void %_1(), !dbg !384
  ret void, !dbg !384
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h5123b64be7df02faE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !385 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !389, metadata !DIExpression()), !dbg !391
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !390, metadata !DIExpression()), !dbg !391
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h6805c038a9612770E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !391

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !391, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !391
  %4 = load i32, ptr %3, align 8, !dbg !391, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !391
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !391
  resume { ptr, i32 } %6, !dbg !391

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
  ret i32 %_0, !dbg !391
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17he3306439770d0a1aE"(ptr align 8 %_1) unnamed_addr #1 !dbg !392 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !431, metadata !DIExpression()), !dbg !434
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h3de0e8cfffbc74fcE"(ptr align 8 %_1), !dbg !434
  ret void, !dbg !434
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h3de0e8cfffbc74fcE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !435 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !440, metadata !DIExpression()), !dbg !443
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17haf929d0cd0cd1f10E"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !443

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb2e4be6c4303cdbcE"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !443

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb2e4be6c4303cdbcE"(ptr align 8 %_1), !dbg !443
  ret void, !dbg !443

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !443
  unreachable, !dbg !443

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !443, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !443
  %11 = load i32, ptr %10, align 8, !dbg !443, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !443
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !443
  resume { ptr, i32 } %13, !dbg !443
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb2e4be6c4303cdbcE"(ptr align 8 %_1) unnamed_addr #1 !dbg !444 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !449, metadata !DIExpression()), !dbg !452
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h22e254ed9ecae4fcE"(ptr align 8 %_1), !dbg !452
  ret void, !dbg !452
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E"(ptr %self) unnamed_addr #2 !dbg !453 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !462, metadata !DIExpression()), !dbg !463
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !464
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !465, metadata !DIExpression()), !dbg !469
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !471, metadata !DIExpression()), !dbg !476
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !478, metadata !DIExpression()), !dbg !486
  %_3 = ptrtoint ptr %self to i64, !dbg !488
  %_0 = icmp eq i64 %_3, 0, !dbg !489
  ret i1 %_0, !dbg !490
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc39b125371263298E"(ptr align 8 %_1) unnamed_addr #2 !dbg !491 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !495, metadata !DIExpression()), !dbg !498
  ret void, !dbg !498
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hc76cc85082f281ceE"() unnamed_addr #2 !dbg !499 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !504, metadata !DIExpression()), !dbg !506
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !505, metadata !DIExpression()), !dbg !506
  ret i8 0, !dbg !507
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN5alloc6string6String14from_raw_parts17h02de1abb4cf327abE(ptr sret(%"alloc::string::String") align 8 %_0, ptr %buf, i64 %length, i64 %capacity) unnamed_addr #2 !dbg !508 {
start:
  %capacity.dbg.spill = alloca i64, align 8
  %length.dbg.spill = alloca i64, align 8
  %buf.dbg.spill = alloca ptr, align 8
  %_7 = alloca ptr, align 8
  %_6 = alloca ptr, align 8
  %_5 = alloca { ptr, i64 }, align 8
  %_4 = alloca %"alloc::vec::Vec<u8>", align 8
  %alloc.dbg.spill1 = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !517, metadata !DIExpression()), !dbg !527
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !538, metadata !DIExpression()), !dbg !547
  store ptr %buf, ptr %buf.dbg.spill, align 8, !dbg !547
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !514, metadata !DIExpression()), !dbg !549
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !534, metadata !DIExpression()), !dbg !550
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !524, metadata !DIExpression()), !dbg !551
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !545, metadata !DIExpression()), !dbg !552
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !553, metadata !DIExpression()), !dbg !560
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !562, metadata !DIExpression()), !dbg !569
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !571, metadata !DIExpression()), !dbg !580
  call void @llvm.dbg.declare(metadata ptr %buf.dbg.spill, metadata !583, metadata !DIExpression()), !dbg !586
  store i64 %length, ptr %length.dbg.spill, align 8, !dbg !547
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !515, metadata !DIExpression()), !dbg !588
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !535, metadata !DIExpression()), !dbg !589
  call void @llvm.dbg.declare(metadata ptr %length.dbg.spill, metadata !525, metadata !DIExpression()), !dbg !590
  store i64 %capacity, ptr %capacity.dbg.spill, align 8, !dbg !547
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !516, metadata !DIExpression()), !dbg !591
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !536, metadata !DIExpression()), !dbg !592
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !526, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !546, metadata !DIExpression()), !dbg !594
  store ptr %buf, ptr %_7, align 8, !dbg !595
  %0 = load ptr, ptr %_7, align 8, !dbg !596, !nonnull !23, !noundef !23
  store ptr %0, ptr %_6, align 8, !dbg !596
  %1 = load ptr, ptr %_6, align 8, !dbg !597, !nonnull !23, !noundef !23
  store ptr %1, ptr %_5, align 8, !dbg !597
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !597
  store i64 %capacity, ptr %2, align 8, !dbg !597
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !598
  %4 = load ptr, ptr %3, align 8, !dbg !598, !nonnull !23, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !598
  %6 = load i64, ptr %5, align 8, !dbg !598, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !598
  store ptr %4, ptr %7, align 8, !dbg !598
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !598
  store i64 %6, ptr %8, align 8, !dbg !598
  %9 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %_4, i32 0, i32 1, !dbg !598
  store i64 %length, ptr %9, align 8, !dbg !598
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_4, i64 24, i1 false), !dbg !599
  ret void, !dbg !600
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17ha0c846c736d9df5aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !601 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !633, metadata !DIExpression()), !dbg !640
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !638, metadata !DIExpression()), !dbg !641
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !642, metadata !DIExpression()), !dbg !648
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !659, metadata !DIExpression()), !dbg !670
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !672, metadata !DIExpression()), !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !678, metadata !DIExpression()), !dbg !684
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !686, metadata !DIExpression()), !dbg !689
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !678, metadata !DIExpression()), !dbg !684
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !659, metadata !DIExpression()), !dbg !670
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !672, metadata !DIExpression()), !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !657, metadata !DIExpression()), !dbg !691
  br i1 false, label %bb1, label %bb2, !dbg !692

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !693
  %_4 = load i64, ptr %0, align 8, !dbg !693, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !693
  %1 = zext i1 %_3 to i8, !dbg !692
  store i8 %1, ptr %_2, align 1, !dbg !692
  br label %bb3, !dbg !692

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !692
  br label %bb3, !dbg !692

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !692, !range !344, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !692
  br i1 %3, label %bb4, label %bb5, !dbg !692

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !694
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !634, metadata !DIExpression()), !dbg !701
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !702, metadata !DIExpression()), !dbg !710
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !712, metadata !DIExpression()), !dbg !719
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !721, metadata !DIExpression()), !dbg !729
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !732, metadata !DIExpression()), !dbg !742
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !744, metadata !DIExpression()), !dbg !750
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !752
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !755, metadata !DIExpression()), !dbg !762
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !764
  %rhs = load i64, ptr %4, align 8, !dbg !764, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !764
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !761, metadata !DIExpression()), !dbg !762
  %size = mul nuw i64 1, %rhs, !dbg !762
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !762
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !636, metadata !DIExpression()), !dbg !765
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !709, metadata !DIExpression()), !dbg !766
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !767
  store i64 %size, ptr %5, align 8, !dbg !767
  store i64 1, ptr %layout, align 8, !dbg !767
  %self7 = load ptr, ptr %self, align 8, !dbg !768, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !768
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !657, metadata !DIExpression()), !dbg !691
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !769, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !777, metadata !DIExpression()), !dbg !780
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !782
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !783, metadata !DIExpression()), !dbg !786
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !788, metadata !DIExpression()), !dbg !792
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !795, metadata !DIExpression()), !dbg !798
  store ptr %self7, ptr %self1, align 8, !dbg !800
  %_20 = load ptr, ptr %self1, align 8, !dbg !801, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !801
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !802, metadata !DIExpression()), !dbg !805
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !807, metadata !DIExpression()), !dbg !810
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !812, metadata !DIExpression()), !dbg !816
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !819, metadata !DIExpression()), !dbg !822
  store ptr %_20, ptr %self2, align 8, !dbg !824
  %_25 = load ptr, ptr %self2, align 8, !dbg !825, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !825
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !826, metadata !DIExpression()), !dbg !829
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !831, metadata !DIExpression()), !dbg !835
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !838, metadata !DIExpression()), !dbg !841
  store ptr %_25, ptr %_11, align 8, !dbg !843
  %6 = load ptr, ptr %_11, align 8, !dbg !844, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !844
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !844
  %8 = load i64, ptr %7, align 8, !dbg !844, !range !845, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !844
  %10 = load i64, ptr %9, align 8, !dbg !844, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !844
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !844
  store i64 %8, ptr %12, align 8, !dbg !844
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !844
  store i64 %10, ptr %13, align 8, !dbg !844
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !846
  br label %bb6, !dbg !847

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !848
  store i64 0, ptr %14, align 8, !dbg !848
  br label %bb6, !dbg !847

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !849
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h39487e6713510a84E"(ptr align 8 %self, ptr align 8 %f) unnamed_addr #2 !dbg !850 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !856, metadata !DIExpression()), !dbg !858
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !859, metadata !DIExpression()), !dbg !865
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !347, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !867, metadata !DIExpression()), !dbg !878
  %1 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !347, !noundef !23
  store ptr %1, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !880, metadata !DIExpression()), !dbg !886
  %2 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !347, !noundef !23
  store ptr %2, ptr %self.ref0.dbg.spill2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !888, metadata !DIExpression()), !dbg !894
  store ptr %f, ptr %f.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !857, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !897, metadata !DIExpression()), !dbg !900
  %self4 = load ptr, ptr %self, align 8, !dbg !902, !nonnull !23, !noundef !23
  store ptr %self4, ptr %self.dbg.spill5, align 8, !dbg !902
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !897, metadata !DIExpression()), !dbg !900
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !903, metadata !DIExpression()), !dbg !906
  store ptr %self4, ptr %data.dbg.spill, align 8, !dbg !908
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !909, metadata !DIExpression()), !dbg !918
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !920, metadata !DIExpression()), !dbg !930
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !932, metadata !DIExpression()), !dbg !940
  %3 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !942
  %len = load i64, ptr %3, align 8, !dbg !942, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !942
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !917, metadata !DIExpression()), !dbg !943
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !929, metadata !DIExpression()), !dbg !944
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !945, metadata !DIExpression()), !dbg !953
  store ptr %self4, ptr %data_address.dbg.spill, align 8, !dbg !955
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !952, metadata !DIExpression()), !dbg !956
  store ptr %self4, ptr %_14, align 8, !dbg !957
  %4 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !957
  store i64 %len, ptr %4, align 8, !dbg !957
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !958
  %6 = load ptr, ptr %5, align 8, !dbg !958, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !958
  %8 = load i64, ptr %7, align 8, !dbg !958, !noundef !23
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !958
  store ptr %6, ptr %9, align 8, !dbg !958
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !958
  store i64 %8, ptr %10, align 8, !dbg !958
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 0, !dbg !958
  %v.0 = load ptr, ptr %11, align 8, !dbg !958, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_13, i32 0, i32 1, !dbg !958
  %v.1 = load i64, ptr %12, align 8, !dbg !958, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 0, !dbg !958
  store ptr %v.0, ptr %13, align 8, !dbg !958
  %14 = getelementptr inbounds { ptr, i64 }, ptr %v.dbg.spill, i32 0, i32 1, !dbg !958
  store i64 %v.1, ptr %14, align 8, !dbg !958
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !959, metadata !DIExpression()), !dbg !967
  %_0 = call zeroext i1 @"_ZN42_$LT$str$u20$as$u20$core..fmt..Display$GT$3fmt17h448a479b8f02be3aE"(ptr align 1 %v.0, i64 %v.1, ptr align 8 %f), !dbg !969
  ret i1 %_0, !dbg !970
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h7ef5f1310bcb322aE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !971 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !978, metadata !DIExpression()), !dbg !981
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !979, metadata !DIExpression()), !dbg !982
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !983, metadata !DIExpression()), !dbg !986
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !980, metadata !DIExpression()), !dbg !988
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !989, metadata !DIExpression()), !dbg !997
  %2 = icmp eq i64 %layout.1, 0, !dbg !999
  br i1 %2, label %bb2, label %bb1, !dbg !999

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1000

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1001
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1002, metadata !DIExpression()), !dbg !1008
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1007, metadata !DIExpression()), !dbg !1011
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1012, metadata !DIExpression()), !dbg !1015
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1017, metadata !DIExpression()), !dbg !1021
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1007, metadata !DIExpression()), !dbg !1011
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1012, metadata !DIExpression()), !dbg !1015
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1010
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1017, metadata !DIExpression()), !dbg !1021
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1023, metadata !DIExpression()), !dbg !1029
  store i64 %layout.0, ptr %_8, align 8, !dbg !1031
  %_9 = load i64, ptr %_8, align 8, !dbg !1031, !range !845, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1031
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1031
  %_12 = and i1 %_10, %_11, !dbg !1031
  call void @llvm.assume(i1 %_12), !dbg !1031
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #13, !dbg !1032
  br label %bb3, !dbg !1000

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1033
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17haf929d0cd0cd1f10E"(ptr align 8 %self) unnamed_addr #1 !dbg !1034 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1040, metadata !DIExpression()), !dbg !1041
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1048
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !347, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1050, metadata !DIExpression()), !dbg !1053
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !1055, metadata !DIExpression()), !dbg !1058
  %self2 = load ptr, ptr %self, align 8, !dbg !1060, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !1060
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1055, metadata !DIExpression()), !dbg !1058
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !1061, metadata !DIExpression()), !dbg !1064
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !1066
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1067, metadata !DIExpression()), !dbg !1077
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1079, metadata !DIExpression()), !dbg !1082
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !1084
  %len = load i64, ptr %1, align 8, !dbg !1084, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !1084
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1076, metadata !DIExpression()), !dbg !1085
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !1086, metadata !DIExpression()), !dbg !1092
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !1094
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !1091, metadata !DIExpression()), !dbg !1095
  store ptr %self2, ptr %_10, align 8, !dbg !1096
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1096
  store i64 %len, ptr %2, align 8, !dbg !1096
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !1097
  %4 = load ptr, ptr %3, align 8, !dbg !1097, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !1097
  %6 = load i64, ptr %5, align 8, !dbg !1097, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1097
  store ptr %4, ptr %7, align 8, !dbg !1097
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1097
  store i64 %6, ptr %8, align 8, !dbg !1097
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !1097
  %_2.0 = load ptr, ptr %9, align 8, !dbg !1097, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !1097
  %_2.1 = load i64, ptr %10, align 8, !dbg !1097, !noundef !23
  ret void, !dbg !1098
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h22e254ed9ecae4fcE"(ptr align 8 %self) unnamed_addr #1 !dbg !1099 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1105, metadata !DIExpression()), !dbg !1109
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17ha0c846c736d9df5aE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !1110
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !1111
  %1 = load i64, ptr %0, align 8, !dbg !1111, !range !1112, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !1111
  %_4 = select i1 %2, i64 0, i64 1, !dbg !1111
  %3 = icmp eq i64 %_4, 1, !dbg !1111
  br i1 %3, label %bb2, label %bb4, !dbg !1111

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !1113, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1106, metadata !DIExpression()), !dbg !1113
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !1114
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !1114
  %layout.0 = load i64, ptr %5, align 8, !dbg !1114, !range !845, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !1114
  %layout.1 = load i64, ptr %6, align 8, !dbg !1114, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1114
  store i64 %layout.0, ptr %7, align 8, !dbg !1114
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1114
  store i64 %layout.1, ptr %8, align 8, !dbg !1114
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1108, metadata !DIExpression()), !dbg !1114
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h7ef5f1310bcb322aE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !1115
  br label %bb4, !dbg !1116

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !1117
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN38c_malloc_rust_string_from_raw_parts_ub4main17hb89937fcf613c043E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1118 {
start:
  %f.dbg.spill.i = alloca ptr, align 8
  %x.dbg.spill.i = alloca ptr, align 8
  %_0.i = alloca { ptr, ptr }, align 8
  %0 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_11 = alloca [1 x { ptr, ptr }], align 8
  %_7 = alloca %"core::fmt::Arguments<'_>", align 8
  %s = alloca %"alloc::string::String", align 8
  call void @llvm.dbg.declare(metadata ptr %s, metadata !1124, metadata !DIExpression()), !dbg !1126
  %p = call ptr @c_alloc_hello(), !dbg !1127
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1122, metadata !DIExpression()), !dbg !1128
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E"(ptr %p), !dbg !1129
  br i1 %_2, label %bb8, label %bb3, !dbg !1129

bb3:                                              ; preds = %start
  call void @_ZN5alloc6string6String14from_raw_parts17h02de1abb4cf327abE(ptr sret(%"alloc::string::String") align 8 %s, ptr %p, i64 5, i64 6), !dbg !1130
  store ptr %s, ptr %x.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1131, metadata !DIExpression()), !dbg !1138
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1140, metadata !DIExpression()), !dbg !1148
  store ptr @"_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h39487e6713510a84E", ptr %f.dbg.spill.i, align 8, !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill.i, metadata !1147, metadata !DIExpression()), !dbg !1151
  store ptr %s, ptr %_0.i, align 8, !dbg !1152
  %1 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1152
  store ptr @"_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h39487e6713510a84E", ptr %1, align 8, !dbg !1152
  %2 = load ptr, ptr %_0.i, align 8, !dbg !1153, !nonnull !23, !align !1154, !noundef !23
  %3 = getelementptr inbounds { ptr, ptr }, ptr %_0.i, i32 0, i32 1, !dbg !1153
  %4 = load ptr, ptr %3, align 8, !dbg !1153, !nonnull !23, !noundef !23
  %5 = insertvalue { ptr, ptr } poison, ptr %2, 0, !dbg !1153
  %6 = insertvalue { ptr, ptr } %5, ptr %4, 1, !dbg !1153
  br label %bb5, !dbg !1153

bb8:                                              ; preds = %bb7, %start
  ret void, !dbg !1155

bb9:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17he3306439770d0a1aE"(ptr align 8 %s) #11
          to label %bb10 unwind label %terminate, !dbg !1156

cleanup:                                          ; preds = %bb6, %bb5
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %8, ptr %10, align 8
  %11 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %11, align 8
  br label %bb9

bb5:                                              ; preds = %bb3
  %_12.0 = extractvalue { ptr, ptr } %6, 0, !dbg !1157
  %_12.1 = extractvalue { ptr, ptr } %6, 1, !dbg !1157
  %12 = getelementptr inbounds [1 x { ptr, ptr }], ptr %_11, i64 0, i64 0, !dbg !1157
  %13 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 0, !dbg !1157
  store ptr %_12.0, ptr %13, align 8, !dbg !1157
  %14 = getelementptr inbounds { ptr, ptr }, ptr %12, i32 0, i32 1, !dbg !1157
  store ptr %_12.1, ptr %14, align 8, !dbg !1157
  invoke void @_ZN4core3fmt9Arguments6new_v117h060e90d86bdb8a40E(ptr sret(%"core::fmt::Arguments<'_>") align 8 %_7, ptr align 8 @alloc_4ed11f17954caf7854f80f02ae34907e, i64 2, ptr align 8 %_11, i64 1)
          to label %bb6 unwind label %cleanup, !dbg !1157

bb6:                                              ; preds = %bb5
  invoke void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8 %_7)
          to label %bb7 unwind label %cleanup, !dbg !1157

bb7:                                              ; preds = %bb6
  call void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17he3306439770d0a1aE"(ptr align 8 %s), !dbg !1156
  br label %bb8, !dbg !1156

terminate:                                        ; preds = %bb9
  %15 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %16 = extractvalue { ptr, i32 } %15, 0
  %17 = extractvalue { ptr, i32 } %15, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1158
  unreachable, !dbg !1158

bb10:                                             ; preds = %bb9
  %18 = load ptr, ptr %0, align 8, !dbg !1158, !noundef !23
  %19 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1158
  %20 = load i32, ptr %19, align 8, !dbg !1158, !noundef !23
  %21 = insertvalue { ptr, i32 } poison, ptr %18, 0, !dbg !1158
  %22 = insertvalue { ptr, i32 } %21, i32 %20, 1, !dbg !1158
  resume { ptr, i32 } %22, !dbg !1158
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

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
declare ptr @c_alloc_hello() unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @_ZN3std2io5stdio6_print17hf964adb1e4cac88cE(ptr align 8) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hcad61be327cf4778E(ptr @_ZN38c_malloc_rust_string_from_raw_parts_ub4main17hb89937fcf613c043E, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/20f6y40oi79lyy9c", directory: "/tmp/project")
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
!113 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6c15b94832aa1f4aE", scope: !115, file: !114, line: 131, type: !117, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !123, retainedNodes: !119)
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
!127 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hb09f4e0ded23e965E", scope: !129, file: !128, line: 292, type: !130, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !132)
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
!140 = !{i32 2215815}
!141 = !DILocation(line: 141, column: 2, scope: !113)
!142 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hcad61be327cf4778E", scope: !16, file: !143, line: 159, type: !144, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !149)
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
!165 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h6805c038a9612770E", scope: !15, file: !143, line: 166, type: !166, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !133, retainedNodes: !170)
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
!176 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he1a3ffc952e6aa98E", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !191, retainedNodes: !192)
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
!191 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he1a3ffc952e6aa98E", scope: !178, file: !177, line: 1888, type: !189, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!192 = !{!175}
!193 = !DILocation(line: 1888, column: 19, scope: !176, inlinedAt: !194)
!194 = !DILocation(line: 166, column: 92, scope: !165)
!195 = !DILocalVariable(name: "self", scope: !196, file: !197, line: 593, type: !203, align: 8)
!196 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h6fcd3a428a3e3f18E", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !201, retainedNodes: !202)
!197 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!198 = !DISubroutineType(types: !199)
!199 = !{!168, !200}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h6fcd3a428a3e3f18E", scope: !182, file: !197, line: 593, type: !198, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!202 = !{!195}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !182, size: 64, align: 64, dwarfAddressSpace: 0)
!204 = !DILocation(line: 593, column: 19, scope: !196, inlinedAt: !205)
!205 = !DILocation(line: 1889, column: 16, scope: !176, inlinedAt: !194)
!206 = !DILocation(line: 594, column: 9, scope: !196, inlinedAt: !205)
!207 = !DILocation(line: 166, column: 100, scope: !165)
!208 = distinct !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h060e90d86bdb8a40E", scope: !210, file: !209, line: 307, type: !333, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !335, retainedNodes: !336)
!209 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "1a732c99c57cb2d76a548fb6f43c5e00")
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Arguments", scope: !35, file: !2, size: 384, align: 64, elements: !211, templateParams: !23, identifier: "97b9a7f61519717934f2a78eac135a00")
!211 = !{!212, !223, !268}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "pieces", scope: !210, file: !2, baseType: !213, size: 128, align: 64)
!213 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[&str]", file: !2, size: 128, align: 64, elements: !214, templateParams: !23, identifier: "d76b83877ddcb5cca61caf6bdca727ac")
!214 = !{!215, !222}
!215 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !213, file: !2, baseType: !216, size: 64, align: 64)
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !218, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!218 = !{!219, !221}
!219 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !217, file: !2, baseType: !220, size: 64, align: 64)
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !217, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !213, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "fmt", scope: !210, file: !2, baseType: !224, size: 128, align: 64, offset: 256)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<&[core::fmt::rt::Placeholder]>", scope: !225, file: !2, size: 128, align: 64, elements: !226, templateParams: !23, identifier: "e8e6609f47c1871a21c322ffde95a37")
!225 = !DINamespace(name: "option", scope: !36)
!226 = !{!227}
!227 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !224, file: !2, size: 128, align: 64, elements: !228, templateParams: !23, identifier: "37b3b7146198c84b29d3a1b4abdd20a2", discriminator: !267)
!228 = !{!229, !263}
!229 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !227, file: !2, baseType: !230, size: 128, align: 64, extraData: i128 0)
!230 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !224, file: !2, size: 128, align: 64, elements: !23, templateParams: !231, identifier: "af362d272fbf41cd531991b2065d863d")
!231 = !{!232}
!232 = !DITemplateTypeParameter(name: "T", type: !233)
!233 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Placeholder]", file: !2, size: 128, align: 64, elements: !234, templateParams: !23, identifier: "47fdf0c9a6c2dc8fccd0ffdf39b17f7f")
!234 = !{!235, !262}
!235 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !233, file: !2, baseType: !236, size: 64, align: 64)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !237, size: 64, align: 64, dwarfAddressSpace: 0)
!237 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Placeholder", scope: !34, file: !2, size: 448, align: 64, elements: !238, templateParams: !23, identifier: "f9e912545d29dfae6e1488e45c7f9b5f")
!238 = !{!239, !240, !242, !243, !245, !261}
!239 = !DIDerivedType(tag: DW_TAG_member, name: "position", scope: !237, file: !2, baseType: !9, size: 64, align: 64, offset: 256)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !237, file: !2, baseType: !241, size: 32, align: 32, offset: 320)
!241 = !DIBasicType(name: "char", size: 32, encoding: DW_ATE_UTF)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !237, file: !2, baseType: !33, size: 8, align: 8, offset: 384)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !237, file: !2, baseType: !244, size: 32, align: 32, offset: 352)
!244 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !237, file: !2, baseType: !246, size: 128, align: 64)
!246 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Count", scope: !34, file: !2, size: 128, align: 64, elements: !247, templateParams: !23, identifier: "3a9fb453b56e3f0161eaa2682fd5358")
!247 = !{!248}
!248 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !246, file: !2, size: 128, align: 64, elements: !249, templateParams: !23, identifier: "e94ed686e8e2b4d13253476cf17f01cf", discriminator: !260)
!249 = !{!250, !254, !258}
!250 = !DIDerivedType(tag: DW_TAG_member, name: "Is", scope: !248, file: !2, baseType: !251, size: 128, align: 64, extraData: i128 0)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Is", scope: !246, file: !2, size: 128, align: 64, elements: !252, templateParams: !23, identifier: "b7b8f5e9950d62d71f6841c76dc5d207")
!252 = !{!253}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !251, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "Param", scope: !248, file: !2, baseType: !255, size: 128, align: 64, extraData: i128 1)
!255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Param", scope: !246, file: !2, size: 128, align: 64, elements: !256, templateParams: !23, identifier: "72f32259ed65964d4422c58c671182e6")
!256 = !{!257}
!257 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !255, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "Implied", scope: !248, file: !2, baseType: !259, size: 128, align: 64, extraData: i128 2)
!259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Implied", scope: !246, file: !2, size: 128, align: 64, elements: !23, identifier: "9a8531e399a9185924d7ae905de3eaa5")
!260 = !DIDerivedType(tag: DW_TAG_member, scope: !246, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !237, file: !2, baseType: !246, size: 128, align: 64, offset: 128)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !233, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !227, file: !2, baseType: !264, size: 128, align: 64)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !224, file: !2, size: 128, align: 64, elements: !265, templateParams: !231, identifier: "f7261d75e4e26656401509bb19c411a")
!265 = !{!266}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !264, file: !2, baseType: !233, size: 128, align: 64)
!267 = !DIDerivedType(tag: DW_TAG_member, scope: !224, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "args", scope: !210, file: !2, baseType: !269, size: 128, align: 64, offset: 128)
!269 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[core::fmt::rt::Argument]", file: !2, size: 128, align: 64, elements: !270, templateParams: !23, identifier: "bda6d359ceffb286718417715532258f")
!270 = !{!271, !332}
!271 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !269, file: !2, baseType: !272, size: 64, align: 64)
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 64, align: 64, dwarfAddressSpace: 0)
!273 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Argument", scope: !34, file: !2, size: 128, align: 64, elements: !274, templateParams: !23, identifier: "8d158269e4a7bd386dd968e9159c9787")
!274 = !{!275, !279}
!275 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !273, file: !2, baseType: !276, size: 64, align: 64)
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::fmt::rt::{extern#0}::Opaque", baseType: !277, size: 64, align: 64, dwarfAddressSpace: 0)
!277 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Opaque", scope: !278, file: !2, align: 8, elements: !23, identifier: "8a9c2db0a12a902ebdcb0dbeb6c24f71")
!278 = !DINamespace(name: "{extern#0}", scope: !34)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "formatter", scope: !273, file: !2, baseType: !280, size: 64, align: 64, offset: 64)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&core::fmt::rt::{extern#0}::Opaque, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !281, size: 64, align: 64, dwarfAddressSpace: 0)
!281 = !DISubroutineType(types: !282)
!282 = !{!283, !276, !300}
!283 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), core::fmt::Error>", scope: !284, file: !2, size: 8, align: 8, elements: !285, templateParams: !23, identifier: "c16cd1ddb2cfd6554219dea51577a2e8")
!284 = !DINamespace(name: "result", scope: !36)
!285 = !{!286}
!286 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !283, file: !2, size: 8, align: 8, elements: !287, templateParams: !23, identifier: "a4ecf398778c2e848e3c1220a4a76b61", discriminator: !299)
!287 = !{!288, !295}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !286, file: !2, baseType: !289, size: 8, align: 8, extraData: i128 0)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !283, file: !2, size: 8, align: 8, elements: !290, templateParams: !292, identifier: "3ffb1052c90972388064fd146e2f8322")
!290 = !{!291}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !289, file: !2, baseType: !7, align: 8, offset: 8)
!292 = !{!125, !293}
!293 = !DITemplateTypeParameter(name: "E", type: !294)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Error", scope: !35, file: !2, align: 8, elements: !23, identifier: "fabf462d593cb7323bab87c5ccae99e5")
!295 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !286, file: !2, baseType: !296, size: 8, align: 8, extraData: i128 1)
!296 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !283, file: !2, size: 8, align: 8, elements: !297, templateParams: !292, identifier: "31eded78ee8f6405b3f6b25230fcb7f2")
!297 = !{!298}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !296, file: !2, baseType: !294, align: 8, offset: 8)
!299 = !DIDerivedType(tag: DW_TAG_member, scope: !283, file: !2, baseType: !37, size: 8, align: 8, flags: DIFlagArtificial)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut core::fmt::Formatter", baseType: !301, size: 64, align: 64, dwarfAddressSpace: 0)
!301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Formatter", scope: !35, file: !2, size: 512, align: 64, elements: !302, templateParams: !23, identifier: "24db6a957babfa7ad21e87b629d084b9")
!302 = !{!303, !304, !305, !306, !320, !321}
!303 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !301, file: !2, baseType: !244, size: 32, align: 32, offset: 416)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "fill", scope: !301, file: !2, baseType: !241, size: 32, align: 32, offset: 384)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !301, file: !2, baseType: !33, size: 8, align: 8, offset: 448)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !301, file: !2, baseType: !307, size: 128, align: 64)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<usize>", scope: !225, file: !2, size: 128, align: 64, elements: !308, templateParams: !23, identifier: "373286e49741ea7212c919f559823729")
!308 = !{!309}
!309 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !307, file: !2, size: 128, align: 64, elements: !310, templateParams: !23, identifier: "27282f56e5ac35eac4208dca9d3e9750", discriminator: !319)
!310 = !{!311, !315}
!311 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !309, file: !2, baseType: !312, size: 128, align: 64, extraData: i128 0)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !307, file: !2, size: 128, align: 64, elements: !23, templateParams: !313, identifier: "940c2d1a2bf03f4fa2ded9c6cfa4dfdb")
!313 = !{!314}
!314 = !DITemplateTypeParameter(name: "T", type: !9)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !309, file: !2, baseType: !316, size: 128, align: 64, extraData: i128 1)
!316 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !307, file: !2, size: 128, align: 64, elements: !317, templateParams: !313, identifier: "2d2e55d78e19b5a1a3da181652619641")
!317 = !{!318}
!318 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !316, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!319 = !DIDerivedType(tag: DW_TAG_member, scope: !307, file: !2, baseType: !46, size: 64, align: 64, flags: DIFlagArtificial)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "precision", scope: !301, file: !2, baseType: !307, size: 128, align: 64, offset: 128)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !301, file: !2, baseType: !322, size: 128, align: 64, offset: 256)
!322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut dyn core::fmt::Write", file: !2, size: 128, align: 64, elements: !323, templateParams: !23, identifier: "2bb765ae47838f245a33dd12f32f1c80")
!323 = !{!324, !327}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !322, file: !2, baseType: !325, size: 64, align: 64)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !326, size: 64, align: 64, dwarfAddressSpace: 0)
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dyn core::fmt::Write", file: !2, align: 8, elements: !23, identifier: "14b68421bcc4d310326cdecd9e8b251b")
!327 = !DIDerivedType(tag: DW_TAG_member, name: "vtable", scope: !322, file: !2, baseType: !328, size: 64, align: 64, offset: 64)
!328 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&[usize; 3]", baseType: !329, size: 64, align: 64, dwarfAddressSpace: 0)
!329 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 192, align: 64, elements: !330)
!330 = !{!331}
!331 = !DISubrange(count: 3, lowerBound: 0)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !269, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!333 = !DISubroutineType(types: !334)
!334 = !{!210, !213, !269}
!335 = !DISubprogram(name: "new_v1", linkageName: "_ZN4core3fmt9Arguments6new_v117h060e90d86bdb8a40E", scope: !210, file: !209, line: 307, type: !333, scopeLine: 307, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!336 = !{!337, !338}
!337 = !DILocalVariable(name: "pieces", arg: 1, scope: !208, file: !209, line: 307, type: !213)
!338 = !DILocalVariable(name: "args", arg: 2, scope: !208, file: !209, line: 307, type: !269)
!339 = !DILocation(line: 307, column: 19, scope: !208)
!340 = !DILocation(line: 307, column: 47, scope: !208)
!341 = !DILocation(line: 308, column: 12, scope: !208)
!342 = !DILocation(line: 308, column: 56, scope: !208)
!343 = !DILocation(line: 308, column: 41, scope: !208)
!344 = !{i8 0, i8 2}
!345 = !DILocation(line: 311, column: 34, scope: !208)
!346 = !DILocation(line: 311, column: 9, scope: !208)
!347 = !{i64 8}
!348 = !DILocation(line: 312, column: 6, scope: !208)
!349 = !DILocation(line: 309, column: 20, scope: !208)
!350 = !DILocalVariable(name: "pieces", arg: 1, scope: !351, file: !209, line: 297, type: !213)
!351 = distinct !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17heec8b4c8abc63d1dE", scope: !210, file: !209, line: 297, type: !352, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !354, retainedNodes: !355)
!352 = !DISubroutineType(types: !353)
!353 = !{!210, !213}
!354 = !DISubprogram(name: "new_const", linkageName: "_ZN4core3fmt9Arguments9new_const17heec8b4c8abc63d1dE", scope: !210, file: !209, line: 297, type: !352, scopeLine: 297, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!355 = !{!350}
!356 = !DILocation(line: 297, column: 28, scope: !351, inlinedAt: !357)
!357 = !DILocation(line: 61, column: 38, scope: !358)
!358 = !DILexicalBlockFile(scope: !208, file: !359, discriminator: 0)
!359 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/panic.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4b0a839cf76d301cd91e0b8d8296bd")
!360 = !DILocation(line: 301, column: 34, scope: !351, inlinedAt: !357)
!361 = !DILocation(line: 301, column: 9, scope: !351, inlinedAt: !357)
!362 = !DILocation(line: 309, column: 13, scope: !208)
!363 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9116f85043dbda46E", scope: !365, file: !364, line: 250, type: !368, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !374, retainedNodes: !371)
!364 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!365 = !DINamespace(name: "FnOnce", scope: !366)
!366 = !DINamespace(name: "function", scope: !367)
!367 = !DINamespace(name: "ops", scope: !36)
!368 = !DISubroutineType(types: !369)
!369 = !{!168, !370}
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!371 = !{!372, !373}
!372 = !DILocalVariable(arg: 1, scope: !363, file: !364, line: 250, type: !370)
!373 = !DILocalVariable(arg: 2, scope: !363, file: !364, line: 250, type: !7)
!374 = !{!375, !376}
!375 = !DITemplateTypeParameter(name: "Self", type: !14)
!376 = !DITemplateTypeParameter(name: "Args", type: !7)
!377 = !DILocation(line: 250, column: 5, scope: !363)
!378 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h011cca0402638c69E", scope: !365, file: !364, line: 250, type: !117, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !382, retainedNodes: !379)
!379 = !{!380, !381}
!380 = !DILocalVariable(arg: 1, scope: !378, file: !364, line: 250, type: !20)
!381 = !DILocalVariable(arg: 2, scope: !378, file: !364, line: 250, type: !7)
!382 = !{!383, !376}
!383 = !DITemplateTypeParameter(name: "Self", type: !20)
!384 = !DILocation(line: 250, column: 5, scope: !378)
!385 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h5123b64be7df02faE", scope: !365, file: !364, line: 250, type: !386, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !374, retainedNodes: !388)
!386 = !DISubroutineType(types: !387)
!387 = !{!168, !14}
!388 = !{!389, !390}
!389 = !DILocalVariable(arg: 1, scope: !385, file: !364, line: 250, type: !14)
!390 = !DILocalVariable(arg: 2, scope: !385, file: !364, line: 250, type: !7)
!391 = !DILocation(line: 250, column: 5, scope: !385)
!392 = distinct !DISubprogram(name: "drop_in_place<alloc::string::String>", linkageName: "_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17he3306439770d0a1aE", scope: !45, file: !393, line: 497, type: !394, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !432, retainedNodes: !430)
!393 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!394 = !DISubroutineType(types: !395)
!395 = !{null, !396}
!396 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::string::String", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!397 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "String", scope: !398, file: !2, size: 192, align: 64, elements: !400, templateParams: !23, identifier: "12aad70613dca8324061db976742e07")
!398 = !DINamespace(name: "string", scope: !399)
!399 = !DINamespace(name: "alloc", scope: null)
!400 = !{!401}
!401 = !DIDerivedType(tag: DW_TAG_member, name: "vec", scope: !397, file: !2, baseType: !402, size: 192, align: 64)
!402 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !403, file: !2, size: 192, align: 64, elements: !404, templateParams: !427, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!403 = !DINamespace(name: "vec", scope: !399)
!404 = !{!405, !429}
!405 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !402, file: !2, baseType: !406, size: 128, align: 64)
!406 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !407, file: !2, size: 128, align: 64, elements: !408, templateParams: !427, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!407 = !DINamespace(name: "raw_vec", scope: !399)
!408 = !{!409, !423, !424}
!409 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !406, file: !2, baseType: !410, size: 64, align: 64)
!410 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !411, file: !2, size: 64, align: 64, elements: !412, templateParams: !418, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!411 = !DINamespace(name: "unique", scope: !45)
!412 = !{!413, !420}
!413 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !410, file: !2, baseType: !414, size: 64, align: 64)
!414 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !415, file: !2, size: 64, align: 64, elements: !416, templateParams: !418, identifier: "90e58bc23055dca9c3925004006e86")
!415 = !DINamespace(name: "non_null", scope: !45)
!416 = !{!417}
!417 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !414, file: !2, baseType: !148, size: 64, align: 64)
!418 = !{!419}
!419 = !DITemplateTypeParameter(name: "T", type: !37)
!420 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !410, file: !2, baseType: !421, align: 8)
!421 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !422, file: !2, align: 8, elements: !23, templateParams: !418, identifier: "74c925ef05305f202bb19a00dc87a715")
!422 = !DINamespace(name: "marker", scope: !36)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !406, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !406, file: !2, baseType: !425, align: 8)
!425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !426, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!426 = !DINamespace(name: "alloc", scope: !399)
!427 = !{!419, !428}
!428 = !DITemplateTypeParameter(name: "A", type: !425)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !402, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!430 = !{!431}
!431 = !DILocalVariable(arg: 1, scope: !392, file: !393, line: 497, type: !396)
!432 = !{!433}
!433 = !DITemplateTypeParameter(name: "T", type: !397)
!434 = !DILocation(line: 497, column: 1, scope: !392)
!435 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h3de0e8cfffbc74fcE", scope: !45, file: !393, line: 497, type: !436, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !441, retainedNodes: !439)
!436 = !DISubroutineType(types: !437)
!437 = !{null, !438}
!438 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !402, size: 64, align: 64, dwarfAddressSpace: 0)
!439 = !{!440}
!440 = !DILocalVariable(arg: 1, scope: !435, file: !393, line: 497, type: !438)
!441 = !{!442}
!442 = !DITemplateTypeParameter(name: "T", type: !402)
!443 = !DILocation(line: 497, column: 1, scope: !435)
!444 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb2e4be6c4303cdbcE", scope: !45, file: !393, line: 497, type: !445, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !450, retainedNodes: !448)
!445 = !DISubroutineType(types: !446)
!446 = !{null, !447}
!447 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !406, size: 64, align: 64, dwarfAddressSpace: 0)
!448 = !{!449}
!449 = !DILocalVariable(arg: 1, scope: !444, file: !393, line: 497, type: !447)
!450 = !{!451}
!451 = !DITemplateTypeParameter(name: "T", type: !406)
!452 = !DILocation(line: 497, column: 1, scope: !444)
!453 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E", scope: !455, file: !454, line: 34, type: !457, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !461)
!454 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!455 = !DINamespace(name: "{impl#0}", scope: !456)
!456 = !DINamespace(name: "mut_ptr", scope: !45)
!457 = !DISubroutineType(types: !458)
!458 = !{!459, !460}
!459 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!460 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !37, size: 64, align: 64, dwarfAddressSpace: 0)
!461 = !{!462}
!462 = !DILocalVariable(name: "self", arg: 1, scope: !453, file: !454, line: 34, type: !460)
!463 = !DILocation(line: 34, column: 26, scope: !453)
!464 = !DILocation(line: 51, column: 37, scope: !453)
!465 = !DILocalVariable(name: "ptr", arg: 1, scope: !466, file: !454, line: 36, type: !460)
!466 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h174605b4ff5fda93E", scope: !467, file: !454, line: 36, type: !457, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !468)
!467 = !DINamespace(name: "is_null", scope: !455)
!468 = !{!465}
!469 = !DILocation(line: 36, column: 25, scope: !466, inlinedAt: !470)
!470 = !DILocation(line: 51, column: 18, scope: !453)
!471 = !DILocalVariable(name: "self", arg: 1, scope: !472, file: !454, line: 210, type: !460)
!472 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h7091744054d15d60E", scope: !455, file: !454, line: 210, type: !473, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !475)
!473 = !DISubroutineType(types: !474)
!474 = !{!9, !460}
!475 = !{!471}
!476 = !DILocation(line: 210, column: 17, scope: !472, inlinedAt: !477)
!477 = !DILocation(line: 37, column: 17, scope: !466, inlinedAt: !470)
!478 = !DILocalVariable(name: "self", arg: 1, scope: !479, file: !454, line: 58, type: !460)
!479 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5a49c386d6f43247E", scope: !455, file: !454, line: 58, type: !480, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !484, retainedNodes: !483)
!480 = !DISubroutineType(types: !481)
!481 = !{!482, !460}
!482 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!483 = !{!478}
!484 = !{!419, !485}
!485 = !DITemplateTypeParameter(name: "U", type: !7)
!486 = !DILocation(line: 58, column: 26, scope: !479, inlinedAt: !487)
!487 = !DILocation(line: 214, column: 38, scope: !472, inlinedAt: !477)
!488 = !DILocation(line: 214, column: 18, scope: !472, inlinedAt: !477)
!489 = !DILocation(line: 37, column: 13, scope: !466, inlinedAt: !470)
!490 = !DILocation(line: 52, column: 6, scope: !453)
!491 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc39b125371263298E", scope: !45, file: !393, line: 497, type: !492, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !496, retainedNodes: !494)
!492 = !DISubroutineType(types: !493)
!493 = !{null, !370}
!494 = !{!495}
!495 = !DILocalVariable(arg: 1, scope: !491, file: !393, line: 497, type: !370)
!496 = !{!497}
!497 = !DITemplateTypeParameter(name: "T", type: !14)
!498 = !DILocation(line: 497, column: 1, scope: !491)
!499 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hc76cc85082f281ceE", scope: !500, file: !177, line: 2252, type: !501, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !503)
!500 = !DINamespace(name: "{impl#53}", scope: !179)
!501 = !DISubroutineType(types: !502)
!502 = !{!178, !7}
!503 = !{!504, !505}
!504 = !DILocalVariable(name: "self", scope: !499, file: !177, line: 2252, type: !7, align: 1)
!505 = !DILocalVariable(arg: 1, scope: !499, file: !177, line: 2252, type: !7)
!506 = !DILocation(line: 2252, column: 15, scope: !499)
!507 = !DILocation(line: 2254, column: 6, scope: !499)
!508 = distinct !DISubprogram(name: "from_raw_parts", linkageName: "_ZN5alloc6string6String14from_raw_parts17h02de1abb4cf327abE", scope: !397, file: !509, line: 810, type: !510, scopeLine: 810, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !512, retainedNodes: !513)
!509 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/string.rs", directory: "", checksumkind: CSK_MD5, checksum: "95eca73ded9509588a664aca9823561e")
!510 = !DISubroutineType(types: !511)
!511 = !{!397, !460, !9, !9}
!512 = !DISubprogram(name: "from_raw_parts", linkageName: "_ZN5alloc6string6String14from_raw_parts17h02de1abb4cf327abE", scope: !397, file: !509, line: 810, type: !510, scopeLine: 810, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!513 = !{!514, !515, !516}
!514 = !DILocalVariable(name: "buf", arg: 1, scope: !508, file: !509, line: 810, type: !460)
!515 = !DILocalVariable(name: "length", arg: 2, scope: !508, file: !509, line: 810, type: !9)
!516 = !DILocalVariable(name: "capacity", arg: 3, scope: !508, file: !509, line: 810, type: !9)
!517 = !DILocalVariable(name: "alloc", scope: !518, file: !519, line: 783, type: !425, align: 1)
!518 = distinct !DISubprogram(name: "from_raw_parts_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hdf32ba1ff614f848E", scope: !402, file: !519, line: 783, type: !520, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !522, retainedNodes: !523)
!519 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!520 = !DISubroutineType(types: !521)
!521 = !{!402, !460, !9, !9, !425}
!522 = !DISubprogram(name: "from_raw_parts_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$17from_raw_parts_in17hdf32ba1ff614f848E", scope: !402, file: !519, line: 783, type: !520, scopeLine: 783, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !427)
!523 = !{!524, !525, !526, !517}
!524 = !DILocalVariable(name: "ptr", arg: 1, scope: !518, file: !519, line: 783, type: !460)
!525 = !DILocalVariable(name: "length", arg: 2, scope: !518, file: !519, line: 783, type: !9)
!526 = !DILocalVariable(name: "capacity", arg: 3, scope: !518, file: !519, line: 783, type: !9)
!527 = !DILocation(line: 783, column: 82, scope: !518, inlinedAt: !528)
!528 = !DILocation(line: 586, column: 18, scope: !529, inlinedAt: !537)
!529 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17h737ba1d5f09c4f8cE", scope: !402, file: !519, line: 585, type: !530, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !532, retainedNodes: !533)
!530 = !DISubroutineType(types: !531)
!531 = !{!402, !460, !9, !9}
!532 = !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN5alloc3vec12Vec$LT$T$GT$14from_raw_parts17h737ba1d5f09c4f8cE", scope: !402, file: !519, line: 585, type: !530, scopeLine: 585, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !418)
!533 = !{!534, !535, !536}
!534 = !DILocalVariable(name: "ptr", arg: 1, scope: !529, file: !519, line: 585, type: !460)
!535 = !DILocalVariable(name: "length", arg: 2, scope: !529, file: !519, line: 585, type: !9)
!536 = !DILocalVariable(name: "capacity", arg: 3, scope: !529, file: !519, line: 585, type: !9)
!537 = !DILocation(line: 811, column: 32, scope: !508)
!538 = !DILocalVariable(name: "alloc", scope: !539, file: !540, line: 214, type: !425, align: 1)
!539 = distinct !DISubprogram(name: "from_raw_parts_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h107f616927f4dc9aE", scope: !406, file: !540, line: 214, type: !541, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !543, retainedNodes: !544)
!540 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!541 = !DISubroutineType(types: !542)
!542 = !{!406, !460, !9, !425}
!543 = !DISubprogram(name: "from_raw_parts_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$17from_raw_parts_in17h107f616927f4dc9aE", scope: !406, file: !540, line: 214, type: !541, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !427)
!544 = !{!545, !546, !538}
!545 = !DILocalVariable(name: "ptr", arg: 1, scope: !539, file: !540, line: 214, type: !460)
!546 = !DILocalVariable(name: "capacity", arg: 2, scope: !539, file: !540, line: 214, type: !9)
!547 = !DILocation(line: 214, column: 67, scope: !539, inlinedAt: !548)
!548 = !DILocation(line: 784, column: 29, scope: !518, inlinedAt: !528)
!549 = !DILocation(line: 810, column: 34, scope: !508)
!550 = !DILocation(line: 585, column: 34, scope: !529, inlinedAt: !537)
!551 = !DILocation(line: 783, column: 37, scope: !518, inlinedAt: !528)
!552 = !DILocation(line: 214, column: 37, scope: !539, inlinedAt: !548)
!553 = !DILocalVariable(name: "ptr", arg: 1, scope: !554, file: !555, line: 88, type: !460)
!554 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc92f438849770ab0E", scope: !410, file: !555, line: 88, type: !556, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !558, retainedNodes: !559)
!555 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!556 = !DISubroutineType(types: !557)
!557 = !{!410, !460}
!558 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc92f438849770ab0E", scope: !410, file: !555, line: 88, type: !556, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !418)
!559 = !{!553}
!560 = !DILocation(line: 88, column: 39, scope: !554, inlinedAt: !561)
!561 = !DILocation(line: 215, column: 30, scope: !539, inlinedAt: !548)
!562 = !DILocalVariable(name: "ptr", arg: 1, scope: !563, file: !564, line: 197, type: !460)
!563 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2ea07007930296abE", scope: !414, file: !564, line: 197, type: !565, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !567, retainedNodes: !568)
!564 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!565 = !DISubroutineType(types: !566)
!566 = !{!414, !460}
!567 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2ea07007930296abE", scope: !414, file: !564, line: 197, type: !565, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !418)
!568 = !{!562}
!569 = !DILocation(line: 197, column: 39, scope: !563, inlinedAt: !570)
!570 = !DILocation(line: 90, column: 36, scope: !554, inlinedAt: !561)
!571 = !DILocalVariable(name: "ptr", arg: 1, scope: !572, file: !564, line: 200, type: !460)
!572 = !DILexicalBlockFile(scope: !573, file: !564, discriminator: 0)
!573 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h311532ec1bbb1251E", scope: !575, file: !574, line: 2507, type: !577, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !579)
!574 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!575 = !DINamespace(name: "new_unchecked", scope: !576)
!576 = !DINamespace(name: "{impl#3}", scope: !415)
!577 = !DISubroutineType(types: !578)
!578 = !{null, !460}
!579 = !{!571}
!580 = !DILocation(line: 200, column: 13, scope: !572, inlinedAt: !581)
!581 = !DILocation(line: 2519, column: 13, scope: !582, inlinedAt: !570)
!582 = !DILexicalBlockFile(scope: !563, file: !574, discriminator: 0)
!583 = !DILocalVariable(name: "self", arg: 1, scope: !584, file: !454, line: 34, type: !460)
!584 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E", scope: !455, file: !454, line: 34, type: !457, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !585)
!585 = !{!583}
!586 = !DILocation(line: 34, column: 26, scope: !584, inlinedAt: !587)
!587 = !DILocation(line: 200, column: 138, scope: !572, inlinedAt: !581)
!588 = !DILocation(line: 810, column: 48, scope: !508)
!589 = !DILocation(line: 585, column: 47, scope: !529, inlinedAt: !537)
!590 = !DILocation(line: 783, column: 50, scope: !518, inlinedAt: !528)
!591 = !DILocation(line: 810, column: 63, scope: !508)
!592 = !DILocation(line: 585, column: 62, scope: !529, inlinedAt: !537)
!593 = !DILocation(line: 783, column: 65, scope: !518, inlinedAt: !528)
!594 = !DILocation(line: 214, column: 50, scope: !539, inlinedAt: !548)
!595 = !DILocation(line: 201, column: 13, scope: !563, inlinedAt: !570)
!596 = !DILocation(line: 90, column: 18, scope: !554, inlinedAt: !561)
!597 = !DILocation(line: 215, column: 9, scope: !539, inlinedAt: !548)
!598 = !DILocation(line: 784, column: 18, scope: !518, inlinedAt: !528)
!599 = !DILocation(line: 811, column: 18, scope: !508)
!600 = !DILocation(line: 812, column: 6, scope: !508)
!601 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17ha0c846c736d9df5aE", scope: !406, file: !540, line: 239, type: !602, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !631, retainedNodes: !632)
!602 = !DISubroutineType(types: !603)
!603 = !{!604, !630}
!604 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !225, file: !2, size: 192, align: 64, elements: !605, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!605 = !{!606}
!606 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !604, file: !2, size: 192, align: 64, elements: !607, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !629)
!607 = !{!608, !625}
!608 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !606, file: !2, baseType: !609, size: 192, align: 64, extraData: i128 0)
!609 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !604, file: !2, size: 192, align: 64, elements: !23, templateParams: !610, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!610 = !{!611}
!611 = !DITemplateTypeParameter(name: "T", type: !612)
!612 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !613, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!613 = !{!614, !615}
!614 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !612, file: !2, baseType: !414, size: 64, align: 64)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !612, file: !2, baseType: !616, size: 128, align: 64, offset: 64)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !617, file: !2, size: 128, align: 64, elements: !619, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!617 = !DINamespace(name: "layout", scope: !618)
!618 = !DINamespace(name: "alloc", scope: !36)
!619 = !{!620, !621}
!620 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !616, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!621 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !616, file: !2, baseType: !622, size: 64, align: 64)
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !44, file: !2, size: 64, align: 64, elements: !623, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!623 = !{!624}
!624 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !622, file: !2, baseType: !43, size: 64, align: 64)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !606, file: !2, baseType: !626, size: 192, align: 64)
!626 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !604, file: !2, size: 192, align: 64, elements: !627, templateParams: !610, identifier: "f170977a7efbc917ea4f74f876590a03")
!627 = !{!628}
!628 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !626, file: !2, baseType: !612, size: 192, align: 64)
!629 = !DIDerivedType(tag: DW_TAG_member, scope: !604, file: !2, baseType: !46, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !406, size: 64, align: 64, dwarfAddressSpace: 0)
!631 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17ha0c846c736d9df5aE", scope: !406, file: !540, line: 239, type: !602, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !427)
!632 = !{!633, !634, !636, !638}
!633 = !DILocalVariable(name: "self", arg: 1, scope: !601, file: !540, line: 239, type: !630)
!634 = !DILocalVariable(name: "align", scope: !635, file: !540, line: 249, type: !9, align: 8)
!635 = distinct !DILexicalBlock(scope: !601, file: !540, line: 249, column: 17)
!636 = !DILocalVariable(name: "size", scope: !637, file: !540, line: 250, type: !9, align: 8)
!637 = distinct !DILexicalBlock(scope: !635, file: !540, line: 250, column: 17)
!638 = !DILocalVariable(name: "layout", scope: !639, file: !540, line: 251, type: !616, align: 8)
!639 = distinct !DILexicalBlock(scope: !637, file: !540, line: 251, column: 17)
!640 = !DILocation(line: 239, column: 23, scope: !601)
!641 = !DILocation(line: 251, column: 21, scope: !639)
!642 = !DILocalVariable(name: "self", arg: 1, scope: !643, file: !564, line: 325, type: !414)
!643 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !646, retainedNodes: !647)
!644 = !DISubroutineType(types: !645)
!645 = !{!460, !414}
!646 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !418)
!647 = !{!642}
!648 = !DILocation(line: 325, column: 25, scope: !643, inlinedAt: !649)
!649 = !DILocation(line: 142, column: 60, scope: !650, inlinedAt: !658)
!650 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5602cf661e3ee0eeE", scope: !410, file: !555, line: 139, type: !651, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !654, declaration: !653, retainedNodes: !656)
!651 = !DISubroutineType(types: !652)
!652 = !{!410, !410}
!653 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5602cf661e3ee0eeE", scope: !410, file: !555, line: 139, type: !651, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !654)
!654 = !{!419, !655}
!655 = !DITemplateTypeParameter(name: "U", type: !37)
!656 = !{!657}
!657 = !DILocalVariable(name: "self", scope: !650, file: !555, line: 139, type: !410, align: 8)
!658 = !DILocation(line: 252, column: 32, scope: !639)
!659 = !DILocalVariable(name: "self", scope: !660, file: !661, line: 715, type: !410, align: 8)
!660 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h582b796b68b34a69E", scope: !662, file: !661, line: 715, type: !664, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !667, retainedNodes: !666)
!661 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!662 = !DINamespace(name: "{impl#3}", scope: !663)
!663 = !DINamespace(name: "convert", scope: !36)
!664 = !DISubroutineType(types: !665)
!665 = !{!414, !410}
!666 = !{!659}
!667 = !{!668, !669}
!668 = !DITemplateTypeParameter(name: "T", type: !410)
!669 = !DITemplateTypeParameter(name: "U", type: !414)
!670 = !DILocation(line: 715, column: 13, scope: !660, inlinedAt: !671)
!671 = !DILocation(line: 252, column: 39, scope: !639)
!672 = !DILocalVariable(name: "unique", scope: !673, file: !564, line: 796, type: !410, align: 8)
!673 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h4d9db45b17a611faE", scope: !674, file: !564, line: 796, type: !664, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !675)
!674 = !DINamespace(name: "{impl#16}", scope: !415)
!675 = !{!672}
!676 = !DILocation(line: 796, column: 13, scope: !673, inlinedAt: !677)
!677 = !DILocation(line: 716, column: 9, scope: !660, inlinedAt: !671)
!678 = !DILocalVariable(name: "self", scope: !679, file: !555, line: 106, type: !410, align: 8)
!679 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf1dc92949d81fcd9E", scope: !410, file: !555, line: 106, type: !680, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !682, retainedNodes: !683)
!680 = !DISubroutineType(types: !681)
!681 = !{!460, !410}
!682 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf1dc92949d81fcd9E", scope: !410, file: !555, line: 106, type: !680, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !418)
!683 = !{!678}
!684 = !DILocation(line: 106, column: 25, scope: !679, inlinedAt: !685)
!685 = !DILocation(line: 799, column: 48, scope: !673, inlinedAt: !677)
!686 = !DILocalVariable(name: "self", arg: 1, scope: !687, file: !564, line: 325, type: !414)
!687 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !646, retainedNodes: !688)
!688 = !{!686}
!689 = !DILocation(line: 325, column: 25, scope: !687, inlinedAt: !690)
!690 = !DILocation(line: 107, column: 22, scope: !679, inlinedAt: !685)
!691 = !DILocation(line: 139, column: 26, scope: !650, inlinedAt: !658)
!692 = !DILocation(line: 240, column: 12, scope: !601)
!693 = !DILocation(line: 240, column: 25, scope: !601)
!694 = !DILocation(line: 466, column: 5, scope: !695, inlinedAt: !700)
!695 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h977c2d36902e9323E", scope: !697, file: !696, line: 465, type: !698, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !23)
!696 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!697 = !DINamespace(name: "mem", scope: !36)
!698 = !DISubroutineType(types: !699)
!699 = !{!9}
!700 = !DILocation(line: 249, column: 29, scope: !601)
!701 = !DILocation(line: 249, column: 21, scope: !635)
!702 = !DILocalVariable(name: "align", arg: 2, scope: !703, file: !704, line: 118, type: !9)
!703 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hf7e732889ff0f9adE", scope: !616, file: !704, line: 118, type: !705, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !707, retainedNodes: !708)
!704 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!705 = !DISubroutineType(types: !706)
!706 = !{!616, !9, !9}
!707 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hf7e732889ff0f9adE", scope: !616, file: !704, line: 118, type: !705, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!708 = !{!709, !702}
!709 = !DILocalVariable(name: "size", arg: 1, scope: !703, file: !704, line: 118, type: !9)
!710 = !DILocation(line: 118, column: 64, scope: !703, inlinedAt: !711)
!711 = !DILocation(line: 251, column: 30, scope: !637)
!712 = !DILocalVariable(name: "align", arg: 1, scope: !713, file: !714, line: 77, type: !9)
!713 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hb7448d8998ce38a6E", scope: !622, file: !714, line: 77, type: !715, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !717, retainedNodes: !718)
!714 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!715 = !DISubroutineType(types: !716)
!716 = !{!622, !9}
!717 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hb7448d8998ce38a6E", scope: !622, file: !714, line: 77, type: !715, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!718 = !{!712}
!719 = !DILocation(line: 77, column: 39, scope: !713, inlinedAt: !720)
!720 = !DILocation(line: 120, column: 40, scope: !703, inlinedAt: !711)
!721 = !DILocalVariable(name: "align", arg: 1, scope: !722, file: !714, line: 80, type: !9)
!722 = !DILexicalBlockFile(scope: !723, file: !714, discriminator: 0)
!723 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !724, file: !574, line: 2507, type: !726, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !728)
!724 = !DINamespace(name: "new_unchecked", scope: !725)
!725 = !DINamespace(name: "{impl#0}", scope: !44)
!726 = !DISubroutineType(types: !727)
!727 = !{null, !9}
!728 = !{!721}
!729 = !DILocation(line: 80, column: 13, scope: !722, inlinedAt: !730)
!730 = !DILocation(line: 2519, column: 13, scope: !731, inlinedAt: !720)
!731 = !DILexicalBlockFile(scope: !713, file: !574, discriminator: 0)
!732 = !DILocalVariable(name: "self", arg: 1, scope: !733, file: !734, line: 1267, type: !9)
!733 = !DILexicalBlockFile(scope: !735, file: !734, discriminator: 0)
!734 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!735 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !737, file: !736, line: 2169, type: !739, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !741)
!736 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!737 = !DINamespace(name: "{impl#11}", scope: !738)
!738 = !DINamespace(name: "num", scope: !36)
!739 = !DISubroutineType(types: !740)
!740 = !{!459, !9}
!741 = !{!732}
!742 = !DILocation(line: 1267, column: 5, scope: !733, inlinedAt: !743)
!743 = !DILocation(line: 82, column: 41, scope: !722, inlinedAt: !730)
!744 = !DILocalVariable(name: "self", arg: 1, scope: !745, file: !734, line: 1267, type: !9)
!745 = !DILexicalBlockFile(scope: !746, file: !734, discriminator: 0)
!746 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !737, file: !736, line: 106, type: !747, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !749)
!747 = !DISubroutineType(types: !748)
!748 = !{!244, !9}
!749 = !{!744}
!750 = !DILocation(line: 1267, column: 5, scope: !745, inlinedAt: !751)
!751 = !DILocation(line: 2170, column: 18, scope: !735, inlinedAt: !743)
!752 = !DILocation(line: 313, column: 5, scope: !753, inlinedAt: !754)
!753 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17hbc324aa34595c5f4E", scope: !697, file: !696, line: 312, type: !698, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !23)
!754 = !DILocation(line: 250, column: 28, scope: !635)
!755 = !DILocalVariable(name: "self", arg: 1, scope: !756, file: !734, line: 1267, type: !9)
!756 = !DILexicalBlockFile(scope: !757, file: !734, discriminator: 0)
!757 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !737, file: !736, line: 601, type: !758, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !760)
!758 = !DISubroutineType(types: !759)
!759 = !{!9, !9, !9}
!760 = !{!755, !761}
!761 = !DILocalVariable(name: "rhs", arg: 2, scope: !756, file: !734, line: 1267, type: !9)
!762 = !DILocation(line: 1267, column: 5, scope: !756, inlinedAt: !763)
!763 = !DILocation(line: 250, column: 48, scope: !635)
!764 = !DILocation(line: 250, column: 62, scope: !635)
!765 = !DILocation(line: 250, column: 21, scope: !637)
!766 = !DILocation(line: 118, column: 51, scope: !703, inlinedAt: !711)
!767 = !DILocation(line: 120, column: 18, scope: !703, inlinedAt: !711)
!768 = !DILocation(line: 252, column: 23, scope: !639)
!769 = !DILocalVariable(name: "self", arg: 1, scope: !770, file: !564, line: 448, type: !414)
!770 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h320b25cd1f7a55d3E", scope: !414, file: !564, line: 448, type: !771, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !654, declaration: !773, retainedNodes: !774)
!771 = !DISubroutineType(types: !772)
!772 = !{!414, !414}
!773 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h320b25cd1f7a55d3E", scope: !414, file: !564, line: 448, type: !771, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !654)
!774 = !{!769}
!775 = !DILocation(line: 448, column: 26, scope: !770, inlinedAt: !776)
!776 = !DILocation(line: 142, column: 53, scope: !650, inlinedAt: !658)
!777 = !DILocalVariable(name: "self", arg: 1, scope: !778, file: !564, line: 325, type: !414)
!778 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !646, retainedNodes: !779)
!779 = !{!777}
!780 = !DILocation(line: 325, column: 25, scope: !778, inlinedAt: !781)
!781 = !DILocation(line: 450, column: 46, scope: !770, inlinedAt: !776)
!782 = !DILocation(line: 450, column: 41, scope: !770, inlinedAt: !776)
!783 = !DILocalVariable(name: "ptr", arg: 1, scope: !784, file: !564, line: 197, type: !460)
!784 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2ea07007930296abE", scope: !414, file: !564, line: 197, type: !565, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !567, retainedNodes: !785)
!785 = !{!783}
!786 = !DILocation(line: 197, column: 39, scope: !784, inlinedAt: !787)
!787 = !DILocation(line: 450, column: 18, scope: !770, inlinedAt: !776)
!788 = !DILocalVariable(name: "ptr", arg: 1, scope: !789, file: !564, line: 200, type: !460)
!789 = !DILexicalBlockFile(scope: !790, file: !564, discriminator: 0)
!790 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h311532ec1bbb1251E", scope: !575, file: !574, line: 2507, type: !577, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !791)
!791 = !{!788}
!792 = !DILocation(line: 200, column: 13, scope: !789, inlinedAt: !793)
!793 = !DILocation(line: 2519, column: 13, scope: !794, inlinedAt: !787)
!794 = !DILexicalBlockFile(scope: !784, file: !574, discriminator: 0)
!795 = !DILocalVariable(name: "self", arg: 1, scope: !796, file: !454, line: 34, type: !460)
!796 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E", scope: !455, file: !454, line: 34, type: !457, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !797)
!797 = !{!795}
!798 = !DILocation(line: 34, column: 26, scope: !796, inlinedAt: !799)
!799 = !DILocation(line: 200, column: 138, scope: !789, inlinedAt: !793)
!800 = !DILocation(line: 201, column: 13, scope: !784, inlinedAt: !787)
!801 = !DILocation(line: 326, column: 9, scope: !643, inlinedAt: !649)
!802 = !DILocalVariable(name: "ptr", arg: 1, scope: !803, file: !555, line: 88, type: !460)
!803 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hc92f438849770ab0E", scope: !410, file: !555, line: 88, type: !556, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !558, retainedNodes: !804)
!804 = !{!802}
!805 = !DILocation(line: 88, column: 39, scope: !803, inlinedAt: !806)
!806 = !DILocation(line: 142, column: 18, scope: !650, inlinedAt: !658)
!807 = !DILocalVariable(name: "ptr", arg: 1, scope: !808, file: !564, line: 197, type: !460)
!808 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2ea07007930296abE", scope: !414, file: !564, line: 197, type: !565, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !567, retainedNodes: !809)
!809 = !{!807}
!810 = !DILocation(line: 197, column: 39, scope: !808, inlinedAt: !811)
!811 = !DILocation(line: 90, column: 36, scope: !803, inlinedAt: !806)
!812 = !DILocalVariable(name: "ptr", arg: 1, scope: !813, file: !564, line: 200, type: !460)
!813 = !DILexicalBlockFile(scope: !814, file: !564, discriminator: 0)
!814 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h311532ec1bbb1251E", scope: !575, file: !574, line: 2507, type: !577, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !815)
!815 = !{!812}
!816 = !DILocation(line: 200, column: 13, scope: !813, inlinedAt: !817)
!817 = !DILocation(line: 2519, column: 13, scope: !818, inlinedAt: !811)
!818 = !DILexicalBlockFile(scope: !808, file: !574, discriminator: 0)
!819 = !DILocalVariable(name: "self", arg: 1, scope: !820, file: !454, line: 34, type: !460)
!820 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E", scope: !455, file: !454, line: 34, type: !457, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !821)
!821 = !{!819}
!822 = !DILocation(line: 34, column: 26, scope: !820, inlinedAt: !823)
!823 = !DILocation(line: 200, column: 138, scope: !813, inlinedAt: !817)
!824 = !DILocation(line: 201, column: 13, scope: !808, inlinedAt: !811)
!825 = !DILocation(line: 326, column: 9, scope: !687, inlinedAt: !690)
!826 = !DILocalVariable(name: "ptr", arg: 1, scope: !827, file: !564, line: 197, type: !460)
!827 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2ea07007930296abE", scope: !414, file: !564, line: 197, type: !565, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !567, retainedNodes: !828)
!828 = !{!826}
!829 = !DILocation(line: 197, column: 39, scope: !827, inlinedAt: !830)
!830 = !DILocation(line: 799, column: 18, scope: !673, inlinedAt: !677)
!831 = !DILocalVariable(name: "ptr", arg: 1, scope: !832, file: !564, line: 200, type: !460)
!832 = !DILexicalBlockFile(scope: !833, file: !564, discriminator: 0)
!833 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h311532ec1bbb1251E", scope: !575, file: !574, line: 2507, type: !577, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !834)
!834 = !{!831}
!835 = !DILocation(line: 200, column: 13, scope: !832, inlinedAt: !836)
!836 = !DILocation(line: 2519, column: 13, scope: !837, inlinedAt: !830)
!837 = !DILexicalBlockFile(scope: !827, file: !574, discriminator: 0)
!838 = !DILocalVariable(name: "self", arg: 1, scope: !839, file: !454, line: 34, type: !460)
!839 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hcc99776d5b84cfc9E", scope: !455, file: !454, line: 34, type: !457, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !840)
!840 = !{!838}
!841 = !DILocation(line: 34, column: 26, scope: !839, inlinedAt: !842)
!842 = !DILocation(line: 200, column: 138, scope: !832, inlinedAt: !836)
!843 = !DILocation(line: 201, column: 13, scope: !827, inlinedAt: !830)
!844 = !DILocation(line: 252, column: 22, scope: !639)
!845 = !{i64 1, i64 -9223372036854775807}
!846 = !DILocation(line: 252, column: 17, scope: !639)
!847 = !DILocation(line: 240, column: 9, scope: !601)
!848 = !DILocation(line: 241, column: 13, scope: !601)
!849 = !DILocation(line: 255, column: 6, scope: !601)
!850 = distinct !DISubprogram(name: "fmt", linkageName: "_ZN60_$LT$alloc..string..String$u20$as$u20$core..fmt..Display$GT$3fmt17h39487e6713510a84E", scope: !851, file: !509, line: 2262, type: !852, scopeLine: 2262, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !855)
!851 = !DINamespace(name: "{impl#21}", scope: !398)
!852 = !DISubroutineType(types: !853)
!853 = !{!283, !854, !300}
!854 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::string::String", baseType: !397, size: 64, align: 64, dwarfAddressSpace: 0)
!855 = !{!856, !857}
!856 = !DILocalVariable(name: "self", arg: 1, scope: !850, file: !509, line: 2262, type: !854)
!857 = !DILocalVariable(name: "f", arg: 2, scope: !850, file: !509, line: 2262, type: !300)
!858 = !DILocation(line: 2262, column: 12, scope: !850)
!859 = !DILocalVariable(name: "self", arg: 1, scope: !860, file: !509, line: 2447, type: !854)
!860 = distinct !DISubprogram(name: "deref", linkageName: "_ZN65_$LT$alloc..string..String$u20$as$u20$core..ops..deref..Deref$GT$5deref17hab3b6c06595e9088E", scope: !861, file: !509, line: 2447, type: !862, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !864)
!861 = !DINamespace(name: "{impl#38}", scope: !398)
!862 = !DISubroutineType(types: !863)
!863 = !{!217, !854}
!864 = !{!859}
!865 = !DILocation(line: 2447, column: 14, scope: !860, inlinedAt: !866)
!866 = !DILocation(line: 2263, column: 28, scope: !850)
!867 = !DILocalVariable(name: "self", scope: !868, file: !519, line: 2609, type: !438, align: 8)
!868 = distinct !DISubprogram(name: "deref<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h9ccef26276ea925fE", scope: !869, file: !519, line: 2609, type: !870, scopeLine: 2609, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, retainedNodes: !877)
!869 = !DINamespace(name: "{impl#8}", scope: !403)
!870 = !DISubroutineType(types: !871)
!871 = !{!872, !876}
!872 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !873, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!873 = !{!874, !875}
!874 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !872, file: !2, baseType: !220, size: 64, align: 64)
!875 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !872, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!876 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !402, size: 64, align: 64, dwarfAddressSpace: 0)
!877 = !{!867}
!878 = !DILocation(line: 2609, column: 14, scope: !868, inlinedAt: !879)
!879 = !DILocation(line: 2448, column: 43, scope: !860, inlinedAt: !866)
!880 = !DILocalVariable(name: "self", scope: !881, file: !519, line: 1237, type: !438, align: 8)
!881 = distinct !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h22d82678deb79292E", scope: !402, file: !519, line: 1237, type: !882, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !884, retainedNodes: !885)
!882 = !DISubroutineType(types: !883)
!883 = !{!148, !876}
!884 = !DISubprogram(name: "as_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$6as_ptr17h22d82678deb79292E", scope: !402, file: !519, line: 1237, type: !882, scopeLine: 1237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !427)
!885 = !{!880}
!886 = !DILocation(line: 1237, column: 19, scope: !881, inlinedAt: !887)
!887 = !DILocation(line: 2610, column: 45, scope: !868, inlinedAt: !879)
!888 = !DILocalVariable(name: "self", scope: !889, file: !540, line: 222, type: !447, align: 8)
!889 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h93ce9cd8bae014c4E", scope: !406, file: !540, line: 222, type: !890, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !892, retainedNodes: !893)
!890 = !DISubroutineType(types: !891)
!891 = !{!460, !630}
!892 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h93ce9cd8bae014c4E", scope: !406, file: !540, line: 222, type: !890, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !427)
!893 = !{!888}
!894 = !DILocation(line: 222, column: 16, scope: !889, inlinedAt: !895)
!895 = !DILocation(line: 1240, column: 18, scope: !881, inlinedAt: !887)
!896 = !DILocation(line: 2262, column: 19, scope: !850)
!897 = !DILocalVariable(name: "self", scope: !898, file: !555, line: 106, type: !410, align: 8)
!898 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf1dc92949d81fcd9E", scope: !410, file: !555, line: 106, type: !680, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !682, retainedNodes: !899)
!899 = !{!897}
!900 = !DILocation(line: 106, column: 25, scope: !898, inlinedAt: !901)
!901 = !DILocation(line: 223, column: 18, scope: !889, inlinedAt: !895)
!902 = !DILocation(line: 223, column: 9, scope: !889, inlinedAt: !895)
!903 = !DILocalVariable(name: "self", arg: 1, scope: !904, file: !564, line: 325, type: !414)
!904 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !646, retainedNodes: !905)
!905 = !{!903}
!906 = !DILocation(line: 325, column: 25, scope: !904, inlinedAt: !907)
!907 = !DILocation(line: 107, column: 22, scope: !898, inlinedAt: !901)
!908 = !DILocation(line: 1240, column: 9, scope: !881, inlinedAt: !887)
!909 = !DILocalVariable(name: "data", arg: 1, scope: !910, file: !911, line: 93, type: !148)
!910 = distinct !DISubprogram(name: "from_raw_parts<u8>", linkageName: "_ZN4core5slice3raw14from_raw_parts17h5eb8b9090b32a85cE", scope: !912, file: !911, line: 93, type: !914, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !916)
!911 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/raw.rs", directory: "", checksumkind: CSK_MD5, checksum: "1486fdf11019c5b918a6aa0820745f45")
!912 = !DINamespace(name: "raw", scope: !913)
!913 = !DINamespace(name: "slice", scope: !36)
!914 = !DISubroutineType(types: !915)
!915 = !{!872, !148, !9}
!916 = !{!909, !917}
!917 = !DILocalVariable(name: "len", arg: 2, scope: !910, file: !911, line: 93, type: !9)
!918 = !DILocation(line: 93, column: 43, scope: !910, inlinedAt: !919)
!919 = !DILocation(line: 2610, column: 18, scope: !868, inlinedAt: !879)
!920 = !DILocalVariable(name: "data", arg: 1, scope: !921, file: !393, line: 741, type: !148)
!921 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr20slice_from_raw_parts17hf111af20ec12c733E", scope: !45, file: !393, line: 741, type: !922, scopeLine: 741, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !928)
!922 = !DISubroutineType(types: !923)
!923 = !{!924, !148, !9}
!924 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !925, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!925 = !{!926, !927}
!926 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !924, file: !2, baseType: !220, size: 64, align: 64)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !924, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!928 = !{!920, !929}
!929 = !DILocalVariable(name: "len", arg: 2, scope: !921, file: !393, line: 741, type: !9)
!930 = !DILocation(line: 741, column: 38, scope: !921, inlinedAt: !931)
!931 = !DILocation(line: 101, column: 11, scope: !910, inlinedAt: !919)
!932 = !DILocalVariable(name: "self", arg: 1, scope: !933, file: !934, line: 59, type: !148)
!933 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17h54e0b3fe4063c76eE", scope: !935, file: !934, line: 59, type: !937, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !484, retainedNodes: !939)
!934 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!935 = !DINamespace(name: "{impl#0}", scope: !936)
!936 = !DINamespace(name: "const_ptr", scope: !45)
!937 = !DISubroutineType(types: !938)
!938 = !{!6, !148}
!939 = !{!932}
!940 = !DILocation(line: 59, column: 26, scope: !933, inlinedAt: !941)
!941 = !DILocation(line: 742, column: 25, scope: !921, inlinedAt: !931)
!942 = !DILocation(line: 2610, column: 55, scope: !868, inlinedAt: !879)
!943 = !DILocation(line: 93, column: 59, scope: !910, inlinedAt: !919)
!944 = !DILocation(line: 741, column: 54, scope: !921, inlinedAt: !931)
!945 = !DILocalVariable(name: "metadata", arg: 2, scope: !946, file: !947, line: 113, type: !9)
!946 = distinct !DISubprogram(name: "from_raw_parts<[u8]>", linkageName: "_ZN4core3ptr8metadata14from_raw_parts17h6840ab5830a6ef5fE", scope: !948, file: !947, line: 111, type: !949, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !951)
!947 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!948 = !DINamespace(name: "metadata", scope: !45)
!949 = !DISubroutineType(types: !950)
!950 = !{!924, !6, !9}
!951 = !{!952, !945}
!952 = !DILocalVariable(name: "data_address", arg: 1, scope: !946, file: !947, line: 112, type: !6)
!953 = !DILocation(line: 113, column: 5, scope: !946, inlinedAt: !954)
!954 = !DILocation(line: 742, column: 5, scope: !921, inlinedAt: !931)
!955 = !DILocation(line: 60, column: 9, scope: !933, inlinedAt: !941)
!956 = !DILocation(line: 112, column: 5, scope: !946, inlinedAt: !954)
!957 = !DILocation(line: 118, column: 36, scope: !946, inlinedAt: !954)
!958 = !DILocation(line: 118, column: 14, scope: !946, inlinedAt: !954)
!959 = !DILocalVariable(name: "v", arg: 1, scope: !960, file: !961, line: 173, type: !924)
!960 = distinct !DISubprogram(name: "from_utf8_unchecked", linkageName: "_ZN4core3str8converts19from_utf8_unchecked17hcddee8dd5dc13b5eE", scope: !962, file: !961, line: 173, type: !964, scopeLine: 173, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !966)
!961 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/converts.rs", directory: "", checksumkind: CSK_MD5, checksum: "da1fe9292a112b914c758915c9011305")
!962 = !DINamespace(name: "converts", scope: !963)
!963 = !DINamespace(name: "str", scope: !36)
!964 = !DISubroutineType(types: !965)
!965 = !{!217, !872}
!966 = !{!959}
!967 = !DILocation(line: 173, column: 41, scope: !960, inlinedAt: !968)
!968 = !DILocation(line: 2448, column: 18, scope: !860, inlinedAt: !866)
!969 = !DILocation(line: 2263, column: 9, scope: !850)
!970 = !DILocation(line: 2264, column: 6, scope: !850)
!971 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h7ef5f1310bcb322aE", scope: !973, file: !972, line: 250, type: !974, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !977)
!972 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!973 = !DINamespace(name: "{impl#1}", scope: !426)
!974 = !DISubroutineType(types: !975)
!975 = !{null, !976, !414, !616}
!976 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !425, size: 64, align: 64, dwarfAddressSpace: 0)
!977 = !{!978, !979, !980}
!978 = !DILocalVariable(name: "self", arg: 1, scope: !971, file: !972, line: 250, type: !976)
!979 = !DILocalVariable(name: "ptr", arg: 2, scope: !971, file: !972, line: 250, type: !414)
!980 = !DILocalVariable(name: "layout", arg: 3, scope: !971, file: !972, line: 250, type: !616)
!981 = !DILocation(line: 250, column: 26, scope: !971)
!982 = !DILocation(line: 250, column: 33, scope: !971)
!983 = !DILocalVariable(name: "self", arg: 1, scope: !984, file: !564, line: 325, type: !414)
!984 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !646, retainedNodes: !985)
!985 = !{!983}
!986 = !DILocation(line: 325, column: 25, scope: !984, inlinedAt: !987)
!987 = !DILocation(line: 254, column: 34, scope: !971)
!988 = !DILocation(line: 250, column: 51, scope: !971)
!989 = !DILocalVariable(name: "self", arg: 1, scope: !990, file: !704, line: 128, type: !996)
!990 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h46bf2c61a6a1d049E", scope: !616, file: !704, line: 128, type: !991, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !994, retainedNodes: !995)
!991 = !DISubroutineType(types: !992)
!992 = !{!9, !993}
!993 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !616, size: 64, align: 64, dwarfAddressSpace: 0)
!994 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h46bf2c61a6a1d049E", scope: !616, file: !704, line: 128, type: !991, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!995 = !{!989}
!996 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !616, size: 64, align: 64, dwarfAddressSpace: 0)
!997 = !DILocation(line: 128, column: 23, scope: !990, inlinedAt: !998)
!998 = !DILocation(line: 251, column: 19, scope: !971)
!999 = !DILocation(line: 251, column: 12, scope: !971)
!1000 = !DILocation(line: 251, column: 9, scope: !971)
!1001 = !DILocation(line: 326, column: 9, scope: !984, inlinedAt: !987)
!1002 = !DILocalVariable(name: "ptr", arg: 1, scope: !1003, file: !972, line: 116, type: !460)
!1003 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hacc62863416f8080E", scope: !426, file: !972, line: 116, type: !1004, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1006)
!1004 = !DISubroutineType(types: !1005)
!1005 = !{null, !460, !616}
!1006 = !{!1002, !1007}
!1007 = !DILocalVariable(name: "layout", scope: !1003, file: !972, line: 116, type: !616, align: 8)
!1008 = !DILocation(line: 116, column: 23, scope: !1003, inlinedAt: !1009)
!1009 = !DILocation(line: 254, column: 22, scope: !971)
!1010 = !DILocation(line: 254, column: 44, scope: !971)
!1011 = !DILocation(line: 116, column: 37, scope: !1003, inlinedAt: !1009)
!1012 = !DILocalVariable(name: "self", scope: !1013, file: !704, line: 128, type: !996, align: 8)
!1013 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h46bf2c61a6a1d049E", scope: !616, file: !704, line: 128, type: !991, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !994, retainedNodes: !1014)
!1014 = !{!1012}
!1015 = !DILocation(line: 128, column: 23, scope: !1013, inlinedAt: !1016)
!1016 = !DILocation(line: 117, column: 41, scope: !1003, inlinedAt: !1009)
!1017 = !DILocalVariable(name: "self", scope: !1018, file: !704, line: 139, type: !996, align: 8)
!1018 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h9b3350e822286084E", scope: !616, file: !704, line: 139, type: !991, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1019, retainedNodes: !1020)
!1019 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h9b3350e822286084E", scope: !616, file: !704, line: 139, type: !991, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1020 = !{!1017}
!1021 = !DILocation(line: 139, column: 24, scope: !1018, inlinedAt: !1022)
!1022 = !DILocation(line: 117, column: 56, scope: !1003, inlinedAt: !1009)
!1023 = !DILocalVariable(name: "self", arg: 1, scope: !1024, file: !714, line: 95, type: !622)
!1024 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55fb80b6766e2418E", scope: !622, file: !714, line: 95, type: !1025, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1027, retainedNodes: !1028)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{!9, !622}
!1027 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h55fb80b6766e2418E", scope: !622, file: !714, line: 95, type: !1025, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1028 = !{!1023}
!1029 = !DILocation(line: 95, column: 27, scope: !1024, inlinedAt: !1030)
!1030 = !DILocation(line: 140, column: 20, scope: !1018, inlinedAt: !1022)
!1031 = !DILocation(line: 96, column: 9, scope: !1024, inlinedAt: !1030)
!1032 = !DILocation(line: 117, column: 14, scope: !1003, inlinedAt: !1009)
!1033 = !DILocation(line: 256, column: 6, scope: !971)
!1034 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17haf929d0cd0cd1f10E", scope: !1035, file: !519, line: 3008, type: !1036, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, retainedNodes: !1039)
!1035 = !DINamespace(name: "{impl#24}", scope: !403)
!1036 = !DISubroutineType(types: !1037)
!1037 = !{null, !1038}
!1038 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !402, size: 64, align: 64, dwarfAddressSpace: 0)
!1039 = !{!1040}
!1040 = !DILocalVariable(name: "self", arg: 1, scope: !1034, file: !519, line: 3008, type: !1038)
!1041 = !DILocation(line: 3008, column: 13, scope: !1034)
!1042 = !DILocalVariable(name: "self", arg: 1, scope: !1043, file: !519, line: 1270, type: !1038)
!1043 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hc289a6e4d815f323E", scope: !402, file: !519, line: 1270, type: !1044, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !1046, retainedNodes: !1047)
!1044 = !DISubroutineType(types: !1045)
!1045 = !{!460, !1038}
!1046 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hc289a6e4d815f323E", scope: !402, file: !519, line: 1270, type: !1044, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !427)
!1047 = !{!1042}
!1048 = !DILocation(line: 1270, column: 23, scope: !1043, inlinedAt: !1049)
!1049 = !DILocation(line: 3013, column: 67, scope: !1034)
!1050 = !DILocalVariable(name: "self", scope: !1051, file: !540, line: 222, type: !447, align: 8)
!1051 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h93ce9cd8bae014c4E", scope: !406, file: !540, line: 222, type: !890, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, declaration: !892, retainedNodes: !1052)
!1052 = !{!1050}
!1053 = !DILocation(line: 222, column: 16, scope: !1051, inlinedAt: !1054)
!1054 = !DILocation(line: 1273, column: 18, scope: !1043, inlinedAt: !1049)
!1055 = !DILocalVariable(name: "self", scope: !1056, file: !555, line: 106, type: !410, align: 8)
!1056 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf1dc92949d81fcd9E", scope: !410, file: !555, line: 106, type: !680, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !682, retainedNodes: !1057)
!1057 = !{!1055}
!1058 = !DILocation(line: 106, column: 25, scope: !1056, inlinedAt: !1059)
!1059 = !DILocation(line: 223, column: 18, scope: !1051, inlinedAt: !1054)
!1060 = !DILocation(line: 223, column: 9, scope: !1051, inlinedAt: !1054)
!1061 = !DILocalVariable(name: "self", arg: 1, scope: !1062, file: !564, line: 325, type: !414)
!1062 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2aab066e7e6dd677E", scope: !414, file: !564, line: 325, type: !644, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, declaration: !646, retainedNodes: !1063)
!1063 = !{!1061}
!1064 = !DILocation(line: 325, column: 25, scope: !1062, inlinedAt: !1065)
!1065 = !DILocation(line: 107, column: 22, scope: !1056, inlinedAt: !1059)
!1066 = !DILocation(line: 326, column: 9, scope: !1062, inlinedAt: !1065)
!1067 = !DILocalVariable(name: "data", arg: 1, scope: !1068, file: !393, line: 773, type: !460)
!1068 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hbc5c47fa52704704E", scope: !45, file: !393, line: 773, type: !1069, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !1075)
!1069 = !DISubroutineType(types: !1070)
!1070 = !{!1071, !460, !9}
!1071 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !1072, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!1072 = !{!1073, !1074}
!1073 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1071, file: !2, baseType: !220, size: 64, align: 64)
!1074 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1071, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1075 = !{!1067, !1076}
!1076 = !DILocalVariable(name: "len", arg: 2, scope: !1068, file: !393, line: 773, type: !9)
!1077 = !DILocation(line: 773, column: 42, scope: !1068, inlinedAt: !1078)
!1078 = !DILocation(line: 3013, column: 32, scope: !1034)
!1079 = !DILocalVariable(name: "self", arg: 1, scope: !1080, file: !454, line: 58, type: !460)
!1080 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h5a49c386d6f43247E", scope: !455, file: !454, line: 58, type: !480, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !484, retainedNodes: !1081)
!1081 = !{!1079}
!1082 = !DILocation(line: 58, column: 26, scope: !1080, inlinedAt: !1083)
!1083 = !DILocation(line: 774, column: 29, scope: !1068, inlinedAt: !1078)
!1084 = !DILocation(line: 3013, column: 81, scope: !1034)
!1085 = !DILocation(line: 773, column: 56, scope: !1068, inlinedAt: !1078)
!1086 = !DILocalVariable(name: "metadata", arg: 2, scope: !1087, file: !947, line: 130, type: !9)
!1087 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h44543329f0c1ba42E", scope: !948, file: !947, line: 128, type: !1088, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !418, retainedNodes: !1090)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!1071, !482, !9}
!1090 = !{!1091, !1086}
!1091 = !DILocalVariable(name: "data_address", arg: 1, scope: !1087, file: !947, line: 129, type: !482)
!1092 = !DILocation(line: 130, column: 5, scope: !1087, inlinedAt: !1093)
!1093 = !DILocation(line: 774, column: 5, scope: !1068, inlinedAt: !1078)
!1094 = !DILocation(line: 59, column: 9, scope: !1080, inlinedAt: !1083)
!1095 = !DILocation(line: 129, column: 5, scope: !1087, inlinedAt: !1093)
!1096 = !DILocation(line: 135, column: 36, scope: !1087, inlinedAt: !1093)
!1097 = !DILocation(line: 135, column: 14, scope: !1087, inlinedAt: !1093)
!1098 = !DILocation(line: 3016, column: 6, scope: !1034)
!1099 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h22e254ed9ecae4fcE", scope: !1100, file: !540, line: 493, type: !1101, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !427, retainedNodes: !1104)
!1100 = !DINamespace(name: "{impl#3}", scope: !407)
!1101 = !DISubroutineType(types: !1102)
!1102 = !{null, !1103}
!1103 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !406, size: 64, align: 64, dwarfAddressSpace: 0)
!1104 = !{!1105, !1106, !1108}
!1105 = !DILocalVariable(name: "self", arg: 1, scope: !1099, file: !540, line: 493, type: !1103)
!1106 = !DILocalVariable(name: "ptr", scope: !1107, file: !540, line: 494, type: !414, align: 8)
!1107 = distinct !DILexicalBlock(scope: !1099, file: !540, line: 494, column: 60)
!1108 = !DILocalVariable(name: "layout", scope: !1107, file: !540, line: 494, type: !616, align: 8)
!1109 = !DILocation(line: 493, column: 13, scope: !1099)
!1110 = !DILocation(line: 494, column: 38, scope: !1107)
!1111 = !DILocation(line: 494, column: 16, scope: !1107)
!1112 = !{i64 0, i64 -9223372036854775807}
!1113 = !DILocation(line: 494, column: 22, scope: !1107)
!1114 = !DILocation(line: 494, column: 27, scope: !1107)
!1115 = !DILocation(line: 495, column: 22, scope: !1107)
!1116 = !DILocation(line: 494, column: 9, scope: !1099)
!1117 = !DILocation(line: 497, column: 6, scope: !1099)
!1118 = distinct !DISubprogram(name: "main", linkageName: "_ZN38c_malloc_rust_string_from_raw_parts_ub4main17hb89937fcf613c043E", scope: !1120, file: !1119, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1121)
!1119 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "e5abe62e796bb1468301dc209380fd29")
!1120 = !DINamespace(name: "c_malloc_rust_string_from_raw_parts_ub", scope: null)
!1121 = !{!1122, !1124}
!1122 = !DILocalVariable(name: "p", scope: !1123, file: !1119, line: 7, type: !460, align: 8)
!1123 = distinct !DILexicalBlock(scope: !1118, file: !1119, line: 7, column: 9)
!1124 = !DILocalVariable(name: "s", scope: !1125, file: !1119, line: 15, type: !397, align: 8)
!1125 = distinct !DILexicalBlock(scope: !1123, file: !1119, line: 15, column: 9)
!1126 = !DILocation(line: 15, column: 13, scope: !1125)
!1127 = !DILocation(line: 7, column: 17, scope: !1118)
!1128 = !DILocation(line: 7, column: 13, scope: !1123)
!1129 = !DILocation(line: 8, column: 12, scope: !1123)
!1130 = !DILocation(line: 15, column: 17, scope: !1123)
!1131 = !DILocalVariable(name: "x", arg: 1, scope: !1132, file: !1133, line: 96, type: !854)
!1132 = distinct !DISubprogram(name: "new_display<alloc::string::String>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17hf48ba3c54fe5ad47E", scope: !273, file: !1133, line: 96, type: !1134, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !432, declaration: !1136, retainedNodes: !1137)
!1133 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/fmt/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "31eddffc1303c18bd294e608e49a0de2")
!1134 = !DISubroutineType(types: !1135)
!1135 = !{!273, !854}
!1136 = !DISubprogram(name: "new_display<alloc::string::String>", linkageName: "_ZN4core3fmt2rt8Argument11new_display17hf48ba3c54fe5ad47E", scope: !273, file: !1133, line: 96, type: !1134, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !432)
!1137 = !{!1131}
!1138 = !DILocation(line: 96, column: 40, scope: !1132, inlinedAt: !1139)
!1139 = distinct !DILocation(line: 16, column: 9, scope: !1125)
!1140 = !DILocalVariable(name: "x", arg: 1, scope: !1141, file: !1133, line: 83, type: !854)
!1141 = distinct !DISubprogram(name: "new<alloc::string::String>", linkageName: "_ZN4core3fmt2rt8Argument3new17ha75888a69b377c57E", scope: !273, file: !1133, line: 83, type: !1142, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !432, declaration: !1145, retainedNodes: !1146)
!1142 = !DISubroutineType(types: !1143)
!1143 = !{!273, !854, !1144}
!1144 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn(&alloc::string::String, &mut core::fmt::Formatter) -> core::result::Result<(), core::fmt::Error>", baseType: !852, size: 64, align: 64, dwarfAddressSpace: 0)
!1145 = !DISubprogram(name: "new<alloc::string::String>", linkageName: "_ZN4core3fmt2rt8Argument3new17ha75888a69b377c57E", scope: !273, file: !1133, line: 83, type: !1142, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !432)
!1146 = !{!1140, !1147}
!1147 = !DILocalVariable(name: "f", arg: 2, scope: !1141, file: !1133, line: 83, type: !1144)
!1148 = !DILocation(line: 83, column: 19, scope: !1141, inlinedAt: !1149)
!1149 = distinct !DILocation(line: 97, column: 9, scope: !1132, inlinedAt: !1139)
!1150 = !DILocation(line: 97, column: 22, scope: !1132, inlinedAt: !1139)
!1151 = !DILocation(line: 83, column: 29, scope: !1141, inlinedAt: !1149)
!1152 = !DILocation(line: 92, column: 18, scope: !1141, inlinedAt: !1149)
!1153 = !DILocation(line: 98, column: 6, scope: !1132, inlinedAt: !1139)
!1154 = !{i64 1}
!1155 = !DILocation(line: 18, column: 2, scope: !1118)
!1156 = !DILocation(line: 17, column: 5, scope: !1123)
!1157 = !DILocation(line: 16, column: 9, scope: !1125)
!1158 = !DILocation(line: 5, column: 1, scope: !1118)
