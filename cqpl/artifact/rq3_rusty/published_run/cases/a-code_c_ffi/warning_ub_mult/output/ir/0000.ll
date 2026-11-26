; ModuleID = '/tmp/project/target/debug/deps/warning_UB-d0569186cf23b87c.ll'
source_filename = "2ei3pc5mav0uxkmm"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"alloc::string::String" = type { %"alloc::vec::Vec<u8>" }
%"alloc::vec::Vec<u8>" = type { { ptr, i64 }, i64 }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<u8>" = type {}
%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<bool>" = type {}
%"core::marker::PhantomData<alloc::string::String>" = type {}
%"core::marker::PhantomData<i32>" = type {}
%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>" = type { [1 x i64], i64, [1 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h32c1a45e3091d712E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h660cc63eb8bb5801E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE" }>, align 8, !dbg !0
@alloc_cecbd9aa5c4843c73a58d47d7ef5964b = private unnamed_addr constant <{ [80 x i8] }> <{ [80 x i8] c"/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs" }>, align 1
@alloc_6f6f46d92a967aa11189a8dff743a777 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_cecbd9aa5c4843c73a58d47d7ef5964b, [16 x i8] c"P\00\00\00\00\00\00\00\BF\01\00\00)\00\00\00" }>, align 8
@str.1 = internal constant [25 x i8] c"attempt to divide by zero"
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@alloc_ec1d98d8578a75e8f6c395cc733e5023 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"test" }>, align 1
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he93c0a3c327e68d5E(ptr %f) unnamed_addr #0 !dbg !116 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !129, metadata !DIExpression()), !dbg !137
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !137
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !139
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !124, metadata !DIExpression()), !dbg !140
  call void @_ZN4core3ops8function6FnOnce9call_once17hf0b68430b35b1e08E(ptr %f), !dbg !141
  call void asm sideeffect "", "~{memory}"(), !dbg !142, !srcloc !143
  ret void, !dbg !144
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17ha3b1f546aabf1fcfE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !145 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE"(ptr align 8 %_1) unnamed_addr #2 !dbg !168 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !174, metadata !DIExpression(DW_OP_deref)), !dbg !175
  %_4 = load ptr, ptr %_1, align 8, !dbg !176, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he93c0a3c327e68d5E(ptr %_4), !dbg !177
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hcc2b7109d74564e0E"(), !dbg !177
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !177
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !178, metadata !DIExpression()), !dbg !196
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !177
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !198, metadata !DIExpression()), !dbg !207
  %_0 = zext i8 %self to i32, !dbg !209
  ret i32 %_0, !dbg !210
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN47_$LT$str$u20$as$u20$alloc..string..ToString$GT$9to_string17h53f83027cf30d047E"(ptr sret(%"alloc::string::String") align 8 %_0, ptr align 1 %self.0, i64 %self.1) unnamed_addr #2 !dbg !211 {
start:
  %self.dbg.spill2 = alloca { ptr, i64 }, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %bytes = alloca %"alloc::vec::Vec<u8>", align 8
  %alloc.dbg.spill1 = alloca %"alloc::alloc::Global", align 1
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !254, metadata !DIExpression()), !dbg !267
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill1, metadata !292, metadata !DIExpression()), !dbg !297
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0, !dbg !297
  store ptr %self.0, ptr %0, align 8, !dbg !297
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1, !dbg !297
  store i64 %self.1, ptr %1, align 8, !dbg !297
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !253, metadata !DIExpression()), !dbg !299
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !290, metadata !DIExpression()), !dbg !300
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !285, metadata !DIExpression()), !dbg !301
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !302, metadata !DIExpression()), !dbg !310
  call void @llvm.dbg.declare(metadata ptr %bytes, metadata !312, metadata !DIExpression()), !dbg !318
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill2, i32 0, i32 0, !dbg !320
  store ptr %self.0, ptr %2, align 8, !dbg !320
  %3 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill2, i32 0, i32 1, !dbg !320
  store i64 %self.1, ptr %3, align 8, !dbg !320
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !278, metadata !DIExpression()), !dbg !321
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !273, metadata !DIExpression()), !dbg !322
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !266, metadata !DIExpression()), !dbg !323
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !296, metadata !DIExpression()), !dbg !324
  call void @"_ZN52_$LT$T$u20$as$u20$alloc..slice..hack..ConvertVec$GT$6to_vec17ha0f405ada2a2af42E"(ptr sret(%"alloc::vec::Vec<u8>") align 8 %bytes, ptr align 1 %self.0, i64 %self.1), !dbg !325
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %bytes, i64 24, i1 false), !dbg !326
  ret void, !dbg !327
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h660cc63eb8bb5801E"(ptr %_1) unnamed_addr #2 !dbg !328 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !342
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !338, metadata !DIExpression()), !dbg !342
  %0 = load ptr, ptr %_1, align 8, !dbg !342, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h7ecb57183452e7cbE(ptr %0), !dbg !342
  ret i32 %_0, !dbg !342
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h7ecb57183452e7cbE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !343 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !347, metadata !DIExpression()), !dbg !349
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !348, metadata !DIExpression()), !dbg !349
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !349

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !349, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !349
  %4 = load i32, ptr %3, align 8, !dbg !349, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !349
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !349
  resume { ptr, i32 } %6, !dbg !349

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
  ret i32 %_0, !dbg !349
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hf0b68430b35b1e08E(ptr %_1) unnamed_addr #2 !dbg !350 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !352, metadata !DIExpression()), !dbg !356
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !353, metadata !DIExpression()), !dbg !356
  call void %_1(), !dbg !356
  ret void, !dbg !356
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17hd851b1be021dca18E"(ptr align 8 %_1) unnamed_addr #1 !dbg !357 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !363, metadata !DIExpression()), !dbg !366
  call void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0102cb8eff25f1bdE"(ptr align 8 %_1), !dbg !366
  ret void, !dbg !366
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0102cb8eff25f1bdE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !367 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !372, metadata !DIExpression()), !dbg !375
  invoke void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b1122a20cf80cfeE"(ptr align 8 %_1)
          to label %bb4 unwind label %cleanup, !dbg !375

bb3:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb6f714e221d9ffccE"(ptr align 8 %_1) #15
          to label %bb1 unwind label %terminate, !dbg !375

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
  call void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb6f714e221d9ffccE"(ptr align 8 %_1), !dbg !375
  ret void, !dbg !375

terminate:                                        ; preds = %bb3
  %6 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %7 = extractvalue { ptr, i32 } %6, 0
  %8 = extractvalue { ptr, i32 } %6, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #16, !dbg !375
  unreachable, !dbg !375

bb1:                                              ; preds = %bb3
  %9 = load ptr, ptr %0, align 8, !dbg !375, !noundef !23
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !375
  %11 = load i32, ptr %10, align 8, !dbg !375, !noundef !23
  %12 = insertvalue { ptr, i32 } poison, ptr %9, 0, !dbg !375
  %13 = insertvalue { ptr, i32 } %12, i32 %11, 1, !dbg !375
  resume { ptr, i32 } %13, !dbg !375
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb6f714e221d9ffccE"(ptr align 8 %_1) unnamed_addr #1 !dbg !376 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !381, metadata !DIExpression()), !dbg !384
  call void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hfae9455050e23a84E"(ptr align 8 %_1), !dbg !384
  ret void, !dbg !384
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h32c1a45e3091d712E"(ptr align 8 %_1) unnamed_addr #2 !dbg !385 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !389, metadata !DIExpression()), !dbg !392
  ret void, !dbg !392
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { i64, i64 } @_ZN4core5alloc6layout6Layout5array5inner17h2cb49581a07bf698E(i64 %element_size, i64 %align, i64 %n) unnamed_addr #2 !dbg !393 {
start:
  %align.dbg.spill1 = alloca i64, align 8
  %array_size.dbg.spill = alloca i64, align 8
  %n.dbg.spill = alloca i64, align 8
  %align.dbg.spill = alloca i64, align 8
  %element_size.dbg.spill = alloca i64, align 8
  %_19 = alloca i64, align 8
  %_14 = alloca i64, align 8
  %_10 = alloca { i64, i64 }, align 8
  %_4 = alloca i8, align 1
  %_0 = alloca { i64, i64 }, align 8
  store i64 %element_size, ptr %element_size.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %element_size.dbg.spill, metadata !427, metadata !DIExpression()), !dbg !432
  store i64 %align, ptr %align.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !428, metadata !DIExpression()), !dbg !433
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !434, metadata !DIExpression()), !dbg !440
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !442, metadata !DIExpression()), !dbg !447
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !449, metadata !DIExpression()), !dbg !452
  store i64 %n, ptr %n.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %n.dbg.spill, metadata !429, metadata !DIExpression()), !dbg !454
  %0 = icmp eq i64 %element_size, 0, !dbg !455
  br i1 %0, label %bb1, label %bb2, !dbg !455

bb1:                                              ; preds = %start
  store i8 0, ptr %_4, align 1, !dbg !455
  br label %bb3, !dbg !455

bb2:                                              ; preds = %start
  store i64 %align, ptr %_14, align 8, !dbg !456
  %_15 = load i64, ptr %_14, align 8, !dbg !456, !range !457, !noundef !23
  %_16 = icmp uge i64 %_15, 1, !dbg !456
  %_17 = icmp ule i64 %_15, -9223372036854775808, !dbg !456
  %_18 = and i1 %_16, %_17, !dbg !456
  call void @llvm.assume(i1 %_18), !dbg !456
  %_12 = sub i64 %_15, 1, !dbg !458
  %_7 = sub i64 9223372036854775807, %_12, !dbg !459
  %_8 = icmp eq i64 %element_size, 0, !dbg !441
  %1 = call i1 @llvm.expect.i1(i1 %_8, i1 false), !dbg !441
  br i1 %1, label %panic, label %bb4, !dbg !441

bb3:                                              ; preds = %bb4, %bb1
  %2 = load i8, ptr %_4, align 1, !dbg !455, !range !460, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !455
  br i1 %3, label %bb5, label %bb6, !dbg !455

bb4:                                              ; preds = %bb2
  %_6 = udiv i64 %_7, %element_size, !dbg !441
  %_5 = icmp ugt i64 %n, %_6, !dbg !461
  %4 = zext i1 %_5 to i8, !dbg !455
  store i8 %4, ptr %_4, align 1, !dbg !455
  br label %bb3, !dbg !455

panic:                                            ; preds = %bb2
  call void @_ZN4core9panicking5panic17h5977d9ec1ea21d91E(ptr align 1 @str.1, i64 25, ptr align 8 @alloc_6f6f46d92a967aa11189a8dff743a777) #17, !dbg !441
  unreachable, !dbg !441

bb6:                                              ; preds = %bb3
  %array_size = mul i64 %element_size, %n, !dbg !462
  store i64 %array_size, ptr %array_size.dbg.spill, align 8, !dbg !462
  call void @llvm.dbg.declare(metadata ptr %array_size.dbg.spill, metadata !430, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.declare(metadata ptr %array_size.dbg.spill, metadata !464, metadata !DIExpression()), !dbg !471
  store i64 %align, ptr %_19, align 8, !dbg !473
  %_20 = load i64, ptr %_19, align 8, !dbg !473, !range !457, !noundef !23
  %_21 = icmp uge i64 %_20, 1, !dbg !473
  %_22 = icmp ule i64 %_20, -9223372036854775808, !dbg !473
  %_23 = and i1 %_21, %_22, !dbg !473
  call void @llvm.assume(i1 %_23), !dbg !473
  store i64 %_20, ptr %align.dbg.spill1, align 8, !dbg !473
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !470, metadata !DIExpression()), !dbg !474
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !475, metadata !DIExpression()), !dbg !481
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !483, metadata !DIExpression()), !dbg !492
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !495, metadata !DIExpression()), !dbg !506
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill1, metadata !508, metadata !DIExpression()), !dbg !515
  %5 = getelementptr inbounds { i64, i64 }, ptr %_10, i32 0, i32 1, !dbg !517
  store i64 %array_size, ptr %5, align 8, !dbg !517
  store i64 %_20, ptr %_10, align 8, !dbg !517
  %6 = getelementptr inbounds { i64, i64 }, ptr %_10, i32 0, i32 0, !dbg !518
  %7 = load i64, ptr %6, align 8, !dbg !518, !range !457, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %_10, i32 0, i32 1, !dbg !518
  %9 = load i64, ptr %8, align 8, !dbg !518, !noundef !23
  %10 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 0, !dbg !518
  store i64 %7, ptr %10, align 8, !dbg !518
  %11 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 1, !dbg !518
  store i64 %9, ptr %11, align 8, !dbg !518
  br label %bb7, !dbg !519

bb5:                                              ; preds = %bb3
  store i64 0, ptr %_0, align 8, !dbg !520
  br label %bb7, !dbg !519

bb7:                                              ; preds = %bb5, %bb6
  %12 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 0, !dbg !519
  %13 = load i64, ptr %12, align 8, !dbg !519, !range !521, !noundef !23
  %14 = getelementptr inbounds { i64, i64 }, ptr %_0, i32 0, i32 1, !dbg !519
  %15 = load i64, ptr %14, align 8, !dbg !519
  %16 = insertvalue { i64, i64 } poison, i64 %13, 0, !dbg !519
  %17 = insertvalue { i64, i64 } %16, i64 %15, 1, !dbg !519
  ret { i64, i64 } %17, !dbg !519
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN52_$LT$T$u20$as$u20$alloc..slice..hack..ConvertVec$GT$6to_vec17ha0f405ada2a2af42E"(ptr sret(%"alloc::vec::Vec<u8>") align 8 %_0, ptr align 1 %s.0, i64 %s.1) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !522 {
start:
  %new_len.dbg.spill = alloca i64, align 8
  %count.dbg.spill = alloca i64, align 8
  %dest.dbg.spill = alloca ptr, align 8
  %self.dbg.spill7 = alloca ptr, align 8
  %self.dbg.spill6 = alloca ptr, align 8
  %0 = alloca { ptr, i32 }, align 8
  %capacity.dbg.spill = alloca i64, align 8
  %self.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %alloc.dbg.spill5 = alloca %"alloc::alloc::Global", align 1
  %self.ref0.dbg.spill4 = alloca ptr, align 8
  %self.ref0.dbg.spill3 = alloca ptr, align 8
  %self.ref0.dbg.spill2 = alloca ptr, align 8
  %self.ref0.dbg.spill1 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %s.dbg.spill = alloca { ptr, i64 }, align 8
  %v = alloca %"alloc::vec::Vec<u8>", align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %s.dbg.spill, i32 0, i32 0
  store ptr %s.0, ptr %1, align 8
  %2 = getelementptr inbounds { ptr, i64 }, ptr %s.dbg.spill, i32 0, i32 1
  store i64 %s.1, ptr %2, align 8
  call void @llvm.dbg.declare(metadata ptr %s.dbg.spill, metadata !525, metadata !DIExpression()), !dbg !529
  call void @llvm.dbg.declare(metadata ptr %s.dbg.spill, metadata !530, metadata !DIExpression()), !dbg !538
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !526, metadata !DIExpression()), !dbg !540
  call void @llvm.dbg.declare(metadata ptr %v, metadata !527, metadata !DIExpression()), !dbg !541
  store ptr %v, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !542, metadata !DIExpression()), !dbg !551
  store ptr %v, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !553, metadata !DIExpression()), !dbg !561
  store ptr %v, ptr %self.ref0.dbg.spill2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill2, metadata !563, metadata !DIExpression()), !dbg !570
  store ptr %v, ptr %self.ref0.dbg.spill3, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !572, metadata !DIExpression()), !dbg !579
  store ptr %v, ptr %self.ref0.dbg.spill4, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !581, metadata !DIExpression()), !dbg !587
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill5, metadata !589, metadata !DIExpression()), !dbg !596
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill5, metadata !598, metadata !DIExpression()), !dbg !605
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !607, metadata !DIExpression()), !dbg !614
  store i64 %s.1, ptr %capacity.dbg.spill, align 8, !dbg !616
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !595, metadata !DIExpression()), !dbg !617
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !604, metadata !DIExpression()), !dbg !618
  %3 = invoke { ptr, i64 } @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17hc30bccb32d5a321cE"(i64 %s.1, i1 zeroext false)
          to label %bb4 unwind label %cleanup, !dbg !619

bb3:                                              ; preds = %cleanup
  br i1 false, label %bb2, label %bb1, !dbg !620

cleanup:                                          ; preds = %start
  %4 = landingpad { ptr, i32 }
          cleanup
  %5 = extractvalue { ptr, i32 } %4, 0
  %6 = extractvalue { ptr, i32 } %4, 1
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %5, ptr %7, align 8
  %8 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %6, ptr %8, align 8
  br label %bb3

bb4:                                              ; preds = %start
  %_11.0 = extractvalue { ptr, i64 } %3, 0, !dbg !619
  %_11.1 = extractvalue { ptr, i64 } %3, 1, !dbg !619
  %9 = getelementptr inbounds { ptr, i64 }, ptr %v, i32 0, i32 0, !dbg !621
  store ptr %_11.0, ptr %9, align 8, !dbg !621
  %10 = getelementptr inbounds { ptr, i64 }, ptr %v, i32 0, i32 1, !dbg !621
  store i64 %_11.1, ptr %10, align 8, !dbg !621
  %11 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %v, i32 0, i32 1, !dbg !621
  store i64 0, ptr %11, align 8, !dbg !621
  store ptr %s.0, ptr %self.dbg.spill6, align 8, !dbg !622
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !623, metadata !DIExpression()), !dbg !633
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !635, metadata !DIExpression()), !dbg !641
  %self = load ptr, ptr %v, align 8, !dbg !643, !nonnull !23, !noundef !23
  store ptr %self, ptr %self.dbg.spill7, align 8, !dbg !643
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill7, metadata !607, metadata !DIExpression()), !dbg !614
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill7, metadata !644, metadata !DIExpression()), !dbg !651
  store ptr %self, ptr %dest.dbg.spill, align 8, !dbg !653
  call void @llvm.dbg.declare(metadata ptr %dest.dbg.spill, metadata !631, metadata !DIExpression()), !dbg !654
  call void @llvm.dbg.declare(metadata ptr %dest.dbg.spill, metadata !639, metadata !DIExpression()), !dbg !655
  store i64 %s.1, ptr %count.dbg.spill, align 8, !dbg !656
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !632, metadata !DIExpression()), !dbg !657
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !640, metadata !DIExpression()), !dbg !658
  %12 = mul i64 %s.1, 1, !dbg !659
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %self, ptr align 1 %s.0, i64 %12, i1 false), !dbg !659
  store i64 %s.1, ptr %new_len.dbg.spill, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %new_len.dbg.spill, metadata !569, metadata !DIExpression()), !dbg !661
  %13 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %v, i32 0, i32 1, !dbg !662
  store i64 %s.1, ptr %13, align 8, !dbg !662
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %v, i64 24, i1 false), !dbg !663
  ret void, !dbg !664

bb1:                                              ; preds = %bb2, %bb3
  %14 = load ptr, ptr %0, align 8, !dbg !665, !noundef !23
  %15 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !665
  %16 = load i32, ptr %15, align 8, !dbg !665, !noundef !23
  %17 = insertvalue { ptr, i32 } poison, ptr %14, 0, !dbg !665
  %18 = insertvalue { ptr, i32 } %17, i32 %16, 1, !dbg !665
  resume { ptr, i32 } %18, !dbg !665

bb2:                                              ; preds = %bb3
  br label %bb1, !dbg !620
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hcc2b7109d74564e0E"() unnamed_addr #2 !dbg !666 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !671, metadata !DIExpression()), !dbg !673
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !672, metadata !DIExpression()), !dbg !673
  ret i8 0, !dbg !674
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE(i64 %size, i64 %align) unnamed_addr #2 !dbg !675 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !693
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !717, metadata !DIExpression()), !dbg !693
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !693
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !680, metadata !DIExpression()), !dbg !720
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !721, metadata !DIExpression()), !dbg !725
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !693
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !681, metadata !DIExpression()), !dbg !727
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !724, metadata !DIExpression()), !dbg !728
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !729, metadata !DIExpression()), !dbg !732
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !734, metadata !DIExpression()), !dbg !738
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !741, metadata !DIExpression()), !dbg !745
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !747, metadata !DIExpression()), !dbg !751
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !682, metadata !DIExpression()), !dbg !753
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !718, metadata !DIExpression()), !dbg !754
  call void @llvm.dbg.declare(metadata ptr %self, metadata !755, metadata !DIExpression()), !dbg !758
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !767
  store i64 %size, ptr %0, align 8, !dbg !767
  store i64 %align, ptr %layout, align 8, !dbg !767
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !768
  %2 = load i64, ptr %1, align 8, !dbg !768, !range !457, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !768
  %4 = load i64, ptr %3, align 8, !dbg !768, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !768
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !768
  %6 = load ptr, ptr %_4, align 8, !dbg !769, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !769
  %8 = icmp eq i64 %7, 0, !dbg !769
  %_5 = select i1 %8, i64 1, i64 0, !dbg !769
  %9 = icmp eq i64 %_5, 0, !dbg !770
  br i1 %9, label %bb3, label %bb1, !dbg !770

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !771
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !771, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !771
  %ptr.1 = load i64, ptr %11, align 8, !dbg !771, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !771
  store ptr %ptr.0, ptr %12, align 8, !dbg !771
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !771
  store i64 %ptr.1, ptr %13, align 8, !dbg !771
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !684, metadata !DIExpression()), !dbg !772
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !765, metadata !DIExpression()), !dbg !773
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !774, metadata !DIExpression()), !dbg !780
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !782, metadata !DIExpression()), !dbg !792
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !794
  store ptr %ptr.0, ptr %14, align 8, !dbg !794
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !794
  store i64 %ptr.1, ptr %15, align 8, !dbg !794
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !795, metadata !DIExpression()), !dbg !803
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !806, metadata !DIExpression()), !dbg !812
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !814, metadata !DIExpression()), !dbg !822
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !825, metadata !DIExpression()), !dbg !831
  store ptr %ptr.0, ptr %self, align 8, !dbg !833
  %_16 = load ptr, ptr %self, align 8, !dbg !834, !noundef !23
  ret ptr %_16, !dbg !835

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !836
  %17 = load i64, ptr %16, align 8, !dbg !836, !range !457, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !836
  %19 = load i64, ptr %18, align 8, !dbg !836, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #17, !dbg !836
  unreachable, !dbg !836

bb2:                                              ; No predecessors!
  unreachable, !dbg !769
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !837 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !851, metadata !DIExpression()), !dbg !873
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !874
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !881, metadata !DIExpression()), !dbg !874
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !883
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !889, metadata !DIExpression()), !dbg !883
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !891
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !900, metadata !DIExpression()), !dbg !891
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !902
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !907, metadata !DIExpression()), !dbg !902
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !915, metadata !DIExpression()), !dbg !953
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !955, metadata !DIExpression()), !dbg !983
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !985, metadata !DIExpression()), !dbg !1003
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !999, metadata !DIExpression()), !dbg !1005
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1006, metadata !DIExpression()), !dbg !1015
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !842, metadata !DIExpression()), !dbg !1017
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1015
  store i64 %layout.0, ptr %1, align 8, !dbg !1015
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1015
  store i64 %layout.1, ptr %2, align 8, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !843, metadata !DIExpression()), !dbg !1018
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1019, metadata !DIExpression()), !dbg !1027
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1029, metadata !DIExpression()), !dbg !1035
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !1037, metadata !DIExpression()), !dbg !1041
  %3 = zext i1 %zeroed to i8, !dbg !1015
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !844, metadata !DIExpression()), !dbg !1043
  call void @llvm.dbg.declare(metadata ptr %data, metadata !880, metadata !DIExpression()), !dbg !1044
  call void @llvm.dbg.declare(metadata ptr %data, metadata !1045, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !847, metadata !DIExpression()), !dbg !1050
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !980, metadata !DIExpression()), !dbg !1051
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !950, metadata !DIExpression()), !dbg !1052
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !1053
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !845, metadata !DIExpression()), !dbg !1054
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1059
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1061, metadata !DIExpression()), !dbg !1065
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1067, metadata !DIExpression()), !dbg !1071
  %4 = icmp eq i64 %layout.1, 0, !dbg !1073
  br i1 %4, label %bb2, label %bb1, !dbg !1073

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !1074
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !1075, metadata !DIExpression()), !dbg !1078
  store i64 %layout.0, ptr %_18, align 8, !dbg !1080
  %_19 = load i64, ptr %_18, align 8, !dbg !1080, !range !457, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !1080
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !1080
  %_22 = and i1 %_20, %_21, !dbg !1080
  call void @llvm.assume(i1 %_22), !dbg !1080
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !1080
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !1081, metadata !DIExpression()), !dbg !1086
  %ptr = inttoptr i64 %_19 to ptr, !dbg !1088
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !1088
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1089, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1094, metadata !DIExpression()), !dbg !1098
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1101, metadata !DIExpression()), !dbg !1104
  store ptr %ptr, ptr %data, align 8, !dbg !1106
  %_27 = load ptr, ptr %data, align 8, !dbg !1107, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !1107
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !888, metadata !DIExpression()), !dbg !1108
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !1109, metadata !DIExpression()), !dbg !1116
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !899, metadata !DIExpression()), !dbg !1119
  store ptr %_27, ptr %_30, align 8, !dbg !1120
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !1120
  store i64 0, ptr %5, align 8, !dbg !1120
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !1121
  %7 = load ptr, ptr %6, align 8, !dbg !1121, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !1121
  %9 = load i64, ptr %8, align 8, !dbg !1121, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !1121
  store ptr %7, ptr %10, align 8, !dbg !1121
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !1121
  store i64 %9, ptr %11, align 8, !dbg !1121
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !1121
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !1121, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !1121
  %ptr.1 = load i64, ptr %13, align 8, !dbg !1121, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !1121
  store ptr %ptr.0, ptr %14, align 8, !dbg !1121
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !1121
  store i64 %ptr.1, ptr %15, align 8, !dbg !1121
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1122, metadata !DIExpression()), !dbg !1128
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1130, metadata !DIExpression()), !dbg !1136
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !1139, metadata !DIExpression()), !dbg !1144
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !1146
  store ptr %ptr.0, ptr %16, align 8, !dbg !1146
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !1146
  store i64 %ptr.1, ptr %17, align 8, !dbg !1146
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !1147
  %19 = load ptr, ptr %18, align 8, !dbg !1147, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !1147
  %21 = load i64, ptr %20, align 8, !dbg !1147, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1147
  store ptr %19, ptr %22, align 8, !dbg !1147
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1147
  store i64 %21, ptr %23, align 8, !dbg !1147
  br label %bb10, !dbg !1148

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !1149

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1150
  %25 = load ptr, ptr %24, align 8, !dbg !1150, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1150
  %27 = load i64, ptr %26, align 8, !dbg !1150
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !1150
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !1150
  ret { ptr, i64 } %29, !dbg !1150

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !913, metadata !DIExpression()), !dbg !1152
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !1153, metadata !DIExpression()), !dbg !1156
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !1158, metadata !DIExpression()), !dbg !1161
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !913, metadata !DIExpression()), !dbg !1152
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !1153, metadata !DIExpression()), !dbg !1156
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !1158, metadata !DIExpression()), !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !1163, metadata !DIExpression()), !dbg !1166
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !1168
  store i8 %30, ptr %0, align 1, !dbg !1168
  %_40 = load i8, ptr %0, align 1, !dbg !1168, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !1169
  %_45 = load i64, ptr %_44, align 8, !dbg !1169, !range !457, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !1169
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !1169
  %_48 = and i1 %_46, %_47, !dbg !1169
  call void @llvm.assume(i1 %_48), !dbg !1169
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #18, !dbg !1170
  store ptr %31, ptr %raw_ptr, align 8, !dbg !1170
  br label %bb5, !dbg !1171

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !1173, metadata !DIExpression()), !dbg !1176
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !1178, metadata !DIExpression()), !dbg !1181
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !1183, metadata !DIExpression()), !dbg !1186
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !1173, metadata !DIExpression()), !dbg !1176
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !1178, metadata !DIExpression()), !dbg !1181
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !1183, metadata !DIExpression()), !dbg !1186
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !1188, metadata !DIExpression()), !dbg !1191
  store i64 %layout.0, ptr %_35, align 8, !dbg !1193
  %_36 = load i64, ptr %_35, align 8, !dbg !1193, !range !457, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !1193
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !1193
  %_39 = and i1 %_37, %_38, !dbg !1193
  call void @llvm.assume(i1 %_39), !dbg !1193
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #18, !dbg !1194
  store ptr %32, ptr %raw_ptr, align 8, !dbg !1194
  br label %bb5, !dbg !1171

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !1195, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1196, metadata !DIExpression()), !dbg !1202
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1203, metadata !DIExpression()), !dbg !1206
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1208, metadata !DIExpression()), !dbg !1212
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1214, metadata !DIExpression()), !dbg !1219
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1221, metadata !DIExpression()), !dbg !1224
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1226, metadata !DIExpression()), !dbg !1229
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1231, metadata !DIExpression()), !dbg !1235
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !1238, metadata !DIExpression()), !dbg !1241
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !1243
  %_50 = icmp eq i64 %_52, 0, !dbg !1244
  %_49 = xor i1 %_50, true, !dbg !1245
  br i1 %_49, label %bb14, label %bb15, !dbg !1245

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !1246
  br label %bb16, !dbg !1247

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !1248
  %33 = load ptr, ptr %_51, align 8, !dbg !1249, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !1249
  br label %bb16, !dbg !1247

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !1250, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !1250
  %36 = icmp eq i64 %35, 0, !dbg !1250
  %_56 = select i1 %36, i64 0, i64 1, !dbg !1250
  %37 = icmp eq i64 %_56, 0, !dbg !1251
  br i1 %37, label %bb17, label %bb18, !dbg !1251

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !1252
  br label %bb19, !dbg !1253

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !1254, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !1254
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !951, metadata !DIExpression()), !dbg !1255
  store ptr %v, ptr %self6, align 8, !dbg !1256
  br label %bb19, !dbg !1257

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !1258, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !1258
  %40 = icmp eq i64 %39, 0, !dbg !1258
  %_58 = select i1 %40, i64 1, i64 0, !dbg !1258
  %41 = icmp eq i64 %_58, 0, !dbg !1259
  br i1 %41, label %bb21, label %bb20, !dbg !1259

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !1260, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !1260
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !981, metadata !DIExpression()), !dbg !1261
  store ptr %v24, ptr %_8, align 8, !dbg !1262
  br label %bb6, !dbg !1263

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !1264
  br label %bb6, !dbg !1265

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !984, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !984
  %44 = icmp eq i64 %43, 0, !dbg !984
  %_12 = select i1 %44, i64 1, i64 0, !dbg !984
  %45 = icmp eq i64 %_12, 0, !dbg !984
  br i1 %45, label %bb7, label %bb9, !dbg !984

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !984, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !849, metadata !DIExpression()), !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !871, metadata !DIExpression()), !dbg !1267
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1058, metadata !DIExpression()), !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !1269, metadata !DIExpression()), !dbg !1272
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1064, metadata !DIExpression()), !dbg !1275
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !1276, metadata !DIExpression()), !dbg !1279
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !1281
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !1070, metadata !DIExpression()), !dbg !1282
  store ptr %ptr26, ptr %_65, align 8, !dbg !1283
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1283
  store i64 %layout.1, ptr %46, align 8, !dbg !1283
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !1284
  %48 = load ptr, ptr %47, align 8, !dbg !1284, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !1284
  %50 = load i64, ptr %49, align 8, !dbg !1284, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1284
  store ptr %48, ptr %51, align 8, !dbg !1284
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1284
  store i64 %50, ptr %52, align 8, !dbg !1284
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !1284
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !1284, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !1284
  %ptr.131 = load i64, ptr %54, align 8, !dbg !1284, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !1284
  store ptr %ptr.030, ptr %55, align 8, !dbg !1284
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !1284
  store i64 %ptr.131, ptr %56, align 8, !dbg !1284
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1285, metadata !DIExpression()), !dbg !1288
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1290, metadata !DIExpression()), !dbg !1294
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !1297, metadata !DIExpression()), !dbg !1300
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1302
  store ptr %ptr.030, ptr %57, align 8, !dbg !1302
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1302
  store i64 %ptr.131, ptr %58, align 8, !dbg !1302
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !1303
  %60 = load ptr, ptr %59, align 8, !dbg !1303, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !1303
  %62 = load i64, ptr %61, align 8, !dbg !1303, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1303
  store ptr %60, ptr %63, align 8, !dbg !1303
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1303
  store i64 %62, ptr %64, align 8, !dbg !1303
  br label %bb10, !dbg !1304

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !1305
  br label %bb10, !dbg !1150

bb8:                                              ; No predecessors!
  unreachable, !dbg !984
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h4a0949f76c9ea37fE"(ptr align 1 %b) unnamed_addr #2 !dbg !1306 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<bool>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<bool>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1315, metadata !DIExpression()), !dbg !1318
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1319, metadata !DIExpression()), !dbg !1341
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1343, metadata !DIExpression()), !dbg !1354
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1356, metadata !DIExpression()), !dbg !1365
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1367, metadata !DIExpression()), !dbg !1373
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1375, metadata !DIExpression()), !dbg !1389
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1340, metadata !DIExpression()), !dbg !1391
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1352, metadata !DIExpression()), !dbg !1392
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1393, metadata !DIExpression()), !dbg !1402
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1403, metadata !DIExpression()), !dbg !1409
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1328, metadata !DIExpression()), !dbg !1411
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1412, metadata !DIExpression()), !dbg !1418
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1427, metadata !DIExpression()), !dbg !1430
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1432, metadata !DIExpression()), !dbg !1438
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1328, metadata !DIExpression()), !dbg !1411
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1427, metadata !DIExpression()), !dbg !1430
  store ptr %b, ptr %self, align 8, !dbg !1440
  %self1 = load ptr, ptr %self, align 8, !dbg !1390, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1390
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1403, metadata !DIExpression()), !dbg !1409
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1441, metadata !DIExpression()), !dbg !1444
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1446
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1425, metadata !DIExpression()), !dbg !1447
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1448, metadata !DIExpression()), !dbg !1454
  store ptr %self1, ptr %leaked, align 8, !dbg !1456
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1457, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1458
  %_0 = load ptr, ptr %_2, align 8, !dbg !1342, !noundef !23
  ret ptr %_0, !dbg !1459
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h927116e7044e701dE"(ptr align 8 %b) unnamed_addr #2 !dbg !1460 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<alloc::string::String>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<alloc::string::String>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1465, metadata !DIExpression()), !dbg !1467
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1468, metadata !DIExpression()), !dbg !1489
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1491, metadata !DIExpression()), !dbg !1502
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1504, metadata !DIExpression()), !dbg !1507
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1509, metadata !DIExpression()), !dbg !1515
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1517, metadata !DIExpression()), !dbg !1528
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1488, metadata !DIExpression()), !dbg !1530
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1500, metadata !DIExpression()), !dbg !1531
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1532, metadata !DIExpression()), !dbg !1540
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1541, metadata !DIExpression()), !dbg !1547
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1477, metadata !DIExpression()), !dbg !1549
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1550, metadata !DIExpression()), !dbg !1555
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1563, metadata !DIExpression()), !dbg !1566
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1568, metadata !DIExpression()), !dbg !1574
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1477, metadata !DIExpression()), !dbg !1549
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1563, metadata !DIExpression()), !dbg !1566
  store ptr %b, ptr %self, align 8, !dbg !1576
  %self1 = load ptr, ptr %self, align 8, !dbg !1529, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1529
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1541, metadata !DIExpression()), !dbg !1547
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1577, metadata !DIExpression()), !dbg !1580
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1582
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1561, metadata !DIExpression()), !dbg !1583
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1584, metadata !DIExpression()), !dbg !1589
  store ptr %self1, ptr %leaked, align 8, !dbg !1591
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1592, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1593
  %_0 = load ptr, ptr %_2, align 8, !dbg !1490, !noundef !23
  ret ptr %_0, !dbg !1594
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hacb763ecc805f099E"(ptr align 4 %b) unnamed_addr #2 !dbg !1595 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1601, metadata !DIExpression()), !dbg !1604
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1605, metadata !DIExpression()), !dbg !1627
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1629, metadata !DIExpression()), !dbg !1640
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1642, metadata !DIExpression()), !dbg !1645
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1647, metadata !DIExpression()), !dbg !1653
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1655, metadata !DIExpression()), !dbg !1666
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1626, metadata !DIExpression()), !dbg !1668
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1638, metadata !DIExpression()), !dbg !1669
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1670, metadata !DIExpression()), !dbg !1678
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1679, metadata !DIExpression()), !dbg !1685
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1614, metadata !DIExpression()), !dbg !1687
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1688, metadata !DIExpression()), !dbg !1693
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1701, metadata !DIExpression()), !dbg !1704
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1706, metadata !DIExpression()), !dbg !1712
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1614, metadata !DIExpression()), !dbg !1687
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1701, metadata !DIExpression()), !dbg !1704
  store ptr %b, ptr %self, align 8, !dbg !1714
  %self1 = load ptr, ptr %self, align 8, !dbg !1667, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1667
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1679, metadata !DIExpression()), !dbg !1685
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1715, metadata !DIExpression()), !dbg !1718
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1720
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1699, metadata !DIExpression()), !dbg !1721
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1722, metadata !DIExpression()), !dbg !1727
  store ptr %self1, ptr %leaked, align 8, !dbg !1729
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1730, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1731
  %_0 = load ptr, ptr %_2, align 8, !dbg !1628, !noundef !23
  ret ptr %_0, !dbg !1732
}

; Function Attrs: nonlazybind uwtable
define internal { ptr, i64 } @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17hc30bccb32d5a321cE"(i64 %capacity, i1 zeroext %0) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1733 {
start:
  %ptr.dbg.spill3 = alloca ptr, align 8
  %addr.dbg.spill = alloca i64, align 8
  %ptr.dbg.spill2 = alloca ptr, align 8
  %ptr.dbg.spill1 = alloca ptr, align 8
  %ptr.dbg.spill = alloca { ptr, i64 }, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %1 = alloca { ptr, i32 }, align 8
  %align.dbg.spill = alloca i64, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %capacity.dbg.spill = alloca i64, align 8
  %_43 = alloca ptr, align 8
  %_28 = alloca ptr, align 8
  %_27 = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_22 = alloca ptr, align 8
  %result = alloca { ptr, i64 }, align 8
  %_11 = alloca { i64, i64 }, align 8
  %_7 = alloca { i64, i64 }, align 8
  %_4 = alloca i8, align 1
  %_0 = alloca { ptr, i64 }, align 8
  %alloc = alloca %"alloc::alloc::Global", align 1
  %init = alloca i8, align 1
  %2 = zext i1 %0 to i8
  store i8 %2, ptr %init, align 1
  store i64 %capacity, ptr %capacity.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !1738, metadata !DIExpression()), !dbg !1751
  call void @llvm.dbg.declare(metadata ptr %capacity.dbg.spill, metadata !1752, metadata !DIExpression()), !dbg !1758
  call void @llvm.dbg.declare(metadata ptr %init, metadata !1739, metadata !DIExpression()), !dbg !1760
  call void @llvm.dbg.declare(metadata ptr %alloc, metadata !1740, metadata !DIExpression()), !dbg !1761
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1762, metadata !DIExpression()), !dbg !1768
  call void @llvm.dbg.declare(metadata ptr %result, metadata !1745, metadata !DIExpression()), !dbg !1770
  call void @llvm.dbg.declare(metadata ptr %self, metadata !1771, metadata !DIExpression()), !dbg !1774
  br i1 false, label %bb1, label %bb2, !dbg !1776

bb2:                                              ; preds = %start
  %_5 = icmp eq i64 %capacity, 0, !dbg !1777
  %3 = zext i1 %_5 to i8, !dbg !1776
  store i8 %3, ptr %_4, align 1, !dbg !1776
  br label %bb3, !dbg !1776

bb1:                                              ; preds = %start
  store i8 1, ptr %_4, align 1, !dbg !1776
  br label %bb3, !dbg !1776

bb3:                                              ; preds = %bb1, %bb2
  %4 = load i8, ptr %_4, align 1, !dbg !1776, !range !460, !noundef !23
  %5 = trunc i8 %4 to i1, !dbg !1776
  br i1 %5, label %bb4, label %bb5, !dbg !1776

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !1778
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1789, metadata !DIExpression()), !dbg !1792
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1794, metadata !DIExpression()), !dbg !1798
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1801, metadata !DIExpression()), !dbg !1805
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1807, metadata !DIExpression()), !dbg !1811
  %6 = invoke { i64, i64 } @_ZN4core5alloc6layout6Layout5array5inner17h2cb49581a07bf698E(i64 1, i64 1, i64 %capacity)
          to label %bb22 unwind label %cleanup, !dbg !1813

bb4:                                              ; preds = %bb3
  store i64 1, ptr %addr.dbg.spill, align 8, !dbg !1814
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !1830, metadata !DIExpression()), !dbg !1833
  store ptr inttoptr (i64 1 to ptr), ptr %ptr.dbg.spill3, align 8, !dbg !1835
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1822, metadata !DIExpression()), !dbg !1836
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1837, metadata !DIExpression()), !dbg !1840
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1842, metadata !DIExpression()), !dbg !1846
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1849, metadata !DIExpression()), !dbg !1852
  store ptr inttoptr (i64 1 to ptr), ptr %_28, align 8, !dbg !1854
  %7 = load ptr, ptr %_28, align 8, !dbg !1855, !nonnull !23, !noundef !23
  store ptr %7, ptr %_27, align 8, !dbg !1855
  %8 = load ptr, ptr %_27, align 8, !dbg !1856, !nonnull !23, !noundef !23
  store ptr %8, ptr %_0, align 8, !dbg !1856
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1856
  store i64 0, ptr %9, align 8, !dbg !1856
  br label %bb18, !dbg !1857

bb21:                                             ; preds = %cleanup
  br i1 true, label %bb20, label %bb19, !dbg !1858

cleanup:                                          ; preds = %bb16, %bb11, %bb12, %bb9, %bb6, %bb5
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  %12 = extractvalue { ptr, i32 } %10, 1
  %13 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %11, ptr %13, align 8
  %14 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %12, ptr %14, align 8
  br label %bb21

bb22:                                             ; preds = %bb5
  store { i64, i64 } %6, ptr %_7, align 8, !dbg !1813
  %15 = load i64, ptr %_7, align 8, !dbg !1759, !range !521, !noundef !23
  %16 = icmp eq i64 %15, 0, !dbg !1759
  %_8 = select i1 %16, i64 1, i64 0, !dbg !1759
  %17 = icmp eq i64 %_8, 0, !dbg !1859
  br i1 %17, label %bb8, label %bb6, !dbg !1859

bb8:                                              ; preds = %bb22
  %18 = getelementptr inbounds { i64, i64 }, ptr %_7, i32 0, i32 0, !dbg !1860
  %layout.0 = load i64, ptr %18, align 8, !dbg !1860, !range !457, !noundef !23
  %19 = getelementptr inbounds { i64, i64 }, ptr %_7, i32 0, i32 1, !dbg !1860
  %layout.1 = load i64, ptr %19, align 8, !dbg !1860, !noundef !23
  %20 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !1860
  store i64 %layout.0, ptr %20, align 8, !dbg !1860
  %21 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !1860
  store i64 %layout.1, ptr %21, align 8, !dbg !1860
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1741, metadata !DIExpression()), !dbg !1861
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1743, metadata !DIExpression()), !dbg !1862
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !1860
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1863, metadata !DIExpression()), !dbg !1866
  store i64 -9223372036854775807, ptr %_11, align 8, !dbg !1868
  %22 = load i64, ptr %_11, align 8, !dbg !1905, !range !1906, !noundef !23
  %23 = icmp eq i64 %22, -9223372036854775807, !dbg !1905
  %_13 = select i1 %23, i64 0, i64 1, !dbg !1905
  %24 = icmp eq i64 %_13, 0, !dbg !1907
  br i1 %24, label %bb10, label %bb9, !dbg !1907

bb6:                                              ; preds = %bb22
  invoke void @_ZN5alloc7raw_vec17capacity_overflow17h14324dd49d6518cfE() #17
          to label %unreachable unwind label %cleanup, !dbg !1908

bb10:                                             ; preds = %bb8
  %25 = load i8, ptr %init, align 1, !dbg !1909, !range !460, !noundef !23
  %26 = trunc i8 %25 to i1, !dbg !1909
  %_16 = zext i1 %26 to i64, !dbg !1909
  %27 = icmp eq i64 %_16, 0, !dbg !1910
  br i1 %27, label %bb12, label %bb11, !dbg !1910

bb9:                                              ; preds = %bb8
  invoke void @_ZN5alloc7raw_vec17capacity_overflow17h14324dd49d6518cfE() #17
          to label %unreachable unwind label %cleanup, !dbg !1911

bb12:                                             ; preds = %bb10
  %28 = invoke { ptr, i64 } @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hfcff78bf6dd0888dE"(ptr align 1 %alloc, i64 %layout.0, i64 %layout.1)
          to label %bb13 unwind label %cleanup, !dbg !1912

bb11:                                             ; preds = %bb10
  %29 = invoke { ptr, i64 } @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$15allocate_zeroed17hb2be106c8e14ecb3E"(ptr align 1 %alloc, i64 %layout.0, i64 %layout.1)
          to label %bb14 unwind label %cleanup, !dbg !1913

bb13:                                             ; preds = %bb12
  store { ptr, i64 } %28, ptr %result, align 8, !dbg !1912
  br label %bb15, !dbg !1914

bb15:                                             ; preds = %bb14, %bb13
  %30 = load ptr, ptr %result, align 8, !dbg !1915, !noundef !23
  %31 = ptrtoint ptr %30 to i64, !dbg !1915
  %32 = icmp eq i64 %31, 0, !dbg !1915
  %_19 = select i1 %32, i64 1, i64 0, !dbg !1915
  %33 = icmp eq i64 %_19, 0, !dbg !1916
  br i1 %33, label %bb17, label %bb16, !dbg !1916

bb14:                                             ; preds = %bb11
  store { ptr, i64 } %29, ptr %result, align 8, !dbg !1913
  br label %bb15, !dbg !1917

bb17:                                             ; preds = %bb15
  %34 = getelementptr inbounds { ptr, i64 }, ptr %result, i32 0, i32 0, !dbg !1918
  %ptr.0 = load ptr, ptr %34, align 8, !dbg !1918, !nonnull !23, !noundef !23
  %35 = getelementptr inbounds { ptr, i64 }, ptr %result, i32 0, i32 1, !dbg !1918
  %ptr.1 = load i64, ptr %35, align 8, !dbg !1918, !noundef !23
  %36 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !1918
  store ptr %ptr.0, ptr %36, align 8, !dbg !1918
  %37 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !1918
  store i64 %ptr.1, ptr %37, align 8, !dbg !1918
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1747, metadata !DIExpression()), !dbg !1919
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1749, metadata !DIExpression()), !dbg !1920
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1921, metadata !DIExpression()), !dbg !1927
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1929, metadata !DIExpression()), !dbg !1932
  store ptr %ptr.0, ptr %ptr.dbg.spill1, align 8, !dbg !1934
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1935, metadata !DIExpression()), !dbg !1938
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1940, metadata !DIExpression()), !dbg !1944
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1947, metadata !DIExpression()), !dbg !1950
  store ptr %ptr.0, ptr %self, align 8, !dbg !1952
  %_42 = load ptr, ptr %self, align 8, !dbg !1953, !noundef !23
  store ptr %_42, ptr %ptr.dbg.spill2, align 8, !dbg !1953
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !1954, metadata !DIExpression()), !dbg !1960
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !1962, metadata !DIExpression()), !dbg !1965
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !1967, metadata !DIExpression()), !dbg !1971
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !1974, metadata !DIExpression()), !dbg !1977
  store ptr %_42, ptr %_43, align 8, !dbg !1979
  %38 = load ptr, ptr %_43, align 8, !dbg !1980, !nonnull !23, !noundef !23
  store ptr %38, ptr %_22, align 8, !dbg !1980
  %39 = load ptr, ptr %_22, align 8, !dbg !1981, !nonnull !23, !noundef !23
  store ptr %39, ptr %_0, align 8, !dbg !1981
  %40 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1981
  store i64 %capacity, ptr %40, align 8, !dbg !1981
  br label %bb18, !dbg !1857

bb16:                                             ; preds = %bb15
  invoke void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %layout.0, i64 %layout.1) #17
          to label %unreachable unwind label %cleanup, !dbg !1982

bb18:                                             ; preds = %bb17, %bb4
  %41 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !1983
  %42 = load ptr, ptr %41, align 8, !dbg !1983, !nonnull !23, !noundef !23
  %43 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !1983
  %44 = load i64, ptr %43, align 8, !dbg !1983, !noundef !23
  %45 = insertvalue { ptr, i64 } poison, ptr %42, 0, !dbg !1983
  %46 = insertvalue { ptr, i64 } %45, i64 %44, 1, !dbg !1983
  ret { ptr, i64 } %46, !dbg !1983

unreachable:                                      ; preds = %bb16, %bb9, %bb6
  unreachable

bb7:                                              ; No predecessors!
  unreachable, !dbg !1759

bb19:                                             ; preds = %bb20, %bb21
  %47 = load ptr, ptr %1, align 8, !dbg !1984, !noundef !23
  %48 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !1984
  %49 = load i32, ptr %48, align 8, !dbg !1984, !noundef !23
  %50 = insertvalue { ptr, i32 } poison, ptr %47, 0, !dbg !1984
  %51 = insertvalue { ptr, i32 } %50, i32 %49, 1, !dbg !1984
  resume { ptr, i32 } %51, !dbg !1984

bb20:                                             ; preds = %bb21
  br label %bb19, !dbg !1858
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h4ecf94fbd19ead9cE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_0, ptr align 8 %self) unnamed_addr #1 !dbg !1985 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2007, metadata !DIExpression()), !dbg !2014
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !2012, metadata !DIExpression()), !dbg !2015
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !2016, metadata !DIExpression()), !dbg !2019
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !2028, metadata !DIExpression()), !dbg !2037
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !2039, metadata !DIExpression()), !dbg !2043
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !2045, metadata !DIExpression()), !dbg !2048
  call void @llvm.dbg.declare(metadata ptr %self2, metadata !2050, metadata !DIExpression()), !dbg !2053
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2045, metadata !DIExpression()), !dbg !2048
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2028, metadata !DIExpression()), !dbg !2037
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill4, metadata !2039, metadata !DIExpression()), !dbg !2043
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill5, metadata !2026, metadata !DIExpression()), !dbg !2055
  br i1 false, label %bb1, label %bb2, !dbg !2056

bb2:                                              ; preds = %start
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !2057
  %_4 = load i64, ptr %0, align 8, !dbg !2057, !noundef !23
  %_3 = icmp eq i64 %_4, 0, !dbg !2057
  %1 = zext i1 %_3 to i8, !dbg !2056
  store i8 %1, ptr %_2, align 1, !dbg !2056
  br label %bb3, !dbg !2056

bb1:                                              ; preds = %start
  store i8 1, ptr %_2, align 1, !dbg !2056
  br label %bb3, !dbg !2056

bb3:                                              ; preds = %bb1, %bb2
  %2 = load i8, ptr %_2, align 1, !dbg !2056, !range !460, !noundef !23
  %3 = trunc i8 %2 to i1, !dbg !2056
  br i1 %3, label %bb4, label %bb5, !dbg !2056

bb5:                                              ; preds = %bb3
  store i64 1, ptr %align.dbg.spill, align 8, !dbg !2058
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2008, metadata !DIExpression()), !dbg !2061
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2062, metadata !DIExpression()), !dbg !2066
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2068, metadata !DIExpression()), !dbg !2071
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2073, metadata !DIExpression()), !dbg !2077
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2080, metadata !DIExpression()), !dbg !2084
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !2086, metadata !DIExpression()), !dbg !2090
  store i64 1, ptr %self.dbg.spill6, align 8, !dbg !2092
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill6, metadata !2095, metadata !DIExpression()), !dbg !2102
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self, i32 0, i32 1, !dbg !2104
  %rhs = load i64, ptr %4, align 8, !dbg !2104, !noundef !23
  store i64 %rhs, ptr %rhs.dbg.spill, align 8, !dbg !2104
  call void @llvm.dbg.declare(metadata ptr %rhs.dbg.spill, metadata !2101, metadata !DIExpression()), !dbg !2102
  %size = mul nuw i64 1, %rhs, !dbg !2102
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !2102
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !2010, metadata !DIExpression()), !dbg !2105
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !2065, metadata !DIExpression()), !dbg !2106
  %5 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !2107
  store i64 %size, ptr %5, align 8, !dbg !2107
  store i64 1, ptr %layout, align 8, !dbg !2107
  %self7 = load ptr, ptr %self, align 8, !dbg !2108, !nonnull !23, !noundef !23
  store ptr %self7, ptr %self.dbg.spill8, align 8, !dbg !2108
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !2026, metadata !DIExpression()), !dbg !2055
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !2109, metadata !DIExpression()), !dbg !2115
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !2117, metadata !DIExpression()), !dbg !2120
  store ptr %self7, ptr %ptr.dbg.spill, align 8, !dbg !2122
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2123, metadata !DIExpression()), !dbg !2126
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2128, metadata !DIExpression()), !dbg !2132
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2135, metadata !DIExpression()), !dbg !2138
  store ptr %self7, ptr %self1, align 8, !dbg !2140
  %_20 = load ptr, ptr %self1, align 8, !dbg !2141, !noundef !23
  store ptr %_20, ptr %ptr.dbg.spill9, align 8, !dbg !2141
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !2142, metadata !DIExpression()), !dbg !2145
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !2147, metadata !DIExpression()), !dbg !2150
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !2152, metadata !DIExpression()), !dbg !2156
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !2159, metadata !DIExpression()), !dbg !2162
  store ptr %_20, ptr %self2, align 8, !dbg !2164
  %_25 = load ptr, ptr %self2, align 8, !dbg !2165, !noundef !23
  store ptr %_25, ptr %ptr.dbg.spill10, align 8, !dbg !2165
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !2166, metadata !DIExpression()), !dbg !2169
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !2171, metadata !DIExpression()), !dbg !2175
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill10, metadata !2178, metadata !DIExpression()), !dbg !2181
  store ptr %_25, ptr %_11, align 8, !dbg !2183
  %6 = load ptr, ptr %_11, align 8, !dbg !2184, !nonnull !23, !noundef !23
  store ptr %6, ptr %_10, align 8, !dbg !2184
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !2184
  %8 = load i64, ptr %7, align 8, !dbg !2184, !range !457, !noundef !23
  %9 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !2184
  %10 = load i64, ptr %9, align 8, !dbg !2184, !noundef !23
  %11 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_10, i32 0, i32 1, !dbg !2184
  %12 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 0, !dbg !2184
  store i64 %8, ptr %12, align 8, !dbg !2184
  %13 = getelementptr inbounds { i64, i64 }, ptr %11, i32 0, i32 1, !dbg !2184
  store i64 %10, ptr %13, align 8, !dbg !2184
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_0, ptr align 8 %_10, i64 24, i1 false), !dbg !2185
  br label %bb6, !dbg !2186

bb4:                                              ; preds = %bb3
  %14 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_0, i32 0, i32 1, !dbg !2187
  store i64 0, ptr %14, align 8, !dbg !2187
  br label %bb6, !dbg !2186

bb6:                                              ; preds = %bb4, %bb5
  ret void, !dbg !2188
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hd8d6c02d561daf60E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !2189 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2193, metadata !DIExpression()), !dbg !2196
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2194, metadata !DIExpression()), !dbg !2197
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2198, metadata !DIExpression()), !dbg !2201
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2195, metadata !DIExpression()), !dbg !2203
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2204, metadata !DIExpression()), !dbg !2207
  %2 = icmp eq i64 %layout.1, 0, !dbg !2209
  br i1 %2, label %bb2, label %bb1, !dbg !2209

bb2:                                              ; preds = %start
  br label %bb3, !dbg !2210

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !2211
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !2212, metadata !DIExpression()), !dbg !2218
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !2220
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !2217, metadata !DIExpression()), !dbg !2221
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !2220
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !2222, metadata !DIExpression()), !dbg !2225
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !2220
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !2227, metadata !DIExpression()), !dbg !2230
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !2220
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !2217, metadata !DIExpression()), !dbg !2221
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !2220
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !2222, metadata !DIExpression()), !dbg !2225
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !2220
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !2227, metadata !DIExpression()), !dbg !2230
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !2232, metadata !DIExpression()), !dbg !2235
  store i64 %layout.0, ptr %_8, align 8, !dbg !2237
  %_9 = load i64, ptr %_8, align 8, !dbg !2237, !range !457, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !2237
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !2237
  %_12 = and i1 %_10, %_11, !dbg !2237
  call void @llvm.assume(i1 %_12), !dbg !2237
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #18, !dbg !2238
  br label %bb3, !dbg !2210

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !2239
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$15allocate_zeroed17hb2be106c8e14ecb3E"(ptr align 1 %self, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !2240 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2242, metadata !DIExpression()), !dbg !2244
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2243, metadata !DIExpression()), !dbg !2245
  %2 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext true), !dbg !2246
  %_0.0 = extractvalue { ptr, i64 } %2, 0, !dbg !2246
  %_0.1 = extractvalue { ptr, i64 } %2, 1, !dbg !2246
  %3 = insertvalue { ptr, i64 } poison, ptr %_0.0, 0, !dbg !2247
  %4 = insertvalue { ptr, i64 } %3, i64 %_0.1, 1, !dbg !2247
  ret { ptr, i64 } %4, !dbg !2247
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hfcff78bf6dd0888dE"(ptr align 1 %self, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !2248 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2250, metadata !DIExpression()), !dbg !2252
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2251, metadata !DIExpression()), !dbg !2253
  %2 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext false), !dbg !2254
  %_0.0 = extractvalue { ptr, i64 } %2, 0, !dbg !2254
  %_0.1 = extractvalue { ptr, i64 } %2, 1, !dbg !2254
  %3 = insertvalue { ptr, i64 } poison, ptr %_0.0, 0, !dbg !2255
  %4 = insertvalue { ptr, i64 } %3, i64 %_0.1, 1, !dbg !2255
  ret { ptr, i64 } %4, !dbg !2255
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b1122a20cf80cfeE"(ptr align 8 %self) unnamed_addr #1 !dbg !2256 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2261, metadata !DIExpression()), !dbg !2262
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2263, metadata !DIExpression()), !dbg !2266
  %0 = load ptr, ptr %self.dbg.spill, align 8, !nonnull !23, !align !2268, !noundef !23
  store ptr %0, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !2269, metadata !DIExpression()), !dbg !2272
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !2274, metadata !DIExpression()), !dbg !2277
  %self2 = load ptr, ptr %self, align 8, !dbg !2279, !nonnull !23, !noundef !23
  store ptr %self2, ptr %self.dbg.spill3, align 8, !dbg !2279
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2274, metadata !DIExpression()), !dbg !2277
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill3, metadata !2280, metadata !DIExpression()), !dbg !2283
  store ptr %self2, ptr %data.dbg.spill, align 8, !dbg !2285
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2286, metadata !DIExpression()), !dbg !2290
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !2292, metadata !DIExpression()), !dbg !2295
  %1 = getelementptr inbounds %"alloc::vec::Vec<u8>", ptr %self, i32 0, i32 1, !dbg !2297
  %len = load i64, ptr %1, align 8, !dbg !2297, !noundef !23
  store i64 %len, ptr %len.dbg.spill, align 8, !dbg !2297
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2289, metadata !DIExpression()), !dbg !2298
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !2299, metadata !DIExpression()), !dbg !2303
  store ptr %self2, ptr %data_address.dbg.spill, align 8, !dbg !2305
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !2302, metadata !DIExpression()), !dbg !2306
  store ptr %self2, ptr %_10, align 8, !dbg !2307
  %2 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2307
  store i64 %len, ptr %2, align 8, !dbg !2307
  %3 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 0, !dbg !2308
  %4 = load ptr, ptr %3, align 8, !dbg !2308, !noundef !23
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_10, i32 0, i32 1, !dbg !2308
  %6 = load i64, ptr %5, align 8, !dbg !2308, !noundef !23
  %7 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2308
  store ptr %4, ptr %7, align 8, !dbg !2308
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2308
  store i64 %6, ptr %8, align 8, !dbg !2308
  %9 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 0, !dbg !2308
  %_2.0 = load ptr, ptr %9, align 8, !dbg !2308, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_9, i32 0, i32 1, !dbg !2308
  %_2.1 = load i64, ptr %10, align 8, !dbg !2308, !noundef !23
  ret void, !dbg !2309
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hfae9455050e23a84E"(ptr align 8 %self) unnamed_addr #1 !dbg !2310 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %_2 = alloca %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !2316, metadata !DIExpression()), !dbg !2320
  call void @"_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h4ecf94fbd19ead9cE"(ptr sret(%"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>") align 8 %_2, ptr align 8 %self), !dbg !2321
  %0 = getelementptr inbounds %"core::option::Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", ptr %_2, i32 0, i32 1, !dbg !2322
  %1 = load i64, ptr %0, align 8, !dbg !2322, !range !521, !noundef !23
  %2 = icmp eq i64 %1, 0, !dbg !2322
  %_4 = select i1 %2, i64 0, i64 1, !dbg !2322
  %3 = icmp eq i64 %_4, 1, !dbg !2322
  br i1 %3, label %bb2, label %bb4, !dbg !2322

bb2:                                              ; preds = %start
  %ptr = load ptr, ptr %_2, align 8, !dbg !2323, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !2323
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !2317, metadata !DIExpression()), !dbg !2323
  %4 = getelementptr inbounds { ptr, { i64, i64 } }, ptr %_2, i32 0, i32 1, !dbg !2324
  %5 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 0, !dbg !2324
  %layout.0 = load i64, ptr %5, align 8, !dbg !2324, !range !457, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %4, i32 0, i32 1, !dbg !2324
  %layout.1 = load i64, ptr %6, align 8, !dbg !2324, !noundef !23
  %7 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !2324
  store i64 %layout.0, ptr %7, align 8, !dbg !2324
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !2324
  store i64 %layout.1, ptr %8, align 8, !dbg !2324
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !2319, metadata !DIExpression()), !dbg !2324
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hd8d6c02d561daf60E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1), !dbg !2325
  br label %bb4, !dbg !2326

bb4:                                              ; preds = %bb2, %start
  ret void, !dbg !2327
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN10warning_UB4main17h6525b71e3686b204E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !2328 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i5 = alloca i8, align 1
  %1 = alloca { ptr, i32 }, align 8, !dbg !2347
  %2 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i32, align 4
  %raw.dbg.spill2 = alloca ptr, align 8
  %c.dbg.spill = alloca ptr, align 8
  %raw.dbg.spill1 = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %raw.dbg.spill = alloca ptr, align 8
  %a.dbg.spill = alloca ptr, align 8
  %_12 = alloca %"alloc::string::String", align 8
  store i8 1, ptr %x.dbg.spill.i5, align 1
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i5, metadata !2355, metadata !DIExpression()), !dbg !2360
  %_4.i6 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE(i64 1, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E.exit" unwind label %cleanup.i7, !dbg !2362

cleanup.i7:                                       ; preds = %start
  %3 = landingpad { ptr, i32 }
          cleanup
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  store ptr %4, ptr %0, align 8
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %5, ptr %6, align 8
  %7 = load ptr, ptr %0, align 8, !dbg !2363, !noundef !23
  %8 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !2363
  %9 = load i32, ptr %8, align 8, !dbg !2363, !noundef !23
  %10 = insertvalue { ptr, i32 } poison, ptr %7, 0, !dbg !2363
  %11 = insertvalue { ptr, i32 } %10, i32 %9, 1, !dbg !2363
  resume { ptr, i32 } %11, !dbg !2363

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E.exit": ; preds = %start
  store i8 1, ptr %_4.i6, align 1, !dbg !2364
  store ptr %_4.i6, ptr %a.dbg.spill, align 8, !dbg !2365
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !2332, metadata !DIExpression()), !dbg !2366
  %_3 = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h4a0949f76c9ea37fE"(ptr align 1 %_4.i6), !dbg !2367
  store ptr %_3, ptr %raw.dbg.spill, align 8, !dbg !2367
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !2334, metadata !DIExpression()), !dbg !2368
  call void @free_bool(ptr %_3), !dbg !2369
  store i32 31, ptr %x.dbg.spill.i, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !2370, metadata !DIExpression()), !dbg !2375
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h921b5f13810320d1E.exit" unwind label %cleanup.i, !dbg !2377

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E.exit"
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  store ptr %13, ptr %2, align 8
  %15 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %14, ptr %15, align 8
  %16 = load ptr, ptr %2, align 8, !dbg !2378, !noundef !23
  %17 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !2378
  %18 = load i32, ptr %17, align 8, !dbg !2378, !noundef !23
  %19 = insertvalue { ptr, i32 } poison, ptr %16, 0, !dbg !2378
  %20 = insertvalue { ptr, i32 } %19, i32 %18, 1, !dbg !2378
  resume { ptr, i32 } %20, !dbg !2378

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h921b5f13810320d1E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E.exit"
  store i32 31, ptr %_4.i, align 4, !dbg !2379
  store ptr %_4.i, ptr %b.dbg.spill, align 8, !dbg !2380
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !2337, metadata !DIExpression()), !dbg !2381
  %raw = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hacb763ecc805f099E"(ptr align 4 %_4.i), !dbg !2382
  store ptr %raw, ptr %raw.dbg.spill1, align 8, !dbg !2382
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill1, metadata !2339, metadata !DIExpression()), !dbg !2383
  call void @free_int(ptr %raw), !dbg !2384
  call void @"_ZN47_$LT$str$u20$as$u20$alloc..string..ToString$GT$9to_string17h53f83027cf30d047E"(ptr sret(%"alloc::string::String") align 8 %_12, ptr align 1 @alloc_ec1d98d8578a75e8f6c395cc733e5023, i64 4), !dbg !2385
  call void @llvm.dbg.declare(metadata ptr %_12, metadata !2353, metadata !DIExpression()), !dbg !2347
  %_4.i3 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE(i64 24, i64 8)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9c2720b9afdef102E.exit" unwind label %cleanup.i4, !dbg !2386

cleanup.i4:                                       ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h921b5f13810320d1E.exit"
  %21 = landingpad { ptr, i32 }
          cleanup
  %22 = extractvalue { ptr, i32 } %21, 0
  %23 = extractvalue { ptr, i32 } %21, 1
  store ptr %22, ptr %1, align 8
  %24 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %23, ptr %24, align 8
  invoke void @"_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17hd851b1be021dca18E"(ptr align 8 %_12) #15
          to label %bb3.i unwind label %terminate.i, !dbg !2387

terminate.i:                                      ; preds = %cleanup.i4
  %25 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %26 = extractvalue { ptr, i32 } %25, 0
  %27 = extractvalue { ptr, i32 } %25, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #16, !dbg !2388
  unreachable, !dbg !2388

bb3.i:                                            ; preds = %cleanup.i4
  %28 = load ptr, ptr %1, align 8, !dbg !2388, !noundef !23
  %29 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !2388
  %30 = load i32, ptr %29, align 8, !dbg !2388, !noundef !23
  %31 = insertvalue { ptr, i32 } poison, ptr %28, 0, !dbg !2388
  %32 = insertvalue { ptr, i32 } %31, i32 %30, 1, !dbg !2388
  resume { ptr, i32 } %32, !dbg !2388

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9c2720b9afdef102E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h921b5f13810320d1E.exit"
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_4.i3, ptr align 8 %_12, i64 24, i1 false), !dbg !2389
  store ptr %_4.i3, ptr %c.dbg.spill, align 8, !dbg !2390
  call void @llvm.dbg.declare(metadata ptr %c.dbg.spill, metadata !2341, metadata !DIExpression()), !dbg !2391
  %_15 = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h927116e7044e701dE"(ptr align 8 %_4.i3), !dbg !2392
  store ptr %_15, ptr %raw.dbg.spill2, align 8, !dbg !2392
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill2, metadata !2343, metadata !DIExpression()), !dbg !2393
  call void @free_str(ptr %_15), !dbg !2394
  ret void, !dbg !2395
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #6

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #7

; Function Attrs: cold noinline noreturn nonlazybind uwtable
declare void @_ZN4core9panicking5panic17h5977d9ec1ea21d91E(ptr align 1, i64, ptr align 8) unnamed_addr #8

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #9

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #10

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #11

; Function Attrs: noreturn nonlazybind uwtable
declare void @_ZN5alloc7raw_vec17capacity_overflow17h14324dd49d6518cfE() unnamed_addr #12

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #13

; Function Attrs: nonlazybind uwtable
declare void @free_bool(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free_int(ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free_str(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #14 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17ha3b1f546aabf1fcfE(ptr @_ZN10warning_UB4main17h6525b71e3686b204E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #7 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #8 = { cold noinline noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #12 = { noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #13 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #14 = { nonlazybind "target-cpu"="x86-64" }
attributes #15 = { noinline }
attributes #16 = { noinline noreturn nounwind }
attributes #17 = { noreturn }
attributes #18 = { nounwind }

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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !115, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/2ei3pc5mav0uxkmm", directory: "/tmp/project")
!32 = !{!33, !103, !110}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !34, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagEnumClass, elements: !38)
!34 = !DINamespace(name: "alignment", scope: !35)
!35 = !DINamespace(name: "ptr", scope: !36)
!36 = !DINamespace(name: "core", scope: null)
!37 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!38 = !{!39, !40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102}
!39 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!40 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!41 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!103 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AllocInit", scope: !104, file: !2, baseType: !106, size: 8, align: 8, flags: DIFlagEnumClass, elements: !107)
!104 = !DINamespace(name: "raw_vec", scope: !105)
!105 = !DINamespace(name: "alloc", scope: null)
!106 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!107 = !{!108, !109}
!108 = !DIEnumerator(name: "Uninitialized", value: 0, isUnsigned: true)
!109 = !DIEnumerator(name: "Zeroed", value: 1, isUnsigned: true)
!110 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !111, file: !2, baseType: !106, size: 8, align: 8, flags: DIFlagEnumClass, elements: !112)
!111 = !DINamespace(name: "ffi", scope: !36)
!112 = !{!113, !114}
!113 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!114 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!115 = !{!0}
!116 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he93c0a3c327e68d5E", scope: !118, file: !117, line: 131, type: !120, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !126, retainedNodes: !122)
!117 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!118 = !DINamespace(name: "backtrace", scope: !119)
!119 = !DINamespace(name: "sys_common", scope: !17)
!120 = !DISubroutineType(types: !121)
!121 = !{null, !20}
!122 = !{!123, !124}
!123 = !DILocalVariable(name: "f", arg: 1, scope: !116, file: !117, line: 131, type: !20)
!124 = !DILocalVariable(name: "result", scope: !125, file: !117, line: 135, type: !7, align: 1)
!125 = distinct !DILexicalBlock(scope: !116, file: !117, line: 135, column: 5)
!126 = !{!127, !128}
!127 = !DITemplateTypeParameter(name: "F", type: !20)
!128 = !DITemplateTypeParameter(name: "T", type: !7)
!129 = !DILocalVariable(name: "dummy", scope: !130, file: !131, line: 292, type: !7, align: 1)
!130 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hc3c0ae57f39bba9eE", scope: !132, file: !131, line: 292, type: !133, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !136, retainedNodes: !135)
!131 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!132 = !DINamespace(name: "hint", scope: !36)
!133 = !DISubroutineType(types: !134)
!134 = !{null, !7}
!135 = !{!129}
!136 = !{!128}
!137 = !DILocation(line: 292, column: 27, scope: !130, inlinedAt: !138)
!138 = !DILocation(line: 138, column: 5, scope: !125)
!139 = !DILocation(line: 131, column: 43, scope: !116)
!140 = !DILocation(line: 135, column: 9, scope: !125)
!141 = !DILocation(line: 135, column: 18, scope: !116)
!142 = !DILocation(line: 293, column: 5, scope: !130, inlinedAt: !138)
!143 = !{i32 2408623}
!144 = !DILocation(line: 141, column: 2, scope: !116)
!145 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17ha3b1f546aabf1fcfE", scope: !16, file: !146, line: 159, type: !147, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !136, retainedNodes: !152)
!146 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!147 = !DISubroutineType(types: !148)
!148 = !{!149, !20, !149, !150, !106}
!149 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!150 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !151, size: 64, align: 64, dwarfAddressSpace: 0)
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !106, size: 64, align: 64, dwarfAddressSpace: 0)
!152 = !{!153, !154, !155, !156, !157}
!153 = !DILocalVariable(name: "main", arg: 1, scope: !145, file: !146, line: 160, type: !20)
!154 = !DILocalVariable(name: "argc", arg: 2, scope: !145, file: !146, line: 161, type: !149)
!155 = !DILocalVariable(name: "argv", arg: 3, scope: !145, file: !146, line: 162, type: !150)
!156 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !145, file: !146, line: 163, type: !106)
!157 = !DILocalVariable(name: "v", scope: !158, file: !146, line: 165, type: !149, align: 8)
!158 = distinct !DILexicalBlock(scope: !145, file: !146, line: 165, column: 5)
!159 = !DILocation(line: 160, column: 5, scope: !145)
!160 = !DILocation(line: 161, column: 5, scope: !145)
!161 = !DILocation(line: 162, column: 5, scope: !145)
!162 = !DILocation(line: 163, column: 5, scope: !145)
!163 = !DILocation(line: 166, column: 10, scope: !145)
!164 = !DILocation(line: 165, column: 17, scope: !145)
!165 = !DILocation(line: 165, column: 12, scope: !145)
!166 = !DILocation(line: 165, column: 12, scope: !158)
!167 = !DILocation(line: 172, column: 2, scope: !145)
!168 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE", scope: !15, file: !146, line: 166, type: !169, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !136, retainedNodes: !173)
!169 = !DISubroutineType(types: !170)
!170 = !{!171, !172}
!171 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!172 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!173 = !{!174}
!174 = !DILocalVariable(name: "main", scope: !168, file: !146, line: 160, type: !20, align: 8)
!175 = !DILocation(line: 160, column: 5, scope: !168)
!176 = !DILocation(line: 166, column: 77, scope: !168)
!177 = !DILocation(line: 166, column: 18, scope: !168)
!178 = !DILocalVariable(name: "self", arg: 1, scope: !179, file: !180, line: 1888, type: !181)
!179 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h716eeb3da83358efE", scope: !181, file: !180, line: 1888, type: !192, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !194, retainedNodes: !195)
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
!191 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !185, file: !2, baseType: !106, size: 8, align: 8)
!192 = !DISubroutineType(types: !193)
!193 = !{!171, !181}
!194 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h716eeb3da83358efE", scope: !181, file: !180, line: 1888, type: !192, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!195 = !{!178}
!196 = !DILocation(line: 1888, column: 19, scope: !179, inlinedAt: !197)
!197 = !DILocation(line: 166, column: 92, scope: !168)
!198 = !DILocalVariable(name: "self", scope: !199, file: !200, line: 593, type: !206, align: 8)
!199 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h873ad8d49647d9bcE", scope: !185, file: !200, line: 593, type: !201, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !204, retainedNodes: !205)
!200 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!201 = !DISubroutineType(types: !202)
!202 = !{!171, !203}
!203 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !185, size: 64, align: 64, dwarfAddressSpace: 0)
!204 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h873ad8d49647d9bcE", scope: !185, file: !200, line: 593, type: !201, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!205 = !{!198}
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !185, size: 64, align: 64, dwarfAddressSpace: 0)
!207 = !DILocation(line: 593, column: 19, scope: !199, inlinedAt: !208)
!208 = !DILocation(line: 1889, column: 16, scope: !179, inlinedAt: !197)
!209 = !DILocation(line: 594, column: 9, scope: !199, inlinedAt: !208)
!210 = !DILocation(line: 166, column: 100, scope: !168)
!211 = distinct !DISubprogram(name: "to_string", linkageName: "_ZN47_$LT$str$u20$as$u20$alloc..string..ToString$GT$9to_string17h53f83027cf30d047E", scope: !213, file: !212, line: 2610, type: !215, scopeLine: 2610, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !252)
!212 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/string.rs", directory: "", checksumkind: CSK_MD5, checksum: "95eca73ded9509588a664aca9823561e")
!213 = !DINamespace(name: "{impl#47}", scope: !214)
!214 = !DINamespace(name: "string", scope: !105)
!215 = !DISubroutineType(types: !216)
!216 = !{!217, !247}
!217 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "String", scope: !214, file: !2, size: 192, align: 64, elements: !218, templateParams: !23, identifier: "12aad70613dca8324061db976742e07")
!218 = !{!219}
!219 = !DIDerivedType(tag: DW_TAG_member, name: "vec", scope: !217, file: !2, baseType: !220, size: 192, align: 64)
!220 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !221, file: !2, size: 192, align: 64, elements: !222, templateParams: !244, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!221 = !DINamespace(name: "vec", scope: !105)
!222 = !{!223, !246}
!223 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !220, file: !2, baseType: !224, size: 128, align: 64)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !104, file: !2, size: 128, align: 64, elements: !225, templateParams: !244, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!225 = !{!226, !240, !241}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !224, file: !2, baseType: !227, size: 64, align: 64)
!227 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !228, file: !2, size: 64, align: 64, elements: !229, templateParams: !235, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!228 = !DINamespace(name: "unique", scope: !35)
!229 = !{!230, !237}
!230 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !227, file: !2, baseType: !231, size: 64, align: 64)
!231 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !232, file: !2, size: 64, align: 64, elements: !233, templateParams: !235, identifier: "90e58bc23055dca9c3925004006e86")
!232 = !DINamespace(name: "non_null", scope: !35)
!233 = !{!234}
!234 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !231, file: !2, baseType: !151, size: 64, align: 64)
!235 = !{!236}
!236 = !DITemplateTypeParameter(name: "T", type: !106)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !227, file: !2, baseType: !238, align: 8)
!238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !239, file: !2, align: 8, elements: !23, templateParams: !235, identifier: "74c925ef05305f202bb19a00dc87a715")
!239 = !DINamespace(name: "marker", scope: !36)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !224, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !224, file: !2, baseType: !242, align: 8)
!242 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !243, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!243 = !DINamespace(name: "alloc", scope: !105)
!244 = !{!236, !245}
!245 = !DITemplateTypeParameter(name: "A", type: !242)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !220, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !248, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!248 = !{!249, !251}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !247, file: !2, baseType: !250, size: 64, align: 64)
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64, align: 64, dwarfAddressSpace: 0)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !247, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!252 = !{!253}
!253 = !DILocalVariable(name: "self", arg: 1, scope: !211, file: !212, line: 2610, type: !247)
!254 = !DILocalVariable(name: "alloc", scope: !255, file: !256, line: 436, type: !242, align: 1)
!255 = distinct !DISubprogram(name: "to_vec_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$9to_vec_in17h1072c8255eb9a6b8E", scope: !257, file: !256, line: 436, type: !259, scopeLine: 436, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, retainedNodes: !265)
!256 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/slice.rs", directory: "", checksumkind: CSK_MD5, checksum: "64e057bae5616bdde3ca3d90c2f7a63d")
!257 = !DINamespace(name: "{impl#0}", scope: !258)
!258 = !DINamespace(name: "slice", scope: !105)
!259 = !DISubroutineType(types: !260)
!260 = !{!220, !261, !242}
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !262, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!262 = !{!263, !264}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !261, file: !2, baseType: !250, size: 64, align: 64)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !261, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!265 = !{!266, !254}
!266 = !DILocalVariable(name: "self", arg: 1, scope: !255, file: !256, line: 436, type: !261)
!267 = !DILocation(line: 436, column: 43, scope: !255, inlinedAt: !268)
!268 = !DILocation(line: 416, column: 14, scope: !269, inlinedAt: !274)
!269 = distinct !DISubprogram(name: "to_vec<u8>", linkageName: "_ZN5alloc5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6to_vec17h8a997c7b3dc0be18E", scope: !257, file: !256, line: 412, type: !270, scopeLine: 412, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !272)
!270 = !DISubroutineType(types: !271)
!271 = !{!220, !261}
!272 = !{!273}
!273 = !DILocalVariable(name: "self", arg: 1, scope: !269, file: !256, line: 412, type: !261)
!274 = !DILocation(line: 823, column: 14, scope: !275, inlinedAt: !279)
!275 = distinct !DISubprogram(name: "to_owned<u8>", linkageName: "_ZN5alloc5slice64_$LT$impl$u20$alloc..borrow..ToOwned$u20$for$u20$$u5b$T$u5d$$GT$8to_owned17hbee2725d2701c35cE", scope: !276, file: !256, line: 822, type: !270, scopeLine: 822, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !277)
!276 = !DINamespace(name: "{impl#9}", scope: !258)
!277 = !{!278}
!278 = !DILocalVariable(name: "self", arg: 1, scope: !275, file: !256, line: 822, type: !261)
!279 = !DILocation(line: 209, column: 62, scope: !280, inlinedAt: !286)
!280 = distinct !DISubprogram(name: "to_owned", linkageName: "_ZN5alloc3str56_$LT$impl$u20$alloc..borrow..ToOwned$u20$for$u20$str$GT$8to_owned17hf2073abebac52084E", scope: !282, file: !281, line: 208, type: !215, scopeLine: 208, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !284)
!281 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/str.rs", directory: "", checksumkind: CSK_MD5, checksum: "8493fda483b5d31b000889cd2d3544db")
!282 = !DINamespace(name: "{impl#4}", scope: !283)
!283 = !DINamespace(name: "str", scope: !105)
!284 = !{!285}
!285 = !DILocalVariable(name: "self", arg: 1, scope: !280, file: !281, line: 208, type: !247)
!286 = !DILocation(line: 2677, column: 11, scope: !287, inlinedAt: !291)
!287 = distinct !DISubprogram(name: "from", linkageName: "_ZN76_$LT$alloc..string..String$u20$as$u20$core..convert..From$LT$$RF$str$GT$$GT$4from17h4ffdba09dcff920dE", scope: !288, file: !212, line: 2676, type: !215, scopeLine: 2676, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !289)
!288 = !DINamespace(name: "{impl#54}", scope: !214)
!289 = !{!290}
!290 = !DILocalVariable(name: "s", arg: 1, scope: !287, file: !212, line: 2676, type: !247)
!291 = !DILocation(line: 2611, column: 9, scope: !211)
!292 = !DILocalVariable(name: "alloc", scope: !293, file: !256, line: 110, type: !242, align: 1)
!293 = distinct !DISubprogram(name: "to_vec<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc5slice4hack6to_vec17h5514585f51082fb1E", scope: !294, file: !256, line: 110, type: !259, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, retainedNodes: !295)
!294 = !DINamespace(name: "hack", scope: !258)
!295 = !{!296, !292}
!296 = !DILocalVariable(name: "s", arg: 1, scope: !293, file: !256, line: 110, type: !261)
!297 = !DILocation(line: 110, column: 57, scope: !293, inlinedAt: !298)
!298 = !DILocation(line: 441, column: 9, scope: !255, inlinedAt: !268)
!299 = !DILocation(line: 2610, column: 18, scope: !211)
!300 = !DILocation(line: 2676, column: 13, scope: !287, inlinedAt: !291)
!301 = !DILocation(line: 208, column: 17, scope: !280, inlinedAt: !286)
!302 = !DILocalVariable(name: "self", arg: 1, scope: !303, file: !304, line: 319, type: !247)
!303 = distinct !DISubprogram(name: "as_bytes", linkageName: "_ZN4core3str21_$LT$impl$u20$str$GT$8as_bytes17ha7e6e14f3d9f75bdE", scope: !305, file: !304, line: 319, type: !307, scopeLine: 319, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !309)
!304 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/str/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "f5cf0eba22813b1b62553b06ce4b820e")
!305 = !DINamespace(name: "{impl#0}", scope: !306)
!306 = !DINamespace(name: "str", scope: !36)
!307 = !DISubroutineType(types: !308)
!308 = !{!261, !247}
!309 = !{!302}
!310 = !DILocation(line: 319, column: 27, scope: !303, inlinedAt: !311)
!311 = !DILocation(line: 209, column: 51, scope: !280, inlinedAt: !286)
!312 = !DILocalVariable(name: "bytes", arg: 1, scope: !313, file: !212, line: 845, type: !220)
!313 = distinct !DISubprogram(name: "from_utf8_unchecked", linkageName: "_ZN5alloc6string6String19from_utf8_unchecked17hf8ae3ec60213d1ffE", scope: !217, file: !212, line: 845, type: !314, scopeLine: 845, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !316, retainedNodes: !317)
!314 = !DISubroutineType(types: !315)
!315 = !{!217, !220}
!316 = !DISubprogram(name: "from_utf8_unchecked", linkageName: "_ZN5alloc6string6String19from_utf8_unchecked17hf8ae3ec60213d1ffE", scope: !217, file: !212, line: 845, type: !314, scopeLine: 845, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!317 = !{!312}
!318 = !DILocation(line: 845, column: 39, scope: !313, inlinedAt: !319)
!319 = !DILocation(line: 209, column: 18, scope: !280, inlinedAt: !286)
!320 = !DILocation(line: 321, column: 18, scope: !303, inlinedAt: !311)
!321 = !DILocation(line: 822, column: 17, scope: !275, inlinedAt: !279)
!322 = !DILocation(line: 412, column: 19, scope: !269, inlinedAt: !274)
!323 = !DILocation(line: 436, column: 36, scope: !255, inlinedAt: !268)
!324 = !DILocation(line: 110, column: 48, scope: !293, inlinedAt: !298)
!325 = !DILocation(line: 111, column: 9, scope: !293, inlinedAt: !298)
!326 = !DILocation(line: 846, column: 9, scope: !313, inlinedAt: !319)
!327 = !DILocation(line: 2612, column: 6, scope: !211)
!328 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h660cc63eb8bb5801E", scope: !330, file: !329, line: 250, type: !333, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !339, retainedNodes: !336)
!329 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!330 = !DINamespace(name: "FnOnce", scope: !331)
!331 = !DINamespace(name: "function", scope: !332)
!332 = !DINamespace(name: "ops", scope: !36)
!333 = !DISubroutineType(types: !334)
!334 = !{!171, !335}
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!336 = !{!337, !338}
!337 = !DILocalVariable(arg: 1, scope: !328, file: !329, line: 250, type: !335)
!338 = !DILocalVariable(arg: 2, scope: !328, file: !329, line: 250, type: !7)
!339 = !{!340, !341}
!340 = !DITemplateTypeParameter(name: "Self", type: !14)
!341 = !DITemplateTypeParameter(name: "Args", type: !7)
!342 = !DILocation(line: 250, column: 5, scope: !328)
!343 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h7ecb57183452e7cbE", scope: !330, file: !329, line: 250, type: !344, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !339, retainedNodes: !346)
!344 = !DISubroutineType(types: !345)
!345 = !{!171, !14}
!346 = !{!347, !348}
!347 = !DILocalVariable(arg: 1, scope: !343, file: !329, line: 250, type: !14)
!348 = !DILocalVariable(arg: 2, scope: !343, file: !329, line: 250, type: !7)
!349 = !DILocation(line: 250, column: 5, scope: !343)
!350 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hf0b68430b35b1e08E", scope: !330, file: !329, line: 250, type: !120, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !354, retainedNodes: !351)
!351 = !{!352, !353}
!352 = !DILocalVariable(arg: 1, scope: !350, file: !329, line: 250, type: !20)
!353 = !DILocalVariable(arg: 2, scope: !350, file: !329, line: 250, type: !7)
!354 = !{!355, !341}
!355 = !DITemplateTypeParameter(name: "Self", type: !20)
!356 = !DILocation(line: 250, column: 5, scope: !350)
!357 = distinct !DISubprogram(name: "drop_in_place<alloc::string::String>", linkageName: "_ZN4core3ptr42drop_in_place$LT$alloc..string..String$GT$17hd851b1be021dca18E", scope: !35, file: !358, line: 497, type: !359, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, retainedNodes: !362)
!358 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!359 = !DISubroutineType(types: !360)
!360 = !{null, !361}
!361 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::string::String", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!362 = !{!363}
!363 = !DILocalVariable(arg: 1, scope: !357, file: !358, line: 497, type: !361)
!364 = !{!365}
!365 = !DITemplateTypeParameter(name: "T", type: !217)
!366 = !DILocation(line: 497, column: 1, scope: !357)
!367 = distinct !DISubprogram(name: "drop_in_place<alloc::vec::Vec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr46drop_in_place$LT$alloc..vec..Vec$LT$u8$GT$$GT$17h0102cb8eff25f1bdE", scope: !35, file: !358, line: 497, type: !368, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !373, retainedNodes: !371)
!368 = !DISubroutineType(types: !369)
!369 = !{null, !370}
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !220, size: 64, align: 64, dwarfAddressSpace: 0)
!371 = !{!372}
!372 = !DILocalVariable(arg: 1, scope: !367, file: !358, line: 497, type: !370)
!373 = !{!374}
!374 = !DITemplateTypeParameter(name: "T", type: !220)
!375 = !DILocation(line: 497, column: 1, scope: !367)
!376 = distinct !DISubprogram(name: "drop_in_place<alloc::raw_vec::RawVec<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr53drop_in_place$LT$alloc..raw_vec..RawVec$LT$u8$GT$$GT$17hb6f714e221d9ffccE", scope: !35, file: !358, line: 497, type: !377, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !382, retainedNodes: !380)
!377 = !DISubroutineType(types: !378)
!378 = !{null, !379}
!379 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !224, size: 64, align: 64, dwarfAddressSpace: 0)
!380 = !{!381}
!381 = !DILocalVariable(arg: 1, scope: !376, file: !358, line: 497, type: !379)
!382 = !{!383}
!383 = !DITemplateTypeParameter(name: "T", type: !224)
!384 = !DILocation(line: 497, column: 1, scope: !376)
!385 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h32c1a45e3091d712E", scope: !35, file: !358, line: 497, type: !386, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !390, retainedNodes: !388)
!386 = !DISubroutineType(types: !387)
!387 = !{null, !335}
!388 = !{!389}
!389 = !DILocalVariable(arg: 1, scope: !385, file: !358, line: 497, type: !335)
!390 = !{!391}
!391 = !DITemplateTypeParameter(name: "T", type: !14)
!392 = !DILocation(line: 497, column: 1, scope: !385)
!393 = distinct !DISubprogram(name: "inner", linkageName: "_ZN4core5alloc6layout6Layout5array5inner17h2cb49581a07bf698E", scope: !395, file: !394, line: 436, type: !399, scopeLine: 436, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !426)
!394 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!395 = !DINamespace(name: "array", scope: !396)
!396 = !DINamespace(name: "{impl#0}", scope: !397)
!397 = !DINamespace(name: "layout", scope: !398)
!398 = !DINamespace(name: "alloc", scope: !36)
!399 = !DISubroutineType(types: !400)
!400 = !{!401, !9, !414, !9}
!401 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::alloc::layout::Layout, core::alloc::layout::LayoutError>", scope: !402, file: !2, size: 128, align: 64, elements: !403, templateParams: !23, identifier: "b3cbf4306a49439ad6f91bba204a58af")
!402 = !DINamespace(name: "result", scope: !36)
!403 = !{!404}
!404 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !401, file: !2, size: 128, align: 64, elements: !405, templateParams: !23, identifier: "a40bcfb4ab5fc9371f0a5357025af3d5", discriminator: !425)
!405 = !{!406, !421}
!406 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !404, file: !2, baseType: !407, size: 128, align: 64)
!407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !401, file: !2, size: 128, align: 64, elements: !408, templateParams: !417, identifier: "b3aab0220ae359441c38335bc4c0538")
!408 = !{!409}
!409 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !407, file: !2, baseType: !410, size: 128, align: 64)
!410 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !397, file: !2, size: 128, align: 64, elements: !411, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!411 = !{!412, !413}
!412 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !410, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!413 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !410, file: !2, baseType: !414, size: 64, align: 64)
!414 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !415, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!415 = !{!416}
!416 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !414, file: !2, baseType: !33, size: 64, align: 64)
!417 = !{!418, !419}
!418 = !DITemplateTypeParameter(name: "T", type: !410)
!419 = !DITemplateTypeParameter(name: "E", type: !420)
!420 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "LayoutError", scope: !397, file: !2, align: 8, elements: !23, identifier: "6229fe9a6e5a83ffc298cb404e7346bd")
!421 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !404, file: !2, baseType: !422, size: 128, align: 64, extraData: i128 0)
!422 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !401, file: !2, size: 128, align: 64, elements: !423, templateParams: !417, identifier: "c0555c2b29c2bf27f8149df713097e0a")
!423 = !{!424}
!424 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !422, file: !2, baseType: !420, align: 8)
!425 = !DIDerivedType(tag: DW_TAG_member, scope: !401, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!426 = !{!427, !428, !429, !430}
!427 = !DILocalVariable(name: "element_size", arg: 1, scope: !393, file: !394, line: 437, type: !9)
!428 = !DILocalVariable(name: "align", arg: 2, scope: !393, file: !394, line: 438, type: !414)
!429 = !DILocalVariable(name: "n", arg: 3, scope: !393, file: !394, line: 439, type: !9)
!430 = !DILocalVariable(name: "array_size", scope: !431, file: !394, line: 451, type: !9, align: 8)
!431 = distinct !DILexicalBlock(scope: !393, file: !394, line: 451, column: 13)
!432 = !DILocation(line: 437, column: 13, scope: !393)
!433 = !DILocation(line: 438, column: 13, scope: !393)
!434 = !DILocalVariable(name: "align", arg: 1, scope: !435, file: !394, line: 78, type: !414)
!435 = distinct !DISubprogram(name: "max_size_for_align", linkageName: "_ZN4core5alloc6layout6Layout18max_size_for_align17hd5fb5c1959c1501aE", scope: !410, file: !394, line: 78, type: !436, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !438, retainedNodes: !439)
!436 = !DISubroutineType(types: !437)
!437 = !{!9, !414}
!438 = !DISubprogram(name: "max_size_for_align", linkageName: "_ZN4core5alloc6layout6Layout18max_size_for_align17hd5fb5c1959c1501aE", scope: !410, file: !394, line: 78, type: !436, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!439 = !{!434}
!440 = !DILocation(line: 78, column: 33, scope: !435, inlinedAt: !441)
!441 = !DILocation(line: 447, column: 41, scope: !393)
!442 = !DILocalVariable(name: "self", arg: 1, scope: !443, file: !444, line: 95, type: !414)
!443 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !445, retainedNodes: !446)
!444 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!445 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!446 = !{!442}
!447 = !DILocation(line: 95, column: 27, scope: !443, inlinedAt: !448)
!448 = !DILocation(line: 93, column: 38, scope: !435, inlinedAt: !441)
!449 = !DILocalVariable(name: "self", arg: 1, scope: !450, file: !444, line: 95, type: !414)
!450 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !445, retainedNodes: !451)
!451 = !{!449}
!452 = !DILocation(line: 95, column: 27, scope: !450, inlinedAt: !453)
!453 = !DILocation(line: 456, column: 77, scope: !431)
!454 = !DILocation(line: 439, column: 13, scope: !393)
!455 = !DILocation(line: 447, column: 16, scope: !393)
!456 = !DILocation(line: 96, column: 9, scope: !443, inlinedAt: !448)
!457 = !{i64 1, i64 -9223372036854775807}
!458 = !DILocation(line: 93, column: 31, scope: !435, inlinedAt: !441)
!459 = !DILocation(line: 93, column: 9, scope: !435, inlinedAt: !441)
!460 = !{i8 0, i8 2}
!461 = !DILocation(line: 447, column: 37, scope: !393)
!462 = !DILocation(line: 451, column: 30, scope: !393)
!463 = !DILocation(line: 451, column: 17, scope: !431)
!464 = !DILocalVariable(name: "size", arg: 1, scope: !465, file: !394, line: 118, type: !9)
!465 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0996dc3135f2cf35E", scope: !410, file: !394, line: 118, type: !466, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !468, retainedNodes: !469)
!466 = !DISubroutineType(types: !467)
!467 = !{!410, !9, !9}
!468 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0996dc3135f2cf35E", scope: !410, file: !394, line: 118, type: !466, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!469 = !{!464, !470}
!470 = !DILocalVariable(name: "align", arg: 2, scope: !465, file: !394, line: 118, type: !9)
!471 = !DILocation(line: 118, column: 51, scope: !465, inlinedAt: !472)
!472 = !DILocation(line: 456, column: 25, scope: !431)
!473 = !DILocation(line: 96, column: 9, scope: !450, inlinedAt: !453)
!474 = !DILocation(line: 118, column: 64, scope: !465, inlinedAt: !472)
!475 = !DILocalVariable(name: "align", arg: 1, scope: !476, file: !444, line: 77, type: !9)
!476 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !414, file: !444, line: 77, type: !477, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !479, retainedNodes: !480)
!477 = !DISubroutineType(types: !478)
!478 = !{!414, !9}
!479 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !414, file: !444, line: 77, type: !477, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!480 = !{!475}
!481 = !DILocation(line: 77, column: 39, scope: !476, inlinedAt: !482)
!482 = !DILocation(line: 120, column: 40, scope: !465, inlinedAt: !472)
!483 = !DILocalVariable(name: "align", arg: 1, scope: !484, file: !444, line: 80, type: !9)
!484 = !DILexicalBlockFile(scope: !485, file: !444, discriminator: 0)
!485 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !487, file: !486, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !491)
!486 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!487 = !DINamespace(name: "new_unchecked", scope: !488)
!488 = !DINamespace(name: "{impl#0}", scope: !34)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !9}
!491 = !{!483}
!492 = !DILocation(line: 80, column: 13, scope: !484, inlinedAt: !493)
!493 = !DILocation(line: 2519, column: 13, scope: !494, inlinedAt: !482)
!494 = !DILexicalBlockFile(scope: !476, file: !486, discriminator: 0)
!495 = !DILocalVariable(name: "self", arg: 1, scope: !496, file: !497, line: 1267, type: !9)
!496 = !DILexicalBlockFile(scope: !498, file: !497, discriminator: 0)
!497 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!498 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !500, file: !499, line: 2169, type: !502, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !505)
!499 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!500 = !DINamespace(name: "{impl#11}", scope: !501)
!501 = !DINamespace(name: "num", scope: !36)
!502 = !DISubroutineType(types: !503)
!503 = !{!504, !9}
!504 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!505 = !{!495}
!506 = !DILocation(line: 1267, column: 5, scope: !496, inlinedAt: !507)
!507 = !DILocation(line: 82, column: 41, scope: !484, inlinedAt: !493)
!508 = !DILocalVariable(name: "self", arg: 1, scope: !509, file: !497, line: 1267, type: !9)
!509 = !DILexicalBlockFile(scope: !510, file: !497, discriminator: 0)
!510 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !500, file: !499, line: 106, type: !511, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !514)
!511 = !DISubroutineType(types: !512)
!512 = !{!513, !9}
!513 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!514 = !{!508}
!515 = !DILocation(line: 1267, column: 5, scope: !509, inlinedAt: !516)
!516 = !DILocation(line: 2170, column: 18, scope: !498, inlinedAt: !507)
!517 = !DILocation(line: 120, column: 18, scope: !465, inlinedAt: !472)
!518 = !DILocation(line: 456, column: 22, scope: !431)
!519 = !DILocation(line: 457, column: 10, scope: !393)
!520 = !DILocation(line: 448, column: 24, scope: !393)
!521 = !{i64 0, i64 -9223372036854775807}
!522 = distinct !DISubprogram(name: "to_vec<u8, alloc::alloc::Global>", linkageName: "_ZN52_$LT$T$u20$as$u20$alloc..slice..hack..ConvertVec$GT$6to_vec17ha0f405ada2a2af42E", scope: !523, file: !256, line: 161, type: !259, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, retainedNodes: !524)
!523 = !DINamespace(name: "{impl#1}", scope: !294)
!524 = !{!525, !526, !527}
!525 = !DILocalVariable(name: "s", arg: 1, scope: !522, file: !256, line: 161, type: !261)
!526 = !DILocalVariable(name: "alloc", arg: 2, scope: !522, file: !256, line: 161, type: !242)
!527 = !DILocalVariable(name: "v", scope: !528, file: !256, line: 162, type: !220, align: 8)
!528 = distinct !DILexicalBlock(scope: !522, file: !256, line: 162, column: 13)
!529 = !DILocation(line: 161, column: 33, scope: !522)
!530 = !DILocalVariable(name: "self", arg: 1, scope: !531, file: !532, line: 735, type: !261)
!531 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h9956ba5bc62c3644E", scope: !533, file: !532, line: 735, type: !535, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !537)
!532 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!533 = !DINamespace(name: "{impl#0}", scope: !534)
!534 = !DINamespace(name: "slice", scope: !36)
!535 = !DISubroutineType(types: !536)
!536 = !{!151, !261}
!537 = !{!530}
!538 = !DILocation(line: 735, column: 25, scope: !531, inlinedAt: !539)
!539 = !DILocation(line: 167, column: 19, scope: !528)
!540 = !DILocation(line: 161, column: 45, scope: !522)
!541 = !DILocation(line: 162, column: 17, scope: !528)
!542 = !DILocalVariable(name: "self", arg: 1, scope: !543, file: !544, line: 1270, type: !370)
!543 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hdf8d06f79384bf4fE", scope: !220, file: !544, line: 1270, type: !545, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !549, retainedNodes: !550)
!544 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/vec/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "a88074f743962c5fca8d265b1ebd71bf")
!545 = !DISubroutineType(types: !546)
!546 = !{!547, !548}
!547 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !106, size: 64, align: 64, dwarfAddressSpace: 0)
!548 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !220, size: 64, align: 64, dwarfAddressSpace: 0)
!549 = !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hdf8d06f79384bf4fE", scope: !220, file: !544, line: 1270, type: !545, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!550 = !{!542}
!551 = !DILocation(line: 1270, column: 23, scope: !543, inlinedAt: !552)
!552 = !DILocation(line: 167, column: 53, scope: !528)
!553 = !DILocalVariable(name: "self", scope: !554, file: !555, line: 222, type: !379, align: 8)
!554 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h1266547c9d24d77fE", scope: !224, file: !555, line: 222, type: !556, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !559, retainedNodes: !560)
!555 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/raw_vec.rs", directory: "", checksumkind: CSK_MD5, checksum: "dce40d2691c2431814283227df63f19c")
!556 = !DISubroutineType(types: !557)
!557 = !{!547, !558}
!558 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !224, size: 64, align: 64, dwarfAddressSpace: 0)
!559 = !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h1266547c9d24d77fE", scope: !224, file: !555, line: 222, type: !556, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!560 = !{!553}
!561 = !DILocation(line: 222, column: 16, scope: !554, inlinedAt: !562)
!562 = !DILocation(line: 1273, column: 18, scope: !543, inlinedAt: !552)
!563 = !DILocalVariable(name: "self", arg: 1, scope: !564, file: !544, line: 1363, type: !370)
!564 = distinct !DISubprogram(name: "set_len<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$7set_len17haf0788f26f8a82e2E", scope: !220, file: !544, line: 1363, type: !565, scopeLine: 1363, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !567, retainedNodes: !568)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !548, !9}
!567 = !DISubprogram(name: "set_len<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$7set_len17haf0788f26f8a82e2E", scope: !220, file: !544, line: 1363, type: !565, scopeLine: 1363, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!568 = !{!563, !569}
!569 = !DILocalVariable(name: "new_len", arg: 2, scope: !564, file: !544, line: 1363, type: !9)
!570 = !DILocation(line: 1363, column: 27, scope: !564, inlinedAt: !571)
!571 = !DILocation(line: 168, column: 19, scope: !528)
!572 = !DILocalVariable(name: "self", arg: 1, scope: !573, file: !544, line: 885, type: !370)
!573 = distinct !DISubprogram(name: "capacity<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$8capacity17hc9f498878596d358E", scope: !220, file: !544, line: 885, type: !574, scopeLine: 885, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !577, retainedNodes: !578)
!574 = !DISubroutineType(types: !575)
!575 = !{!9, !576}
!576 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::vec::Vec<u8, alloc::alloc::Global>", baseType: !220, size: 64, align: 64, dwarfAddressSpace: 0)
!577 = !DISubprogram(name: "capacity<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$8capacity17hc9f498878596d358E", scope: !220, file: !544, line: 885, type: !574, scopeLine: 885, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!578 = !{!572}
!579 = !DILocation(line: 885, column: 21, scope: !573, inlinedAt: !580)
!580 = !DILocation(line: 1364, column: 39, scope: !564, inlinedAt: !571)
!581 = !DILocalVariable(name: "self", scope: !582, file: !555, line: 230, type: !379, align: 8)
!582 = distinct !DISubprogram(name: "capacity<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$8capacity17h4a6d7b38aaf83b16E", scope: !224, file: !555, line: 230, type: !583, scopeLine: 230, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !585, retainedNodes: !586)
!583 = !DISubroutineType(types: !584)
!584 = !{!9, !558}
!585 = !DISubprogram(name: "capacity<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$8capacity17h4a6d7b38aaf83b16E", scope: !224, file: !555, line: 230, type: !583, scopeLine: 230, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!586 = !{!581}
!587 = !DILocation(line: 230, column: 21, scope: !582, inlinedAt: !588)
!588 = !DILocation(line: 886, column: 18, scope: !573, inlinedAt: !580)
!589 = !DILocalVariable(name: "alloc", arg: 2, scope: !590, file: !544, line: 669, type: !242)
!590 = distinct !DISubprogram(name: "with_capacity_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$16with_capacity_in17h06005eea4b49bd74E", scope: !220, file: !544, line: 669, type: !591, scopeLine: 669, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !593, retainedNodes: !594)
!591 = !DISubroutineType(types: !592)
!592 = !{!220, !9, !242}
!593 = !DISubprogram(name: "with_capacity_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$16with_capacity_in17h06005eea4b49bd74E", scope: !220, file: !544, line: 669, type: !591, scopeLine: 669, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!594 = !{!595, !589}
!595 = !DILocalVariable(name: "capacity", arg: 1, scope: !590, file: !544, line: 669, type: !9)
!596 = !DILocation(line: 669, column: 46, scope: !590, inlinedAt: !597)
!597 = !DILocation(line: 162, column: 25, scope: !522)
!598 = !DILocalVariable(name: "alloc", arg: 2, scope: !599, file: !555, line: 129, type: !242)
!599 = distinct !DISubprogram(name: "with_capacity_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$16with_capacity_in17hd13ca26ae7bd4321E", scope: !224, file: !555, line: 129, type: !600, scopeLine: 129, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !602, retainedNodes: !603)
!600 = !DISubroutineType(types: !601)
!601 = !{!224, !9, !242}
!602 = !DISubprogram(name: "with_capacity_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$16with_capacity_in17hd13ca26ae7bd4321E", scope: !224, file: !555, line: 129, type: !600, scopeLine: 129, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!603 = !{!604, !598}
!604 = !DILocalVariable(name: "capacity", arg: 1, scope: !599, file: !555, line: 129, type: !9)
!605 = !DILocation(line: 129, column: 46, scope: !599, inlinedAt: !606)
!606 = !DILocation(line: 670, column: 20, scope: !590, inlinedAt: !597)
!607 = !DILocalVariable(name: "self", scope: !608, file: !609, line: 106, type: !227, align: 8)
!608 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h9ad7071605be7721E", scope: !227, file: !609, line: 106, type: !610, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !612, retainedNodes: !613)
!609 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!610 = !DISubroutineType(types: !611)
!611 = !{!547, !227}
!612 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h9ad7071605be7721E", scope: !227, file: !609, line: 106, type: !610, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!613 = !{!607}
!614 = !DILocation(line: 106, column: 25, scope: !608, inlinedAt: !615)
!615 = !DILocation(line: 223, column: 18, scope: !554, inlinedAt: !562)
!616 = !DILocation(line: 162, column: 47, scope: !522)
!617 = !DILocation(line: 669, column: 29, scope: !590, inlinedAt: !597)
!618 = !DILocation(line: 129, column: 29, scope: !599, inlinedAt: !606)
!619 = !DILocation(line: 130, column: 9, scope: !599, inlinedAt: !606)
!620 = !DILocation(line: 171, column: 9, scope: !522)
!621 = !DILocation(line: 670, column: 9, scope: !590, inlinedAt: !597)
!622 = !DILocation(line: 736, column: 9, scope: !531, inlinedAt: !539)
!623 = !DILocalVariable(name: "self", arg: 1, scope: !624, file: !625, line: 1276, type: !151)
!624 = distinct !DISubprogram(name: "copy_to_nonoverlapping<u8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$22copy_to_nonoverlapping17h02c5cb8ddfbe1b02E", scope: !626, file: !625, line: 1276, type: !628, scopeLine: 1276, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !630)
!625 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!626 = !DINamespace(name: "{impl#0}", scope: !627)
!627 = !DINamespace(name: "const_ptr", scope: !35)
!628 = !DISubroutineType(types: !629)
!629 = !{null, !151, !547, !9}
!630 = !{!623, !631, !632}
!631 = !DILocalVariable(name: "dest", arg: 2, scope: !624, file: !625, line: 1276, type: !547)
!632 = !DILocalVariable(name: "count", arg: 3, scope: !624, file: !625, line: 1276, type: !9)
!633 = !DILocation(line: 1276, column: 48, scope: !624, inlinedAt: !634)
!634 = !DILocation(line: 167, column: 28, scope: !528)
!635 = !DILocalVariable(name: "src", arg: 1, scope: !636, file: !486, line: 2648, type: !151)
!636 = distinct !DISubprogram(name: "copy_nonoverlapping<u8>", linkageName: "_ZN4core10intrinsics19copy_nonoverlapping17h812434c8b6b2b1daE", scope: !637, file: !486, line: 2648, type: !628, scopeLine: 2648, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !638)
!637 = !DINamespace(name: "intrinsics", scope: !36)
!638 = !{!635, !639, !640}
!639 = !DILocalVariable(name: "dst", arg: 2, scope: !636, file: !486, line: 2648, type: !547)
!640 = !DILocalVariable(name: "count", arg: 3, scope: !636, file: !486, line: 2648, type: !9)
!641 = !DILocation(line: 2648, column: 44, scope: !636, inlinedAt: !642)
!642 = !DILocation(line: 1281, column: 18, scope: !624, inlinedAt: !634)
!643 = !DILocation(line: 223, column: 9, scope: !554, inlinedAt: !562)
!644 = !DILocalVariable(name: "self", arg: 1, scope: !645, file: !646, line: 325, type: !231)
!645 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !650)
!646 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!647 = !DISubroutineType(types: !648)
!648 = !{!547, !231}
!649 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!650 = !{!644}
!651 = !DILocation(line: 325, column: 25, scope: !645, inlinedAt: !652)
!652 = !DILocation(line: 107, column: 22, scope: !608, inlinedAt: !615)
!653 = !DILocation(line: 326, column: 9, scope: !645, inlinedAt: !652)
!654 = !DILocation(line: 1276, column: 54, scope: !624, inlinedAt: !634)
!655 = !DILocation(line: 2648, column: 59, scope: !636, inlinedAt: !642)
!656 = !DILocation(line: 167, column: 67, scope: !528)
!657 = !DILocation(line: 1276, column: 68, scope: !624, inlinedAt: !634)
!658 = !DILocation(line: 2648, column: 72, scope: !636, inlinedAt: !642)
!659 = !DILocation(line: 2666, column: 9, scope: !636, inlinedAt: !642)
!660 = !DILocation(line: 168, column: 27, scope: !528)
!661 = !DILocation(line: 1363, column: 38, scope: !564, inlinedAt: !571)
!662 = !DILocation(line: 1366, column: 9, scope: !564, inlinedAt: !571)
!663 = !DILocation(line: 170, column: 13, scope: !528)
!664 = !DILocation(line: 171, column: 10, scope: !522)
!665 = !DILocation(line: 161, column: 9, scope: !522)
!666 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hcc2b7109d74564e0E", scope: !667, file: !180, line: 2252, type: !668, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !670)
!667 = !DINamespace(name: "{impl#53}", scope: !182)
!668 = !DISubroutineType(types: !669)
!669 = !{!181, !7}
!670 = !{!671, !672}
!671 = !DILocalVariable(name: "self", scope: !666, file: !180, line: 2252, type: !7, align: 1)
!672 = !DILocalVariable(arg: 1, scope: !666, file: !180, line: 2252, type: !7)
!673 = !DILocation(line: 2252, column: 15, scope: !666)
!674 = !DILocation(line: 2254, column: 6, scope: !666)
!675 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE", scope: !243, file: !676, line: 328, type: !677, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !679)
!676 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!677 = !DISubroutineType(types: !678)
!678 = !{!547, !9, !9}
!679 = !{!680, !681, !682, !684}
!680 = !DILocalVariable(name: "size", arg: 1, scope: !675, file: !676, line: 328, type: !9)
!681 = !DILocalVariable(name: "align", arg: 2, scope: !675, file: !676, line: 328, type: !9)
!682 = !DILocalVariable(name: "layout", scope: !683, file: !676, line: 329, type: !410, align: 8)
!683 = distinct !DILexicalBlock(scope: !675, file: !676, line: 329, column: 5)
!684 = !DILocalVariable(name: "ptr", scope: !685, file: !676, line: 331, type: !686, align: 8)
!685 = distinct !DILexicalBlock(scope: !683, file: !676, line: 331, column: 9)
!686 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !232, file: !2, size: 128, align: 64, elements: !687, templateParams: !235, identifier: "ea95251820f559e0bdd42ec243da4f79")
!687 = !{!688}
!688 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !686, file: !2, baseType: !689, size: 128, align: 64)
!689 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !690, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!690 = !{!691, !692}
!691 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !689, file: !2, baseType: !250, size: 64, align: 64)
!692 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !689, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!693 = !DILocation(line: 240, column: 17, scope: !694, inlinedAt: !719)
!694 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hfcff78bf6dd0888dE", scope: !695, file: !676, line: 240, type: !696, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !716)
!695 = !DINamespace(name: "{impl#1}", scope: !243)
!696 = !DISubroutineType(types: !697)
!697 = !{!698, !715, !410}
!698 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !402, file: !2, size: 128, align: 64, elements: !699, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!699 = !{!700}
!700 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !698, file: !2, size: 128, align: 64, elements: !701, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !714)
!701 = !{!702, !710}
!702 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !700, file: !2, baseType: !703, size: 128, align: 64)
!703 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !698, file: !2, size: 128, align: 64, elements: !704, templateParams: !706, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!704 = !{!705}
!705 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !703, file: !2, baseType: !686, size: 128, align: 64)
!706 = !{!707, !708}
!707 = !DITemplateTypeParameter(name: "T", type: !686)
!708 = !DITemplateTypeParameter(name: "E", type: !709)
!709 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !398, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!710 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !700, file: !2, baseType: !711, size: 128, align: 64, extraData: i128 0)
!711 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !698, file: !2, size: 128, align: 64, elements: !712, templateParams: !706, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!712 = !{!713}
!713 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !711, file: !2, baseType: !709, align: 8)
!714 = !DIDerivedType(tag: DW_TAG_member, scope: !698, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!715 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !242, size: 64, align: 64, dwarfAddressSpace: 0)
!716 = !{!717, !718}
!717 = !DILocalVariable(name: "self", scope: !694, file: !676, line: 240, type: !715, align: 8)
!718 = !DILocalVariable(name: "layout", arg: 2, scope: !694, file: !676, line: 240, type: !410)
!719 = !DILocation(line: 330, column: 18, scope: !683)
!720 = !DILocation(line: 328, column: 27, scope: !675)
!721 = !DILocalVariable(name: "size", arg: 1, scope: !722, file: !394, line: 118, type: !9)
!722 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0996dc3135f2cf35E", scope: !410, file: !394, line: 118, type: !466, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !468, retainedNodes: !723)
!723 = !{!721, !724}
!724 = !DILocalVariable(name: "align", arg: 2, scope: !722, file: !394, line: 118, type: !9)
!725 = !DILocation(line: 118, column: 51, scope: !722, inlinedAt: !726)
!726 = !DILocation(line: 329, column: 27, scope: !675)
!727 = !DILocation(line: 328, column: 40, scope: !675)
!728 = !DILocation(line: 118, column: 64, scope: !722, inlinedAt: !726)
!729 = !DILocalVariable(name: "align", arg: 1, scope: !730, file: !444, line: 77, type: !9)
!730 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !414, file: !444, line: 77, type: !477, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !479, retainedNodes: !731)
!731 = !{!729}
!732 = !DILocation(line: 77, column: 39, scope: !730, inlinedAt: !733)
!733 = !DILocation(line: 120, column: 40, scope: !722, inlinedAt: !726)
!734 = !DILocalVariable(name: "align", arg: 1, scope: !735, file: !444, line: 80, type: !9)
!735 = !DILexicalBlockFile(scope: !736, file: !444, discriminator: 0)
!736 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !487, file: !486, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !737)
!737 = !{!734}
!738 = !DILocation(line: 80, column: 13, scope: !735, inlinedAt: !739)
!739 = !DILocation(line: 2519, column: 13, scope: !740, inlinedAt: !733)
!740 = !DILexicalBlockFile(scope: !730, file: !486, discriminator: 0)
!741 = !DILocalVariable(name: "self", arg: 1, scope: !742, file: !497, line: 1267, type: !9)
!742 = !DILexicalBlockFile(scope: !743, file: !497, discriminator: 0)
!743 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !500, file: !499, line: 2169, type: !502, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !744)
!744 = !{!741}
!745 = !DILocation(line: 1267, column: 5, scope: !742, inlinedAt: !746)
!746 = !DILocation(line: 82, column: 41, scope: !735, inlinedAt: !739)
!747 = !DILocalVariable(name: "self", arg: 1, scope: !748, file: !497, line: 1267, type: !9)
!748 = !DILexicalBlockFile(scope: !749, file: !497, discriminator: 0)
!749 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !500, file: !499, line: 106, type: !511, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !750)
!750 = !{!747}
!751 = !DILocation(line: 1267, column: 5, scope: !748, inlinedAt: !752)
!752 = !DILocation(line: 2170, column: 18, scope: !743, inlinedAt: !746)
!753 = !DILocation(line: 329, column: 9, scope: !683)
!754 = !DILocation(line: 240, column: 24, scope: !694, inlinedAt: !719)
!755 = !DILocalVariable(name: "self", arg: 1, scope: !756, file: !646, line: 325, type: !231)
!756 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !757)
!757 = !{!755}
!758 = !DILocation(line: 325, column: 25, scope: !756, inlinedAt: !759)
!759 = !DILocation(line: 582, column: 32, scope: !760, inlinedAt: !766)
!760 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h0f72722aefcbf3bcE", scope: !686, file: !646, line: 581, type: !761, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !763, retainedNodes: !764)
!761 = !DISubroutineType(types: !762)
!762 = !{!547, !686}
!763 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h0f72722aefcbf3bcE", scope: !686, file: !646, line: 581, type: !761, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!764 = !{!765}
!765 = !DILocalVariable(name: "self", arg: 1, scope: !760, file: !646, line: 581, type: !686)
!766 = !DILocation(line: 331, column: 24, scope: !685)
!767 = !DILocation(line: 120, column: 18, scope: !722, inlinedAt: !726)
!768 = !DILocation(line: 241, column: 9, scope: !694, inlinedAt: !719)
!769 = !DILocation(line: 330, column: 11, scope: !683)
!770 = !DILocation(line: 330, column: 5, scope: !683)
!771 = !DILocation(line: 331, column: 12, scope: !683)
!772 = !DILocation(line: 331, column: 12, scope: !685)
!773 = !DILocation(line: 581, column: 29, scope: !760, inlinedAt: !766)
!774 = !DILocalVariable(name: "self", arg: 1, scope: !775, file: !646, line: 561, type: !686)
!775 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h6ebf2967cc510d1eE", scope: !686, file: !646, line: 561, type: !776, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !778, retainedNodes: !779)
!776 = !DISubroutineType(types: !777)
!777 = !{!231, !686}
!778 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h6ebf2967cc510d1eE", scope: !686, file: !646, line: 561, type: !776, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!779 = !{!774}
!780 = !DILocation(line: 561, column: 34, scope: !775, inlinedAt: !781)
!781 = !DILocation(line: 582, column: 14, scope: !760, inlinedAt: !766)
!782 = !DILocalVariable(name: "self", arg: 1, scope: !783, file: !646, line: 325, type: !686)
!783 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6f11e1673404f23fE", scope: !686, file: !646, line: 325, type: !784, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !790, retainedNodes: !791)
!784 = !DISubroutineType(types: !785)
!785 = !{!786, !686}
!786 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !787, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!787 = !{!788, !789}
!788 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !786, file: !2, baseType: !250, size: 64, align: 64)
!789 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !786, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!790 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6f11e1673404f23fE", scope: !686, file: !646, line: 325, type: !784, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!791 = !{!782}
!792 = !DILocation(line: 325, column: 25, scope: !783, inlinedAt: !793)
!793 = !DILocation(line: 563, column: 46, scope: !775, inlinedAt: !781)
!794 = !DILocation(line: 326, column: 9, scope: !783, inlinedAt: !793)
!795 = !DILocalVariable(name: "self", arg: 1, scope: !796, file: !797, line: 2015, type: !786)
!796 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hcdd11a8bf1dcd5f4E", scope: !798, file: !797, line: 2015, type: !800, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !802)
!797 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!798 = !DINamespace(name: "{impl#1}", scope: !799)
!799 = !DINamespace(name: "mut_ptr", scope: !35)
!800 = !DISubroutineType(types: !801)
!801 = !{!547, !786}
!802 = !{!795}
!803 = !DILocation(line: 2015, column: 29, scope: !796, inlinedAt: !804)
!804 = !DILocation(line: 563, column: 55, scope: !775, inlinedAt: !781)
!805 = !DILocation(line: 2016, column: 9, scope: !796, inlinedAt: !804)
!806 = !DILocalVariable(name: "ptr", arg: 1, scope: !807, file: !646, line: 197, type: !547)
!807 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !811)
!808 = !DISubroutineType(types: !809)
!809 = !{!231, !547}
!810 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!811 = !{!806}
!812 = !DILocation(line: 197, column: 39, scope: !807, inlinedAt: !813)
!813 = !DILocation(line: 563, column: 18, scope: !775, inlinedAt: !781)
!814 = !DILocalVariable(name: "ptr", arg: 1, scope: !815, file: !646, line: 200, type: !547)
!815 = !DILexicalBlockFile(scope: !816, file: !646, discriminator: 0)
!816 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !821)
!817 = !DINamespace(name: "new_unchecked", scope: !818)
!818 = !DINamespace(name: "{impl#3}", scope: !232)
!819 = !DISubroutineType(types: !820)
!820 = !{null, !547}
!821 = !{!814}
!822 = !DILocation(line: 200, column: 13, scope: !815, inlinedAt: !823)
!823 = !DILocation(line: 2519, column: 13, scope: !824, inlinedAt: !813)
!824 = !DILexicalBlockFile(scope: !807, file: !486, discriminator: 0)
!825 = !DILocalVariable(name: "self", arg: 1, scope: !826, file: !797, line: 34, type: !547)
!826 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !830)
!827 = !DINamespace(name: "{impl#0}", scope: !799)
!828 = !DISubroutineType(types: !829)
!829 = !{!504, !547}
!830 = !{!825}
!831 = !DILocation(line: 34, column: 26, scope: !826, inlinedAt: !832)
!832 = !DILocation(line: 200, column: 138, scope: !815, inlinedAt: !823)
!833 = !DILocation(line: 201, column: 13, scope: !807, inlinedAt: !813)
!834 = !DILocation(line: 326, column: 9, scope: !756, inlinedAt: !759)
!835 = !DILocation(line: 334, column: 2, scope: !675)
!836 = !DILocation(line: 332, column: 19, scope: !683)
!837 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E", scope: !242, file: !676, line: 176, type: !838, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !840, retainedNodes: !841)
!838 = !DISubroutineType(types: !839)
!839 = !{!698, !715, !410, !504}
!840 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E", scope: !242, file: !676, line: 176, type: !838, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!841 = !{!842, !843, !844, !845, !847, !849, !851, !871}
!842 = !DILocalVariable(name: "self", arg: 1, scope: !837, file: !676, line: 176, type: !715)
!843 = !DILocalVariable(name: "layout", arg: 2, scope: !837, file: !676, line: 176, type: !410)
!844 = !DILocalVariable(name: "zeroed", arg: 3, scope: !837, file: !676, line: 176, type: !504)
!845 = !DILocalVariable(name: "size", scope: !846, file: !676, line: 180, type: !9, align: 8)
!846 = distinct !DILexicalBlock(scope: !837, file: !676, line: 180, column: 13)
!847 = !DILocalVariable(name: "raw_ptr", scope: !848, file: !676, line: 181, type: !547, align: 8)
!848 = distinct !DILexicalBlock(scope: !846, file: !676, line: 181, column: 17)
!849 = !DILocalVariable(name: "ptr", scope: !850, file: !676, line: 182, type: !231, align: 8)
!850 = distinct !DILexicalBlock(scope: !848, file: !676, line: 182, column: 17)
!851 = !DILocalVariable(name: "residual", scope: !852, file: !676, line: 182, type: !853, align: 1)
!852 = distinct !DILexicalBlock(scope: !848, file: !676, line: 182, column: 66)
!853 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !402, file: !2, align: 8, elements: !854, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!854 = !{!855}
!855 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !853, file: !2, align: 8, elements: !856, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!856 = !{!857, !867}
!857 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !855, file: !2, baseType: !858, align: 8)
!858 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !853, file: !2, align: 8, elements: !859, templateParams: !865, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!859 = !{!860}
!860 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !858, file: !2, baseType: !861, align: 8)
!861 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !862, file: !2, align: 8, elements: !863, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!862 = !DINamespace(name: "convert", scope: !36)
!863 = !{!864}
!864 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !861, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!865 = !{!866, !708}
!866 = !DITemplateTypeParameter(name: "T", type: !861)
!867 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !855, file: !2, baseType: !868, align: 8)
!868 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !853, file: !2, align: 8, elements: !869, templateParams: !865, identifier: "2d78e01b790a412d9e5db3ec421de039")
!869 = !{!870}
!870 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !868, file: !2, baseType: !709, align: 8)
!871 = !DILocalVariable(name: "val", scope: !872, file: !676, line: 182, type: !231, align: 8)
!872 = distinct !DILexicalBlock(scope: !848, file: !676, line: 182, column: 27)
!873 = !DILocation(line: 182, column: 66, scope: !852)
!874 = !DILocation(line: 517, column: 57, scope: !875, inlinedAt: !882)
!875 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17he3d720b7c911fd6dE", scope: !686, file: !646, line: 517, type: !876, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !878, retainedNodes: !879)
!876 = !DISubroutineType(types: !877)
!877 = !{!686, !231, !9}
!878 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17he3d720b7c911fd6dE", scope: !686, file: !646, line: 517, type: !876, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!879 = !{!880, !881}
!880 = !DILocalVariable(name: "data", arg: 1, scope: !875, file: !646, line: 517, type: !231)
!881 = !DILocalVariable(name: "len", scope: !875, file: !646, line: 517, type: !9, align: 8)
!882 = !DILocation(line: 178, column: 21, scope: !837)
!883 = !DILocation(line: 773, column: 56, scope: !884, inlinedAt: !890)
!884 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h89450f50c8cda0eeE", scope: !35, file: !358, line: 773, type: !885, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !887)
!885 = !DISubroutineType(types: !886)
!886 = !{!786, !547, !9}
!887 = !{!888, !889}
!888 = !DILocalVariable(name: "data", arg: 1, scope: !884, file: !358, line: 773, type: !547)
!889 = !DILocalVariable(name: "len", scope: !884, file: !358, line: 773, type: !9, align: 8)
!890 = !DILocation(line: 519, column: 38, scope: !875, inlinedAt: !882)
!891 = !DILocation(line: 130, column: 5, scope: !892, inlinedAt: !901)
!892 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0dfec1188c2b4d80E", scope: !894, file: !893, line: 128, type: !895, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !898)
!893 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!894 = !DINamespace(name: "metadata", scope: !35)
!895 = !DISubroutineType(types: !896)
!896 = !{!786, !897, !9}
!897 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!898 = !{!899, !900}
!899 = !DILocalVariable(name: "data_address", arg: 1, scope: !892, file: !893, line: 129, type: !897)
!900 = !DILocalVariable(name: "metadata", scope: !892, file: !893, line: 130, type: !9, align: 8)
!901 = !DILocation(line: 774, column: 5, scope: !884, inlinedAt: !890)
!902 = !DILocation(line: 1536, column: 32, scope: !903, inlinedAt: !908)
!903 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17hadbeca9a4a3cd47cE", scope: !35, file: !358, line: 1536, type: !904, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !906)
!904 = !DISubroutineType(types: !905)
!905 = !{!106, !151}
!906 = !{!907}
!907 = !DILocalVariable(name: "src", scope: !903, file: !358, line: 1536, type: !151, align: 8)
!908 = !DILocation(line: 96, column: 9, scope: !909, inlinedAt: !914)
!909 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17ha6802d9e9f2dffefE", scope: !243, file: !676, line: 92, type: !910, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !912)
!910 = !DISubroutineType(types: !911)
!911 = !{!547, !410}
!912 = !{!913}
!913 = !DILocalVariable(name: "layout", scope: !909, file: !676, line: 92, type: !410, align: 8)
!914 = !DILocation(line: 181, column: 73, scope: !846)
!915 = !DILocalVariable(name: "err", scope: !916, file: !917, line: 1207, type: !709, align: 1)
!916 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h3c6f51062cabe849E", scope: !918, file: !917, line: 1207, type: !932, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !942, declaration: !948, retainedNodes: !949)
!917 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!918 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !919, file: !2, size: 64, align: 64, elements: !920, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!919 = !DINamespace(name: "option", scope: !36)
!920 = !{!921}
!921 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !918, file: !2, size: 64, align: 64, elements: !922, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !931)
!922 = !{!923, !927}
!923 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !921, file: !2, baseType: !924, size: 64, align: 64, extraData: i128 0)
!924 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !918, file: !2, size: 64, align: 64, elements: !23, templateParams: !925, identifier: "153bcace1956b6211e8959704a624e41")
!925 = !{!926}
!926 = !DITemplateTypeParameter(name: "T", type: !231)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !921, file: !2, baseType: !928, size: 64, align: 64)
!928 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !918, file: !2, size: 64, align: 64, elements: !929, templateParams: !925, identifier: "7dd11dd161ed51293720a52a1a2243b")
!929 = !{!930}
!930 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !928, file: !2, baseType: !231, size: 64, align: 64)
!931 = !DIDerivedType(tag: DW_TAG_member, scope: !918, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!932 = !DISubroutineType(types: !933)
!933 = !{!934, !918, !709}
!934 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !402, file: !2, size: 64, align: 64, elements: !935, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!935 = !{!936}
!936 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !934, file: !2, size: 64, align: 64, elements: !937, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !947)
!937 = !{!938, !943}
!938 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !936, file: !2, baseType: !939, size: 64, align: 64)
!939 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !934, file: !2, size: 64, align: 64, elements: !940, templateParams: !942, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!940 = !{!941}
!941 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !939, file: !2, baseType: !231, size: 64, align: 64)
!942 = !{!926, !708}
!943 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !936, file: !2, baseType: !944, size: 64, align: 64, extraData: i128 0)
!944 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !934, file: !2, size: 64, align: 64, elements: !945, templateParams: !942, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!945 = !{!946}
!946 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !944, file: !2, baseType: !709, align: 8)
!947 = !DIDerivedType(tag: DW_TAG_member, scope: !934, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!948 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h3c6f51062cabe849E", scope: !918, file: !917, line: 1207, type: !932, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !942)
!949 = !{!950, !915, !951}
!950 = !DILocalVariable(name: "self", arg: 1, scope: !916, file: !917, line: 1207, type: !918)
!951 = !DILocalVariable(name: "v", scope: !952, file: !917, line: 1209, type: !231, align: 8)
!952 = distinct !DILexicalBlock(scope: !916, file: !917, line: 1209, column: 13)
!953 = !DILocation(line: 1207, column: 27, scope: !916, inlinedAt: !954)
!954 = !DILocation(line: 182, column: 49, scope: !848)
!955 = !DILocalVariable(name: "e", scope: !956, file: !957, line: 1950, type: !709, align: 1)
!956 = distinct !DILexicalBlock(scope: !958, file: !957, line: 1950, column: 13)
!957 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!958 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17hf1a21ffe6824451cE", scope: !959, file: !957, line: 1947, type: !960, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !942, retainedNodes: !979)
!959 = !DINamespace(name: "{impl#26}", scope: !402)
!960 = !DISubroutineType(types: !961)
!961 = !{!962, !934}
!962 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !963, file: !2, size: 64, align: 64, elements: !964, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!963 = !DINamespace(name: "control_flow", scope: !332)
!964 = !{!965}
!965 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !962, file: !2, size: 64, align: 64, elements: !966, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !978)
!966 = !{!967, !974}
!967 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !965, file: !2, baseType: !968, size: 64, align: 64)
!968 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !962, file: !2, size: 64, align: 64, elements: !969, templateParams: !971, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!969 = !{!970}
!970 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !968, file: !2, baseType: !231, size: 64, align: 64)
!971 = !{!972, !973}
!972 = !DITemplateTypeParameter(name: "B", type: !853)
!973 = !DITemplateTypeParameter(name: "C", type: !231)
!974 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !965, file: !2, baseType: !975, size: 64, align: 64, extraData: i128 0)
!975 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !962, file: !2, size: 64, align: 64, elements: !976, templateParams: !971, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!976 = !{!977}
!977 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !975, file: !2, baseType: !853, align: 8)
!978 = !DIDerivedType(tag: DW_TAG_member, scope: !962, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!979 = !{!980, !981, !955}
!980 = !DILocalVariable(name: "self", arg: 1, scope: !958, file: !957, line: 1947, type: !934)
!981 = !DILocalVariable(name: "v", scope: !982, file: !957, line: 1949, type: !231, align: 8)
!982 = distinct !DILexicalBlock(scope: !958, file: !957, line: 1949, column: 13)
!983 = !DILocation(line: 1950, column: 17, scope: !956, inlinedAt: !984)
!984 = !DILocation(line: 182, column: 27, scope: !848)
!985 = !DILocalVariable(name: "residual", scope: !986, file: !957, line: 1959, type: !853, align: 1)
!986 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h6c36cb58528e6642E", scope: !987, file: !957, line: 1959, type: !988, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1001, retainedNodes: !998)
!987 = !DINamespace(name: "{impl#27}", scope: !402)
!988 = !DISubroutineType(types: !989)
!989 = !{!698, !853, !990}
!990 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !991, size: 64, align: 64, dwarfAddressSpace: 0)
!991 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !992, file: !2, size: 192, align: 64, elements: !994, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!992 = !DINamespace(name: "location", scope: !993)
!993 = !DINamespace(name: "panic", scope: !36)
!994 = !{!995, !996, !997}
!995 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !991, file: !2, baseType: !247, size: 128, align: 64)
!996 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !991, file: !2, baseType: !513, size: 32, align: 32, offset: 128)
!997 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !991, file: !2, baseType: !513, size: 32, align: 32, offset: 160)
!998 = !{!985, !999}
!999 = !DILocalVariable(name: "e", scope: !1000, file: !957, line: 1961, type: !709, align: 1)
!1000 = distinct !DILexicalBlock(scope: !986, file: !957, line: 1961, column: 13)
!1001 = !{!707, !708, !1002}
!1002 = !DITemplateTypeParameter(name: "F", type: !709)
!1003 = !DILocation(line: 1959, column: 22, scope: !986, inlinedAt: !1004)
!1004 = !DILocation(line: 182, column: 27, scope: !852)
!1005 = !DILocation(line: 1961, column: 17, scope: !1000, inlinedAt: !1004)
!1006 = !DILocalVariable(name: "t", scope: !1007, file: !1008, line: 725, type: !709, align: 1)
!1007 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h7b1235b5dd08863fE", scope: !1009, file: !1008, line: 725, type: !1010, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1013, retainedNodes: !1012)
!1008 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!1009 = !DINamespace(name: "{impl#4}", scope: !862)
!1010 = !DISubroutineType(types: !1011)
!1011 = !{null, !709}
!1012 = !{!1006}
!1013 = !{!1014}
!1014 = !DITemplateTypeParameter(name: "T", type: !709)
!1015 = !DILocation(line: 725, column: 13, scope: !1007, inlinedAt: !1016)
!1016 = !DILocation(line: 1961, column: 27, scope: !1000, inlinedAt: !1004)
!1017 = !DILocation(line: 176, column: 19, scope: !837)
!1018 = !DILocation(line: 176, column: 26, scope: !837)
!1019 = !DILocalVariable(name: "self", arg: 1, scope: !1020, file: !394, line: 128, type: !1026)
!1020 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1024, retainedNodes: !1025)
!1021 = !DISubroutineType(types: !1022)
!1022 = !{!9, !1023}
!1023 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !410, size: 64, align: 64, dwarfAddressSpace: 0)
!1024 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1025 = !{!1019}
!1026 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !410, size: 64, align: 64, dwarfAddressSpace: 0)
!1027 = !DILocation(line: 128, column: 23, scope: !1020, inlinedAt: !1028)
!1028 = !DILocation(line: 177, column: 22, scope: !837)
!1029 = !DILocalVariable(name: "self", arg: 1, scope: !1030, file: !394, line: 214, type: !1026)
!1030 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hd737e028d7059af1E", scope: !410, file: !394, line: 214, type: !1031, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1033, retainedNodes: !1034)
!1031 = !DISubroutineType(types: !1032)
!1032 = !{!231, !1023}
!1033 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hd737e028d7059af1E", scope: !410, file: !394, line: 214, type: !1031, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1034 = !{!1029}
!1035 = !DILocation(line: 214, column: 27, scope: !1030, inlinedAt: !1036)
!1036 = !DILocation(line: 178, column: 58, scope: !837)
!1037 = !DILocalVariable(name: "self", arg: 1, scope: !1038, file: !394, line: 139, type: !1026)
!1038 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !410, file: !394, line: 139, type: !1021, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1039, retainedNodes: !1040)
!1039 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !410, file: !394, line: 139, type: !1021, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!1040 = !{!1037}
!1041 = !DILocation(line: 139, column: 24, scope: !1038, inlinedAt: !1042)
!1042 = !DILocation(line: 216, column: 76, scope: !1030, inlinedAt: !1036)
!1043 = !DILocation(line: 176, column: 42, scope: !837)
!1044 = !DILocation(line: 517, column: 39, scope: !875, inlinedAt: !882)
!1045 = !DILocalVariable(name: "self", arg: 1, scope: !1046, file: !646, line: 325, type: !231)
!1046 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !1047)
!1047 = !{!1045}
!1048 = !DILocation(line: 325, column: 25, scope: !1046, inlinedAt: !1049)
!1049 = !DILocation(line: 519, column: 75, scope: !875, inlinedAt: !882)
!1050 = !DILocation(line: 181, column: 21, scope: !848)
!1051 = !DILocation(line: 1947, column: 15, scope: !958, inlinedAt: !984)
!1052 = !DILocation(line: 1207, column: 21, scope: !916, inlinedAt: !954)
!1053 = !DILocation(line: 129, column: 9, scope: !1020, inlinedAt: !1028)
!1054 = !DILocation(line: 180, column: 13, scope: !846)
!1055 = !DILocalVariable(name: "len", arg: 2, scope: !1056, file: !646, line: 517, type: !9)
!1056 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17he3d720b7c911fd6dE", scope: !686, file: !646, line: 517, type: !876, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !878, retainedNodes: !1057)
!1057 = !{!1058, !1055}
!1058 = !DILocalVariable(name: "data", arg: 1, scope: !1056, file: !646, line: 517, type: !231)
!1059 = !DILocation(line: 517, column: 57, scope: !1056, inlinedAt: !1060)
!1060 = !DILocation(line: 183, column: 20, scope: !850)
!1061 = !DILocalVariable(name: "len", arg: 2, scope: !1062, file: !358, line: 773, type: !9)
!1062 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h89450f50c8cda0eeE", scope: !35, file: !358, line: 773, type: !885, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1063)
!1063 = !{!1064, !1061}
!1064 = !DILocalVariable(name: "data", arg: 1, scope: !1062, file: !358, line: 773, type: !547)
!1065 = !DILocation(line: 773, column: 56, scope: !1062, inlinedAt: !1066)
!1066 = !DILocation(line: 519, column: 38, scope: !1056, inlinedAt: !1060)
!1067 = !DILocalVariable(name: "metadata", arg: 2, scope: !1068, file: !893, line: 130, type: !9)
!1068 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0dfec1188c2b4d80E", scope: !894, file: !893, line: 128, type: !895, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1069)
!1069 = !{!1070, !1067}
!1070 = !DILocalVariable(name: "data_address", arg: 1, scope: !1068, file: !893, line: 129, type: !897)
!1071 = !DILocation(line: 130, column: 5, scope: !1068, inlinedAt: !1072)
!1072 = !DILocation(line: 774, column: 5, scope: !1062, inlinedAt: !1066)
!1073 = !DILocation(line: 177, column: 9, scope: !837)
!1074 = !DILocation(line: 140, column: 9, scope: !1038, inlinedAt: !1042)
!1075 = !DILocalVariable(name: "self", arg: 1, scope: !1076, file: !444, line: 95, type: !414)
!1076 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !445, retainedNodes: !1077)
!1077 = !{!1075}
!1078 = !DILocation(line: 95, column: 27, scope: !1076, inlinedAt: !1079)
!1079 = !DILocation(line: 140, column: 20, scope: !1038, inlinedAt: !1042)
!1080 = !DILocation(line: 96, column: 9, scope: !1076, inlinedAt: !1079)
!1081 = !DILocalVariable(name: "addr", arg: 1, scope: !1082, file: !358, line: 600, type: !9)
!1082 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h7a84f6f995053c6dE", scope: !35, file: !358, line: 600, type: !1083, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1085)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!547, !9}
!1085 = !{!1081}
!1086 = !DILocation(line: 600, column: 29, scope: !1082, inlinedAt: !1087)
!1087 = !DILocation(line: 216, column: 41, scope: !1030, inlinedAt: !1036)
!1088 = !DILocation(line: 606, column: 14, scope: !1082, inlinedAt: !1087)
!1089 = !DILocalVariable(name: "ptr", arg: 1, scope: !1090, file: !646, line: 197, type: !547)
!1090 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !1091)
!1091 = !{!1089}
!1092 = !DILocation(line: 197, column: 39, scope: !1090, inlinedAt: !1093)
!1093 = !DILocation(line: 216, column: 18, scope: !1030, inlinedAt: !1036)
!1094 = !DILocalVariable(name: "ptr", arg: 1, scope: !1095, file: !646, line: 200, type: !547)
!1095 = !DILexicalBlockFile(scope: !1096, file: !646, discriminator: 0)
!1096 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1097)
!1097 = !{!1094}
!1098 = !DILocation(line: 200, column: 13, scope: !1095, inlinedAt: !1099)
!1099 = !DILocation(line: 2519, column: 13, scope: !1100, inlinedAt: !1093)
!1100 = !DILexicalBlockFile(scope: !1090, file: !486, discriminator: 0)
!1101 = !DILocalVariable(name: "self", arg: 1, scope: !1102, file: !797, line: 34, type: !547)
!1102 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1103)
!1103 = !{!1101}
!1104 = !DILocation(line: 34, column: 26, scope: !1102, inlinedAt: !1105)
!1105 = !DILocation(line: 200, column: 138, scope: !1095, inlinedAt: !1099)
!1106 = !DILocation(line: 201, column: 13, scope: !1090, inlinedAt: !1093)
!1107 = !DILocation(line: 326, column: 9, scope: !1046, inlinedAt: !1049)
!1108 = !DILocation(line: 773, column: 42, scope: !884, inlinedAt: !890)
!1109 = !DILocalVariable(name: "self", arg: 1, scope: !1110, file: !797, line: 58, type: !547)
!1110 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !827, file: !797, line: 58, type: !1111, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1114, retainedNodes: !1113)
!1111 = !DISubroutineType(types: !1112)
!1112 = !{!897, !547}
!1113 = !{!1109}
!1114 = !{!236, !1115}
!1115 = !DITemplateTypeParameter(name: "U", type: !7)
!1116 = !DILocation(line: 58, column: 26, scope: !1110, inlinedAt: !1117)
!1117 = !DILocation(line: 774, column: 29, scope: !884, inlinedAt: !890)
!1118 = !DILocation(line: 59, column: 9, scope: !1110, inlinedAt: !1117)
!1119 = !DILocation(line: 129, column: 5, scope: !892, inlinedAt: !901)
!1120 = !DILocation(line: 135, column: 36, scope: !892, inlinedAt: !901)
!1121 = !DILocation(line: 135, column: 14, scope: !892, inlinedAt: !901)
!1122 = !DILocalVariable(name: "ptr", arg: 1, scope: !1123, file: !646, line: 197, type: !786)
!1123 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he8683aef514a6132E", scope: !686, file: !646, line: 197, type: !1124, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1126, retainedNodes: !1127)
!1124 = !DISubroutineType(types: !1125)
!1125 = !{!686, !786}
!1126 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he8683aef514a6132E", scope: !686, file: !646, line: 197, type: !1124, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1127 = !{!1122}
!1128 = !DILocation(line: 197, column: 39, scope: !1123, inlinedAt: !1129)
!1129 = !DILocation(line: 519, column: 18, scope: !875, inlinedAt: !882)
!1130 = !DILocalVariable(name: "ptr", arg: 1, scope: !1131, file: !646, line: 200, type: !786)
!1131 = !DILexicalBlockFile(scope: !1132, file: !646, discriminator: 0)
!1132 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6f58bdb89f5ea48aE", scope: !817, file: !486, line: 2507, type: !1133, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1135)
!1133 = !DISubroutineType(types: !1134)
!1134 = !{null, !786}
!1135 = !{!1130}
!1136 = !DILocation(line: 200, column: 13, scope: !1131, inlinedAt: !1137)
!1137 = !DILocation(line: 2519, column: 13, scope: !1138, inlinedAt: !1129)
!1138 = !DILexicalBlockFile(scope: !1123, file: !486, discriminator: 0)
!1139 = !DILocalVariable(name: "self", arg: 1, scope: !1140, file: !797, line: 34, type: !786)
!1140 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6319ee7e7a72623bE", scope: !827, file: !797, line: 34, type: !1141, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1143)
!1141 = !DISubroutineType(types: !1142)
!1142 = !{!504, !786}
!1143 = !{!1139}
!1144 = !DILocation(line: 34, column: 26, scope: !1140, inlinedAt: !1145)
!1145 = !DILocation(line: 200, column: 138, scope: !1131, inlinedAt: !1137)
!1146 = !DILocation(line: 201, column: 13, scope: !1123, inlinedAt: !1129)
!1147 = !DILocation(line: 178, column: 18, scope: !837)
!1148 = !DILocation(line: 178, column: 72, scope: !837)
!1149 = !DILocation(line: 181, column: 34, scope: !846)
!1150 = !DILocation(line: 186, column: 6, scope: !837)
!1151 = !DILocation(line: 181, column: 79, scope: !846)
!1152 = !DILocation(line: 92, column: 21, scope: !909, inlinedAt: !914)
!1153 = !DILocalVariable(name: "self", scope: !1154, file: !394, line: 128, type: !1026, align: 8)
!1154 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1024, retainedNodes: !1155)
!1155 = !{!1153}
!1156 = !DILocation(line: 128, column: 23, scope: !1154, inlinedAt: !1157)
!1157 = !DILocation(line: 98, column: 29, scope: !909, inlinedAt: !914)
!1158 = !DILocalVariable(name: "self", scope: !1159, file: !394, line: 139, type: !1026, align: 8)
!1159 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !410, file: !394, line: 139, type: !1021, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1039, retainedNodes: !1160)
!1160 = !{!1158}
!1161 = !DILocation(line: 139, column: 24, scope: !1159, inlinedAt: !1162)
!1162 = !DILocation(line: 98, column: 44, scope: !909, inlinedAt: !914)
!1163 = !DILocalVariable(name: "self", arg: 1, scope: !1164, file: !444, line: 95, type: !414)
!1164 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !445, retainedNodes: !1165)
!1165 = !{!1163}
!1166 = !DILocation(line: 95, column: 27, scope: !1164, inlinedAt: !1167)
!1167 = !DILocation(line: 140, column: 20, scope: !1159, inlinedAt: !1162)
!1168 = !DILocation(line: 1543, column: 9, scope: !903, inlinedAt: !908)
!1169 = !DILocation(line: 96, column: 9, scope: !1164, inlinedAt: !1167)
!1170 = !DILocation(line: 98, column: 9, scope: !909, inlinedAt: !914)
!1171 = !DILocation(line: 181, column: 31, scope: !846)
!1172 = !DILocation(line: 181, column: 56, scope: !846)
!1173 = !DILocalVariable(name: "layout", scope: !1174, file: !676, line: 169, type: !410, align: 8)
!1174 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h0df22896c6793412E", scope: !243, file: !676, line: 169, type: !910, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1175)
!1175 = !{!1173}
!1176 = !DILocation(line: 169, column: 28, scope: !1174, inlinedAt: !1177)
!1177 = !DILocation(line: 181, column: 43, scope: !846)
!1178 = !DILocalVariable(name: "self", scope: !1179, file: !394, line: 128, type: !1026, align: 8)
!1179 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1024, retainedNodes: !1180)
!1180 = !{!1178}
!1181 = !DILocation(line: 128, column: 23, scope: !1179, inlinedAt: !1182)
!1182 = !DILocation(line: 170, column: 41, scope: !1174, inlinedAt: !1177)
!1183 = !DILocalVariable(name: "self", scope: !1184, file: !394, line: 139, type: !1026, align: 8)
!1184 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !410, file: !394, line: 139, type: !1021, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1039, retainedNodes: !1185)
!1185 = !{!1183}
!1186 = !DILocation(line: 139, column: 24, scope: !1184, inlinedAt: !1187)
!1187 = !DILocation(line: 170, column: 56, scope: !1174, inlinedAt: !1177)
!1188 = !DILocalVariable(name: "self", arg: 1, scope: !1189, file: !444, line: 95, type: !414)
!1189 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !445, retainedNodes: !1190)
!1190 = !{!1188}
!1191 = !DILocation(line: 95, column: 27, scope: !1189, inlinedAt: !1192)
!1192 = !DILocation(line: 140, column: 20, scope: !1184, inlinedAt: !1187)
!1193 = !DILocation(line: 96, column: 9, scope: !1189, inlinedAt: !1192)
!1194 = !DILocation(line: 170, column: 14, scope: !1174, inlinedAt: !1177)
!1195 = !DILocation(line: 182, column: 40, scope: !848)
!1196 = !DILocalVariable(name: "ptr", arg: 1, scope: !1197, file: !646, line: 222, type: !547)
!1197 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h52081ad52fd37652E", scope: !231, file: !646, line: 222, type: !1198, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1200, retainedNodes: !1201)
!1198 = !DISubroutineType(types: !1199)
!1199 = !{!918, !547}
!1200 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h52081ad52fd37652E", scope: !231, file: !646, line: 222, type: !1198, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1201 = !{!1196}
!1202 = !DILocation(line: 222, column: 22, scope: !1197, inlinedAt: !984)
!1203 = !DILocalVariable(name: "self", arg: 1, scope: !1204, file: !797, line: 34, type: !547)
!1204 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1205)
!1205 = !{!1203}
!1206 = !DILocation(line: 34, column: 26, scope: !1204, inlinedAt: !1207)
!1207 = !DILocation(line: 223, column: 17, scope: !1197, inlinedAt: !984)
!1208 = !DILocalVariable(name: "ptr", arg: 1, scope: !1209, file: !797, line: 36, type: !547)
!1209 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hba8aba3a6a017e12E", scope: !1210, file: !797, line: 36, type: !828, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1211)
!1210 = !DINamespace(name: "is_null", scope: !827)
!1211 = !{!1208}
!1212 = !DILocation(line: 36, column: 25, scope: !1209, inlinedAt: !1213)
!1213 = !DILocation(line: 51, column: 18, scope: !1204, inlinedAt: !1207)
!1214 = !DILocalVariable(name: "self", arg: 1, scope: !1215, file: !797, line: 210, type: !547)
!1215 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hb17e272575a1a09cE", scope: !827, file: !797, line: 210, type: !1216, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1218)
!1216 = !DISubroutineType(types: !1217)
!1217 = !{!9, !547}
!1218 = !{!1214}
!1219 = !DILocation(line: 210, column: 17, scope: !1215, inlinedAt: !1220)
!1220 = !DILocation(line: 37, column: 17, scope: !1209, inlinedAt: !1213)
!1221 = !DILocalVariable(name: "self", arg: 1, scope: !1222, file: !797, line: 58, type: !547)
!1222 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !827, file: !797, line: 58, type: !1111, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1114, retainedNodes: !1223)
!1223 = !{!1221}
!1224 = !DILocation(line: 58, column: 26, scope: !1222, inlinedAt: !1225)
!1225 = !DILocation(line: 214, column: 38, scope: !1215, inlinedAt: !1220)
!1226 = !DILocalVariable(name: "ptr", arg: 1, scope: !1227, file: !646, line: 197, type: !547)
!1227 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !1228)
!1228 = !{!1226}
!1229 = !DILocation(line: 197, column: 39, scope: !1227, inlinedAt: !1230)
!1230 = !DILocation(line: 225, column: 27, scope: !1197, inlinedAt: !984)
!1231 = !DILocalVariable(name: "ptr", arg: 1, scope: !1232, file: !646, line: 200, type: !547)
!1232 = !DILexicalBlockFile(scope: !1233, file: !646, discriminator: 0)
!1233 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1234)
!1234 = !{!1231}
!1235 = !DILocation(line: 200, column: 13, scope: !1232, inlinedAt: !1236)
!1236 = !DILocation(line: 2519, column: 13, scope: !1237, inlinedAt: !1230)
!1237 = !DILexicalBlockFile(scope: !1227, file: !486, discriminator: 0)
!1238 = !DILocalVariable(name: "self", arg: 1, scope: !1239, file: !797, line: 34, type: !547)
!1239 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1240)
!1240 = !{!1238}
!1241 = !DILocation(line: 34, column: 26, scope: !1239, inlinedAt: !1242)
!1242 = !DILocation(line: 200, column: 138, scope: !1232, inlinedAt: !1236)
!1243 = !DILocation(line: 214, column: 18, scope: !1215, inlinedAt: !1220)
!1244 = !DILocation(line: 37, column: 13, scope: !1209, inlinedAt: !1213)
!1245 = !DILocation(line: 223, column: 12, scope: !1197, inlinedAt: !984)
!1246 = !DILocation(line: 227, column: 13, scope: !1197, inlinedAt: !984)
!1247 = !DILocation(line: 223, column: 9, scope: !1197, inlinedAt: !984)
!1248 = !DILocation(line: 201, column: 13, scope: !1227, inlinedAt: !1230)
!1249 = !DILocation(line: 225, column: 13, scope: !1197, inlinedAt: !984)
!1250 = !DILocation(line: 1208, column: 15, scope: !916, inlinedAt: !954)
!1251 = !DILocation(line: 1208, column: 9, scope: !916, inlinedAt: !954)
!1252 = !DILocation(line: 1210, column: 21, scope: !916, inlinedAt: !954)
!1253 = !DILocation(line: 1210, column: 28, scope: !916, inlinedAt: !954)
!1254 = !DILocation(line: 1209, column: 18, scope: !916, inlinedAt: !954)
!1255 = !DILocation(line: 1209, column: 18, scope: !952, inlinedAt: !954)
!1256 = !DILocation(line: 1209, column: 24, scope: !952, inlinedAt: !954)
!1257 = !DILocation(line: 1209, column: 28, scope: !916, inlinedAt: !954)
!1258 = !DILocation(line: 1948, column: 15, scope: !958, inlinedAt: !984)
!1259 = !DILocation(line: 1948, column: 9, scope: !958, inlinedAt: !984)
!1260 = !DILocation(line: 1949, column: 16, scope: !958, inlinedAt: !984)
!1261 = !DILocation(line: 1949, column: 16, scope: !982, inlinedAt: !984)
!1262 = !DILocation(line: 1949, column: 22, scope: !982, inlinedAt: !984)
!1263 = !DILocation(line: 1949, column: 45, scope: !958, inlinedAt: !984)
!1264 = !DILocation(line: 1950, column: 23, scope: !956, inlinedAt: !984)
!1265 = !DILocation(line: 1950, column: 48, scope: !958, inlinedAt: !984)
!1266 = !DILocation(line: 182, column: 21, scope: !850)
!1267 = !DILocation(line: 182, column: 27, scope: !872)
!1268 = !DILocation(line: 517, column: 39, scope: !1056, inlinedAt: !1060)
!1269 = !DILocalVariable(name: "self", arg: 1, scope: !1270, file: !646, line: 325, type: !231)
!1270 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !1271)
!1271 = !{!1269}
!1272 = !DILocation(line: 325, column: 25, scope: !1270, inlinedAt: !1273)
!1273 = !DILocation(line: 519, column: 75, scope: !1056, inlinedAt: !1060)
!1274 = !DILocation(line: 326, column: 9, scope: !1270, inlinedAt: !1273)
!1275 = !DILocation(line: 773, column: 42, scope: !1062, inlinedAt: !1066)
!1276 = !DILocalVariable(name: "self", arg: 1, scope: !1277, file: !797, line: 58, type: !547)
!1277 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !827, file: !797, line: 58, type: !1111, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1114, retainedNodes: !1278)
!1278 = !{!1276}
!1279 = !DILocation(line: 58, column: 26, scope: !1277, inlinedAt: !1280)
!1280 = !DILocation(line: 774, column: 29, scope: !1062, inlinedAt: !1066)
!1281 = !DILocation(line: 59, column: 9, scope: !1277, inlinedAt: !1280)
!1282 = !DILocation(line: 129, column: 5, scope: !1068, inlinedAt: !1072)
!1283 = !DILocation(line: 135, column: 36, scope: !1068, inlinedAt: !1072)
!1284 = !DILocation(line: 135, column: 14, scope: !1068, inlinedAt: !1072)
!1285 = !DILocalVariable(name: "ptr", arg: 1, scope: !1286, file: !646, line: 197, type: !786)
!1286 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he8683aef514a6132E", scope: !686, file: !646, line: 197, type: !1124, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1126, retainedNodes: !1287)
!1287 = !{!1285}
!1288 = !DILocation(line: 197, column: 39, scope: !1286, inlinedAt: !1289)
!1289 = !DILocation(line: 519, column: 18, scope: !1056, inlinedAt: !1060)
!1290 = !DILocalVariable(name: "ptr", arg: 1, scope: !1291, file: !646, line: 200, type: !786)
!1291 = !DILexicalBlockFile(scope: !1292, file: !646, discriminator: 0)
!1292 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6f58bdb89f5ea48aE", scope: !817, file: !486, line: 2507, type: !1133, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1293)
!1293 = !{!1290}
!1294 = !DILocation(line: 200, column: 13, scope: !1291, inlinedAt: !1295)
!1295 = !DILocation(line: 2519, column: 13, scope: !1296, inlinedAt: !1289)
!1296 = !DILexicalBlockFile(scope: !1286, file: !486, discriminator: 0)
!1297 = !DILocalVariable(name: "self", arg: 1, scope: !1298, file: !797, line: 34, type: !786)
!1298 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6319ee7e7a72623bE", scope: !827, file: !797, line: 34, type: !1141, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1299)
!1299 = !{!1297}
!1300 = !DILocation(line: 34, column: 26, scope: !1298, inlinedAt: !1301)
!1301 = !DILocation(line: 200, column: 138, scope: !1291, inlinedAt: !1295)
!1302 = !DILocation(line: 201, column: 13, scope: !1286, inlinedAt: !1289)
!1303 = !DILocation(line: 183, column: 17, scope: !850)
!1304 = !DILocation(line: 184, column: 13, scope: !837)
!1305 = !DILocation(line: 1961, column: 23, scope: !1000, inlinedAt: !1004)
!1306 = distinct !DISubprogram(name: "into_raw<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h4a0949f76c9ea37fE", scope: !1308, file: !1307, line: 1051, type: !1310, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1316, retainedNodes: !1314)
!1307 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1308 = !DINamespace(name: "{impl#7}", scope: !1309)
!1309 = !DINamespace(name: "boxed", scope: !105)
!1310 = !DISubroutineType(types: !1311)
!1311 = !{!1312, !1313}
!1312 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut bool", baseType: !504, size: 64, align: 64, dwarfAddressSpace: 0)
!1313 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<bool, alloc::alloc::Global>", baseType: !504, size: 64, align: 64, dwarfAddressSpace: 0)
!1314 = !{!1315}
!1315 = !DILocalVariable(name: "b", arg: 1, scope: !1306, file: !1307, line: 1051, type: !1313)
!1316 = !{!1317, !245}
!1317 = !DITemplateTypeParameter(name: "T", type: !504)
!1318 = !DILocation(line: 1051, column: 21, scope: !1306)
!1319 = !DILocalVariable(name: "b", arg: 1, scope: !1320, file: !1307, line: 1103, type: !1313)
!1320 = distinct !DISubprogram(name: "into_raw_with_allocator<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17ha99f88e382fd3560E", scope: !1308, file: !1307, line: 1103, type: !1321, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1316, retainedNodes: !1327)
!1321 = !DISubroutineType(types: !1322)
!1322 = !{!1323, !1313}
!1323 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut bool, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1324, templateParams: !23, identifier: "32b34ed20aa78da63cd7d7f4b83a0a3f")
!1324 = !{!1325, !1326}
!1325 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1323, file: !2, baseType: !1312, size: 64, align: 64)
!1326 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1323, file: !2, baseType: !242, align: 8, offset: 64)
!1327 = !{!1319, !1328, !1340}
!1328 = !DILocalVariable(name: "leaked", scope: !1329, file: !1307, line: 1104, type: !1330, align: 8)
!1329 = distinct !DILexicalBlock(scope: !1320, file: !1307, line: 1104, column: 9)
!1330 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<bool>", scope: !228, file: !2, size: 64, align: 64, elements: !1331, templateParams: !1337, identifier: "8e8ede9ddc016ee3f8d149190a261de0")
!1331 = !{!1332, !1338}
!1332 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1330, file: !2, baseType: !1333, size: 64, align: 64)
!1333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<bool>", scope: !232, file: !2, size: 64, align: 64, elements: !1334, templateParams: !1337, identifier: "d7cf1ec751b6ac7732b3ecd0c5e3fa2e")
!1334 = !{!1335}
!1335 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1333, file: !2, baseType: !1336, size: 64, align: 64)
!1336 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const bool", baseType: !504, size: 64, align: 64, dwarfAddressSpace: 0)
!1337 = !{!1317}
!1338 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1330, file: !2, baseType: !1339, align: 8)
!1339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<bool>", scope: !239, file: !2, align: 8, elements: !23, templateParams: !1337, identifier: "e5709618f8756784eb2647141cbc845e")
!1340 = !DILocalVariable(name: "alloc", scope: !1329, file: !1307, line: 1104, type: !242, align: 1)
!1341 = !DILocation(line: 1103, column: 36, scope: !1320, inlinedAt: !1342)
!1342 = !DILocation(line: 1052, column: 9, scope: !1306)
!1343 = !DILocalVariable(name: "b", arg: 1, scope: !1344, file: !1307, line: 1115, type: !1313)
!1344 = distinct !DISubprogram(name: "into_unique<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h442f3cefdda7a8b6E", scope: !1308, file: !1307, line: 1115, type: !1345, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1316, retainedNodes: !1351)
!1345 = !DISubroutineType(types: !1346)
!1346 = !{!1347, !1313}
!1347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<bool>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1348, templateParams: !23, identifier: "5042976d146747fa28e2c2fd481bcbf4")
!1348 = !{!1349, !1350}
!1349 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1347, file: !2, baseType: !1330, size: 64, align: 64)
!1350 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1347, file: !2, baseType: !242, align: 8, offset: 64)
!1351 = !{!1343, !1352}
!1352 = !DILocalVariable(name: "alloc", scope: !1353, file: !1307, line: 1121, type: !242, align: 1)
!1353 = distinct !DILexicalBlock(scope: !1344, file: !1307, line: 1121, column: 9)
!1354 = !DILocation(line: 1115, column: 24, scope: !1344, inlinedAt: !1355)
!1355 = !DILocation(line: 1104, column: 31, scope: !1320, inlinedAt: !1342)
!1356 = !DILocalVariable(name: "src", scope: !1357, file: !358, line: 1146, type: !1364, align: 8)
!1357 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h14b0fc27360e7c12E", scope: !35, file: !358, line: 1146, type: !1358, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1362, retainedNodes: !1361)
!1358 = !DISubroutineType(types: !1359)
!1359 = !{null, !1360}
!1360 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !242, size: 64, align: 64, dwarfAddressSpace: 0)
!1361 = !{!1356}
!1362 = !{!1363}
!1363 = !DITemplateTypeParameter(name: "T", type: !242)
!1364 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !242, size: 64, align: 64, dwarfAddressSpace: 0)
!1365 = !DILocation(line: 1146, column: 29, scope: !1357, inlinedAt: !1366)
!1366 = !DILocation(line: 1121, column: 30, scope: !1344, inlinedAt: !1355)
!1367 = !DILocalVariable(name: "b", arg: 1, scope: !1368, file: !1307, line: 1174, type: !1313)
!1368 = distinct !DISubprogram(name: "leak<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h0018ceacc6f8d5bcE", scope: !1308, file: !1307, line: 1174, type: !1369, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1316, retainedNodes: !1372)
!1369 = !DISubroutineType(types: !1370)
!1370 = !{!1371, !1313}
!1371 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut bool", baseType: !504, size: 64, align: 64, dwarfAddressSpace: 0)
!1372 = !{!1367}
!1373 = !DILocation(line: 1174, column: 21, scope: !1368, inlinedAt: !1374)
!1374 = !DILocation(line: 1122, column: 23, scope: !1353, inlinedAt: !1355)
!1375 = !DILocalVariable(name: "value", arg: 1, scope: !1376, file: !1377, line: 70, type: !1313)
!1376 = distinct !DISubprogram(name: "new<alloc::boxed::Box<bool, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hd4d5107c1ecfedc9E", scope: !1378, file: !1377, line: 70, type: !1385, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1383, declaration: !1387, retainedNodes: !1388)
!1377 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1378 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<bool, alloc::alloc::Global>>", scope: !1379, file: !2, size: 64, align: 64, elements: !1381, templateParams: !1383, identifier: "a7eb9627a342d3053078c5784feceb03")
!1379 = !DINamespace(name: "manually_drop", scope: !1380)
!1380 = !DINamespace(name: "mem", scope: !36)
!1381 = !{!1382}
!1382 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1378, file: !2, baseType: !1313, size: 64, align: 64)
!1383 = !{!1384}
!1384 = !DITemplateTypeParameter(name: "T", type: !1313)
!1385 = !DISubroutineType(types: !1386)
!1386 = !{!1378, !1313}
!1387 = !DISubprogram(name: "new<alloc::boxed::Box<bool, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hd4d5107c1ecfedc9E", scope: !1378, file: !1377, line: 70, type: !1385, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1383)
!1388 = !{!1375}
!1389 = !DILocation(line: 70, column: 22, scope: !1376, inlinedAt: !1390)
!1390 = !DILocation(line: 1178, column: 24, scope: !1368, inlinedAt: !1374)
!1391 = !DILocation(line: 1104, column: 22, scope: !1329, inlinedAt: !1342)
!1392 = !DILocation(line: 1121, column: 13, scope: !1353, inlinedAt: !1355)
!1393 = !DILocalVariable(name: "self", arg: 1, scope: !1394, file: !1377, line: 152, type: !1401)
!1394 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<bool, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h19cf329c65738cacE", scope: !1395, file: !1377, line: 152, type: !1396, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1383, retainedNodes: !1400)
!1395 = !DINamespace(name: "{impl#2}", scope: !1379)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{!1398, !1399}
!1398 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<bool, alloc::alloc::Global>", baseType: !1313, size: 64, align: 64, dwarfAddressSpace: 0)
!1399 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<bool, alloc::alloc::Global>>", baseType: !1378, size: 64, align: 64, dwarfAddressSpace: 0)
!1400 = !{!1393}
!1401 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<bool, alloc::alloc::Global>>", baseType: !1378, size: 64, align: 64, dwarfAddressSpace: 0)
!1402 = !DILocation(line: 152, column: 14, scope: !1394, inlinedAt: !1390)
!1403 = !DILocalVariable(name: "self", scope: !1404, file: !609, line: 106, type: !1330, align: 8)
!1404 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0e21c0f8dffc49b5E", scope: !1330, file: !609, line: 106, type: !1405, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, declaration: !1407, retainedNodes: !1408)
!1405 = !DISubroutineType(types: !1406)
!1406 = !{!1312, !1330}
!1407 = !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0e21c0f8dffc49b5E", scope: !1330, file: !609, line: 106, type: !1405, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1337)
!1408 = !{!1403}
!1409 = !DILocation(line: 106, column: 25, scope: !1404, inlinedAt: !1410)
!1410 = !DILocation(line: 1178, column: 52, scope: !1368, inlinedAt: !1374)
!1411 = !DILocation(line: 1104, column: 14, scope: !1329, inlinedAt: !1342)
!1412 = !DILocalVariable(name: "pointer", arg: 1, scope: !1413, file: !609, line: 194, type: !1333)
!1413 = distinct !DISubprogram(name: "from<bool>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h5f451945d54a6191E", scope: !1414, file: !609, line: 194, type: !1415, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, retainedNodes: !1417)
!1414 = !DINamespace(name: "{impl#11}", scope: !228)
!1415 = !DISubroutineType(types: !1416)
!1416 = !{!1330, !1333}
!1417 = !{!1412}
!1418 = !DILocation(line: 194, column: 13, scope: !1413, inlinedAt: !1419)
!1419 = !DILocation(line: 184, column: 9, scope: !1420, inlinedAt: !1426)
!1420 = distinct !DISubprogram(name: "from<bool>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h649e46d7aa7fda74E", scope: !1421, file: !609, line: 183, type: !1422, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, retainedNodes: !1424)
!1421 = !DINamespace(name: "{impl#10}", scope: !228)
!1422 = !DISubroutineType(types: !1423)
!1423 = !{!1330, !1371}
!1424 = !{!1425}
!1425 = !DILocalVariable(name: "reference", arg: 1, scope: !1420, file: !609, line: 183, type: !1312)
!1426 = !DILocation(line: 1122, column: 10, scope: !1353, inlinedAt: !1355)
!1427 = !DILocalVariable(name: "self", scope: !1428, file: !609, line: 106, type: !1330, align: 8)
!1428 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0e21c0f8dffc49b5E", scope: !1330, file: !609, line: 106, type: !1405, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, declaration: !1407, retainedNodes: !1429)
!1429 = !{!1427}
!1430 = !DILocation(line: 106, column: 25, scope: !1428, inlinedAt: !1431)
!1431 = !DILocation(line: 1105, column: 17, scope: !1329, inlinedAt: !1342)
!1432 = !DILocalVariable(name: "self", arg: 1, scope: !1433, file: !646, line: 325, type: !1333)
!1433 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1263bc2880b8ef99E", scope: !1333, file: !646, line: 325, type: !1434, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, declaration: !1436, retainedNodes: !1437)
!1434 = !DISubroutineType(types: !1435)
!1435 = !{!1312, !1333}
!1436 = !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1263bc2880b8ef99E", scope: !1333, file: !646, line: 325, type: !1434, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1337)
!1437 = !{!1432}
!1438 = !DILocation(line: 325, column: 25, scope: !1433, inlinedAt: !1439)
!1439 = !DILocation(line: 107, column: 22, scope: !1428, inlinedAt: !1431)
!1440 = !DILocation(line: 71, column: 9, scope: !1376, inlinedAt: !1390)
!1441 = !DILocalVariable(name: "self", arg: 1, scope: !1442, file: !646, line: 325, type: !1333)
!1442 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1263bc2880b8ef99E", scope: !1333, file: !646, line: 325, type: !1434, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, declaration: !1436, retainedNodes: !1443)
!1443 = !{!1441}
!1444 = !DILocation(line: 325, column: 25, scope: !1442, inlinedAt: !1445)
!1445 = !DILocation(line: 107, column: 22, scope: !1404, inlinedAt: !1410)
!1446 = !DILocation(line: 326, column: 9, scope: !1442, inlinedAt: !1445)
!1447 = !DILocation(line: 183, column: 13, scope: !1420, inlinedAt: !1426)
!1448 = !DILocalVariable(name: "reference", arg: 1, scope: !1449, file: !646, line: 809, type: !1312)
!1449 = distinct !DISubprogram(name: "from<bool>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h8b5c67d92c07722eE", scope: !1450, file: !646, line: 809, type: !1451, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, retainedNodes: !1453)
!1450 = !DINamespace(name: "{impl#17}", scope: !232)
!1451 = !DISubroutineType(types: !1452)
!1452 = !{!1333, !1371}
!1453 = !{!1448}
!1454 = !DILocation(line: 809, column: 13, scope: !1449, inlinedAt: !1455)
!1455 = !DILocation(line: 184, column: 20, scope: !1420, inlinedAt: !1426)
!1456 = !DILocation(line: 811, column: 18, scope: !1449, inlinedAt: !1455)
!1457 = !DILocation(line: 326, column: 9, scope: !1433, inlinedAt: !1439)
!1458 = !DILocation(line: 1105, column: 9, scope: !1329, inlinedAt: !1342)
!1459 = !DILocation(line: 1053, column: 6, scope: !1306)
!1460 = distinct !DISubprogram(name: "into_raw<alloc::string::String, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h927116e7044e701dE", scope: !1308, file: !1307, line: 1051, type: !1461, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1466, retainedNodes: !1464)
!1461 = !DISubroutineType(types: !1462)
!1462 = !{!361, !1463}
!1463 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!1464 = !{!1465}
!1465 = !DILocalVariable(name: "b", arg: 1, scope: !1460, file: !1307, line: 1051, type: !1463)
!1466 = !{!365, !245}
!1467 = !DILocation(line: 1051, column: 21, scope: !1460)
!1468 = !DILocalVariable(name: "b", arg: 1, scope: !1469, file: !1307, line: 1103, type: !1463)
!1469 = distinct !DISubprogram(name: "into_raw_with_allocator<alloc::string::String, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h1f6f5bca7bef8ae0E", scope: !1308, file: !1307, line: 1103, type: !1470, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1466, retainedNodes: !1476)
!1470 = !DISubroutineType(types: !1471)
!1471 = !{!1472, !1463}
!1472 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut alloc::string::String, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1473, templateParams: !23, identifier: "c281fd8489b3feddc224a758d9d1f2b0")
!1473 = !{!1474, !1475}
!1474 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1472, file: !2, baseType: !361, size: 64, align: 64)
!1475 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1472, file: !2, baseType: !242, align: 8, offset: 64)
!1476 = !{!1468, !1477, !1488}
!1477 = !DILocalVariable(name: "leaked", scope: !1478, file: !1307, line: 1104, type: !1479, align: 8)
!1478 = distinct !DILexicalBlock(scope: !1469, file: !1307, line: 1104, column: 9)
!1479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<alloc::string::String>", scope: !228, file: !2, size: 64, align: 64, elements: !1480, templateParams: !364, identifier: "6bcd4a1edeccb70cea5e994ed2ad71d9")
!1480 = !{!1481, !1486}
!1481 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1479, file: !2, baseType: !1482, size: 64, align: 64)
!1482 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<alloc::string::String>", scope: !232, file: !2, size: 64, align: 64, elements: !1483, templateParams: !364, identifier: "f7ebe45ccee4a6655b2b06d0c3a5b8e")
!1483 = !{!1484}
!1484 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1482, file: !2, baseType: !1485, size: 64, align: 64)
!1485 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::string::String", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!1486 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1479, file: !2, baseType: !1487, align: 8)
!1487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<alloc::string::String>", scope: !239, file: !2, align: 8, elements: !23, templateParams: !364, identifier: "91a82175bf712b22e1c2edb4386a2955")
!1488 = !DILocalVariable(name: "alloc", scope: !1478, file: !1307, line: 1104, type: !242, align: 1)
!1489 = !DILocation(line: 1103, column: 36, scope: !1469, inlinedAt: !1490)
!1490 = !DILocation(line: 1052, column: 9, scope: !1460)
!1491 = !DILocalVariable(name: "b", arg: 1, scope: !1492, file: !1307, line: 1115, type: !1463)
!1492 = distinct !DISubprogram(name: "into_unique<alloc::string::String, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hb9141e2b0d0cd770E", scope: !1308, file: !1307, line: 1115, type: !1493, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1466, retainedNodes: !1499)
!1493 = !DISubroutineType(types: !1494)
!1494 = !{!1495, !1463}
!1495 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<alloc::string::String>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1496, templateParams: !23, identifier: "75293000725ae0489c79079b0bf9b92d")
!1496 = !{!1497, !1498}
!1497 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1495, file: !2, baseType: !1479, size: 64, align: 64)
!1498 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1495, file: !2, baseType: !242, align: 8, offset: 64)
!1499 = !{!1491, !1500}
!1500 = !DILocalVariable(name: "alloc", scope: !1501, file: !1307, line: 1121, type: !242, align: 1)
!1501 = distinct !DILexicalBlock(scope: !1492, file: !1307, line: 1121, column: 9)
!1502 = !DILocation(line: 1115, column: 24, scope: !1492, inlinedAt: !1503)
!1503 = !DILocation(line: 1104, column: 31, scope: !1469, inlinedAt: !1490)
!1504 = !DILocalVariable(name: "src", scope: !1505, file: !358, line: 1146, type: !1364, align: 8)
!1505 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h14b0fc27360e7c12E", scope: !35, file: !358, line: 1146, type: !1358, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1362, retainedNodes: !1506)
!1506 = !{!1504}
!1507 = !DILocation(line: 1146, column: 29, scope: !1505, inlinedAt: !1508)
!1508 = !DILocation(line: 1121, column: 30, scope: !1492, inlinedAt: !1503)
!1509 = !DILocalVariable(name: "b", arg: 1, scope: !1510, file: !1307, line: 1174, type: !1463)
!1510 = distinct !DISubprogram(name: "leak<alloc::string::String, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h260560618b2f47f3E", scope: !1308, file: !1307, line: 1174, type: !1511, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1466, retainedNodes: !1514)
!1511 = !DISubroutineType(types: !1512)
!1512 = !{!1513, !1463}
!1513 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::string::String", baseType: !217, size: 64, align: 64, dwarfAddressSpace: 0)
!1514 = !{!1509}
!1515 = !DILocation(line: 1174, column: 21, scope: !1510, inlinedAt: !1516)
!1516 = !DILocation(line: 1122, column: 23, scope: !1501, inlinedAt: !1503)
!1517 = !DILocalVariable(name: "value", arg: 1, scope: !1518, file: !1377, line: 70, type: !1463)
!1518 = distinct !DISubprogram(name: "new<alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h5faa04f57b17a0cdE", scope: !1519, file: !1377, line: 70, type: !1524, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1522, declaration: !1526, retainedNodes: !1527)
!1519 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>>", scope: !1379, file: !2, size: 64, align: 64, elements: !1520, templateParams: !1522, identifier: "4039caf14762cce71e3424211b3e51ad")
!1520 = !{!1521}
!1521 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1519, file: !2, baseType: !1463, size: 64, align: 64)
!1522 = !{!1523}
!1523 = !DITemplateTypeParameter(name: "T", type: !1463)
!1524 = !DISubroutineType(types: !1525)
!1525 = !{!1519, !1463}
!1526 = !DISubprogram(name: "new<alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h5faa04f57b17a0cdE", scope: !1519, file: !1377, line: 70, type: !1524, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1522)
!1527 = !{!1517}
!1528 = !DILocation(line: 70, column: 22, scope: !1518, inlinedAt: !1529)
!1529 = !DILocation(line: 1178, column: 24, scope: !1510, inlinedAt: !1516)
!1530 = !DILocation(line: 1104, column: 22, scope: !1478, inlinedAt: !1490)
!1531 = !DILocation(line: 1121, column: 13, scope: !1501, inlinedAt: !1503)
!1532 = !DILocalVariable(name: "self", arg: 1, scope: !1533, file: !1377, line: 152, type: !1539)
!1533 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h108f1ba2063fed22E", scope: !1395, file: !1377, line: 152, type: !1534, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1522, retainedNodes: !1538)
!1534 = !DISubroutineType(types: !1535)
!1535 = !{!1536, !1537}
!1536 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>", baseType: !1463, size: 64, align: 64, dwarfAddressSpace: 0)
!1537 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>>", baseType: !1519, size: 64, align: 64, dwarfAddressSpace: 0)
!1538 = !{!1532}
!1539 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<alloc::string::String, alloc::alloc::Global>>", baseType: !1519, size: 64, align: 64, dwarfAddressSpace: 0)
!1540 = !DILocation(line: 152, column: 14, scope: !1533, inlinedAt: !1529)
!1541 = !DILocalVariable(name: "self", scope: !1542, file: !609, line: 106, type: !1479, align: 8)
!1542 = distinct !DISubprogram(name: "as_ptr<alloc::string::String>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11101105fb5c8f05E", scope: !1479, file: !609, line: 106, type: !1543, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, declaration: !1545, retainedNodes: !1546)
!1543 = !DISubroutineType(types: !1544)
!1544 = !{!361, !1479}
!1545 = !DISubprogram(name: "as_ptr<alloc::string::String>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11101105fb5c8f05E", scope: !1479, file: !609, line: 106, type: !1543, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !364)
!1546 = !{!1541}
!1547 = !DILocation(line: 106, column: 25, scope: !1542, inlinedAt: !1548)
!1548 = !DILocation(line: 1178, column: 52, scope: !1510, inlinedAt: !1516)
!1549 = !DILocation(line: 1104, column: 14, scope: !1478, inlinedAt: !1490)
!1550 = !DILocalVariable(name: "pointer", arg: 1, scope: !1551, file: !609, line: 194, type: !1482)
!1551 = distinct !DISubprogram(name: "from<alloc::string::String>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h512a95b6fa387b25E", scope: !1414, file: !609, line: 194, type: !1552, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, retainedNodes: !1554)
!1552 = !DISubroutineType(types: !1553)
!1553 = !{!1479, !1482}
!1554 = !{!1550}
!1555 = !DILocation(line: 194, column: 13, scope: !1551, inlinedAt: !1556)
!1556 = !DILocation(line: 184, column: 9, scope: !1557, inlinedAt: !1562)
!1557 = distinct !DISubprogram(name: "from<alloc::string::String>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17he262fccea8db0ec8E", scope: !1421, file: !609, line: 183, type: !1558, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, retainedNodes: !1560)
!1558 = !DISubroutineType(types: !1559)
!1559 = !{!1479, !1513}
!1560 = !{!1561}
!1561 = !DILocalVariable(name: "reference", arg: 1, scope: !1557, file: !609, line: 183, type: !361)
!1562 = !DILocation(line: 1122, column: 10, scope: !1501, inlinedAt: !1503)
!1563 = !DILocalVariable(name: "self", scope: !1564, file: !609, line: 106, type: !1479, align: 8)
!1564 = distinct !DISubprogram(name: "as_ptr<alloc::string::String>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h11101105fb5c8f05E", scope: !1479, file: !609, line: 106, type: !1543, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, declaration: !1545, retainedNodes: !1565)
!1565 = !{!1563}
!1566 = !DILocation(line: 106, column: 25, scope: !1564, inlinedAt: !1567)
!1567 = !DILocation(line: 1105, column: 17, scope: !1478, inlinedAt: !1490)
!1568 = !DILocalVariable(name: "self", arg: 1, scope: !1569, file: !646, line: 325, type: !1482)
!1569 = distinct !DISubprogram(name: "as_ptr<alloc::string::String>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h16cb853af78fbaefE", scope: !1482, file: !646, line: 325, type: !1570, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, declaration: !1572, retainedNodes: !1573)
!1570 = !DISubroutineType(types: !1571)
!1571 = !{!361, !1482}
!1572 = !DISubprogram(name: "as_ptr<alloc::string::String>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h16cb853af78fbaefE", scope: !1482, file: !646, line: 325, type: !1570, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !364)
!1573 = !{!1568}
!1574 = !DILocation(line: 325, column: 25, scope: !1569, inlinedAt: !1575)
!1575 = !DILocation(line: 107, column: 22, scope: !1564, inlinedAt: !1567)
!1576 = !DILocation(line: 71, column: 9, scope: !1518, inlinedAt: !1529)
!1577 = !DILocalVariable(name: "self", arg: 1, scope: !1578, file: !646, line: 325, type: !1482)
!1578 = distinct !DISubprogram(name: "as_ptr<alloc::string::String>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h16cb853af78fbaefE", scope: !1482, file: !646, line: 325, type: !1570, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, declaration: !1572, retainedNodes: !1579)
!1579 = !{!1577}
!1580 = !DILocation(line: 325, column: 25, scope: !1578, inlinedAt: !1581)
!1581 = !DILocation(line: 107, column: 22, scope: !1542, inlinedAt: !1548)
!1582 = !DILocation(line: 326, column: 9, scope: !1578, inlinedAt: !1581)
!1583 = !DILocation(line: 183, column: 13, scope: !1557, inlinedAt: !1562)
!1584 = !DILocalVariable(name: "reference", arg: 1, scope: !1585, file: !646, line: 809, type: !361)
!1585 = distinct !DISubprogram(name: "from<alloc::string::String>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hce206159cc9c2bcaE", scope: !1450, file: !646, line: 809, type: !1586, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, retainedNodes: !1588)
!1586 = !DISubroutineType(types: !1587)
!1587 = !{!1482, !1513}
!1588 = !{!1584}
!1589 = !DILocation(line: 809, column: 13, scope: !1585, inlinedAt: !1590)
!1590 = !DILocation(line: 184, column: 20, scope: !1557, inlinedAt: !1562)
!1591 = !DILocation(line: 811, column: 18, scope: !1585, inlinedAt: !1590)
!1592 = !DILocation(line: 326, column: 9, scope: !1569, inlinedAt: !1575)
!1593 = !DILocation(line: 1105, column: 9, scope: !1478, inlinedAt: !1490)
!1594 = !DILocation(line: 1053, column: 6, scope: !1460)
!1595 = distinct !DISubprogram(name: "into_raw<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hacb763ecc805f099E", scope: !1308, file: !1307, line: 1051, type: !1596, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1602, retainedNodes: !1600)
!1596 = !DISubroutineType(types: !1597)
!1597 = !{!1598, !1599}
!1598 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !171, size: 64, align: 64, dwarfAddressSpace: 0)
!1599 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !171, size: 64, align: 64, dwarfAddressSpace: 0)
!1600 = !{!1601}
!1601 = !DILocalVariable(name: "b", arg: 1, scope: !1595, file: !1307, line: 1051, type: !1599)
!1602 = !{!1603, !245}
!1603 = !DITemplateTypeParameter(name: "T", type: !171)
!1604 = !DILocation(line: 1051, column: 21, scope: !1595)
!1605 = !DILocalVariable(name: "b", arg: 1, scope: !1606, file: !1307, line: 1103, type: !1599)
!1606 = distinct !DISubprogram(name: "into_raw_with_allocator<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h51cc1432fecdfdd2E", scope: !1308, file: !1307, line: 1103, type: !1607, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1602, retainedNodes: !1613)
!1607 = !DISubroutineType(types: !1608)
!1608 = !{!1609, !1599}
!1609 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut i32, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1610, templateParams: !23, identifier: "ec4664abec96e0dff10657b0f0b55f7a")
!1610 = !{!1611, !1612}
!1611 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1609, file: !2, baseType: !1598, size: 64, align: 64)
!1612 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1609, file: !2, baseType: !242, align: 8, offset: 64)
!1613 = !{!1605, !1614, !1626}
!1614 = !DILocalVariable(name: "leaked", scope: !1615, file: !1307, line: 1104, type: !1616, align: 8)
!1615 = distinct !DILexicalBlock(scope: !1606, file: !1307, line: 1104, column: 9)
!1616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !228, file: !2, size: 64, align: 64, elements: !1617, templateParams: !1623, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!1617 = !{!1618, !1624}
!1618 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1616, file: !2, baseType: !1619, size: 64, align: 64)
!1619 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !232, file: !2, size: 64, align: 64, elements: !1620, templateParams: !1623, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!1620 = !{!1621}
!1621 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1619, file: !2, baseType: !1622, size: 64, align: 64)
!1622 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !171, size: 64, align: 64, dwarfAddressSpace: 0)
!1623 = !{!1603}
!1624 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1616, file: !2, baseType: !1625, align: 8)
!1625 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !239, file: !2, align: 8, elements: !23, templateParams: !1623, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!1626 = !DILocalVariable(name: "alloc", scope: !1615, file: !1307, line: 1104, type: !242, align: 1)
!1627 = !DILocation(line: 1103, column: 36, scope: !1606, inlinedAt: !1628)
!1628 = !DILocation(line: 1052, column: 9, scope: !1595)
!1629 = !DILocalVariable(name: "b", arg: 1, scope: !1630, file: !1307, line: 1115, type: !1599)
!1630 = distinct !DISubprogram(name: "into_unique<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h4685ccd2e60e0b3aE", scope: !1308, file: !1307, line: 1115, type: !1631, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1602, retainedNodes: !1637)
!1631 = !DISubroutineType(types: !1632)
!1632 = !{!1633, !1599}
!1633 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<i32>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1634, templateParams: !23, identifier: "f8a35558a19551e51a928a2551cb91a6")
!1634 = !{!1635, !1636}
!1635 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1633, file: !2, baseType: !1616, size: 64, align: 64)
!1636 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1633, file: !2, baseType: !242, align: 8, offset: 64)
!1637 = !{!1629, !1638}
!1638 = !DILocalVariable(name: "alloc", scope: !1639, file: !1307, line: 1121, type: !242, align: 1)
!1639 = distinct !DILexicalBlock(scope: !1630, file: !1307, line: 1121, column: 9)
!1640 = !DILocation(line: 1115, column: 24, scope: !1630, inlinedAt: !1641)
!1641 = !DILocation(line: 1104, column: 31, scope: !1606, inlinedAt: !1628)
!1642 = !DILocalVariable(name: "src", scope: !1643, file: !358, line: 1146, type: !1364, align: 8)
!1643 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h14b0fc27360e7c12E", scope: !35, file: !358, line: 1146, type: !1358, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1362, retainedNodes: !1644)
!1644 = !{!1642}
!1645 = !DILocation(line: 1146, column: 29, scope: !1643, inlinedAt: !1646)
!1646 = !DILocation(line: 1121, column: 30, scope: !1630, inlinedAt: !1641)
!1647 = !DILocalVariable(name: "b", arg: 1, scope: !1648, file: !1307, line: 1174, type: !1599)
!1648 = distinct !DISubprogram(name: "leak<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17hb2d5a8633b96af51E", scope: !1308, file: !1307, line: 1174, type: !1649, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1602, retainedNodes: !1652)
!1649 = !DISubroutineType(types: !1650)
!1650 = !{!1651, !1599}
!1651 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut i32", baseType: !171, size: 64, align: 64, dwarfAddressSpace: 0)
!1652 = !{!1647}
!1653 = !DILocation(line: 1174, column: 21, scope: !1648, inlinedAt: !1654)
!1654 = !DILocation(line: 1122, column: 23, scope: !1639, inlinedAt: !1641)
!1655 = !DILocalVariable(name: "value", arg: 1, scope: !1656, file: !1377, line: 70, type: !1599)
!1656 = distinct !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h63cc1b30e995a69eE", scope: !1657, file: !1377, line: 70, type: !1662, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1660, declaration: !1664, retainedNodes: !1665)
!1657 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", scope: !1379, file: !2, size: 64, align: 64, elements: !1658, templateParams: !1660, identifier: "9661cb681c6e44777d7387ac1f3636")
!1658 = !{!1659}
!1659 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1657, file: !2, baseType: !1599, size: 64, align: 64)
!1660 = !{!1661}
!1661 = !DITemplateTypeParameter(name: "T", type: !1599)
!1662 = !DISubroutineType(types: !1663)
!1663 = !{!1657, !1599}
!1664 = !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h63cc1b30e995a69eE", scope: !1657, file: !1377, line: 70, type: !1662, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1660)
!1665 = !{!1655}
!1666 = !DILocation(line: 70, column: 22, scope: !1656, inlinedAt: !1667)
!1667 = !DILocation(line: 1178, column: 24, scope: !1648, inlinedAt: !1654)
!1668 = !DILocation(line: 1104, column: 22, scope: !1615, inlinedAt: !1628)
!1669 = !DILocation(line: 1121, column: 13, scope: !1639, inlinedAt: !1641)
!1670 = !DILocalVariable(name: "self", arg: 1, scope: !1671, file: !1377, line: 152, type: !1677)
!1671 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h48cd0e20dfe5b744E", scope: !1395, file: !1377, line: 152, type: !1672, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1660, retainedNodes: !1676)
!1672 = !DISubroutineType(types: !1673)
!1673 = !{!1674, !1675}
!1674 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !1599, size: 64, align: 64, dwarfAddressSpace: 0)
!1675 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1657, size: 64, align: 64, dwarfAddressSpace: 0)
!1676 = !{!1670}
!1677 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1657, size: 64, align: 64, dwarfAddressSpace: 0)
!1678 = !DILocation(line: 152, column: 14, scope: !1671, inlinedAt: !1667)
!1679 = !DILocalVariable(name: "self", scope: !1680, file: !609, line: 106, type: !1616, align: 8)
!1680 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h581ffa123eb39dddE", scope: !1616, file: !609, line: 106, type: !1681, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, declaration: !1683, retainedNodes: !1684)
!1681 = !DISubroutineType(types: !1682)
!1682 = !{!1598, !1616}
!1683 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h581ffa123eb39dddE", scope: !1616, file: !609, line: 106, type: !1681, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1623)
!1684 = !{!1679}
!1685 = !DILocation(line: 106, column: 25, scope: !1680, inlinedAt: !1686)
!1686 = !DILocation(line: 1178, column: 52, scope: !1648, inlinedAt: !1654)
!1687 = !DILocation(line: 1104, column: 14, scope: !1615, inlinedAt: !1628)
!1688 = !DILocalVariable(name: "pointer", arg: 1, scope: !1689, file: !609, line: 194, type: !1619)
!1689 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h62251d6e55477891E", scope: !1414, file: !609, line: 194, type: !1690, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, retainedNodes: !1692)
!1690 = !DISubroutineType(types: !1691)
!1691 = !{!1616, !1619}
!1692 = !{!1688}
!1693 = !DILocation(line: 194, column: 13, scope: !1689, inlinedAt: !1694)
!1694 = !DILocation(line: 184, column: 9, scope: !1695, inlinedAt: !1700)
!1695 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hef10ca90c1bd8866E", scope: !1421, file: !609, line: 183, type: !1696, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, retainedNodes: !1698)
!1696 = !DISubroutineType(types: !1697)
!1697 = !{!1616, !1651}
!1698 = !{!1699}
!1699 = !DILocalVariable(name: "reference", arg: 1, scope: !1695, file: !609, line: 183, type: !1598)
!1700 = !DILocation(line: 1122, column: 10, scope: !1639, inlinedAt: !1641)
!1701 = !DILocalVariable(name: "self", scope: !1702, file: !609, line: 106, type: !1616, align: 8)
!1702 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h581ffa123eb39dddE", scope: !1616, file: !609, line: 106, type: !1681, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, declaration: !1683, retainedNodes: !1703)
!1703 = !{!1701}
!1704 = !DILocation(line: 106, column: 25, scope: !1702, inlinedAt: !1705)
!1705 = !DILocation(line: 1105, column: 17, scope: !1615, inlinedAt: !1628)
!1706 = !DILocalVariable(name: "self", arg: 1, scope: !1707, file: !646, line: 325, type: !1619)
!1707 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha022ba4de5d0b3c2E", scope: !1619, file: !646, line: 325, type: !1708, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, declaration: !1710, retainedNodes: !1711)
!1708 = !DISubroutineType(types: !1709)
!1709 = !{!1598, !1619}
!1710 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha022ba4de5d0b3c2E", scope: !1619, file: !646, line: 325, type: !1708, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1623)
!1711 = !{!1706}
!1712 = !DILocation(line: 325, column: 25, scope: !1707, inlinedAt: !1713)
!1713 = !DILocation(line: 107, column: 22, scope: !1702, inlinedAt: !1705)
!1714 = !DILocation(line: 71, column: 9, scope: !1656, inlinedAt: !1667)
!1715 = !DILocalVariable(name: "self", arg: 1, scope: !1716, file: !646, line: 325, type: !1619)
!1716 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17ha022ba4de5d0b3c2E", scope: !1619, file: !646, line: 325, type: !1708, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, declaration: !1710, retainedNodes: !1717)
!1717 = !{!1715}
!1718 = !DILocation(line: 325, column: 25, scope: !1716, inlinedAt: !1719)
!1719 = !DILocation(line: 107, column: 22, scope: !1680, inlinedAt: !1686)
!1720 = !DILocation(line: 326, column: 9, scope: !1716, inlinedAt: !1719)
!1721 = !DILocation(line: 183, column: 13, scope: !1695, inlinedAt: !1700)
!1722 = !DILocalVariable(name: "reference", arg: 1, scope: !1723, file: !646, line: 809, type: !1598)
!1723 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17heb623e9ded60ec61E", scope: !1450, file: !646, line: 809, type: !1724, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, retainedNodes: !1726)
!1724 = !DISubroutineType(types: !1725)
!1725 = !{!1619, !1651}
!1726 = !{!1722}
!1727 = !DILocation(line: 809, column: 13, scope: !1723, inlinedAt: !1728)
!1728 = !DILocation(line: 184, column: 20, scope: !1695, inlinedAt: !1700)
!1729 = !DILocation(line: 811, column: 18, scope: !1723, inlinedAt: !1728)
!1730 = !DILocation(line: 326, column: 9, scope: !1707, inlinedAt: !1713)
!1731 = !DILocation(line: 1105, column: 9, scope: !1615, inlinedAt: !1628)
!1732 = !DILocation(line: 1053, column: 6, scope: !1595)
!1733 = distinct !DISubprogram(name: "allocate_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17hc30bccb32d5a321cE", scope: !224, file: !555, line: 168, type: !1734, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !1736, retainedNodes: !1737)
!1734 = !DISubroutineType(types: !1735)
!1735 = !{!224, !9, !103, !242}
!1736 = !DISubprogram(name: "allocate_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$11allocate_in17hc30bccb32d5a321cE", scope: !224, file: !555, line: 168, type: !1734, scopeLine: 168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!1737 = !{!1738, !1739, !1740, !1741, !1743, !1745, !1747, !1749}
!1738 = !DILocalVariable(name: "capacity", arg: 1, scope: !1733, file: !555, line: 168, type: !9)
!1739 = !DILocalVariable(name: "init", arg: 2, scope: !1733, file: !555, line: 168, type: !103)
!1740 = !DILocalVariable(name: "alloc", arg: 3, scope: !1733, file: !555, line: 168, type: !242)
!1741 = !DILocalVariable(name: "layout", scope: !1742, file: !555, line: 175, type: !410, align: 8)
!1742 = distinct !DILexicalBlock(scope: !1733, file: !555, line: 175, column: 13)
!1743 = !DILocalVariable(name: "layout", scope: !1744, file: !555, line: 176, type: !410, align: 8)
!1744 = distinct !DILexicalBlock(scope: !1733, file: !555, line: 176, column: 17)
!1745 = !DILocalVariable(name: "result", scope: !1746, file: !555, line: 183, type: !698, align: 8)
!1746 = distinct !DILexicalBlock(scope: !1742, file: !555, line: 183, column: 13)
!1747 = !DILocalVariable(name: "ptr", scope: !1748, file: !555, line: 187, type: !686, align: 8)
!1748 = distinct !DILexicalBlock(scope: !1746, file: !555, line: 187, column: 13)
!1749 = !DILocalVariable(name: "ptr", scope: !1750, file: !555, line: 188, type: !686, align: 8)
!1750 = distinct !DILexicalBlock(scope: !1746, file: !555, line: 188, column: 17)
!1751 = !DILocation(line: 168, column: 20, scope: !1733)
!1752 = !DILocalVariable(name: "n", arg: 1, scope: !1753, file: !394, line: 431, type: !9)
!1753 = distinct !DISubprogram(name: "array<u8>", linkageName: "_ZN4core5alloc6layout6Layout5array17h7d9187116e8cc458E", scope: !410, file: !394, line: 431, type: !1754, scopeLine: 431, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1756, retainedNodes: !1757)
!1754 = !DISubroutineType(types: !1755)
!1755 = !{!401, !9}
!1756 = !DISubprogram(name: "array<u8>", linkageName: "_ZN4core5alloc6layout6Layout5array17h7d9187116e8cc458E", scope: !410, file: !394, line: 431, type: !1754, scopeLine: 431, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1757 = !{!1752}
!1758 = !DILocation(line: 431, column: 27, scope: !1753, inlinedAt: !1759)
!1759 = !DILocation(line: 175, column: 32, scope: !1733)
!1760 = !DILocation(line: 168, column: 37, scope: !1733)
!1761 = !DILocation(line: 168, column: 54, scope: !1733)
!1762 = !DILocalVariable(name: "alloc", arg: 1, scope: !1763, file: !555, line: 120, type: !242)
!1763 = distinct !DISubprogram(name: "new_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$6new_in17h4c812e08c20d8c81E", scope: !224, file: !555, line: 120, type: !1764, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !1766, retainedNodes: !1767)
!1764 = !DISubroutineType(types: !1765)
!1765 = !{!224, !242}
!1766 = !DISubprogram(name: "new_in<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$6new_in17h4c812e08c20d8c81E", scope: !224, file: !555, line: 120, type: !1764, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!1767 = !{!1762}
!1768 = !DILocation(line: 120, column: 25, scope: !1763, inlinedAt: !1769)
!1769 = !DILocation(line: 171, column: 13, scope: !1733)
!1770 = !DILocation(line: 183, column: 17, scope: !1746)
!1771 = !DILocalVariable(name: "self", arg: 1, scope: !1772, file: !646, line: 325, type: !231)
!1772 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !1773)
!1773 = !{!1771}
!1774 = !DILocation(line: 325, column: 25, scope: !1772, inlinedAt: !1775)
!1775 = !DILocation(line: 196, column: 64, scope: !1748)
!1776 = !DILocation(line: 170, column: 12, scope: !1733)
!1777 = !DILocation(line: 170, column: 25, scope: !1733)
!1778 = !DILocation(line: 466, column: 5, scope: !1779, inlinedAt: !1783)
!1779 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h166fd8d239e136dcE", scope: !1380, file: !1780, line: 465, type: !1781, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !23)
!1780 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1781 = !DISubroutineType(types: !1782)
!1782 = !{!9}
!1783 = !DILocation(line: 48, column: 43, scope: !1784, inlinedAt: !1788)
!1784 = distinct !DISubprogram(name: "of<u8>", linkageName: "_ZN4core3ptr9alignment9Alignment2of17hc9547760ee35661bE", scope: !414, file: !444, line: 46, type: !1785, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1787, retainedNodes: !23)
!1785 = !DISubroutineType(types: !1786)
!1786 = !{!414}
!1787 = !DISubprogram(name: "of<u8>", linkageName: "_ZN4core3ptr9alignment9Alignment2of17hc9547760ee35661bE", scope: !414, file: !444, line: 46, type: !1785, scopeLine: 46, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1788 = !DILocation(line: 433, column: 43, scope: !1753, inlinedAt: !1759)
!1789 = !DILocalVariable(name: "align", arg: 1, scope: !1790, file: !444, line: 77, type: !9)
!1790 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !414, file: !444, line: 77, type: !477, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !479, retainedNodes: !1791)
!1791 = !{!1789}
!1792 = !DILocation(line: 77, column: 39, scope: !1790, inlinedAt: !1793)
!1793 = !DILocation(line: 48, column: 18, scope: !1784, inlinedAt: !1788)
!1794 = !DILocalVariable(name: "align", arg: 1, scope: !1795, file: !444, line: 80, type: !9)
!1795 = !DILexicalBlockFile(scope: !1796, file: !444, discriminator: 0)
!1796 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !487, file: !486, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1797)
!1797 = !{!1794}
!1798 = !DILocation(line: 80, column: 13, scope: !1795, inlinedAt: !1799)
!1799 = !DILocation(line: 2519, column: 13, scope: !1800, inlinedAt: !1793)
!1800 = !DILexicalBlockFile(scope: !1790, file: !486, discriminator: 0)
!1801 = !DILocalVariable(name: "self", arg: 1, scope: !1802, file: !497, line: 1267, type: !9)
!1802 = !DILexicalBlockFile(scope: !1803, file: !497, discriminator: 0)
!1803 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !500, file: !499, line: 2169, type: !502, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1804)
!1804 = !{!1801}
!1805 = !DILocation(line: 1267, column: 5, scope: !1802, inlinedAt: !1806)
!1806 = !DILocation(line: 82, column: 41, scope: !1795, inlinedAt: !1799)
!1807 = !DILocalVariable(name: "self", arg: 1, scope: !1808, file: !497, line: 1267, type: !9)
!1808 = !DILexicalBlockFile(scope: !1809, file: !497, discriminator: 0)
!1809 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !500, file: !499, line: 106, type: !511, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1810)
!1810 = !{!1807}
!1811 = !DILocation(line: 1267, column: 5, scope: !1808, inlinedAt: !1812)
!1812 = !DILocation(line: 2170, column: 18, scope: !1803, inlinedAt: !1806)
!1813 = !DILocation(line: 433, column: 16, scope: !1753, inlinedAt: !1759)
!1814 = !DILocation(line: 466, column: 5, scope: !1815, inlinedAt: !1816)
!1815 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h166fd8d239e136dcE", scope: !1380, file: !1780, line: 465, type: !1781, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !23)
!1816 = !DILocation(line: 96, column: 52, scope: !1817, inlinedAt: !1824)
!1817 = distinct !DISubprogram(name: "dangling<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$8dangling17ha97f1dafaefb6fedE", scope: !231, file: !646, line: 91, type: !1818, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1820, retainedNodes: !1821)
!1818 = !DISubroutineType(types: !1819)
!1819 = !{!231}
!1820 = !DISubprogram(name: "dangling<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$8dangling17ha97f1dafaefb6fedE", scope: !231, file: !646, line: 91, type: !1818, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1821 = !{!1822}
!1822 = !DILocalVariable(name: "ptr", scope: !1823, file: !646, line: 96, type: !547, align: 8)
!1823 = distinct !DILexicalBlock(scope: !1817, file: !646, line: 96, column: 13)
!1824 = !DILocation(line: 76, column: 27, scope: !1825, inlinedAt: !1829)
!1825 = distinct !DISubprogram(name: "dangling<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$8dangling17h600f6e402977dd46E", scope: !227, file: !609, line: 74, type: !1826, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1828, retainedNodes: !23)
!1826 = !DISubroutineType(types: !1827)
!1827 = !{!227}
!1828 = !DISubprogram(name: "dangling<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$8dangling17h600f6e402977dd46E", scope: !227, file: !609, line: 74, type: !1826, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1829 = !DILocation(line: 122, column: 21, scope: !1763, inlinedAt: !1769)
!1830 = !DILocalVariable(name: "addr", arg: 1, scope: !1831, file: !358, line: 600, type: !9)
!1831 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h7a84f6f995053c6dE", scope: !35, file: !358, line: 600, type: !1083, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1832)
!1832 = !{!1830}
!1833 = !DILocation(line: 600, column: 29, scope: !1831, inlinedAt: !1834)
!1834 = !DILocation(line: 96, column: 23, scope: !1817, inlinedAt: !1824)
!1835 = !DILocation(line: 606, column: 14, scope: !1831, inlinedAt: !1834)
!1836 = !DILocation(line: 96, column: 17, scope: !1823, inlinedAt: !1824)
!1837 = !DILocalVariable(name: "ptr", arg: 1, scope: !1838, file: !646, line: 197, type: !547)
!1838 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !1839)
!1839 = !{!1837}
!1840 = !DILocation(line: 197, column: 39, scope: !1838, inlinedAt: !1841)
!1841 = !DILocation(line: 97, column: 13, scope: !1823, inlinedAt: !1824)
!1842 = !DILocalVariable(name: "ptr", arg: 1, scope: !1843, file: !646, line: 200, type: !547)
!1843 = !DILexicalBlockFile(scope: !1844, file: !646, discriminator: 0)
!1844 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1845)
!1845 = !{!1842}
!1846 = !DILocation(line: 200, column: 13, scope: !1843, inlinedAt: !1847)
!1847 = !DILocation(line: 2519, column: 13, scope: !1848, inlinedAt: !1841)
!1848 = !DILexicalBlockFile(scope: !1838, file: !486, discriminator: 0)
!1849 = !DILocalVariable(name: "self", arg: 1, scope: !1850, file: !797, line: 34, type: !547)
!1850 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1851)
!1851 = !{!1849}
!1852 = !DILocation(line: 34, column: 26, scope: !1850, inlinedAt: !1853)
!1853 = !DILocation(line: 200, column: 138, scope: !1843, inlinedAt: !1847)
!1854 = !DILocation(line: 201, column: 13, scope: !1838, inlinedAt: !1841)
!1855 = !DILocation(line: 76, column: 9, scope: !1825, inlinedAt: !1829)
!1856 = !DILocation(line: 122, column: 9, scope: !1763, inlinedAt: !1769)
!1857 = !DILocation(line: 170, column: 9, scope: !1733)
!1858 = !DILocation(line: 201, column: 5, scope: !1733)
!1859 = !DILocation(line: 175, column: 26, scope: !1733)
!1860 = !DILocation(line: 176, column: 20, scope: !1733)
!1861 = !DILocation(line: 175, column: 17, scope: !1742)
!1862 = !DILocation(line: 176, column: 20, scope: !1744)
!1863 = !DILocalVariable(name: "self", arg: 1, scope: !1864, file: !394, line: 128, type: !1026)
!1864 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1024, retainedNodes: !1865)
!1865 = !{!1863}
!1866 = !DILocation(line: 128, column: 23, scope: !1864, inlinedAt: !1867)
!1867 = !DILocation(line: 179, column: 38, scope: !1742)
!1868 = !DILocation(line: 525, column: 9, scope: !1869, inlinedAt: !1905)
!1869 = distinct !DISubprogram(name: "alloc_guard", linkageName: "_ZN5alloc7raw_vec11alloc_guard17ha60a074585cfc3d4E", scope: !104, file: !555, line: 521, type: !1870, scopeLine: 521, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1903)
!1870 = !DISubroutineType(types: !1871)
!1871 = !{!1872, !9}
!1872 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<(), alloc::collections::TryReserveError>", scope: !402, file: !2, size: 128, align: 64, elements: !1873, templateParams: !23, identifier: "c3f2a7a98392347435eb15b97f87fc09")
!1873 = !{!1874}
!1874 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1872, file: !2, size: 128, align: 64, elements: !1875, templateParams: !23, identifier: "4fe93c3566412fea7d62ac7e3bfccde5", discriminator: !1902)
!1875 = !{!1876, !1898}
!1876 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !1874, file: !2, baseType: !1877, size: 128, align: 64, extraData: i128 9223372036854775809)
!1877 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !1872, file: !2, size: 128, align: 64, elements: !1878, templateParams: !1880, identifier: "b29bda28f2e8e836ea6c9e462f56763e")
!1878 = !{!1879}
!1879 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1877, file: !2, baseType: !7, align: 8)
!1880 = !{!128, !1881}
!1881 = !DITemplateTypeParameter(name: "E", type: !1882)
!1882 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TryReserveError", scope: !1883, file: !2, size: 128, align: 64, elements: !1884, templateParams: !23, identifier: "1ce71e804c782b94694df725be28625b")
!1883 = !DINamespace(name: "collections", scope: !105)
!1884 = !{!1885}
!1885 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !1882, file: !2, baseType: !1886, size: 128, align: 64)
!1886 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TryReserveErrorKind", scope: !1883, file: !2, size: 128, align: 64, elements: !1887, templateParams: !23, identifier: "37840390eeaf3804c928906a92064e28")
!1887 = !{!1888}
!1888 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1886, file: !2, size: 128, align: 64, elements: !1889, templateParams: !23, identifier: "58e03740bd0804184f99b7d698406fdd", discriminator: !1897)
!1889 = !{!1890, !1892}
!1890 = !DIDerivedType(tag: DW_TAG_member, name: "CapacityOverflow", scope: !1888, file: !2, baseType: !1891, size: 128, align: 64, extraData: i128 0)
!1891 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "CapacityOverflow", scope: !1886, file: !2, size: 128, align: 64, elements: !23, identifier: "a0a920f2d3b285f15da34e79188c2454")
!1892 = !DIDerivedType(tag: DW_TAG_member, name: "AllocError", scope: !1888, file: !2, baseType: !1893, size: 128, align: 64)
!1893 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !1886, file: !2, size: 128, align: 64, elements: !1894, templateParams: !23, identifier: "b376f22995d8757b9bf5b60c583d514a")
!1894 = !{!1895, !1896}
!1895 = !DIDerivedType(tag: DW_TAG_member, name: "layout", scope: !1893, file: !2, baseType: !410, size: 128, align: 64)
!1896 = !DIDerivedType(tag: DW_TAG_member, name: "non_exhaustive", scope: !1893, file: !2, baseType: !7, align: 8)
!1897 = !DIDerivedType(tag: DW_TAG_member, scope: !1886, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!1898 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !1874, file: !2, baseType: !1899, size: 128, align: 64)
!1899 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !1872, file: !2, size: 128, align: 64, elements: !1900, templateParams: !1880, identifier: "d2a3bb1345d86ef6fda838a92151d89f")
!1900 = !{!1901}
!1901 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1899, file: !2, baseType: !1882, size: 128, align: 64)
!1902 = !DIDerivedType(tag: DW_TAG_member, scope: !1872, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!1903 = !{!1904}
!1904 = !DILocalVariable(name: "alloc_size", arg: 1, scope: !1869, file: !555, line: 521, type: !9)
!1905 = !DILocation(line: 179, column: 19, scope: !1742)
!1906 = !{i64 0, i64 -9223372036854775806}
!1907 = !DILocation(line: 179, column: 13, scope: !1742)
!1908 = !DILocation(line: 177, column: 27, scope: !1733)
!1909 = !DILocation(line: 183, column: 32, scope: !1742)
!1910 = !DILocation(line: 183, column: 26, scope: !1742)
!1911 = !DILocation(line: 181, column: 27, scope: !1742)
!1912 = !DILocation(line: 184, column: 45, scope: !1742)
!1913 = !DILocation(line: 185, column: 38, scope: !1742)
!1914 = !DILocation(line: 184, column: 66, scope: !1742)
!1915 = !DILocation(line: 187, column: 29, scope: !1746)
!1916 = !DILocation(line: 187, column: 23, scope: !1746)
!1917 = !DILocation(line: 185, column: 66, scope: !1742)
!1918 = !DILocation(line: 188, column: 20, scope: !1746)
!1919 = !DILocation(line: 187, column: 17, scope: !1748)
!1920 = !DILocation(line: 188, column: 20, scope: !1750)
!1921 = !DILocalVariable(name: "self", arg: 1, scope: !1922, file: !646, line: 448, type: !686)
!1922 = distinct !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3016d2c2b47ed753E", scope: !686, file: !646, line: 448, type: !776, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1924, declaration: !1923, retainedNodes: !1926)
!1923 = !DISubprogram(name: "cast<[u8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3016d2c2b47ed753E", scope: !686, file: !646, line: 448, type: !776, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1924)
!1924 = !{!236, !1925}
!1925 = !DITemplateTypeParameter(name: "U", type: !106)
!1926 = !{!1921}
!1927 = !DILocation(line: 448, column: 26, scope: !1922, inlinedAt: !1928)
!1928 = !DILocation(line: 196, column: 57, scope: !1748)
!1929 = !DILocalVariable(name: "self", arg: 1, scope: !1930, file: !646, line: 325, type: !686)
!1930 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6f11e1673404f23fE", scope: !686, file: !646, line: 325, type: !784, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !790, retainedNodes: !1931)
!1931 = !{!1929}
!1932 = !DILocation(line: 325, column: 25, scope: !1930, inlinedAt: !1933)
!1933 = !DILocation(line: 450, column: 46, scope: !1922, inlinedAt: !1928)
!1934 = !DILocation(line: 450, column: 41, scope: !1922, inlinedAt: !1928)
!1935 = !DILocalVariable(name: "ptr", arg: 1, scope: !1936, file: !646, line: 197, type: !547)
!1936 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !1937)
!1937 = !{!1935}
!1938 = !DILocation(line: 197, column: 39, scope: !1936, inlinedAt: !1939)
!1939 = !DILocation(line: 450, column: 18, scope: !1922, inlinedAt: !1928)
!1940 = !DILocalVariable(name: "ptr", arg: 1, scope: !1941, file: !646, line: 200, type: !547)
!1941 = !DILexicalBlockFile(scope: !1942, file: !646, discriminator: 0)
!1942 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1943)
!1943 = !{!1940}
!1944 = !DILocation(line: 200, column: 13, scope: !1941, inlinedAt: !1945)
!1945 = !DILocation(line: 2519, column: 13, scope: !1946, inlinedAt: !1939)
!1946 = !DILexicalBlockFile(scope: !1936, file: !486, discriminator: 0)
!1947 = !DILocalVariable(name: "self", arg: 1, scope: !1948, file: !797, line: 34, type: !547)
!1948 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1949)
!1949 = !{!1947}
!1950 = !DILocation(line: 34, column: 26, scope: !1948, inlinedAt: !1951)
!1951 = !DILocation(line: 200, column: 138, scope: !1941, inlinedAt: !1945)
!1952 = !DILocation(line: 201, column: 13, scope: !1936, inlinedAt: !1939)
!1953 = !DILocation(line: 326, column: 9, scope: !1772, inlinedAt: !1775)
!1954 = !DILocalVariable(name: "ptr", arg: 1, scope: !1955, file: !609, line: 88, type: !547)
!1955 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h000f05ca685122d4E", scope: !227, file: !609, line: 88, type: !1956, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1958, retainedNodes: !1959)
!1956 = !DISubroutineType(types: !1957)
!1957 = !{!227, !547}
!1958 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h000f05ca685122d4E", scope: !227, file: !609, line: 88, type: !1956, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !235)
!1959 = !{!1954}
!1960 = !DILocation(line: 88, column: 39, scope: !1955, inlinedAt: !1961)
!1961 = !DILocation(line: 196, column: 31, scope: !1748)
!1962 = !DILocalVariable(name: "ptr", arg: 1, scope: !1963, file: !646, line: 197, type: !547)
!1963 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !1964)
!1964 = !{!1962}
!1965 = !DILocation(line: 197, column: 39, scope: !1963, inlinedAt: !1966)
!1966 = !DILocation(line: 90, column: 36, scope: !1955, inlinedAt: !1961)
!1967 = !DILocalVariable(name: "ptr", arg: 1, scope: !1968, file: !646, line: 200, type: !547)
!1968 = !DILexicalBlockFile(scope: !1969, file: !646, discriminator: 0)
!1969 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1970)
!1970 = !{!1967}
!1971 = !DILocation(line: 200, column: 13, scope: !1968, inlinedAt: !1972)
!1972 = !DILocation(line: 2519, column: 13, scope: !1973, inlinedAt: !1966)
!1973 = !DILexicalBlockFile(scope: !1963, file: !486, discriminator: 0)
!1974 = !DILocalVariable(name: "self", arg: 1, scope: !1975, file: !797, line: 34, type: !547)
!1975 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !1976)
!1976 = !{!1974}
!1977 = !DILocation(line: 34, column: 26, scope: !1975, inlinedAt: !1978)
!1978 = !DILocation(line: 200, column: 138, scope: !1968, inlinedAt: !1972)
!1979 = !DILocation(line: 201, column: 13, scope: !1963, inlinedAt: !1966)
!1980 = !DILocation(line: 90, column: 18, scope: !1955, inlinedAt: !1961)
!1981 = !DILocation(line: 195, column: 13, scope: !1748)
!1982 = !DILocation(line: 189, column: 27, scope: !1746)
!1983 = !DILocation(line: 201, column: 6, scope: !1733)
!1984 = !DILocation(line: 168, column: 5, scope: !1733)
!1985 = distinct !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h4ecf94fbd19ead9cE", scope: !224, file: !555, line: 239, type: !1986, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !2005, retainedNodes: !2006)
!1986 = !DISubroutineType(types: !1987)
!1987 = !{!1988, !558}
!1988 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)>", scope: !919, file: !2, size: 192, align: 64, elements: !1989, templateParams: !23, identifier: "bf4a5aa4536ac0a161271718af690679")
!1989 = !{!1990}
!1990 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !1988, file: !2, size: 192, align: 64, elements: !1991, templateParams: !23, identifier: "dbdf213819c4f5819a52e25bf2e09802", discriminator: !2004)
!1991 = !{!1992, !2000}
!1992 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !1990, file: !2, baseType: !1993, size: 192, align: 64, extraData: i128 0)
!1993 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !1988, file: !2, size: 192, align: 64, elements: !23, templateParams: !1994, identifier: "76aff1edd37a2e7399295db92cd86fc5")
!1994 = !{!1995}
!1995 = !DITemplateTypeParameter(name: "T", type: !1996)
!1996 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::non_null::NonNull<u8>, core::alloc::layout::Layout)", file: !2, size: 192, align: 64, elements: !1997, templateParams: !23, identifier: "d2ce24c413d4a9348ee350c8b9bcb678")
!1997 = !{!1998, !1999}
!1998 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1996, file: !2, baseType: !231, size: 64, align: 64)
!1999 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1996, file: !2, baseType: !410, size: 128, align: 64, offset: 64)
!2000 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !1990, file: !2, baseType: !2001, size: 192, align: 64)
!2001 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !1988, file: !2, size: 192, align: 64, elements: !2002, templateParams: !1994, identifier: "f170977a7efbc917ea4f74f876590a03")
!2002 = !{!2003}
!2003 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !2001, file: !2, baseType: !1996, size: 192, align: 64)
!2004 = !DIDerivedType(tag: DW_TAG_member, scope: !1988, file: !2, baseType: !37, size: 64, align: 64, offset: 64, flags: DIFlagArtificial)
!2005 = !DISubprogram(name: "current_memory<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$14current_memory17h4ecf94fbd19ead9cE", scope: !224, file: !555, line: 239, type: !1986, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !244)
!2006 = !{!2007, !2008, !2010, !2012}
!2007 = !DILocalVariable(name: "self", arg: 1, scope: !1985, file: !555, line: 239, type: !558)
!2008 = !DILocalVariable(name: "align", scope: !2009, file: !555, line: 249, type: !9, align: 8)
!2009 = distinct !DILexicalBlock(scope: !1985, file: !555, line: 249, column: 17)
!2010 = !DILocalVariable(name: "size", scope: !2011, file: !555, line: 250, type: !9, align: 8)
!2011 = distinct !DILexicalBlock(scope: !2009, file: !555, line: 250, column: 17)
!2012 = !DILocalVariable(name: "layout", scope: !2013, file: !555, line: 251, type: !410, align: 8)
!2013 = distinct !DILexicalBlock(scope: !2011, file: !555, line: 251, column: 17)
!2014 = !DILocation(line: 239, column: 23, scope: !1985)
!2015 = !DILocation(line: 251, column: 21, scope: !2013)
!2016 = !DILocalVariable(name: "self", arg: 1, scope: !2017, file: !646, line: 325, type: !231)
!2017 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !2018)
!2018 = !{!2016}
!2019 = !DILocation(line: 325, column: 25, scope: !2017, inlinedAt: !2020)
!2020 = !DILocation(line: 142, column: 60, scope: !2021, inlinedAt: !2027)
!2021 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hc703dc4f0418df63E", scope: !227, file: !609, line: 139, type: !2022, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1924, declaration: !2024, retainedNodes: !2025)
!2022 = !DISubroutineType(types: !2023)
!2023 = !{!227, !227}
!2024 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hc703dc4f0418df63E", scope: !227, file: !609, line: 139, type: !2022, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1924)
!2025 = !{!2026}
!2026 = !DILocalVariable(name: "self", scope: !2021, file: !609, line: 139, type: !227, align: 8)
!2027 = !DILocation(line: 252, column: 32, scope: !2013)
!2028 = !DILocalVariable(name: "self", scope: !2029, file: !1008, line: 715, type: !227, align: 8)
!2029 = distinct !DISubprogram(name: "into<core::ptr::unique::Unique<u8>, core::ptr::non_null::NonNull<u8>>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..Into$LT$U$GT$$GT$4into17h82e69d0d222cd923E", scope: !2030, file: !1008, line: 715, type: !2031, scopeLine: 715, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !2034, retainedNodes: !2033)
!2030 = !DINamespace(name: "{impl#3}", scope: !862)
!2031 = !DISubroutineType(types: !2032)
!2032 = !{!231, !227}
!2033 = !{!2028}
!2034 = !{!2035, !2036}
!2035 = !DITemplateTypeParameter(name: "T", type: !227)
!2036 = !DITemplateTypeParameter(name: "U", type: !231)
!2037 = !DILocation(line: 715, column: 13, scope: !2029, inlinedAt: !2038)
!2038 = !DILocation(line: 252, column: 39, scope: !2013)
!2039 = !DILocalVariable(name: "unique", scope: !2040, file: !646, line: 796, type: !227, align: 8)
!2040 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17he30aba6ad483f50bE", scope: !2041, file: !646, line: 796, type: !2031, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2042)
!2041 = !DINamespace(name: "{impl#16}", scope: !232)
!2042 = !{!2039}
!2043 = !DILocation(line: 796, column: 13, scope: !2040, inlinedAt: !2044)
!2044 = !DILocation(line: 716, column: 9, scope: !2029, inlinedAt: !2038)
!2045 = !DILocalVariable(name: "self", scope: !2046, file: !609, line: 106, type: !227, align: 8)
!2046 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h9ad7071605be7721E", scope: !227, file: !609, line: 106, type: !610, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !612, retainedNodes: !2047)
!2047 = !{!2045}
!2048 = !DILocation(line: 106, column: 25, scope: !2046, inlinedAt: !2049)
!2049 = !DILocation(line: 799, column: 48, scope: !2040, inlinedAt: !2044)
!2050 = !DILocalVariable(name: "self", arg: 1, scope: !2051, file: !646, line: 325, type: !231)
!2051 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !2052)
!2052 = !{!2050}
!2053 = !DILocation(line: 325, column: 25, scope: !2051, inlinedAt: !2054)
!2054 = !DILocation(line: 107, column: 22, scope: !2046, inlinedAt: !2049)
!2055 = !DILocation(line: 139, column: 26, scope: !2021, inlinedAt: !2027)
!2056 = !DILocation(line: 240, column: 12, scope: !1985)
!2057 = !DILocation(line: 240, column: 25, scope: !1985)
!2058 = !DILocation(line: 466, column: 5, scope: !2059, inlinedAt: !2060)
!2059 = distinct !DISubprogram(name: "align_of<u8>", linkageName: "_ZN4core3mem8align_of17h166fd8d239e136dcE", scope: !1380, file: !1780, line: 465, type: !1781, scopeLine: 465, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !23)
!2060 = !DILocation(line: 249, column: 29, scope: !1985)
!2061 = !DILocation(line: 249, column: 21, scope: !2009)
!2062 = !DILocalVariable(name: "align", arg: 2, scope: !2063, file: !394, line: 118, type: !9)
!2063 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0996dc3135f2cf35E", scope: !410, file: !394, line: 118, type: !466, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !468, retainedNodes: !2064)
!2064 = !{!2065, !2062}
!2065 = !DILocalVariable(name: "size", arg: 1, scope: !2063, file: !394, line: 118, type: !9)
!2066 = !DILocation(line: 118, column: 64, scope: !2063, inlinedAt: !2067)
!2067 = !DILocation(line: 251, column: 30, scope: !2011)
!2068 = !DILocalVariable(name: "align", arg: 1, scope: !2069, file: !444, line: 77, type: !9)
!2069 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !414, file: !444, line: 77, type: !477, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !479, retainedNodes: !2070)
!2070 = !{!2068}
!2071 = !DILocation(line: 77, column: 39, scope: !2069, inlinedAt: !2072)
!2072 = !DILocation(line: 120, column: 40, scope: !2063, inlinedAt: !2067)
!2073 = !DILocalVariable(name: "align", arg: 1, scope: !2074, file: !444, line: 80, type: !9)
!2074 = !DILexicalBlockFile(scope: !2075, file: !444, discriminator: 0)
!2075 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !487, file: !486, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2076)
!2076 = !{!2073}
!2077 = !DILocation(line: 80, column: 13, scope: !2074, inlinedAt: !2078)
!2078 = !DILocation(line: 2519, column: 13, scope: !2079, inlinedAt: !2072)
!2079 = !DILexicalBlockFile(scope: !2069, file: !486, discriminator: 0)
!2080 = !DILocalVariable(name: "self", arg: 1, scope: !2081, file: !497, line: 1267, type: !9)
!2081 = !DILexicalBlockFile(scope: !2082, file: !497, discriminator: 0)
!2082 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !500, file: !499, line: 2169, type: !502, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2083)
!2083 = !{!2080}
!2084 = !DILocation(line: 1267, column: 5, scope: !2081, inlinedAt: !2085)
!2085 = !DILocation(line: 82, column: 41, scope: !2074, inlinedAt: !2078)
!2086 = !DILocalVariable(name: "self", arg: 1, scope: !2087, file: !497, line: 1267, type: !9)
!2087 = !DILexicalBlockFile(scope: !2088, file: !497, discriminator: 0)
!2088 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !500, file: !499, line: 106, type: !511, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2089)
!2089 = !{!2086}
!2090 = !DILocation(line: 1267, column: 5, scope: !2087, inlinedAt: !2091)
!2091 = !DILocation(line: 2170, column: 18, scope: !2082, inlinedAt: !2085)
!2092 = !DILocation(line: 313, column: 5, scope: !2093, inlinedAt: !2094)
!2093 = distinct !DISubprogram(name: "size_of<u8>", linkageName: "_ZN4core3mem7size_of17h451dcaabcabc6ba1E", scope: !1380, file: !1780, line: 312, type: !1781, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !23)
!2094 = !DILocation(line: 250, column: 28, scope: !2009)
!2095 = !DILocalVariable(name: "self", arg: 1, scope: !2096, file: !497, line: 1267, type: !9)
!2096 = !DILexicalBlockFile(scope: !2097, file: !497, discriminator: 0)
!2097 = distinct !DISubprogram(name: "unchecked_mul", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$13unchecked_mul17haf38dc3cfb20641aE", scope: !500, file: !499, line: 601, type: !2098, scopeLine: 601, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2100)
!2098 = !DISubroutineType(types: !2099)
!2099 = !{!9, !9, !9}
!2100 = !{!2095, !2101}
!2101 = !DILocalVariable(name: "rhs", arg: 2, scope: !2096, file: !497, line: 1267, type: !9)
!2102 = !DILocation(line: 1267, column: 5, scope: !2096, inlinedAt: !2103)
!2103 = !DILocation(line: 250, column: 48, scope: !2009)
!2104 = !DILocation(line: 250, column: 62, scope: !2009)
!2105 = !DILocation(line: 250, column: 21, scope: !2011)
!2106 = !DILocation(line: 118, column: 51, scope: !2063, inlinedAt: !2067)
!2107 = !DILocation(line: 120, column: 18, scope: !2063, inlinedAt: !2067)
!2108 = !DILocation(line: 252, column: 23, scope: !2013)
!2109 = !DILocalVariable(name: "self", arg: 1, scope: !2110, file: !646, line: 448, type: !231)
!2110 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17ha0fdc6a11ba9b6b8E", scope: !231, file: !646, line: 448, type: !2111, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1924, declaration: !2113, retainedNodes: !2114)
!2111 = !DISubroutineType(types: !2112)
!2112 = !{!231, !231}
!2113 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17ha0fdc6a11ba9b6b8E", scope: !231, file: !646, line: 448, type: !2111, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1924)
!2114 = !{!2109}
!2115 = !DILocation(line: 448, column: 26, scope: !2110, inlinedAt: !2116)
!2116 = !DILocation(line: 142, column: 53, scope: !2021, inlinedAt: !2027)
!2117 = !DILocalVariable(name: "self", arg: 1, scope: !2118, file: !646, line: 325, type: !231)
!2118 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !2119)
!2119 = !{!2117}
!2120 = !DILocation(line: 325, column: 25, scope: !2118, inlinedAt: !2121)
!2121 = !DILocation(line: 450, column: 46, scope: !2110, inlinedAt: !2116)
!2122 = !DILocation(line: 450, column: 41, scope: !2110, inlinedAt: !2116)
!2123 = !DILocalVariable(name: "ptr", arg: 1, scope: !2124, file: !646, line: 197, type: !547)
!2124 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !2125)
!2125 = !{!2123}
!2126 = !DILocation(line: 197, column: 39, scope: !2124, inlinedAt: !2127)
!2127 = !DILocation(line: 450, column: 18, scope: !2110, inlinedAt: !2116)
!2128 = !DILocalVariable(name: "ptr", arg: 1, scope: !2129, file: !646, line: 200, type: !547)
!2129 = !DILexicalBlockFile(scope: !2130, file: !646, discriminator: 0)
!2130 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2131)
!2131 = !{!2128}
!2132 = !DILocation(line: 200, column: 13, scope: !2129, inlinedAt: !2133)
!2133 = !DILocation(line: 2519, column: 13, scope: !2134, inlinedAt: !2127)
!2134 = !DILexicalBlockFile(scope: !2124, file: !486, discriminator: 0)
!2135 = !DILocalVariable(name: "self", arg: 1, scope: !2136, file: !797, line: 34, type: !547)
!2136 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2137)
!2137 = !{!2135}
!2138 = !DILocation(line: 34, column: 26, scope: !2136, inlinedAt: !2139)
!2139 = !DILocation(line: 200, column: 138, scope: !2129, inlinedAt: !2133)
!2140 = !DILocation(line: 201, column: 13, scope: !2124, inlinedAt: !2127)
!2141 = !DILocation(line: 326, column: 9, scope: !2017, inlinedAt: !2020)
!2142 = !DILocalVariable(name: "ptr", arg: 1, scope: !2143, file: !609, line: 88, type: !547)
!2143 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h000f05ca685122d4E", scope: !227, file: !609, line: 88, type: !1956, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !1958, retainedNodes: !2144)
!2144 = !{!2142}
!2145 = !DILocation(line: 88, column: 39, scope: !2143, inlinedAt: !2146)
!2146 = !DILocation(line: 142, column: 18, scope: !2021, inlinedAt: !2027)
!2147 = !DILocalVariable(name: "ptr", arg: 1, scope: !2148, file: !646, line: 197, type: !547)
!2148 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !2149)
!2149 = !{!2147}
!2150 = !DILocation(line: 197, column: 39, scope: !2148, inlinedAt: !2151)
!2151 = !DILocation(line: 90, column: 36, scope: !2143, inlinedAt: !2146)
!2152 = !DILocalVariable(name: "ptr", arg: 1, scope: !2153, file: !646, line: 200, type: !547)
!2153 = !DILexicalBlockFile(scope: !2154, file: !646, discriminator: 0)
!2154 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2155)
!2155 = !{!2152}
!2156 = !DILocation(line: 200, column: 13, scope: !2153, inlinedAt: !2157)
!2157 = !DILocation(line: 2519, column: 13, scope: !2158, inlinedAt: !2151)
!2158 = !DILexicalBlockFile(scope: !2148, file: !486, discriminator: 0)
!2159 = !DILocalVariable(name: "self", arg: 1, scope: !2160, file: !797, line: 34, type: !547)
!2160 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2161)
!2161 = !{!2159}
!2162 = !DILocation(line: 34, column: 26, scope: !2160, inlinedAt: !2163)
!2163 = !DILocation(line: 200, column: 138, scope: !2153, inlinedAt: !2157)
!2164 = !DILocation(line: 201, column: 13, scope: !2148, inlinedAt: !2151)
!2165 = !DILocation(line: 326, column: 9, scope: !2051, inlinedAt: !2054)
!2166 = !DILocalVariable(name: "ptr", arg: 1, scope: !2167, file: !646, line: 197, type: !547)
!2167 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !231, file: !646, line: 197, type: !808, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !810, retainedNodes: !2168)
!2168 = !{!2166}
!2169 = !DILocation(line: 197, column: 39, scope: !2167, inlinedAt: !2170)
!2170 = !DILocation(line: 799, column: 18, scope: !2040, inlinedAt: !2044)
!2171 = !DILocalVariable(name: "ptr", arg: 1, scope: !2172, file: !646, line: 200, type: !547)
!2172 = !DILexicalBlockFile(scope: !2173, file: !646, discriminator: 0)
!2173 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !817, file: !486, line: 2507, type: !819, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2174)
!2174 = !{!2171}
!2175 = !DILocation(line: 200, column: 13, scope: !2172, inlinedAt: !2176)
!2176 = !DILocation(line: 2519, column: 13, scope: !2177, inlinedAt: !2170)
!2177 = !DILexicalBlockFile(scope: !2167, file: !486, discriminator: 0)
!2178 = !DILocalVariable(name: "self", arg: 1, scope: !2179, file: !797, line: 34, type: !547)
!2179 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !827, file: !797, line: 34, type: !828, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2180)
!2180 = !{!2178}
!2181 = !DILocation(line: 34, column: 26, scope: !2179, inlinedAt: !2182)
!2182 = !DILocation(line: 200, column: 138, scope: !2172, inlinedAt: !2176)
!2183 = !DILocation(line: 201, column: 13, scope: !2167, inlinedAt: !2170)
!2184 = !DILocation(line: 252, column: 22, scope: !2013)
!2185 = !DILocation(line: 252, column: 17, scope: !2013)
!2186 = !DILocation(line: 240, column: 9, scope: !1985)
!2187 = !DILocation(line: 241, column: 13, scope: !1985)
!2188 = !DILocation(line: 255, column: 6, scope: !1985)
!2189 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hd8d6c02d561daf60E", scope: !695, file: !676, line: 250, type: !2190, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2192)
!2190 = !DISubroutineType(types: !2191)
!2191 = !{null, !715, !231, !410}
!2192 = !{!2193, !2194, !2195}
!2193 = !DILocalVariable(name: "self", arg: 1, scope: !2189, file: !676, line: 250, type: !715)
!2194 = !DILocalVariable(name: "ptr", arg: 2, scope: !2189, file: !676, line: 250, type: !231)
!2195 = !DILocalVariable(name: "layout", arg: 3, scope: !2189, file: !676, line: 250, type: !410)
!2196 = !DILocation(line: 250, column: 26, scope: !2189)
!2197 = !DILocation(line: 250, column: 33, scope: !2189)
!2198 = !DILocalVariable(name: "self", arg: 1, scope: !2199, file: !646, line: 325, type: !231)
!2199 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !2200)
!2200 = !{!2198}
!2201 = !DILocation(line: 325, column: 25, scope: !2199, inlinedAt: !2202)
!2202 = !DILocation(line: 254, column: 34, scope: !2189)
!2203 = !DILocation(line: 250, column: 51, scope: !2189)
!2204 = !DILocalVariable(name: "self", arg: 1, scope: !2205, file: !394, line: 128, type: !1026)
!2205 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1024, retainedNodes: !2206)
!2206 = !{!2204}
!2207 = !DILocation(line: 128, column: 23, scope: !2205, inlinedAt: !2208)
!2208 = !DILocation(line: 251, column: 19, scope: !2189)
!2209 = !DILocation(line: 251, column: 12, scope: !2189)
!2210 = !DILocation(line: 251, column: 9, scope: !2189)
!2211 = !DILocation(line: 326, column: 9, scope: !2199, inlinedAt: !2202)
!2212 = !DILocalVariable(name: "ptr", arg: 1, scope: !2213, file: !676, line: 116, type: !547)
!2213 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h6d28694a5634dbe4E", scope: !243, file: !676, line: 116, type: !2214, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2216)
!2214 = !DISubroutineType(types: !2215)
!2215 = !{null, !547, !410}
!2216 = !{!2212, !2217}
!2217 = !DILocalVariable(name: "layout", scope: !2213, file: !676, line: 116, type: !410, align: 8)
!2218 = !DILocation(line: 116, column: 23, scope: !2213, inlinedAt: !2219)
!2219 = !DILocation(line: 254, column: 22, scope: !2189)
!2220 = !DILocation(line: 254, column: 44, scope: !2189)
!2221 = !DILocation(line: 116, column: 37, scope: !2213, inlinedAt: !2219)
!2222 = !DILocalVariable(name: "self", scope: !2223, file: !394, line: 128, type: !1026, align: 8)
!2223 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !410, file: !394, line: 128, type: !1021, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1024, retainedNodes: !2224)
!2224 = !{!2222}
!2225 = !DILocation(line: 128, column: 23, scope: !2223, inlinedAt: !2226)
!2226 = !DILocation(line: 117, column: 41, scope: !2213, inlinedAt: !2219)
!2227 = !DILocalVariable(name: "self", scope: !2228, file: !394, line: 139, type: !1026, align: 8)
!2228 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !410, file: !394, line: 139, type: !1021, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !1039, retainedNodes: !2229)
!2229 = !{!2227}
!2230 = !DILocation(line: 139, column: 24, scope: !2228, inlinedAt: !2231)
!2231 = !DILocation(line: 117, column: 56, scope: !2213, inlinedAt: !2219)
!2232 = !DILocalVariable(name: "self", arg: 1, scope: !2233, file: !444, line: 95, type: !414)
!2233 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !414, file: !444, line: 95, type: !436, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !445, retainedNodes: !2234)
!2234 = !{!2232}
!2235 = !DILocation(line: 95, column: 27, scope: !2233, inlinedAt: !2236)
!2236 = !DILocation(line: 140, column: 20, scope: !2228, inlinedAt: !2231)
!2237 = !DILocation(line: 96, column: 9, scope: !2233, inlinedAt: !2236)
!2238 = !DILocation(line: 117, column: 14, scope: !2213, inlinedAt: !2219)
!2239 = !DILocation(line: 256, column: 6, scope: !2189)
!2240 = distinct !DISubprogram(name: "allocate_zeroed", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$15allocate_zeroed17hb2be106c8e14ecb3E", scope: !695, file: !676, line: 245, type: !696, scopeLine: 245, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2241)
!2241 = !{!2242, !2243}
!2242 = !DILocalVariable(name: "self", arg: 1, scope: !2240, file: !676, line: 245, type: !715)
!2243 = !DILocalVariable(name: "layout", arg: 2, scope: !2240, file: !676, line: 245, type: !410)
!2244 = !DILocation(line: 245, column: 24, scope: !2240)
!2245 = !DILocation(line: 245, column: 31, scope: !2240)
!2246 = !DILocation(line: 246, column: 9, scope: !2240)
!2247 = !DILocation(line: 247, column: 6, scope: !2240)
!2248 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hfcff78bf6dd0888dE", scope: !695, file: !676, line: 240, type: !696, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !2249)
!2249 = !{!2250, !2251}
!2250 = !DILocalVariable(name: "self", arg: 1, scope: !2248, file: !676, line: 240, type: !715)
!2251 = !DILocalVariable(name: "layout", arg: 2, scope: !2248, file: !676, line: 240, type: !410)
!2252 = !DILocation(line: 240, column: 17, scope: !2248)
!2253 = !DILocation(line: 240, column: 24, scope: !2248)
!2254 = !DILocation(line: 241, column: 9, scope: !2248)
!2255 = !DILocation(line: 242, column: 6, scope: !2248)
!2256 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN70_$LT$alloc..vec..Vec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b1122a20cf80cfeE", scope: !2257, file: !544, line: 3008, type: !2258, scopeLine: 3008, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, retainedNodes: !2260)
!2257 = !DINamespace(name: "{impl#24}", scope: !221)
!2258 = !DISubroutineType(types: !2259)
!2259 = !{null, !548}
!2260 = !{!2261}
!2261 = !DILocalVariable(name: "self", arg: 1, scope: !2256, file: !544, line: 3008, type: !548)
!2262 = !DILocation(line: 3008, column: 13, scope: !2256)
!2263 = !DILocalVariable(name: "self", arg: 1, scope: !2264, file: !544, line: 1270, type: !548)
!2264 = distinct !DISubprogram(name: "as_mut_ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc3vec16Vec$LT$T$C$A$GT$10as_mut_ptr17hdf8d06f79384bf4fE", scope: !220, file: !544, line: 1270, type: !545, scopeLine: 1270, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !549, retainedNodes: !2265)
!2265 = !{!2263}
!2266 = !DILocation(line: 1270, column: 23, scope: !2264, inlinedAt: !2267)
!2267 = !DILocation(line: 3013, column: 67, scope: !2256)
!2268 = !{i64 8}
!2269 = !DILocalVariable(name: "self", scope: !2270, file: !555, line: 222, type: !379, align: 8)
!2270 = distinct !DISubprogram(name: "ptr<u8, alloc::alloc::Global>", linkageName: "_ZN5alloc7raw_vec19RawVec$LT$T$C$A$GT$3ptr17h1266547c9d24d77fE", scope: !224, file: !555, line: 222, type: !556, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, declaration: !559, retainedNodes: !2271)
!2271 = !{!2269}
!2272 = !DILocation(line: 222, column: 16, scope: !2270, inlinedAt: !2273)
!2273 = !DILocation(line: 1273, column: 18, scope: !2264, inlinedAt: !2267)
!2274 = !DILocalVariable(name: "self", scope: !2275, file: !609, line: 106, type: !227, align: 8)
!2275 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h9ad7071605be7721E", scope: !227, file: !609, line: 106, type: !610, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !612, retainedNodes: !2276)
!2276 = !{!2274}
!2277 = !DILocation(line: 106, column: 25, scope: !2275, inlinedAt: !2278)
!2278 = !DILocation(line: 223, column: 18, scope: !2270, inlinedAt: !2273)
!2279 = !DILocation(line: 223, column: 9, scope: !2270, inlinedAt: !2273)
!2280 = !DILocalVariable(name: "self", arg: 1, scope: !2281, file: !646, line: 325, type: !231)
!2281 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !231, file: !646, line: 325, type: !647, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, declaration: !649, retainedNodes: !2282)
!2282 = !{!2280}
!2283 = !DILocation(line: 325, column: 25, scope: !2281, inlinedAt: !2284)
!2284 = !DILocation(line: 107, column: 22, scope: !2275, inlinedAt: !2278)
!2285 = !DILocation(line: 326, column: 9, scope: !2281, inlinedAt: !2284)
!2286 = !DILocalVariable(name: "data", arg: 1, scope: !2287, file: !358, line: 773, type: !547)
!2287 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h89450f50c8cda0eeE", scope: !35, file: !358, line: 773, type: !885, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2288)
!2288 = !{!2286, !2289}
!2289 = !DILocalVariable(name: "len", arg: 2, scope: !2287, file: !358, line: 773, type: !9)
!2290 = !DILocation(line: 773, column: 42, scope: !2287, inlinedAt: !2291)
!2291 = !DILocation(line: 3013, column: 32, scope: !2256)
!2292 = !DILocalVariable(name: "self", arg: 1, scope: !2293, file: !797, line: 58, type: !547)
!2293 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !827, file: !797, line: 58, type: !1111, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1114, retainedNodes: !2294)
!2294 = !{!2292}
!2295 = !DILocation(line: 58, column: 26, scope: !2293, inlinedAt: !2296)
!2296 = !DILocation(line: 774, column: 29, scope: !2287, inlinedAt: !2291)
!2297 = !DILocation(line: 3013, column: 81, scope: !2256)
!2298 = !DILocation(line: 773, column: 56, scope: !2287, inlinedAt: !2291)
!2299 = !DILocalVariable(name: "metadata", arg: 2, scope: !2300, file: !893, line: 130, type: !9)
!2300 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0dfec1188c2b4d80E", scope: !894, file: !893, line: 128, type: !895, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !2301)
!2301 = !{!2302, !2299}
!2302 = !DILocalVariable(name: "data_address", arg: 1, scope: !2300, file: !893, line: 129, type: !897)
!2303 = !DILocation(line: 130, column: 5, scope: !2300, inlinedAt: !2304)
!2304 = !DILocation(line: 774, column: 5, scope: !2287, inlinedAt: !2291)
!2305 = !DILocation(line: 59, column: 9, scope: !2293, inlinedAt: !2296)
!2306 = !DILocation(line: 129, column: 5, scope: !2300, inlinedAt: !2304)
!2307 = !DILocation(line: 135, column: 36, scope: !2300, inlinedAt: !2304)
!2308 = !DILocation(line: 135, column: 14, scope: !2300, inlinedAt: !2304)
!2309 = !DILocation(line: 3016, column: 6, scope: !2256)
!2310 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN77_$LT$alloc..raw_vec..RawVec$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hfae9455050e23a84E", scope: !2311, file: !555, line: 493, type: !2312, scopeLine: 493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !244, retainedNodes: !2315)
!2311 = !DINamespace(name: "{impl#3}", scope: !104)
!2312 = !DISubroutineType(types: !2313)
!2313 = !{null, !2314}
!2314 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::raw_vec::RawVec<u8, alloc::alloc::Global>", baseType: !224, size: 64, align: 64, dwarfAddressSpace: 0)
!2315 = !{!2316, !2317, !2319}
!2316 = !DILocalVariable(name: "self", arg: 1, scope: !2310, file: !555, line: 493, type: !2314)
!2317 = !DILocalVariable(name: "ptr", scope: !2318, file: !555, line: 494, type: !231, align: 8)
!2318 = distinct !DILexicalBlock(scope: !2310, file: !555, line: 494, column: 60)
!2319 = !DILocalVariable(name: "layout", scope: !2318, file: !555, line: 494, type: !410, align: 8)
!2320 = !DILocation(line: 493, column: 13, scope: !2310)
!2321 = !DILocation(line: 494, column: 38, scope: !2318)
!2322 = !DILocation(line: 494, column: 16, scope: !2318)
!2323 = !DILocation(line: 494, column: 22, scope: !2318)
!2324 = !DILocation(line: 494, column: 27, scope: !2318)
!2325 = !DILocation(line: 495, column: 22, scope: !2318)
!2326 = !DILocation(line: 494, column: 9, scope: !2310)
!2327 = !DILocation(line: 497, column: 6, scope: !2310)
!2328 = distinct !DISubprogram(name: "main", linkageName: "_ZN10warning_UB4main17h6525b71e3686b204E", scope: !2330, file: !2329, line: 11, type: !21, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !2331)
!2329 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "84991591e2ecc97fb8fe3cee39b1f9e8")
!2330 = !DINamespace(name: "warning_UB", scope: null)
!2331 = !{!2332, !2334, !2337, !2339, !2341, !2343}
!2332 = !DILocalVariable(name: "a", scope: !2333, file: !2329, line: 13, type: !1313, align: 8)
!2333 = distinct !DILexicalBlock(scope: !2328, file: !2329, line: 13, column: 5)
!2334 = !DILocalVariable(name: "raw", scope: !2335, file: !2329, line: 14, type: !2336, align: 8)
!2335 = distinct !DILexicalBlock(scope: !2333, file: !2329, line: 14, column: 5)
!2336 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!2337 = !DILocalVariable(name: "b", scope: !2338, file: !2329, line: 20, type: !1599, align: 8)
!2338 = distinct !DILexicalBlock(scope: !2335, file: !2329, line: 20, column: 5)
!2339 = !DILocalVariable(name: "raw", scope: !2340, file: !2329, line: 21, type: !1598, align: 8)
!2340 = distinct !DILexicalBlock(scope: !2338, file: !2329, line: 21, column: 5)
!2341 = !DILocalVariable(name: "c", scope: !2342, file: !2329, line: 26, type: !1463, align: 8)
!2342 = distinct !DILexicalBlock(scope: !2340, file: !2329, line: 26, column: 5)
!2343 = !DILocalVariable(name: "raw", scope: !2344, file: !2329, line: 27, type: !2345, align: 8)
!2344 = distinct !DILexicalBlock(scope: !2342, file: !2329, line: 27, column: 5)
!2345 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !2346, size: 64, align: 64, dwarfAddressSpace: 0)
!2346 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!2347 = !DILocation(line: 215, column: 16, scope: !2348, inlinedAt: !2354)
!2348 = distinct !DISubprogram(name: "new<alloc::string::String>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h9c2720b9afdef102E", scope: !2349, file: !1307, line: 215, type: !2350, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !364, retainedNodes: !2352)
!2349 = !DINamespace(name: "{impl#0}", scope: !1309)
!2350 = !DISubroutineType(types: !2351)
!2351 = !{!1463, !217}
!2352 = !{!2353}
!2353 = !DILocalVariable(name: "x", arg: 1, scope: !2348, file: !1307, line: 215, type: !217)
!2354 = distinct !DILocation(line: 26, column: 13, scope: !2340)
!2355 = !DILocalVariable(name: "x", arg: 1, scope: !2356, file: !1307, line: 215, type: !504)
!2356 = distinct !DISubprogram(name: "new<bool>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E", scope: !2349, file: !1307, line: 215, type: !2357, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1337, retainedNodes: !2359)
!2357 = !DISubroutineType(types: !2358)
!2358 = !{!1313, !504}
!2359 = !{!2355}
!2360 = !DILocation(line: 215, column: 16, scope: !2356, inlinedAt: !2361)
!2361 = distinct !DILocation(line: 13, column: 13, scope: !2328)
!2362 = !DILocation(line: 217, column: 9, scope: !2356, inlinedAt: !2361)
!2363 = !DILocation(line: 215, column: 5, scope: !2356, inlinedAt: !2361)
!2364 = !DILocation(line: 217, column: 18, scope: !2356, inlinedAt: !2361)
!2365 = !DILocation(line: 13, column: 13, scope: !2328)
!2366 = !DILocation(line: 13, column: 9, scope: !2333)
!2367 = !DILocation(line: 14, column: 15, scope: !2333)
!2368 = !DILocation(line: 14, column: 9, scope: !2335)
!2369 = !DILocation(line: 16, column: 9, scope: !2335)
!2370 = !DILocalVariable(name: "x", arg: 1, scope: !2371, file: !1307, line: 215, type: !171)
!2371 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h921b5f13810320d1E", scope: !2349, file: !1307, line: 215, type: !2372, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1623, retainedNodes: !2374)
!2372 = !DISubroutineType(types: !2373)
!2373 = !{!1599, !171}
!2374 = !{!2370}
!2375 = !DILocation(line: 215, column: 16, scope: !2371, inlinedAt: !2376)
!2376 = distinct !DILocation(line: 20, column: 13, scope: !2335)
!2377 = !DILocation(line: 217, column: 9, scope: !2371, inlinedAt: !2376)
!2378 = !DILocation(line: 215, column: 5, scope: !2371, inlinedAt: !2376)
!2379 = !DILocation(line: 217, column: 18, scope: !2371, inlinedAt: !2376)
!2380 = !DILocation(line: 20, column: 13, scope: !2335)
!2381 = !DILocation(line: 20, column: 9, scope: !2338)
!2382 = !DILocation(line: 21, column: 15, scope: !2338)
!2383 = !DILocation(line: 21, column: 9, scope: !2340)
!2384 = !DILocation(line: 23, column: 9, scope: !2340)
!2385 = !DILocation(line: 26, column: 22, scope: !2340)
!2386 = !DILocation(line: 217, column: 9, scope: !2348, inlinedAt: !2354)
!2387 = !DILocation(line: 218, column: 5, scope: !2348, inlinedAt: !2354)
!2388 = !DILocation(line: 215, column: 5, scope: !2348, inlinedAt: !2354)
!2389 = !DILocation(line: 217, column: 18, scope: !2348, inlinedAt: !2354)
!2390 = !DILocation(line: 26, column: 13, scope: !2340)
!2391 = !DILocation(line: 26, column: 9, scope: !2342)
!2392 = !DILocation(line: 27, column: 15, scope: !2342)
!2393 = !DILocation(line: 27, column: 9, scope: !2344)
!2394 = !DILocation(line: 29, column: 9, scope: !2344)
!2395 = !DILocation(line: 32, column: 2, scope: !2328)
