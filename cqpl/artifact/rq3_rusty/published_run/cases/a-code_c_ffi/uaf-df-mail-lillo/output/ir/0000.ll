; ModuleID = '/tmp/project/target/debug/deps/uaf_df_mail_lillo-9cf05906427377e7.ll'
source_filename = "56019mx7rttygoxq"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<i32>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb68f54d4f870eaccE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h6e9e2f7a70f57debE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_8187c4230d344a01a95933403000786a = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\09\00\00\00\1C\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h4b30ac62d0c36c95E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17h34e70dfc06762ec9E(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h2d5a9a73749a5c76E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !142, metadata !DIExpression()), !dbg !148
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !143, metadata !DIExpression()), !dbg !149
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !144, metadata !DIExpression()), !dbg !150
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !145, metadata !DIExpression()), !dbg !151
  store ptr %main, ptr %_8, align 8, !dbg !152
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !153
  store i64 %0, ptr %_5, align 8, !dbg !153
  %v = load i64, ptr %_5, align 8, !dbg !154, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !154
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !146, metadata !DIExpression()), !dbg !155
  ret i64 %v, !dbg !156
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h4b30ac62d0c36c95E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h31211f1e2059c279E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17ha79e0e6d7f264492E(ptr align 4 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !207, metadata !DIExpression()), !dbg !210
  call void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h772a14cafd60759fE"(ptr align 8 %_x), !dbg !211
  ret void, !dbg !212
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h6e9e2f7a70f57debE"(ptr %_1) unnamed_addr #2 !dbg !213 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !222, metadata !DIExpression()), !dbg !227
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !223, metadata !DIExpression()), !dbg !227
  %0 = load ptr, ptr %_1, align 8, !dbg !227, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h0a8570c544fcd1f5E(ptr %0), !dbg !227
  ret i32 %_0, !dbg !227
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h0a8570c544fcd1f5E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !228 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !232, metadata !DIExpression()), !dbg !234
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !233, metadata !DIExpression()), !dbg !234
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !234

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !234, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !234
  %4 = load i32, ptr %3, align 8, !dbg !234, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !234
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !234
  resume { ptr, i32 } %6, !dbg !234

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
  ret i32 %_0, !dbg !234
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h34e70dfc06762ec9E(ptr %_1) unnamed_addr #2 !dbg !235 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !237, metadata !DIExpression()), !dbg !241
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !238, metadata !DIExpression()), !dbg !241
  call void %_1(), !dbg !241
  ret void, !dbg !241
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h772a14cafd60759fE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !242 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !248, metadata !DIExpression()), !dbg !249
  %_6 = load ptr, ptr %_1, align 8, !dbg !249, !noundef !23
  br label %bb3, !dbg !249

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E"(ptr align 8 %_1), !dbg !249
  ret void, !dbg !249

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E"(ptr align 8 %_1) #12
          to label %bb1 unwind label %terminate, !dbg !249

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #13, !dbg !249
  unreachable, !dbg !249

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !249, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !249
  %6 = load i32, ptr %5, align 8, !dbg !249, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !249
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !249
  resume { ptr, i32 } %8, !dbg !249
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb68f54d4f870eaccE"(ptr align 8 %_1) unnamed_addr #2 !dbg !250 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !254, metadata !DIExpression()), !dbg !257
  ret void, !dbg !257
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h31211f1e2059c279E"() unnamed_addr #2 !dbg !258 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !263, metadata !DIExpression()), !dbg !265
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !264, metadata !DIExpression()), !dbg !265
  ret i8 0, !dbg !266
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h06a6f0f38a0ee422E(i64 %size, i64 %align) unnamed_addr #2 !dbg !267 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !301
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !327, metadata !DIExpression()), !dbg !301
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !301
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !275, metadata !DIExpression()), !dbg !330
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !331, metadata !DIExpression()), !dbg !339
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !301
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !276, metadata !DIExpression()), !dbg !341
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !338, metadata !DIExpression()), !dbg !342
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !343, metadata !DIExpression()), !dbg !350
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !352, metadata !DIExpression()), !dbg !361
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !364, metadata !DIExpression()), !dbg !375
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !377, metadata !DIExpression()), !dbg !384
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !277, metadata !DIExpression()), !dbg !386
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !328, metadata !DIExpression()), !dbg !387
  call void @llvm.dbg.declare(metadata ptr %self, metadata !388, metadata !DIExpression()), !dbg !398
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !407
  store i64 %size, ptr %0, align 8, !dbg !407
  store i64 %align, ptr %layout, align 8, !dbg !407
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !408
  %2 = load i64, ptr %1, align 8, !dbg !408, !range !409, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !408
  %4 = load i64, ptr %3, align 8, !dbg !408, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hfc36f5ff0f2e39a6E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !408
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !408
  %6 = load ptr, ptr %_4, align 8, !dbg !410, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !410
  %8 = icmp eq i64 %7, 0, !dbg !410
  %_5 = select i1 %8, i64 1, i64 0, !dbg !410
  %9 = icmp eq i64 %_5, 0, !dbg !411
  br i1 %9, label %bb3, label %bb1, !dbg !411

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !412
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !412, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !412
  %ptr.1 = load i64, ptr %11, align 8, !dbg !412, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !412
  store ptr %ptr.0, ptr %12, align 8, !dbg !412
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !412
  store i64 %ptr.1, ptr %13, align 8, !dbg !412
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !288, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !405, metadata !DIExpression()), !dbg !414
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !415, metadata !DIExpression()), !dbg !421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !423, metadata !DIExpression()), !dbg !433
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !435
  store ptr %ptr.0, ptr %14, align 8, !dbg !435
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !435
  store i64 %ptr.1, ptr %15, align 8, !dbg !435
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !436, metadata !DIExpression()), !dbg !444
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !446
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !447, metadata !DIExpression()), !dbg !453
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !455, metadata !DIExpression()), !dbg !463
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !466, metadata !DIExpression()), !dbg !472
  store ptr %ptr.0, ptr %self, align 8, !dbg !474
  %_16 = load ptr, ptr %self, align 8, !dbg !475, !noundef !23
  ret ptr %_16, !dbg !476

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !477
  %17 = load i64, ptr %16, align 8, !dbg !477, !range !409, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !477
  %19 = load i64, ptr %18, align 8, !dbg !477, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #14, !dbg !477
  unreachable, !dbg !477

bb2:                                              ; No predecessors!
  unreachable, !dbg !410
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hfc36f5ff0f2e39a6E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !478 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !492, metadata !DIExpression()), !dbg !514
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !515
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !522, metadata !DIExpression()), !dbg !515
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !524
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !530, metadata !DIExpression()), !dbg !524
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !532
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !541, metadata !DIExpression()), !dbg !532
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !548, metadata !DIExpression()), !dbg !543
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !556, metadata !DIExpression()), !dbg !594
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !596, metadata !DIExpression()), !dbg !624
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !626, metadata !DIExpression()), !dbg !648
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !644, metadata !DIExpression()), !dbg !650
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !651, metadata !DIExpression()), !dbg !660
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !483, metadata !DIExpression()), !dbg !662
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !660
  store i64 %layout.0, ptr %1, align 8, !dbg !660
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !660
  store i64 %layout.1, ptr %2, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !484, metadata !DIExpression()), !dbg !663
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !664, metadata !DIExpression()), !dbg !672
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !674, metadata !DIExpression()), !dbg !680
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !682, metadata !DIExpression()), !dbg !686
  %3 = zext i1 %zeroed to i8, !dbg !660
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !660
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !485, metadata !DIExpression()), !dbg !688
  call void @llvm.dbg.declare(metadata ptr %data, metadata !521, metadata !DIExpression()), !dbg !689
  call void @llvm.dbg.declare(metadata ptr %data, metadata !690, metadata !DIExpression()), !dbg !693
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !488, metadata !DIExpression()), !dbg !695
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !621, metadata !DIExpression()), !dbg !696
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !591, metadata !DIExpression()), !dbg !697
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !698
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !486, metadata !DIExpression()), !dbg !699
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !700, metadata !DIExpression()), !dbg !704
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !706, metadata !DIExpression()), !dbg !710
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !712, metadata !DIExpression()), !dbg !716
  %4 = icmp eq i64 %layout.1, 0, !dbg !718
  br i1 %4, label %bb2, label %bb1, !dbg !718

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !719
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !720, metadata !DIExpression()), !dbg !726
  store i64 %layout.0, ptr %_18, align 8, !dbg !728
  %_19 = load i64, ptr %_18, align 8, !dbg !728, !range !409, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !728
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !728
  %_22 = and i1 %_20, %_21, !dbg !728
  call void @llvm.assume(i1 %_22), !dbg !728
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !728
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !729, metadata !DIExpression()), !dbg !734
  %ptr = inttoptr i64 %_19 to ptr, !dbg !736
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !736
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !737, metadata !DIExpression()), !dbg !740
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !742, metadata !DIExpression()), !dbg !746
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !749, metadata !DIExpression()), !dbg !752
  store ptr %ptr, ptr %data, align 8, !dbg !754
  %_27 = load ptr, ptr %data, align 8, !dbg !755, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !755
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !529, metadata !DIExpression()), !dbg !756
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !757, metadata !DIExpression()), !dbg !764
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !766
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !540, metadata !DIExpression()), !dbg !767
  store ptr %_27, ptr %_30, align 8, !dbg !768
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !768
  store i64 0, ptr %5, align 8, !dbg !768
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !769
  %7 = load ptr, ptr %6, align 8, !dbg !769, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !769
  %9 = load i64, ptr %8, align 8, !dbg !769, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !769
  store ptr %7, ptr %10, align 8, !dbg !769
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !769
  store i64 %9, ptr %11, align 8, !dbg !769
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !769
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !769, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !769
  %ptr.1 = load i64, ptr %13, align 8, !dbg !769, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !769
  store ptr %ptr.0, ptr %14, align 8, !dbg !769
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !769
  store i64 %ptr.1, ptr %15, align 8, !dbg !769
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !770, metadata !DIExpression()), !dbg !776
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !778, metadata !DIExpression()), !dbg !784
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !787, metadata !DIExpression()), !dbg !792
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !794
  store ptr %ptr.0, ptr %16, align 8, !dbg !794
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !794
  store i64 %ptr.1, ptr %17, align 8, !dbg !794
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !795
  %19 = load ptr, ptr %18, align 8, !dbg !795, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !795
  %21 = load i64, ptr %20, align 8, !dbg !795, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !795
  store ptr %19, ptr %22, align 8, !dbg !795
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !795
  store i64 %21, ptr %23, align 8, !dbg !795
  br label %bb10, !dbg !796

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !797

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !798
  %25 = load ptr, ptr %24, align 8, !dbg !798, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !798
  %27 = load i64, ptr %26, align 8, !dbg !798
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !798
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !798
  ret { ptr, i64 } %29, !dbg !798

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !799
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !554, metadata !DIExpression()), !dbg !800
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !799
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !801, metadata !DIExpression()), !dbg !804
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !799
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !806, metadata !DIExpression()), !dbg !809
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !799
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !554, metadata !DIExpression()), !dbg !800
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !799
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !801, metadata !DIExpression()), !dbg !804
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !799
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !806, metadata !DIExpression()), !dbg !809
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !811, metadata !DIExpression()), !dbg !814
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !816
  store i8 %30, ptr %0, align 1, !dbg !816
  %_40 = load i8, ptr %0, align 1, !dbg !816, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !817
  %_45 = load i64, ptr %_44, align 8, !dbg !817, !range !409, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !817
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !817
  %_48 = and i1 %_46, %_47, !dbg !817
  call void @llvm.assume(i1 %_48), !dbg !817
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #15, !dbg !818
  store ptr %31, ptr %raw_ptr, align 8, !dbg !818
  br label %bb5, !dbg !819

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !821, metadata !DIExpression()), !dbg !824
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !826, metadata !DIExpression()), !dbg !829
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !831, metadata !DIExpression()), !dbg !834
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !821, metadata !DIExpression()), !dbg !824
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !826, metadata !DIExpression()), !dbg !829
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !820
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !831, metadata !DIExpression()), !dbg !834
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !836, metadata !DIExpression()), !dbg !839
  store i64 %layout.0, ptr %_35, align 8, !dbg !841
  %_36 = load i64, ptr %_35, align 8, !dbg !841, !range !409, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !841
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !841
  %_39 = and i1 %_37, %_38, !dbg !841
  call void @llvm.assume(i1 %_39), !dbg !841
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #15, !dbg !842
  store ptr %32, ptr %raw_ptr, align 8, !dbg !842
  br label %bb5, !dbg !819

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !843, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !843
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !844, metadata !DIExpression()), !dbg !850
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !851, metadata !DIExpression()), !dbg !854
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !856, metadata !DIExpression()), !dbg !860
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !862, metadata !DIExpression()), !dbg !867
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !869, metadata !DIExpression()), !dbg !872
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !874, metadata !DIExpression()), !dbg !877
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !879, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !886, metadata !DIExpression()), !dbg !889
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !891
  %_50 = icmp eq i64 %_52, 0, !dbg !892
  %_49 = xor i1 %_50, true, !dbg !893
  br i1 %_49, label %bb14, label %bb15, !dbg !893

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !894
  br label %bb16, !dbg !895

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !896
  %33 = load ptr, ptr %_51, align 8, !dbg !897, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !897
  br label %bb16, !dbg !895

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !898, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !898
  %36 = icmp eq i64 %35, 0, !dbg !898
  %_56 = select i1 %36, i64 0, i64 1, !dbg !898
  %37 = icmp eq i64 %_56, 0, !dbg !899
  br i1 %37, label %bb17, label %bb18, !dbg !899

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !900
  br label %bb19, !dbg !901

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !902, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !902
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !592, metadata !DIExpression()), !dbg !903
  store ptr %v, ptr %self6, align 8, !dbg !904
  br label %bb19, !dbg !905

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !906, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !906
  %40 = icmp eq i64 %39, 0, !dbg !906
  %_58 = select i1 %40, i64 1, i64 0, !dbg !906
  %41 = icmp eq i64 %_58, 0, !dbg !907
  br i1 %41, label %bb21, label %bb20, !dbg !907

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !908, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !908
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !622, metadata !DIExpression()), !dbg !909
  store ptr %v24, ptr %_8, align 8, !dbg !910
  br label %bb6, !dbg !911

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !912
  br label %bb6, !dbg !913

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !625, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !625
  %44 = icmp eq i64 %43, 0, !dbg !625
  %_12 = select i1 %44, i64 1, i64 0, !dbg !625
  %45 = icmp eq i64 %_12, 0, !dbg !625
  br i1 %45, label %bb7, label %bb9, !dbg !625

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !625, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !625
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !490, metadata !DIExpression()), !dbg !914
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !512, metadata !DIExpression()), !dbg !915
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !703, metadata !DIExpression()), !dbg !916
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !917, metadata !DIExpression()), !dbg !920
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !922
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !709, metadata !DIExpression()), !dbg !923
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !924, metadata !DIExpression()), !dbg !927
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !929
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !715, metadata !DIExpression()), !dbg !930
  store ptr %ptr26, ptr %_65, align 8, !dbg !931
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !931
  store i64 %layout.1, ptr %46, align 8, !dbg !931
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !932
  %48 = load ptr, ptr %47, align 8, !dbg !932, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !932
  %50 = load i64, ptr %49, align 8, !dbg !932, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !932
  store ptr %48, ptr %51, align 8, !dbg !932
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !932
  store i64 %50, ptr %52, align 8, !dbg !932
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !932
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !932, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !932
  %ptr.131 = load i64, ptr %54, align 8, !dbg !932, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !932
  store ptr %ptr.030, ptr %55, align 8, !dbg !932
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !932
  store i64 %ptr.131, ptr %56, align 8, !dbg !932
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !933, metadata !DIExpression()), !dbg !936
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !938, metadata !DIExpression()), !dbg !942
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !945, metadata !DIExpression()), !dbg !948
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !950
  store ptr %ptr.030, ptr %57, align 8, !dbg !950
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !950
  store i64 %ptr.131, ptr %58, align 8, !dbg !950
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !951
  %60 = load ptr, ptr %59, align 8, !dbg !951, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !951
  %62 = load i64, ptr %61, align 8, !dbg !951, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !951
  store ptr %60, ptr %63, align 8, !dbg !951
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !951
  store i64 %62, ptr %64, align 8, !dbg !951
  br label %bb10, !dbg !952

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !953
  br label %bb10, !dbg !798

bb8:                                              ; No predecessors!
  unreachable, !dbg !625
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E"(ptr %raw) unnamed_addr #2 !dbg !954 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !965, metadata !DIExpression()), !dbg !974
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !974
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !962, metadata !DIExpression()), !dbg !976
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !971, metadata !DIExpression()), !dbg !977
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !978, metadata !DIExpression()), !dbg !996
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !998, metadata !DIExpression()), !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1006, metadata !DIExpression()), !dbg !1012
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1015, metadata !DIExpression()), !dbg !1020
  store ptr %raw, ptr %_3, align 8, !dbg !1022
  %0 = load ptr, ptr %_3, align 8, !dbg !1023, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1023
  %1 = load ptr, ptr %_2, align 8, !dbg !1024, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1024
  %2 = load ptr, ptr %_0, align 8, !dbg !1025, !nonnull !23, !align !1026, !noundef !23
  ret ptr %2, !dbg !1025
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE"(ptr align 4 %b) unnamed_addr #2 !dbg !1027 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1031, metadata !DIExpression()), !dbg !1032
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1033, metadata !DIExpression()), !dbg !1045
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1047, metadata !DIExpression()), !dbg !1058
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1060, metadata !DIExpression()), !dbg !1069
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1071, metadata !DIExpression()), !dbg !1077
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1079, metadata !DIExpression()), !dbg !1090
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1044, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1056, metadata !DIExpression()), !dbg !1093
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1094, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1104, metadata !DIExpression()), !dbg !1110
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1042, metadata !DIExpression()), !dbg !1112
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1113, metadata !DIExpression()), !dbg !1119
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1128, metadata !DIExpression()), !dbg !1131
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1133, metadata !DIExpression()), !dbg !1139
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1112
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1128, metadata !DIExpression()), !dbg !1131
  store ptr %b, ptr %self, align 8, !dbg !1141
  %self1 = load ptr, ptr %self, align 8, !dbg !1091, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1091
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1104, metadata !DIExpression()), !dbg !1110
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1142, metadata !DIExpression()), !dbg !1145
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1147
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1126, metadata !DIExpression()), !dbg !1148
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1149, metadata !DIExpression()), !dbg !1155
  store ptr %self1, ptr %leaked, align 8, !dbg !1157
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1158, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1159
  %_0 = load ptr, ptr %_2, align 8, !dbg !1046, !noundef !23
  ret ptr %_0, !dbg !1160
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h7775ce2c2d1493ffE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1161 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1165, metadata !DIExpression()), !dbg !1168
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1166, metadata !DIExpression()), !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1170, metadata !DIExpression()), !dbg !1173
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1167, metadata !DIExpression()), !dbg !1175
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1176, metadata !DIExpression()), !dbg !1179
  %2 = icmp eq i64 %layout.1, 0, !dbg !1181
  br i1 %2, label %bb2, label %bb1, !dbg !1181

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1182

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1183
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1184, metadata !DIExpression()), !dbg !1190
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1189, metadata !DIExpression()), !dbg !1193
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1194, metadata !DIExpression()), !dbg !1197
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1199, metadata !DIExpression()), !dbg !1202
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1189, metadata !DIExpression()), !dbg !1193
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1194, metadata !DIExpression()), !dbg !1197
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1199, metadata !DIExpression()), !dbg !1202
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1204, metadata !DIExpression()), !dbg !1207
  store i64 %layout.0, ptr %_8, align 8, !dbg !1209
  %_9 = load i64, ptr %_8, align 8, !dbg !1209, !range !409, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1209
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1209
  %_12 = and i1 %_10, %_11, !dbg !1209
  call void @llvm.assume(i1 %_12), !dbg !1209
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #15, !dbg !1210
  br label %bb3, !dbg !1182

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1211
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E"(ptr align 8 %self) unnamed_addr #2 !dbg !1212 {
start:
  %ptr.dbg.spill6 = alloca ptr, align 8
  %ptr.dbg.spill5 = alloca ptr, align 8
  %ptr.dbg.spill4 = alloca ptr, align 8
  %align.dbg.spill = alloca i64, align 8
  %size.dbg.spill = alloca i64, align 8
  %0 = alloca i64, align 8
  %1 = alloca i64, align 8
  %t.dbg.spill = alloca ptr, align 8
  %ptr.dbg.spill3 = alloca ptr, align 8
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<i32>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1218, metadata !DIExpression()), !dbg !1223
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1221, metadata !DIExpression()), !dbg !1224
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1225, metadata !DIExpression()), !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1230, metadata !DIExpression()), !dbg !1233
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1249, metadata !DIExpression()), !dbg !1255
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1257, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1265, metadata !DIExpression()), !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1257, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1249, metadata !DIExpression()), !dbg !1255
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1219, metadata !DIExpression()), !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1271, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1247, metadata !DIExpression()), !dbg !1276
  %ptr = load ptr, ptr %self, align 8, !dbg !1277, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1277
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1219, metadata !DIExpression()), !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1271, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1278, metadata !DIExpression()), !dbg !1281
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1247, metadata !DIExpression()), !dbg !1276
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1283, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1291, metadata !DIExpression()), !dbg !1294
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1296
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1297, metadata !DIExpression()), !dbg !1306
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1308, metadata !DIExpression()), !dbg !1313
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1315, metadata !DIExpression()), !dbg !1318
  store i64 4, ptr %1, align 8, !dbg !1320
  %_10 = load i64, ptr %1, align 8, !dbg !1320, !noundef !23
  store i64 4, ptr %0, align 8, !dbg !1321
  %_11 = load i64, ptr %0, align 8, !dbg !1321, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1322
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1303, metadata !DIExpression()), !dbg !1323
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1324, metadata !DIExpression()), !dbg !1328
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1322
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1305, metadata !DIExpression()), !dbg !1330
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1327, metadata !DIExpression()), !dbg !1331
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1332, metadata !DIExpression()), !dbg !1335
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1337, metadata !DIExpression()), !dbg !1341
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1344, metadata !DIExpression()), !dbg !1348
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1350, metadata !DIExpression()), !dbg !1354
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1356
  store i64 %_10, ptr %2, align 8, !dbg !1356
  store i64 %_11, ptr %layout, align 8, !dbg !1356
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1357
  %_5 = load i64, ptr %3, align 8, !dbg !1357, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1358
  br i1 %4, label %bb3, label %bb1, !dbg !1358

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1359

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1360
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1361, metadata !DIExpression()), !dbg !1364
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1366, metadata !DIExpression()), !dbg !1370
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1373, metadata !DIExpression()), !dbg !1376
  store ptr %ptr, ptr %self1, align 8, !dbg !1378
  %_22 = load ptr, ptr %self1, align 8, !dbg !1379, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1380, metadata !DIExpression()), !dbg !1386
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1388, metadata !DIExpression()), !dbg !1391
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1393, metadata !DIExpression()), !dbg !1397
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1400, metadata !DIExpression()), !dbg !1403
  store ptr %_22, ptr %unique, align 8, !dbg !1405
  %_27 = load ptr, ptr %unique, align 8, !dbg !1406, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1406
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1407, metadata !DIExpression()), !dbg !1410
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1412, metadata !DIExpression()), !dbg !1416
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1419, metadata !DIExpression()), !dbg !1422
  store ptr %_27, ptr %_8, align 8, !dbg !1424
  %5 = load ptr, ptr %_8, align 8, !dbg !1425, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1425
  %7 = load i64, ptr %6, align 8, !dbg !1425, !range !409, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1425
  %9 = load i64, ptr %8, align 8, !dbg !1425, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h7775ce2c2d1493ffE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1425
  br label %bb4, !dbg !1359

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1426
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN17uaf_df_mail_lillo4main17h4176784ef8447810E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1427 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i1 = alloca i32, align 4
  %1 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i32, align 4
  %q.dbg.spill = alloca ptr, align 8, !dbg !1445
  %d.dbg.spill = alloca ptr, align 8, !dbg !1445
  %c.dbg.spill = alloca ptr, align 8, !dbg !1445
  %v.dbg.spill = alloca i32, align 4, !dbg !1445
  %b.dbg.spill = alloca ptr, align 8, !dbg !1445
  %p.dbg.spill = alloca ptr, align 8, !dbg !1445
  %a.dbg.spill = alloca ptr, align 8, !dbg !1445
  store i32 1, ptr %x.dbg.spill.i1, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i1, metadata !1446, metadata !DIExpression()), !dbg !1452
  %_4.i2 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h06a6f0f38a0ee422E(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4" unwind label %cleanup.i3, !dbg !1454

cleanup.i3:                                       ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !1455, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1455
  %8 = load i32, ptr %7, align 8, !dbg !1455, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !1455
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !1455
  resume { ptr, i32 } %10, !dbg !1455

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4": ; preds = %start
  store i32 1, ptr %_4.i2, align 4, !dbg !1456
  store ptr %_4.i2, ptr %a.dbg.spill, align 8, !dbg !1445
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !1431, metadata !DIExpression()), !dbg !1457
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE"(ptr align 4 %_4.i2), !dbg !1458
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1458
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1433, metadata !DIExpression()), !dbg !1459
  br i1 true, label %bb3, label %bb5, !dbg !1460

bb5:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4"
  %b = call align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E"(ptr %p), !dbg !1461
  store ptr %b, ptr %b.dbg.spill, align 8, !dbg !1461
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1437, metadata !DIExpression()), !dbg !1462
  call void @_ZN4core3mem4drop17ha79e0e6d7f264492E(ptr align 4 %b), !dbg !1463
  br label %bb7, !dbg !1463

bb3:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit4"
  call void @c_free(ptr %p), !dbg !1464
  %_20 = ptrtoint ptr %p to i64, !dbg !1465
  %_23 = and i64 %_20, 3, !dbg !1465
  %_24 = icmp eq i64 %_23, 0, !dbg !1465
  %11 = call i1 @llvm.expect.i1(i1 %_24, i1 true), !dbg !1465
  br i1 %11, label %bb12, label %panic, !dbg !1465

bb7:                                              ; preds = %bb12, %bb5
  %c = call align 4 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E"(ptr %p), !dbg !1466
  store ptr %c, ptr %c.dbg.spill, align 8, !dbg !1466
  call void @llvm.dbg.declare(metadata ptr %c.dbg.spill, metadata !1439, metadata !DIExpression()), !dbg !1467
  call void @_ZN4core3mem4drop17ha79e0e6d7f264492E(ptr align 4 %c), !dbg !1468
  store i32 2, ptr %x.dbg.spill.i, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1446, metadata !DIExpression()), !dbg !1469
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h06a6f0f38a0ee422E(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit" unwind label %cleanup.i, !dbg !1471

cleanup.i:                                        ; preds = %bb7
  %12 = landingpad { ptr, i32 }
          cleanup
  %13 = extractvalue { ptr, i32 } %12, 0
  %14 = extractvalue { ptr, i32 } %12, 1
  store ptr %13, ptr %1, align 8
  %15 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %14, ptr %15, align 8
  %16 = load ptr, ptr %1, align 8, !dbg !1472, !noundef !23
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !1472
  %18 = load i32, ptr %17, align 8, !dbg !1472, !noundef !23
  %19 = insertvalue { ptr, i32 } poison, ptr %16, 0, !dbg !1472
  %20 = insertvalue { ptr, i32 } %19, i32 %18, 1, !dbg !1472
  resume { ptr, i32 } %20, !dbg !1472

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E.exit": ; preds = %bb7
  store i32 2, ptr %_4.i, align 4, !dbg !1473
  store ptr %_4.i, ptr %d.dbg.spill, align 8, !dbg !1474
  call void @llvm.dbg.declare(metadata ptr %d.dbg.spill, metadata !1441, metadata !DIExpression()), !dbg !1475
  %q = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE"(ptr align 4 %_4.i), !dbg !1476
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !1476
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !1443, metadata !DIExpression()), !dbg !1477
  ret void, !dbg !1478

bb12:                                             ; preds = %bb3
  %v = load i32, ptr %p, align 4, !dbg !1465, !noundef !23
  store i32 %v, ptr %v.dbg.spill, align 4, !dbg !1465
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !1435, metadata !DIExpression()), !dbg !1479
  br label %bb7, !dbg !1480

panic:                                            ; preds = %bb3
  call void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64 4, i64 %_20, ptr align 8 @alloc_8187c4230d344a01a95933403000786a) #16, !dbg !1465
  unreachable, !dbg !1465
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #4

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #5

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #6

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #7

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #8

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #9

; Function Attrs: nonlazybind uwtable
declare void @c_free(ptr) unnamed_addr #1

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.expect.i1(i1, i1) #10

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking36panic_misaligned_pointer_dereference17h8add9e091ee42c03E(i64, i64, ptr align 8) unnamed_addr #4

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h2d5a9a73749a5c76E(ptr @_ZN17uaf_df_mail_lillo4main17h4176784ef8447810E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #6 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #7 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #9 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #11 = { nonlazybind "target-cpu"="x86-64" }
attributes #12 = { noinline }
attributes #13 = { noinline noreturn nounwind }
attributes #14 = { noreturn }
attributes #15 = { nounwind }
attributes #16 = { noreturn nounwind }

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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !103, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/56019mx7rttygoxq", directory: "/tmp/project")
!32 = !{!33}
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
!103 = !{!0}
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h4b30ac62d0c36c95E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!106 = !DINamespace(name: "backtrace", scope: !107)
!107 = !DINamespace(name: "sys_common", scope: !17)
!108 = !DISubroutineType(types: !109)
!109 = !{null, !20}
!110 = !{!111, !112}
!111 = !DILocalVariable(name: "f", arg: 1, scope: !104, file: !105, line: 131, type: !20)
!112 = !DILocalVariable(name: "result", scope: !113, file: !105, line: 135, type: !7, align: 1)
!113 = distinct !DILexicalBlock(scope: !104, file: !105, line: 135, column: 5)
!114 = !{!115, !116}
!115 = !DITemplateTypeParameter(name: "F", type: !20)
!116 = !DITemplateTypeParameter(name: "T", type: !7)
!117 = !DILocalVariable(name: "dummy", scope: !118, file: !119, line: 292, type: !7, align: 1)
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h7d867b34bd3d3957E", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
!119 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!120 = !DINamespace(name: "hint", scope: !36)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !7}
!123 = !{!117}
!124 = !{!116}
!125 = !DILocation(line: 292, column: 27, scope: !118, inlinedAt: !126)
!126 = !DILocation(line: 138, column: 5, scope: !113)
!127 = !DILocation(line: 131, column: 43, scope: !104)
!128 = !DILocation(line: 135, column: 9, scope: !113)
!129 = !DILocation(line: 135, column: 18, scope: !104)
!130 = !DILocation(line: 293, column: 5, scope: !118, inlinedAt: !126)
!131 = !{i32 1724817}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h2d5a9a73749a5c76E", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
!134 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!135 = !DISubroutineType(types: !136)
!136 = !{!137, !20, !137, !138, !140}
!137 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!138 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !139, size: 64, align: 64, dwarfAddressSpace: 0)
!139 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!140 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!141 = !{!142, !143, !144, !145, !146}
!142 = !DILocalVariable(name: "main", arg: 1, scope: !133, file: !134, line: 160, type: !20)
!143 = !DILocalVariable(name: "argc", arg: 2, scope: !133, file: !134, line: 161, type: !137)
!144 = !DILocalVariable(name: "argv", arg: 3, scope: !133, file: !134, line: 162, type: !138)
!145 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !133, file: !134, line: 163, type: !140)
!146 = !DILocalVariable(name: "v", scope: !147, file: !134, line: 165, type: !137, align: 8)
!147 = distinct !DILexicalBlock(scope: !133, file: !134, line: 165, column: 5)
!148 = !DILocation(line: 160, column: 5, scope: !133)
!149 = !DILocation(line: 161, column: 5, scope: !133)
!150 = !DILocation(line: 162, column: 5, scope: !133)
!151 = !DILocation(line: 163, column: 5, scope: !133)
!152 = !DILocation(line: 166, column: 10, scope: !133)
!153 = !DILocation(line: 165, column: 17, scope: !133)
!154 = !DILocation(line: 165, column: 12, scope: !133)
!155 = !DILocation(line: 165, column: 12, scope: !147)
!156 = !DILocation(line: 172, column: 2, scope: !133)
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha2cdc11dbbc9f48cE", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
!158 = !DISubroutineType(types: !159)
!159 = !{!160, !161}
!160 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!162 = !{!163}
!163 = !DILocalVariable(name: "main", scope: !157, file: !134, line: 160, type: !20, align: 8)
!164 = !DILocation(line: 160, column: 5, scope: !157)
!165 = !DILocation(line: 166, column: 77, scope: !157)
!166 = !DILocation(line: 166, column: 18, scope: !157)
!167 = !DILocalVariable(name: "self", arg: 1, scope: !168, file: !169, line: 1888, type: !170)
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hb8e91f1ffbc96981E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
!169 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!170 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !171, file: !2, size: 8, align: 8, elements: !172, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!171 = !DINamespace(name: "process", scope: !17)
!172 = !{!173}
!173 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !170, file: !2, baseType: !174, size: 8, align: 8)
!174 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !175, file: !2, size: 8, align: 8, elements: !179, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!175 = !DINamespace(name: "process_common", scope: !176)
!176 = !DINamespace(name: "process", scope: !177)
!177 = !DINamespace(name: "unix", scope: !178)
!178 = !DINamespace(name: "sys", scope: !17)
!179 = !{!180}
!180 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !174, file: !2, baseType: !140, size: 8, align: 8)
!181 = !DISubroutineType(types: !182)
!182 = !{!160, !170}
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hb8e91f1ffbc96981E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hea970b4a99cd4ff8E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hea970b4a99cd4ff8E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17ha79e0e6d7f264492E", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !208, retainedNodes: !206)
!201 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!202 = !DINamespace(name: "mem", scope: !36)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !160, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !{!207}
!207 = !DILocalVariable(name: "_x", arg: 1, scope: !200, file: !201, line: 987, type: !205)
!208 = !{!209}
!209 = !DITemplateTypeParameter(name: "T", type: !205)
!210 = !DILocation(line: 987, column: 16, scope: !200)
!211 = !DILocation(line: 987, column: 24, scope: !200)
!212 = !DILocation(line: 987, column: 25, scope: !200)
!213 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h6e9e2f7a70f57debE", scope: !215, file: !214, line: 250, type: !218, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !224, retainedNodes: !221)
!214 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!215 = !DINamespace(name: "FnOnce", scope: !216)
!216 = !DINamespace(name: "function", scope: !217)
!217 = !DINamespace(name: "ops", scope: !36)
!218 = !DISubroutineType(types: !219)
!219 = !{!160, !220}
!220 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!221 = !{!222, !223}
!222 = !DILocalVariable(arg: 1, scope: !213, file: !214, line: 250, type: !220)
!223 = !DILocalVariable(arg: 2, scope: !213, file: !214, line: 250, type: !7)
!224 = !{!225, !226}
!225 = !DITemplateTypeParameter(name: "Self", type: !14)
!226 = !DITemplateTypeParameter(name: "Args", type: !7)
!227 = !DILocation(line: 250, column: 5, scope: !213)
!228 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h0a8570c544fcd1f5E", scope: !215, file: !214, line: 250, type: !229, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !224, retainedNodes: !231)
!229 = !DISubroutineType(types: !230)
!230 = !{!160, !14}
!231 = !{!232, !233}
!232 = !DILocalVariable(arg: 1, scope: !228, file: !214, line: 250, type: !14)
!233 = !DILocalVariable(arg: 2, scope: !228, file: !214, line: 250, type: !7)
!234 = !DILocation(line: 250, column: 5, scope: !228)
!235 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h34e70dfc06762ec9E", scope: !215, file: !214, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !239, retainedNodes: !236)
!236 = !{!237, !238}
!237 = !DILocalVariable(arg: 1, scope: !235, file: !214, line: 250, type: !20)
!238 = !DILocalVariable(arg: 2, scope: !235, file: !214, line: 250, type: !7)
!239 = !{!240, !226}
!240 = !DITemplateTypeParameter(name: "Self", type: !20)
!241 = !DILocation(line: 250, column: 5, scope: !235)
!242 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr49drop_in_place$LT$alloc..boxed..Box$LT$i32$GT$$GT$17h772a14cafd60759fE", scope: !35, file: !243, line: 497, type: !244, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !208, retainedNodes: !247)
!243 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!244 = !DISubroutineType(types: !245)
!245 = !{null, !246}
!246 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!247 = !{!248}
!248 = !DILocalVariable(arg: 1, scope: !242, file: !243, line: 497, type: !246)
!249 = !DILocation(line: 497, column: 1, scope: !242)
!250 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb68f54d4f870eaccE", scope: !35, file: !243, line: 497, type: !251, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !255, retainedNodes: !253)
!251 = !DISubroutineType(types: !252)
!252 = !{null, !220}
!253 = !{!254}
!254 = !DILocalVariable(arg: 1, scope: !250, file: !243, line: 497, type: !220)
!255 = !{!256}
!256 = !DITemplateTypeParameter(name: "T", type: !14)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h31211f1e2059c279E", scope: !259, file: !169, line: 2252, type: !260, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !262)
!259 = !DINamespace(name: "{impl#53}", scope: !171)
!260 = !DISubroutineType(types: !261)
!261 = !{!170, !7}
!262 = !{!263, !264}
!263 = !DILocalVariable(name: "self", scope: !258, file: !169, line: 2252, type: !7, align: 1)
!264 = !DILocalVariable(arg: 1, scope: !258, file: !169, line: 2252, type: !7)
!265 = !DILocation(line: 2252, column: 15, scope: !258)
!266 = !DILocation(line: 2254, column: 6, scope: !258)
!267 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h06a6f0f38a0ee422E", scope: !269, file: !268, line: 328, type: !271, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !274)
!268 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!269 = !DINamespace(name: "alloc", scope: !270)
!270 = !DINamespace(name: "alloc", scope: null)
!271 = !DISubroutineType(types: !272)
!272 = !{!273, !9, !9}
!273 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!274 = !{!275, !276, !277, !288}
!275 = !DILocalVariable(name: "size", arg: 1, scope: !267, file: !268, line: 328, type: !9)
!276 = !DILocalVariable(name: "align", arg: 2, scope: !267, file: !268, line: 328, type: !9)
!277 = !DILocalVariable(name: "layout", scope: !278, file: !268, line: 329, type: !279, align: 8)
!278 = distinct !DILexicalBlock(scope: !267, file: !268, line: 329, column: 5)
!279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !280, file: !2, size: 128, align: 64, elements: !282, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!280 = !DINamespace(name: "layout", scope: !281)
!281 = !DINamespace(name: "alloc", scope: !36)
!282 = !{!283, !284}
!283 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !279, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !279, file: !2, baseType: !285, size: 64, align: 64)
!285 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !286, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!286 = !{!287}
!287 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !285, file: !2, baseType: !33, size: 64, align: 64)
!288 = !DILocalVariable(name: "ptr", scope: !289, file: !268, line: 331, type: !290, align: 8)
!289 = distinct !DILexicalBlock(scope: !278, file: !268, line: 331, column: 9)
!290 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !291, file: !2, size: 128, align: 64, elements: !292, templateParams: !299, identifier: "ea95251820f559e0bdd42ec243da4f79")
!291 = !DINamespace(name: "non_null", scope: !35)
!292 = !{!293}
!293 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !290, file: !2, baseType: !294, size: 128, align: 64)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !295, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!295 = !{!296, !298}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !294, file: !2, baseType: !297, size: 64, align: 64)
!297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!298 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !294, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!299 = !{!300}
!300 = !DITemplateTypeParameter(name: "T", type: !140)
!301 = !DILocation(line: 240, column: 17, scope: !302, inlinedAt: !329)
!302 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h1a7c18b671fabf0aE", scope: !303, file: !268, line: 240, type: !304, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !326)
!303 = !DINamespace(name: "{impl#1}", scope: !269)
!304 = !DISubroutineType(types: !305)
!305 = !{!306, !324, !279}
!306 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !307, file: !2, size: 128, align: 64, elements: !308, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!307 = !DINamespace(name: "result", scope: !36)
!308 = !{!309}
!309 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !306, file: !2, size: 128, align: 64, elements: !310, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !323)
!310 = !{!311, !319}
!311 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !309, file: !2, baseType: !312, size: 128, align: 64)
!312 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !306, file: !2, size: 128, align: 64, elements: !313, templateParams: !315, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!313 = !{!314}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !312, file: !2, baseType: !290, size: 128, align: 64)
!315 = !{!316, !317}
!316 = !DITemplateTypeParameter(name: "T", type: !290)
!317 = !DITemplateTypeParameter(name: "E", type: !318)
!318 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !281, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!319 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !309, file: !2, baseType: !320, size: 128, align: 64, extraData: i128 0)
!320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !306, file: !2, size: 128, align: 64, elements: !321, templateParams: !315, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!321 = !{!322}
!322 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !320, file: !2, baseType: !318, align: 8)
!323 = !DIDerivedType(tag: DW_TAG_member, scope: !306, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !269, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!326 = !{!327, !328}
!327 = !DILocalVariable(name: "self", scope: !302, file: !268, line: 240, type: !324, align: 8)
!328 = !DILocalVariable(name: "layout", arg: 2, scope: !302, file: !268, line: 240, type: !279)
!329 = !DILocation(line: 330, column: 18, scope: !278)
!330 = !DILocation(line: 328, column: 27, scope: !267)
!331 = !DILocalVariable(name: "size", arg: 1, scope: !332, file: !333, line: 118, type: !9)
!332 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha530b6d308a96593E", scope: !279, file: !333, line: 118, type: !334, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !336, retainedNodes: !337)
!333 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!334 = !DISubroutineType(types: !335)
!335 = !{!279, !9, !9}
!336 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha530b6d308a96593E", scope: !279, file: !333, line: 118, type: !334, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!337 = !{!331, !338}
!338 = !DILocalVariable(name: "align", arg: 2, scope: !332, file: !333, line: 118, type: !9)
!339 = !DILocation(line: 118, column: 51, scope: !332, inlinedAt: !340)
!340 = !DILocation(line: 329, column: 27, scope: !267)
!341 = !DILocation(line: 328, column: 40, scope: !267)
!342 = !DILocation(line: 118, column: 64, scope: !332, inlinedAt: !340)
!343 = !DILocalVariable(name: "align", arg: 1, scope: !344, file: !345, line: 77, type: !9)
!344 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9a7565b3f5732be7E", scope: !285, file: !345, line: 77, type: !346, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !348, retainedNodes: !349)
!345 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!346 = !DISubroutineType(types: !347)
!347 = !{!285, !9}
!348 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9a7565b3f5732be7E", scope: !285, file: !345, line: 77, type: !346, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!349 = !{!343}
!350 = !DILocation(line: 77, column: 39, scope: !344, inlinedAt: !351)
!351 = !DILocation(line: 120, column: 40, scope: !332, inlinedAt: !340)
!352 = !DILocalVariable(name: "align", arg: 1, scope: !353, file: !345, line: 80, type: !9)
!353 = !DILexicalBlockFile(scope: !354, file: !345, discriminator: 0)
!354 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !356, file: !355, line: 2507, type: !358, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !360)
!355 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!356 = !DINamespace(name: "new_unchecked", scope: !357)
!357 = !DINamespace(name: "{impl#0}", scope: !34)
!358 = !DISubroutineType(types: !359)
!359 = !{null, !9}
!360 = !{!352}
!361 = !DILocation(line: 80, column: 13, scope: !353, inlinedAt: !362)
!362 = !DILocation(line: 2519, column: 13, scope: !363, inlinedAt: !351)
!363 = !DILexicalBlockFile(scope: !344, file: !355, discriminator: 0)
!364 = !DILocalVariable(name: "self", arg: 1, scope: !365, file: !366, line: 1267, type: !9)
!365 = !DILexicalBlockFile(scope: !367, file: !366, discriminator: 0)
!366 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!367 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !369, file: !368, line: 2169, type: !371, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !374)
!368 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!369 = !DINamespace(name: "{impl#11}", scope: !370)
!370 = !DINamespace(name: "num", scope: !36)
!371 = !DISubroutineType(types: !372)
!372 = !{!373, !9}
!373 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!374 = !{!364}
!375 = !DILocation(line: 1267, column: 5, scope: !365, inlinedAt: !376)
!376 = !DILocation(line: 82, column: 41, scope: !353, inlinedAt: !362)
!377 = !DILocalVariable(name: "self", arg: 1, scope: !378, file: !366, line: 1267, type: !9)
!378 = !DILexicalBlockFile(scope: !379, file: !366, discriminator: 0)
!379 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !369, file: !368, line: 106, type: !380, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !383)
!380 = !DISubroutineType(types: !381)
!381 = !{!382, !9}
!382 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!383 = !{!377}
!384 = !DILocation(line: 1267, column: 5, scope: !378, inlinedAt: !385)
!385 = !DILocation(line: 2170, column: 18, scope: !367, inlinedAt: !376)
!386 = !DILocation(line: 329, column: 9, scope: !278)
!387 = !DILocation(line: 240, column: 24, scope: !302, inlinedAt: !329)
!388 = !DILocalVariable(name: "self", arg: 1, scope: !389, file: !390, line: 325, type: !391)
!389 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !396, retainedNodes: !397)
!390 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!391 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !291, file: !2, size: 64, align: 64, elements: !392, templateParams: !299, identifier: "90e58bc23055dca9c3925004006e86")
!392 = !{!393}
!393 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !391, file: !2, baseType: !139, size: 64, align: 64)
!394 = !DISubroutineType(types: !395)
!395 = !{!273, !391}
!396 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!397 = !{!388}
!398 = !DILocation(line: 325, column: 25, scope: !389, inlinedAt: !399)
!399 = !DILocation(line: 582, column: 32, scope: !400, inlinedAt: !406)
!400 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h057fd76add6a628aE", scope: !290, file: !390, line: 581, type: !401, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !403, retainedNodes: !404)
!401 = !DISubroutineType(types: !402)
!402 = !{!273, !290}
!403 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h057fd76add6a628aE", scope: !290, file: !390, line: 581, type: !401, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!404 = !{!405}
!405 = !DILocalVariable(name: "self", arg: 1, scope: !400, file: !390, line: 581, type: !290)
!406 = !DILocation(line: 331, column: 24, scope: !289)
!407 = !DILocation(line: 120, column: 18, scope: !332, inlinedAt: !340)
!408 = !DILocation(line: 241, column: 9, scope: !302, inlinedAt: !329)
!409 = !{i64 1, i64 -9223372036854775807}
!410 = !DILocation(line: 330, column: 11, scope: !278)
!411 = !DILocation(line: 330, column: 5, scope: !278)
!412 = !DILocation(line: 331, column: 12, scope: !278)
!413 = !DILocation(line: 331, column: 12, scope: !289)
!414 = !DILocation(line: 581, column: 29, scope: !400, inlinedAt: !406)
!415 = !DILocalVariable(name: "self", arg: 1, scope: !416, file: !390, line: 561, type: !290)
!416 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h26745857b6f8daeaE", scope: !290, file: !390, line: 561, type: !417, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !419, retainedNodes: !420)
!417 = !DISubroutineType(types: !418)
!418 = !{!391, !290}
!419 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h26745857b6f8daeaE", scope: !290, file: !390, line: 561, type: !417, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!420 = !{!415}
!421 = !DILocation(line: 561, column: 34, scope: !416, inlinedAt: !422)
!422 = !DILocation(line: 582, column: 14, scope: !400, inlinedAt: !406)
!423 = !DILocalVariable(name: "self", arg: 1, scope: !424, file: !390, line: 325, type: !290)
!424 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5fcab4b1e63a5ce7E", scope: !290, file: !390, line: 325, type: !425, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !431, retainedNodes: !432)
!425 = !DISubroutineType(types: !426)
!426 = !{!427, !290}
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !428, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!428 = !{!429, !430}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !427, file: !2, baseType: !297, size: 64, align: 64)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !427, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!431 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5fcab4b1e63a5ce7E", scope: !290, file: !390, line: 325, type: !425, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!432 = !{!423}
!433 = !DILocation(line: 325, column: 25, scope: !424, inlinedAt: !434)
!434 = !DILocation(line: 563, column: 46, scope: !416, inlinedAt: !422)
!435 = !DILocation(line: 326, column: 9, scope: !424, inlinedAt: !434)
!436 = !DILocalVariable(name: "self", arg: 1, scope: !437, file: !438, line: 2015, type: !427)
!437 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hba240338004657ebE", scope: !439, file: !438, line: 2015, type: !441, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !443)
!438 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!439 = !DINamespace(name: "{impl#1}", scope: !440)
!440 = !DINamespace(name: "mut_ptr", scope: !35)
!441 = !DISubroutineType(types: !442)
!442 = !{!273, !427}
!443 = !{!436}
!444 = !DILocation(line: 2015, column: 29, scope: !437, inlinedAt: !445)
!445 = !DILocation(line: 563, column: 55, scope: !416, inlinedAt: !422)
!446 = !DILocation(line: 2016, column: 9, scope: !437, inlinedAt: !445)
!447 = !DILocalVariable(name: "ptr", arg: 1, scope: !448, file: !390, line: 197, type: !273)
!448 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !451, retainedNodes: !452)
!449 = !DISubroutineType(types: !450)
!450 = !{!391, !273}
!451 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!452 = !{!447}
!453 = !DILocation(line: 197, column: 39, scope: !448, inlinedAt: !454)
!454 = !DILocation(line: 563, column: 18, scope: !416, inlinedAt: !422)
!455 = !DILocalVariable(name: "ptr", arg: 1, scope: !456, file: !390, line: 200, type: !273)
!456 = !DILexicalBlockFile(scope: !457, file: !390, discriminator: 0)
!457 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !458, file: !355, line: 2507, type: !460, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !462)
!458 = !DINamespace(name: "new_unchecked", scope: !459)
!459 = !DINamespace(name: "{impl#3}", scope: !291)
!460 = !DISubroutineType(types: !461)
!461 = !{null, !273}
!462 = !{!455}
!463 = !DILocation(line: 200, column: 13, scope: !456, inlinedAt: !464)
!464 = !DILocation(line: 2519, column: 13, scope: !465, inlinedAt: !454)
!465 = !DILexicalBlockFile(scope: !448, file: !355, discriminator: 0)
!466 = !DILocalVariable(name: "self", arg: 1, scope: !467, file: !438, line: 34, type: !273)
!467 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !471)
!468 = !DINamespace(name: "{impl#0}", scope: !440)
!469 = !DISubroutineType(types: !470)
!470 = !{!373, !273}
!471 = !{!466}
!472 = !DILocation(line: 34, column: 26, scope: !467, inlinedAt: !473)
!473 = !DILocation(line: 200, column: 138, scope: !456, inlinedAt: !464)
!474 = !DILocation(line: 201, column: 13, scope: !448, inlinedAt: !454)
!475 = !DILocation(line: 326, column: 9, scope: !389, inlinedAt: !399)
!476 = !DILocation(line: 334, column: 2, scope: !267)
!477 = !DILocation(line: 332, column: 19, scope: !278)
!478 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hfc36f5ff0f2e39a6E", scope: !325, file: !268, line: 176, type: !479, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !481, retainedNodes: !482)
!479 = !DISubroutineType(types: !480)
!480 = !{!306, !324, !279, !373}
!481 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hfc36f5ff0f2e39a6E", scope: !325, file: !268, line: 176, type: !479, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!482 = !{!483, !484, !485, !486, !488, !490, !492, !512}
!483 = !DILocalVariable(name: "self", arg: 1, scope: !478, file: !268, line: 176, type: !324)
!484 = !DILocalVariable(name: "layout", arg: 2, scope: !478, file: !268, line: 176, type: !279)
!485 = !DILocalVariable(name: "zeroed", arg: 3, scope: !478, file: !268, line: 176, type: !373)
!486 = !DILocalVariable(name: "size", scope: !487, file: !268, line: 180, type: !9, align: 8)
!487 = distinct !DILexicalBlock(scope: !478, file: !268, line: 180, column: 13)
!488 = !DILocalVariable(name: "raw_ptr", scope: !489, file: !268, line: 181, type: !273, align: 8)
!489 = distinct !DILexicalBlock(scope: !487, file: !268, line: 181, column: 17)
!490 = !DILocalVariable(name: "ptr", scope: !491, file: !268, line: 182, type: !391, align: 8)
!491 = distinct !DILexicalBlock(scope: !489, file: !268, line: 182, column: 17)
!492 = !DILocalVariable(name: "residual", scope: !493, file: !268, line: 182, type: !494, align: 1)
!493 = distinct !DILexicalBlock(scope: !489, file: !268, line: 182, column: 66)
!494 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !307, file: !2, align: 8, elements: !495, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!495 = !{!496}
!496 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !494, file: !2, align: 8, elements: !497, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!497 = !{!498, !508}
!498 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !496, file: !2, baseType: !499, align: 8)
!499 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !494, file: !2, align: 8, elements: !500, templateParams: !506, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!500 = !{!501}
!501 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !499, file: !2, baseType: !502, align: 8)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !503, file: !2, align: 8, elements: !504, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!503 = !DINamespace(name: "convert", scope: !36)
!504 = !{!505}
!505 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !502, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!506 = !{!507, !317}
!507 = !DITemplateTypeParameter(name: "T", type: !502)
!508 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !496, file: !2, baseType: !509, align: 8)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !494, file: !2, align: 8, elements: !510, templateParams: !506, identifier: "2d78e01b790a412d9e5db3ec421de039")
!510 = !{!511}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !509, file: !2, baseType: !318, align: 8)
!512 = !DILocalVariable(name: "val", scope: !513, file: !268, line: 182, type: !391, align: 8)
!513 = distinct !DILexicalBlock(scope: !489, file: !268, line: 182, column: 27)
!514 = !DILocation(line: 182, column: 66, scope: !493)
!515 = !DILocation(line: 517, column: 57, scope: !516, inlinedAt: !523)
!516 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h36ce952793f11fe1E", scope: !290, file: !390, line: 517, type: !517, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !519, retainedNodes: !520)
!517 = !DISubroutineType(types: !518)
!518 = !{!290, !391, !9}
!519 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h36ce952793f11fe1E", scope: !290, file: !390, line: 517, type: !517, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!520 = !{!521, !522}
!521 = !DILocalVariable(name: "data", arg: 1, scope: !516, file: !390, line: 517, type: !391)
!522 = !DILocalVariable(name: "len", scope: !516, file: !390, line: 517, type: !9, align: 8)
!523 = !DILocation(line: 178, column: 21, scope: !478)
!524 = !DILocation(line: 773, column: 56, scope: !525, inlinedAt: !531)
!525 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hb6bf5f3f243c8723E", scope: !35, file: !243, line: 773, type: !526, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !528)
!526 = !DISubroutineType(types: !527)
!527 = !{!427, !273, !9}
!528 = !{!529, !530}
!529 = !DILocalVariable(name: "data", arg: 1, scope: !525, file: !243, line: 773, type: !273)
!530 = !DILocalVariable(name: "len", scope: !525, file: !243, line: 773, type: !9, align: 8)
!531 = !DILocation(line: 519, column: 38, scope: !516, inlinedAt: !523)
!532 = !DILocation(line: 130, column: 5, scope: !533, inlinedAt: !542)
!533 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0a734797d295b634E", scope: !535, file: !534, line: 128, type: !536, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !539)
!534 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!535 = !DINamespace(name: "metadata", scope: !35)
!536 = !DISubroutineType(types: !537)
!537 = !{!427, !538, !9}
!538 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!539 = !{!540, !541}
!540 = !DILocalVariable(name: "data_address", arg: 1, scope: !533, file: !534, line: 129, type: !538)
!541 = !DILocalVariable(name: "metadata", scope: !533, file: !534, line: 130, type: !9, align: 8)
!542 = !DILocation(line: 774, column: 5, scope: !525, inlinedAt: !531)
!543 = !DILocation(line: 1536, column: 32, scope: !544, inlinedAt: !549)
!544 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h50092610320534dcE", scope: !35, file: !243, line: 1536, type: !545, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !547)
!545 = !DISubroutineType(types: !546)
!546 = !{!140, !139}
!547 = !{!548}
!548 = !DILocalVariable(name: "src", scope: !544, file: !243, line: 1536, type: !139, align: 8)
!549 = !DILocation(line: 96, column: 9, scope: !550, inlinedAt: !555)
!550 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17hcd8dac203470f46aE", scope: !269, file: !268, line: 92, type: !551, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !553)
!551 = !DISubroutineType(types: !552)
!552 = !{!273, !279}
!553 = !{!554}
!554 = !DILocalVariable(name: "layout", scope: !550, file: !268, line: 92, type: !279, align: 8)
!555 = !DILocation(line: 181, column: 73, scope: !487)
!556 = !DILocalVariable(name: "err", scope: !557, file: !558, line: 1207, type: !318, align: 1)
!557 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h924e88bdd5ef3ad7E", scope: !559, file: !558, line: 1207, type: !573, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !583, declaration: !589, retainedNodes: !590)
!558 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!559 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !560, file: !2, size: 64, align: 64, elements: !561, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!560 = !DINamespace(name: "option", scope: !36)
!561 = !{!562}
!562 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !559, file: !2, size: 64, align: 64, elements: !563, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !572)
!563 = !{!564, !568}
!564 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !562, file: !2, baseType: !565, size: 64, align: 64, extraData: i128 0)
!565 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !559, file: !2, size: 64, align: 64, elements: !23, templateParams: !566, identifier: "153bcace1956b6211e8959704a624e41")
!566 = !{!567}
!567 = !DITemplateTypeParameter(name: "T", type: !391)
!568 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !562, file: !2, baseType: !569, size: 64, align: 64)
!569 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !559, file: !2, size: 64, align: 64, elements: !570, templateParams: !566, identifier: "7dd11dd161ed51293720a52a1a2243b")
!570 = !{!571}
!571 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !569, file: !2, baseType: !391, size: 64, align: 64)
!572 = !DIDerivedType(tag: DW_TAG_member, scope: !559, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!573 = !DISubroutineType(types: !574)
!574 = !{!575, !559, !318}
!575 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !307, file: !2, size: 64, align: 64, elements: !576, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!576 = !{!577}
!577 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !575, file: !2, size: 64, align: 64, elements: !578, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !588)
!578 = !{!579, !584}
!579 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !577, file: !2, baseType: !580, size: 64, align: 64)
!580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !575, file: !2, size: 64, align: 64, elements: !581, templateParams: !583, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!581 = !{!582}
!582 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !580, file: !2, baseType: !391, size: 64, align: 64)
!583 = !{!567, !317}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !577, file: !2, baseType: !585, size: 64, align: 64, extraData: i128 0)
!585 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !575, file: !2, size: 64, align: 64, elements: !586, templateParams: !583, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!586 = !{!587}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !585, file: !2, baseType: !318, align: 8)
!588 = !DIDerivedType(tag: DW_TAG_member, scope: !575, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!589 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h924e88bdd5ef3ad7E", scope: !559, file: !558, line: 1207, type: !573, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !583)
!590 = !{!591, !556, !592}
!591 = !DILocalVariable(name: "self", arg: 1, scope: !557, file: !558, line: 1207, type: !559)
!592 = !DILocalVariable(name: "v", scope: !593, file: !558, line: 1209, type: !391, align: 8)
!593 = distinct !DILexicalBlock(scope: !557, file: !558, line: 1209, column: 13)
!594 = !DILocation(line: 1207, column: 27, scope: !557, inlinedAt: !595)
!595 = !DILocation(line: 182, column: 49, scope: !489)
!596 = !DILocalVariable(name: "e", scope: !597, file: !598, line: 1950, type: !318, align: 1)
!597 = distinct !DILexicalBlock(scope: !599, file: !598, line: 1950, column: 13)
!598 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!599 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h9b5fc1a133887431E", scope: !600, file: !598, line: 1947, type: !601, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !583, retainedNodes: !620)
!600 = !DINamespace(name: "{impl#26}", scope: !307)
!601 = !DISubroutineType(types: !602)
!602 = !{!603, !575}
!603 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !604, file: !2, size: 64, align: 64, elements: !605, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!604 = !DINamespace(name: "control_flow", scope: !217)
!605 = !{!606}
!606 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !603, file: !2, size: 64, align: 64, elements: !607, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !619)
!607 = !{!608, !615}
!608 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !606, file: !2, baseType: !609, size: 64, align: 64)
!609 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !603, file: !2, size: 64, align: 64, elements: !610, templateParams: !612, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!610 = !{!611}
!611 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !609, file: !2, baseType: !391, size: 64, align: 64)
!612 = !{!613, !614}
!613 = !DITemplateTypeParameter(name: "B", type: !494)
!614 = !DITemplateTypeParameter(name: "C", type: !391)
!615 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !606, file: !2, baseType: !616, size: 64, align: 64, extraData: i128 0)
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !603, file: !2, size: 64, align: 64, elements: !617, templateParams: !612, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!617 = !{!618}
!618 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !616, file: !2, baseType: !494, align: 8)
!619 = !DIDerivedType(tag: DW_TAG_member, scope: !603, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!620 = !{!621, !622, !596}
!621 = !DILocalVariable(name: "self", arg: 1, scope: !599, file: !598, line: 1947, type: !575)
!622 = !DILocalVariable(name: "v", scope: !623, file: !598, line: 1949, type: !391, align: 8)
!623 = distinct !DILexicalBlock(scope: !599, file: !598, line: 1949, column: 13)
!624 = !DILocation(line: 1950, column: 17, scope: !597, inlinedAt: !625)
!625 = !DILocation(line: 182, column: 27, scope: !489)
!626 = !DILocalVariable(name: "residual", scope: !627, file: !598, line: 1959, type: !494, align: 1)
!627 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17he34c24f956d96cb8E", scope: !628, file: !598, line: 1959, type: !629, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !646, retainedNodes: !643)
!628 = !DINamespace(name: "{impl#27}", scope: !307)
!629 = !DISubroutineType(types: !630)
!630 = !{!306, !494, !631}
!631 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !632, size: 64, align: 64, dwarfAddressSpace: 0)
!632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !633, file: !2, size: 192, align: 64, elements: !635, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!633 = !DINamespace(name: "location", scope: !634)
!634 = !DINamespace(name: "panic", scope: !36)
!635 = !{!636, !641, !642}
!636 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !632, file: !2, baseType: !637, size: 128, align: 64)
!637 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !638, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!638 = !{!639, !640}
!639 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !637, file: !2, baseType: !297, size: 64, align: 64)
!640 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !637, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!641 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !632, file: !2, baseType: !382, size: 32, align: 32, offset: 128)
!642 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !632, file: !2, baseType: !382, size: 32, align: 32, offset: 160)
!643 = !{!626, !644}
!644 = !DILocalVariable(name: "e", scope: !645, file: !598, line: 1961, type: !318, align: 1)
!645 = distinct !DILexicalBlock(scope: !627, file: !598, line: 1961, column: 13)
!646 = !{!316, !317, !647}
!647 = !DITemplateTypeParameter(name: "F", type: !318)
!648 = !DILocation(line: 1959, column: 22, scope: !627, inlinedAt: !649)
!649 = !DILocation(line: 182, column: 27, scope: !493)
!650 = !DILocation(line: 1961, column: 17, scope: !645, inlinedAt: !649)
!651 = !DILocalVariable(name: "t", scope: !652, file: !653, line: 725, type: !318, align: 1)
!652 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17hb64ee0d2b5a3b86cE", scope: !654, file: !653, line: 725, type: !655, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !658, retainedNodes: !657)
!653 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!654 = !DINamespace(name: "{impl#4}", scope: !503)
!655 = !DISubroutineType(types: !656)
!656 = !{null, !318}
!657 = !{!651}
!658 = !{!659}
!659 = !DITemplateTypeParameter(name: "T", type: !318)
!660 = !DILocation(line: 725, column: 13, scope: !652, inlinedAt: !661)
!661 = !DILocation(line: 1961, column: 27, scope: !645, inlinedAt: !649)
!662 = !DILocation(line: 176, column: 19, scope: !478)
!663 = !DILocation(line: 176, column: 26, scope: !478)
!664 = !DILocalVariable(name: "self", arg: 1, scope: !665, file: !333, line: 128, type: !671)
!665 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !670)
!666 = !DISubroutineType(types: !667)
!667 = !{!9, !668}
!668 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !279, size: 64, align: 64, dwarfAddressSpace: 0)
!669 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!670 = !{!664}
!671 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !279, size: 64, align: 64, dwarfAddressSpace: 0)
!672 = !DILocation(line: 128, column: 23, scope: !665, inlinedAt: !673)
!673 = !DILocation(line: 177, column: 22, scope: !478)
!674 = !DILocalVariable(name: "self", arg: 1, scope: !675, file: !333, line: 214, type: !671)
!675 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h5a7c14d2a1eb7575E", scope: !279, file: !333, line: 214, type: !676, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !678, retainedNodes: !679)
!676 = !DISubroutineType(types: !677)
!677 = !{!391, !668}
!678 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h5a7c14d2a1eb7575E", scope: !279, file: !333, line: 214, type: !676, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!679 = !{!674}
!680 = !DILocation(line: 214, column: 27, scope: !675, inlinedAt: !681)
!681 = !DILocation(line: 178, column: 58, scope: !478)
!682 = !DILocalVariable(name: "self", arg: 1, scope: !683, file: !333, line: 139, type: !671)
!683 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hf2701dcc8889f17fE", scope: !279, file: !333, line: 139, type: !666, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !685)
!684 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hf2701dcc8889f17fE", scope: !279, file: !333, line: 139, type: !666, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!685 = !{!682}
!686 = !DILocation(line: 139, column: 24, scope: !683, inlinedAt: !687)
!687 = !DILocation(line: 216, column: 76, scope: !675, inlinedAt: !681)
!688 = !DILocation(line: 176, column: 42, scope: !478)
!689 = !DILocation(line: 517, column: 39, scope: !516, inlinedAt: !523)
!690 = !DILocalVariable(name: "self", arg: 1, scope: !691, file: !390, line: 325, type: !391)
!691 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !396, retainedNodes: !692)
!692 = !{!690}
!693 = !DILocation(line: 325, column: 25, scope: !691, inlinedAt: !694)
!694 = !DILocation(line: 519, column: 75, scope: !516, inlinedAt: !523)
!695 = !DILocation(line: 181, column: 21, scope: !489)
!696 = !DILocation(line: 1947, column: 15, scope: !599, inlinedAt: !625)
!697 = !DILocation(line: 1207, column: 21, scope: !557, inlinedAt: !595)
!698 = !DILocation(line: 129, column: 9, scope: !665, inlinedAt: !673)
!699 = !DILocation(line: 180, column: 13, scope: !487)
!700 = !DILocalVariable(name: "len", arg: 2, scope: !701, file: !390, line: 517, type: !9)
!701 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h36ce952793f11fe1E", scope: !290, file: !390, line: 517, type: !517, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !519, retainedNodes: !702)
!702 = !{!703, !700}
!703 = !DILocalVariable(name: "data", arg: 1, scope: !701, file: !390, line: 517, type: !391)
!704 = !DILocation(line: 517, column: 57, scope: !701, inlinedAt: !705)
!705 = !DILocation(line: 183, column: 20, scope: !491)
!706 = !DILocalVariable(name: "len", arg: 2, scope: !707, file: !243, line: 773, type: !9)
!707 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hb6bf5f3f243c8723E", scope: !35, file: !243, line: 773, type: !526, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !708)
!708 = !{!709, !706}
!709 = !DILocalVariable(name: "data", arg: 1, scope: !707, file: !243, line: 773, type: !273)
!710 = !DILocation(line: 773, column: 56, scope: !707, inlinedAt: !711)
!711 = !DILocation(line: 519, column: 38, scope: !701, inlinedAt: !705)
!712 = !DILocalVariable(name: "metadata", arg: 2, scope: !713, file: !534, line: 130, type: !9)
!713 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0a734797d295b634E", scope: !535, file: !534, line: 128, type: !536, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !714)
!714 = !{!715, !712}
!715 = !DILocalVariable(name: "data_address", arg: 1, scope: !713, file: !534, line: 129, type: !538)
!716 = !DILocation(line: 130, column: 5, scope: !713, inlinedAt: !717)
!717 = !DILocation(line: 774, column: 5, scope: !707, inlinedAt: !711)
!718 = !DILocation(line: 177, column: 9, scope: !478)
!719 = !DILocation(line: 140, column: 9, scope: !683, inlinedAt: !687)
!720 = !DILocalVariable(name: "self", arg: 1, scope: !721, file: !345, line: 95, type: !285)
!721 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17ha88298d857b6aa69E", scope: !285, file: !345, line: 95, type: !722, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !724, retainedNodes: !725)
!722 = !DISubroutineType(types: !723)
!723 = !{!9, !285}
!724 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17ha88298d857b6aa69E", scope: !285, file: !345, line: 95, type: !722, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!725 = !{!720}
!726 = !DILocation(line: 95, column: 27, scope: !721, inlinedAt: !727)
!727 = !DILocation(line: 140, column: 20, scope: !683, inlinedAt: !687)
!728 = !DILocation(line: 96, column: 9, scope: !721, inlinedAt: !727)
!729 = !DILocalVariable(name: "addr", arg: 1, scope: !730, file: !243, line: 600, type: !9)
!730 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h4ae59569217b4bdaE", scope: !35, file: !243, line: 600, type: !731, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !733)
!731 = !DISubroutineType(types: !732)
!732 = !{!273, !9}
!733 = !{!729}
!734 = !DILocation(line: 600, column: 29, scope: !730, inlinedAt: !735)
!735 = !DILocation(line: 216, column: 41, scope: !675, inlinedAt: !681)
!736 = !DILocation(line: 606, column: 14, scope: !730, inlinedAt: !735)
!737 = !DILocalVariable(name: "ptr", arg: 1, scope: !738, file: !390, line: 197, type: !273)
!738 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !451, retainedNodes: !739)
!739 = !{!737}
!740 = !DILocation(line: 197, column: 39, scope: !738, inlinedAt: !741)
!741 = !DILocation(line: 216, column: 18, scope: !675, inlinedAt: !681)
!742 = !DILocalVariable(name: "ptr", arg: 1, scope: !743, file: !390, line: 200, type: !273)
!743 = !DILexicalBlockFile(scope: !744, file: !390, discriminator: 0)
!744 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !458, file: !355, line: 2507, type: !460, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !745)
!745 = !{!742}
!746 = !DILocation(line: 200, column: 13, scope: !743, inlinedAt: !747)
!747 = !DILocation(line: 2519, column: 13, scope: !748, inlinedAt: !741)
!748 = !DILexicalBlockFile(scope: !738, file: !355, discriminator: 0)
!749 = !DILocalVariable(name: "self", arg: 1, scope: !750, file: !438, line: 34, type: !273)
!750 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !751)
!751 = !{!749}
!752 = !DILocation(line: 34, column: 26, scope: !750, inlinedAt: !753)
!753 = !DILocation(line: 200, column: 138, scope: !743, inlinedAt: !747)
!754 = !DILocation(line: 201, column: 13, scope: !738, inlinedAt: !741)
!755 = !DILocation(line: 326, column: 9, scope: !691, inlinedAt: !694)
!756 = !DILocation(line: 773, column: 42, scope: !525, inlinedAt: !531)
!757 = !DILocalVariable(name: "self", arg: 1, scope: !758, file: !438, line: 58, type: !273)
!758 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8a1e5478634f19d5E", scope: !468, file: !438, line: 58, type: !759, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !762, retainedNodes: !761)
!759 = !DISubroutineType(types: !760)
!760 = !{!538, !273}
!761 = !{!757}
!762 = !{!300, !763}
!763 = !DITemplateTypeParameter(name: "U", type: !7)
!764 = !DILocation(line: 58, column: 26, scope: !758, inlinedAt: !765)
!765 = !DILocation(line: 774, column: 29, scope: !525, inlinedAt: !531)
!766 = !DILocation(line: 59, column: 9, scope: !758, inlinedAt: !765)
!767 = !DILocation(line: 129, column: 5, scope: !533, inlinedAt: !542)
!768 = !DILocation(line: 135, column: 36, scope: !533, inlinedAt: !542)
!769 = !DILocation(line: 135, column: 14, scope: !533, inlinedAt: !542)
!770 = !DILocalVariable(name: "ptr", arg: 1, scope: !771, file: !390, line: 197, type: !427)
!771 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hebaff239977e04aeE", scope: !290, file: !390, line: 197, type: !772, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !774, retainedNodes: !775)
!772 = !DISubroutineType(types: !773)
!773 = !{!290, !427}
!774 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hebaff239977e04aeE", scope: !290, file: !390, line: 197, type: !772, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!775 = !{!770}
!776 = !DILocation(line: 197, column: 39, scope: !771, inlinedAt: !777)
!777 = !DILocation(line: 519, column: 18, scope: !516, inlinedAt: !523)
!778 = !DILocalVariable(name: "ptr", arg: 1, scope: !779, file: !390, line: 200, type: !427)
!779 = !DILexicalBlockFile(scope: !780, file: !390, discriminator: 0)
!780 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h97592acbd99dae9cE", scope: !458, file: !355, line: 2507, type: !781, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !783)
!781 = !DISubroutineType(types: !782)
!782 = !{null, !427}
!783 = !{!778}
!784 = !DILocation(line: 200, column: 13, scope: !779, inlinedAt: !785)
!785 = !DILocation(line: 2519, column: 13, scope: !786, inlinedAt: !777)
!786 = !DILexicalBlockFile(scope: !771, file: !355, discriminator: 0)
!787 = !DILocalVariable(name: "self", arg: 1, scope: !788, file: !438, line: 34, type: !427)
!788 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2167665b9f09720aE", scope: !468, file: !438, line: 34, type: !789, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !791)
!789 = !DISubroutineType(types: !790)
!790 = !{!373, !427}
!791 = !{!787}
!792 = !DILocation(line: 34, column: 26, scope: !788, inlinedAt: !793)
!793 = !DILocation(line: 200, column: 138, scope: !779, inlinedAt: !785)
!794 = !DILocation(line: 201, column: 13, scope: !771, inlinedAt: !777)
!795 = !DILocation(line: 178, column: 18, scope: !478)
!796 = !DILocation(line: 178, column: 72, scope: !478)
!797 = !DILocation(line: 181, column: 34, scope: !487)
!798 = !DILocation(line: 186, column: 6, scope: !478)
!799 = !DILocation(line: 181, column: 79, scope: !487)
!800 = !DILocation(line: 92, column: 21, scope: !550, inlinedAt: !555)
!801 = !DILocalVariable(name: "self", scope: !802, file: !333, line: 128, type: !671, align: 8)
!802 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !803)
!803 = !{!801}
!804 = !DILocation(line: 128, column: 23, scope: !802, inlinedAt: !805)
!805 = !DILocation(line: 98, column: 29, scope: !550, inlinedAt: !555)
!806 = !DILocalVariable(name: "self", scope: !807, file: !333, line: 139, type: !671, align: 8)
!807 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hf2701dcc8889f17fE", scope: !279, file: !333, line: 139, type: !666, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !808)
!808 = !{!806}
!809 = !DILocation(line: 139, column: 24, scope: !807, inlinedAt: !810)
!810 = !DILocation(line: 98, column: 44, scope: !550, inlinedAt: !555)
!811 = !DILocalVariable(name: "self", arg: 1, scope: !812, file: !345, line: 95, type: !285)
!812 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17ha88298d857b6aa69E", scope: !285, file: !345, line: 95, type: !722, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !724, retainedNodes: !813)
!813 = !{!811}
!814 = !DILocation(line: 95, column: 27, scope: !812, inlinedAt: !815)
!815 = !DILocation(line: 140, column: 20, scope: !807, inlinedAt: !810)
!816 = !DILocation(line: 1543, column: 9, scope: !544, inlinedAt: !549)
!817 = !DILocation(line: 96, column: 9, scope: !812, inlinedAt: !815)
!818 = !DILocation(line: 98, column: 9, scope: !550, inlinedAt: !555)
!819 = !DILocation(line: 181, column: 31, scope: !487)
!820 = !DILocation(line: 181, column: 56, scope: !487)
!821 = !DILocalVariable(name: "layout", scope: !822, file: !268, line: 169, type: !279, align: 8)
!822 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h47eb457f13b0c081E", scope: !269, file: !268, line: 169, type: !551, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !823)
!823 = !{!821}
!824 = !DILocation(line: 169, column: 28, scope: !822, inlinedAt: !825)
!825 = !DILocation(line: 181, column: 43, scope: !487)
!826 = !DILocalVariable(name: "self", scope: !827, file: !333, line: 128, type: !671, align: 8)
!827 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !828)
!828 = !{!826}
!829 = !DILocation(line: 128, column: 23, scope: !827, inlinedAt: !830)
!830 = !DILocation(line: 170, column: 41, scope: !822, inlinedAt: !825)
!831 = !DILocalVariable(name: "self", scope: !832, file: !333, line: 139, type: !671, align: 8)
!832 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hf2701dcc8889f17fE", scope: !279, file: !333, line: 139, type: !666, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !833)
!833 = !{!831}
!834 = !DILocation(line: 139, column: 24, scope: !832, inlinedAt: !835)
!835 = !DILocation(line: 170, column: 56, scope: !822, inlinedAt: !825)
!836 = !DILocalVariable(name: "self", arg: 1, scope: !837, file: !345, line: 95, type: !285)
!837 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17ha88298d857b6aa69E", scope: !285, file: !345, line: 95, type: !722, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !724, retainedNodes: !838)
!838 = !{!836}
!839 = !DILocation(line: 95, column: 27, scope: !837, inlinedAt: !840)
!840 = !DILocation(line: 140, column: 20, scope: !832, inlinedAt: !835)
!841 = !DILocation(line: 96, column: 9, scope: !837, inlinedAt: !840)
!842 = !DILocation(line: 170, column: 14, scope: !822, inlinedAt: !825)
!843 = !DILocation(line: 182, column: 40, scope: !489)
!844 = !DILocalVariable(name: "ptr", arg: 1, scope: !845, file: !390, line: 222, type: !273)
!845 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hc5434e06fe4ee043E", scope: !391, file: !390, line: 222, type: !846, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !848, retainedNodes: !849)
!846 = !DISubroutineType(types: !847)
!847 = !{!559, !273}
!848 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hc5434e06fe4ee043E", scope: !391, file: !390, line: 222, type: !846, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!849 = !{!844}
!850 = !DILocation(line: 222, column: 22, scope: !845, inlinedAt: !625)
!851 = !DILocalVariable(name: "self", arg: 1, scope: !852, file: !438, line: 34, type: !273)
!852 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !853)
!853 = !{!851}
!854 = !DILocation(line: 34, column: 26, scope: !852, inlinedAt: !855)
!855 = !DILocation(line: 223, column: 17, scope: !845, inlinedAt: !625)
!856 = !DILocalVariable(name: "ptr", arg: 1, scope: !857, file: !438, line: 36, type: !273)
!857 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h3230c30a1c96faafE", scope: !858, file: !438, line: 36, type: !469, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !859)
!858 = !DINamespace(name: "is_null", scope: !468)
!859 = !{!856}
!860 = !DILocation(line: 36, column: 25, scope: !857, inlinedAt: !861)
!861 = !DILocation(line: 51, column: 18, scope: !852, inlinedAt: !855)
!862 = !DILocalVariable(name: "self", arg: 1, scope: !863, file: !438, line: 210, type: !273)
!863 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h9bba607ac43f0eceE", scope: !468, file: !438, line: 210, type: !864, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !866)
!864 = !DISubroutineType(types: !865)
!865 = !{!9, !273}
!866 = !{!862}
!867 = !DILocation(line: 210, column: 17, scope: !863, inlinedAt: !868)
!868 = !DILocation(line: 37, column: 17, scope: !857, inlinedAt: !861)
!869 = !DILocalVariable(name: "self", arg: 1, scope: !870, file: !438, line: 58, type: !273)
!870 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8a1e5478634f19d5E", scope: !468, file: !438, line: 58, type: !759, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !762, retainedNodes: !871)
!871 = !{!869}
!872 = !DILocation(line: 58, column: 26, scope: !870, inlinedAt: !873)
!873 = !DILocation(line: 214, column: 38, scope: !863, inlinedAt: !868)
!874 = !DILocalVariable(name: "ptr", arg: 1, scope: !875, file: !390, line: 197, type: !273)
!875 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !451, retainedNodes: !876)
!876 = !{!874}
!877 = !DILocation(line: 197, column: 39, scope: !875, inlinedAt: !878)
!878 = !DILocation(line: 225, column: 27, scope: !845, inlinedAt: !625)
!879 = !DILocalVariable(name: "ptr", arg: 1, scope: !880, file: !390, line: 200, type: !273)
!880 = !DILexicalBlockFile(scope: !881, file: !390, discriminator: 0)
!881 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !458, file: !355, line: 2507, type: !460, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !882)
!882 = !{!879}
!883 = !DILocation(line: 200, column: 13, scope: !880, inlinedAt: !884)
!884 = !DILocation(line: 2519, column: 13, scope: !885, inlinedAt: !878)
!885 = !DILexicalBlockFile(scope: !875, file: !355, discriminator: 0)
!886 = !DILocalVariable(name: "self", arg: 1, scope: !887, file: !438, line: 34, type: !273)
!887 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !888)
!888 = !{!886}
!889 = !DILocation(line: 34, column: 26, scope: !887, inlinedAt: !890)
!890 = !DILocation(line: 200, column: 138, scope: !880, inlinedAt: !884)
!891 = !DILocation(line: 214, column: 18, scope: !863, inlinedAt: !868)
!892 = !DILocation(line: 37, column: 13, scope: !857, inlinedAt: !861)
!893 = !DILocation(line: 223, column: 12, scope: !845, inlinedAt: !625)
!894 = !DILocation(line: 227, column: 13, scope: !845, inlinedAt: !625)
!895 = !DILocation(line: 223, column: 9, scope: !845, inlinedAt: !625)
!896 = !DILocation(line: 201, column: 13, scope: !875, inlinedAt: !878)
!897 = !DILocation(line: 225, column: 13, scope: !845, inlinedAt: !625)
!898 = !DILocation(line: 1208, column: 15, scope: !557, inlinedAt: !595)
!899 = !DILocation(line: 1208, column: 9, scope: !557, inlinedAt: !595)
!900 = !DILocation(line: 1210, column: 21, scope: !557, inlinedAt: !595)
!901 = !DILocation(line: 1210, column: 28, scope: !557, inlinedAt: !595)
!902 = !DILocation(line: 1209, column: 18, scope: !557, inlinedAt: !595)
!903 = !DILocation(line: 1209, column: 18, scope: !593, inlinedAt: !595)
!904 = !DILocation(line: 1209, column: 24, scope: !593, inlinedAt: !595)
!905 = !DILocation(line: 1209, column: 28, scope: !557, inlinedAt: !595)
!906 = !DILocation(line: 1948, column: 15, scope: !599, inlinedAt: !625)
!907 = !DILocation(line: 1948, column: 9, scope: !599, inlinedAt: !625)
!908 = !DILocation(line: 1949, column: 16, scope: !599, inlinedAt: !625)
!909 = !DILocation(line: 1949, column: 16, scope: !623, inlinedAt: !625)
!910 = !DILocation(line: 1949, column: 22, scope: !623, inlinedAt: !625)
!911 = !DILocation(line: 1949, column: 45, scope: !599, inlinedAt: !625)
!912 = !DILocation(line: 1950, column: 23, scope: !597, inlinedAt: !625)
!913 = !DILocation(line: 1950, column: 48, scope: !599, inlinedAt: !625)
!914 = !DILocation(line: 182, column: 21, scope: !491)
!915 = !DILocation(line: 182, column: 27, scope: !513)
!916 = !DILocation(line: 517, column: 39, scope: !701, inlinedAt: !705)
!917 = !DILocalVariable(name: "self", arg: 1, scope: !918, file: !390, line: 325, type: !391)
!918 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !396, retainedNodes: !919)
!919 = !{!917}
!920 = !DILocation(line: 325, column: 25, scope: !918, inlinedAt: !921)
!921 = !DILocation(line: 519, column: 75, scope: !701, inlinedAt: !705)
!922 = !DILocation(line: 326, column: 9, scope: !918, inlinedAt: !921)
!923 = !DILocation(line: 773, column: 42, scope: !707, inlinedAt: !711)
!924 = !DILocalVariable(name: "self", arg: 1, scope: !925, file: !438, line: 58, type: !273)
!925 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8a1e5478634f19d5E", scope: !468, file: !438, line: 58, type: !759, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !762, retainedNodes: !926)
!926 = !{!924}
!927 = !DILocation(line: 58, column: 26, scope: !925, inlinedAt: !928)
!928 = !DILocation(line: 774, column: 29, scope: !707, inlinedAt: !711)
!929 = !DILocation(line: 59, column: 9, scope: !925, inlinedAt: !928)
!930 = !DILocation(line: 129, column: 5, scope: !713, inlinedAt: !717)
!931 = !DILocation(line: 135, column: 36, scope: !713, inlinedAt: !717)
!932 = !DILocation(line: 135, column: 14, scope: !713, inlinedAt: !717)
!933 = !DILocalVariable(name: "ptr", arg: 1, scope: !934, file: !390, line: 197, type: !427)
!934 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hebaff239977e04aeE", scope: !290, file: !390, line: 197, type: !772, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !774, retainedNodes: !935)
!935 = !{!933}
!936 = !DILocation(line: 197, column: 39, scope: !934, inlinedAt: !937)
!937 = !DILocation(line: 519, column: 18, scope: !701, inlinedAt: !705)
!938 = !DILocalVariable(name: "ptr", arg: 1, scope: !939, file: !390, line: 200, type: !427)
!939 = !DILexicalBlockFile(scope: !940, file: !390, discriminator: 0)
!940 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h97592acbd99dae9cE", scope: !458, file: !355, line: 2507, type: !781, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !941)
!941 = !{!938}
!942 = !DILocation(line: 200, column: 13, scope: !939, inlinedAt: !943)
!943 = !DILocation(line: 2519, column: 13, scope: !944, inlinedAt: !937)
!944 = !DILexicalBlockFile(scope: !934, file: !355, discriminator: 0)
!945 = !DILocalVariable(name: "self", arg: 1, scope: !946, file: !438, line: 34, type: !427)
!946 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2167665b9f09720aE", scope: !468, file: !438, line: 34, type: !789, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !947)
!947 = !{!945}
!948 = !DILocation(line: 34, column: 26, scope: !946, inlinedAt: !949)
!949 = !DILocation(line: 200, column: 138, scope: !939, inlinedAt: !943)
!950 = !DILocation(line: 201, column: 13, scope: !934, inlinedAt: !937)
!951 = !DILocation(line: 183, column: 17, scope: !491)
!952 = !DILocation(line: 184, column: 13, scope: !478)
!953 = !DILocation(line: 1961, column: 23, scope: !645, inlinedAt: !649)
!954 = distinct !DISubprogram(name: "from_raw<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h60f4cf3bdd879242E", scope: !956, file: !955, line: 950, type: !958, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !961)
!955 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!956 = !DINamespace(name: "{impl#6}", scope: !957)
!957 = !DINamespace(name: "boxed", scope: !270)
!958 = !DISubroutineType(types: !959)
!959 = !{!205, !960}
!960 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !160, size: 64, align: 64, dwarfAddressSpace: 0)
!961 = !{!962}
!962 = !DILocalVariable(name: "raw", arg: 1, scope: !954, file: !955, line: 950, type: !960)
!963 = !{!964}
!964 = !DITemplateTypeParameter(name: "T", type: !160)
!965 = !DILocalVariable(name: "alloc", scope: !966, file: !955, line: 1006, type: !325, align: 1)
!966 = distinct !DISubprogram(name: "from_raw_in<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h026065ee0b59c766E", scope: !967, file: !955, line: 1006, type: !968, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !972, retainedNodes: !970)
!967 = !DINamespace(name: "{impl#7}", scope: !957)
!968 = !DISubroutineType(types: !969)
!969 = !{!205, !960, !325}
!970 = !{!971, !965}
!971 = !DILocalVariable(name: "raw", arg: 1, scope: !966, file: !955, line: 1006, type: !960)
!972 = !{!964, !973}
!973 = !DITemplateTypeParameter(name: "A", type: !325)
!974 = !DILocation(line: 1006, column: 50, scope: !966, inlinedAt: !975)
!975 = !DILocation(line: 951, column: 18, scope: !954)
!976 = !DILocation(line: 950, column: 28, scope: !954)
!977 = !DILocation(line: 1006, column: 37, scope: !966, inlinedAt: !975)
!978 = !DILocalVariable(name: "ptr", arg: 1, scope: !979, file: !980, line: 88, type: !960)
!979 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hf3e127b7ec055b2cE", scope: !981, file: !980, line: 88, type: !992, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !994, retainedNodes: !995)
!980 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!981 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !982, file: !2, size: 64, align: 64, elements: !983, templateParams: !963, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!982 = !DINamespace(name: "unique", scope: !35)
!983 = !{!984, !989}
!984 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !981, file: !2, baseType: !985, size: 64, align: 64)
!985 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !291, file: !2, size: 64, align: 64, elements: !986, templateParams: !963, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!986 = !{!987}
!987 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !985, file: !2, baseType: !988, size: 64, align: 64)
!988 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !160, size: 64, align: 64, dwarfAddressSpace: 0)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !981, file: !2, baseType: !990, align: 8)
!990 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !991, file: !2, align: 8, elements: !23, templateParams: !963, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!991 = !DINamespace(name: "marker", scope: !36)
!992 = !DISubroutineType(types: !993)
!993 = !{!981, !960}
!994 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hf3e127b7ec055b2cE", scope: !981, file: !980, line: 88, type: !992, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !963)
!995 = !{!978}
!996 = !DILocation(line: 88, column: 39, scope: !979, inlinedAt: !997)
!997 = !DILocation(line: 1007, column: 22, scope: !966, inlinedAt: !975)
!998 = !DILocalVariable(name: "ptr", arg: 1, scope: !999, file: !390, line: 197, type: !960)
!999 = distinct !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h87e326dc6e2a9f20E", scope: !985, file: !390, line: 197, type: !1000, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1002, retainedNodes: !1003)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{!985, !960}
!1002 = !DISubprogram(name: "new_unchecked<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h87e326dc6e2a9f20E", scope: !985, file: !390, line: 197, type: !1000, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !963)
!1003 = !{!998}
!1004 = !DILocation(line: 197, column: 39, scope: !999, inlinedAt: !1005)
!1005 = !DILocation(line: 90, column: 36, scope: !979, inlinedAt: !997)
!1006 = !DILocalVariable(name: "ptr", arg: 1, scope: !1007, file: !390, line: 200, type: !960)
!1007 = !DILexicalBlockFile(scope: !1008, file: !390, discriminator: 0)
!1008 = distinct !DISubprogram(name: "runtime<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hb65e327fcbcc9e79E", scope: !458, file: !355, line: 2507, type: !1009, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1011)
!1009 = !DISubroutineType(types: !1010)
!1010 = !{null, !960}
!1011 = !{!1006}
!1012 = !DILocation(line: 200, column: 13, scope: !1007, inlinedAt: !1013)
!1013 = !DILocation(line: 2519, column: 13, scope: !1014, inlinedAt: !1005)
!1014 = !DILexicalBlockFile(scope: !999, file: !355, discriminator: 0)
!1015 = !DILocalVariable(name: "self", arg: 1, scope: !1016, file: !438, line: 34, type: !960)
!1016 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he5d8c17c1ca26560E", scope: !468, file: !438, line: 34, type: !1017, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1019)
!1017 = !DISubroutineType(types: !1018)
!1018 = !{!373, !960}
!1019 = !{!1015}
!1020 = !DILocation(line: 34, column: 26, scope: !1016, inlinedAt: !1021)
!1021 = !DILocation(line: 200, column: 138, scope: !1007, inlinedAt: !1013)
!1022 = !DILocation(line: 201, column: 13, scope: !999, inlinedAt: !1005)
!1023 = !DILocation(line: 90, column: 18, scope: !979, inlinedAt: !997)
!1024 = !DILocation(line: 1007, column: 9, scope: !966, inlinedAt: !975)
!1025 = !DILocation(line: 952, column: 6, scope: !954)
!1026 = !{i64 4}
!1027 = distinct !DISubprogram(name: "into_raw<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17ha7ffcc9da159e6fcE", scope: !967, file: !955, line: 1051, type: !1028, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !972, retainedNodes: !1030)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{!960, !205}
!1030 = !{!1031}
!1031 = !DILocalVariable(name: "b", arg: 1, scope: !1027, file: !955, line: 1051, type: !205)
!1032 = !DILocation(line: 1051, column: 21, scope: !1027)
!1033 = !DILocalVariable(name: "b", arg: 1, scope: !1034, file: !955, line: 1103, type: !205)
!1034 = distinct !DISubprogram(name: "into_raw_with_allocator<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h2d0f14abf91b3b70E", scope: !967, file: !955, line: 1103, type: !1035, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !972, retainedNodes: !1041)
!1035 = !DISubroutineType(types: !1036)
!1036 = !{!1037, !205}
!1037 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut i32, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1038, templateParams: !23, identifier: "ec4664abec96e0dff10657b0f0b55f7a")
!1038 = !{!1039, !1040}
!1039 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1037, file: !2, baseType: !960, size: 64, align: 64)
!1040 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1037, file: !2, baseType: !325, align: 8, offset: 64)
!1041 = !{!1033, !1042, !1044}
!1042 = !DILocalVariable(name: "leaked", scope: !1043, file: !955, line: 1104, type: !981, align: 8)
!1043 = distinct !DILexicalBlock(scope: !1034, file: !955, line: 1104, column: 9)
!1044 = !DILocalVariable(name: "alloc", scope: !1043, file: !955, line: 1104, type: !325, align: 1)
!1045 = !DILocation(line: 1103, column: 36, scope: !1034, inlinedAt: !1046)
!1046 = !DILocation(line: 1052, column: 9, scope: !1027)
!1047 = !DILocalVariable(name: "b", arg: 1, scope: !1048, file: !955, line: 1115, type: !205)
!1048 = distinct !DISubprogram(name: "into_unique<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hae805ad19d10bfd0E", scope: !967, file: !955, line: 1115, type: !1049, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !972, retainedNodes: !1055)
!1049 = !DISubroutineType(types: !1050)
!1050 = !{!1051, !205}
!1051 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<i32>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1052, templateParams: !23, identifier: "f8a35558a19551e51a928a2551cb91a6")
!1052 = !{!1053, !1054}
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1051, file: !2, baseType: !981, size: 64, align: 64)
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1051, file: !2, baseType: !325, align: 8, offset: 64)
!1055 = !{!1047, !1056}
!1056 = !DILocalVariable(name: "alloc", scope: !1057, file: !955, line: 1121, type: !325, align: 1)
!1057 = distinct !DILexicalBlock(scope: !1048, file: !955, line: 1121, column: 9)
!1058 = !DILocation(line: 1115, column: 24, scope: !1048, inlinedAt: !1059)
!1059 = !DILocation(line: 1104, column: 31, scope: !1034, inlinedAt: !1046)
!1060 = !DILocalVariable(name: "src", scope: !1061, file: !243, line: 1146, type: !1068, align: 8)
!1061 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17he9cf2fb44f0d8c60E", scope: !35, file: !243, line: 1146, type: !1062, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1066, retainedNodes: !1065)
!1062 = !DISubroutineType(types: !1063)
!1063 = !{null, !1064}
!1064 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!1065 = !{!1060}
!1066 = !{!1067}
!1067 = !DITemplateTypeParameter(name: "T", type: !325)
!1068 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !325, size: 64, align: 64, dwarfAddressSpace: 0)
!1069 = !DILocation(line: 1146, column: 29, scope: !1061, inlinedAt: !1070)
!1070 = !DILocation(line: 1121, column: 30, scope: !1048, inlinedAt: !1059)
!1071 = !DILocalVariable(name: "b", arg: 1, scope: !1072, file: !955, line: 1174, type: !205)
!1072 = distinct !DISubprogram(name: "leak<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h1f02d5d478b0ca45E", scope: !967, file: !955, line: 1174, type: !1073, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !972, retainedNodes: !1076)
!1073 = !DISubroutineType(types: !1074)
!1074 = !{!1075, !205}
!1075 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut i32", baseType: !160, size: 64, align: 64, dwarfAddressSpace: 0)
!1076 = !{!1071}
!1077 = !DILocation(line: 1174, column: 21, scope: !1072, inlinedAt: !1078)
!1078 = !DILocation(line: 1122, column: 23, scope: !1057, inlinedAt: !1059)
!1079 = !DILocalVariable(name: "value", arg: 1, scope: !1080, file: !1081, line: 70, type: !205)
!1080 = distinct !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h71877091d9c1537fE", scope: !1082, file: !1081, line: 70, type: !1086, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !208, declaration: !1088, retainedNodes: !1089)
!1081 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1082 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", scope: !1083, file: !2, size: 64, align: 64, elements: !1084, templateParams: !208, identifier: "9661cb681c6e44777d7387ac1f3636")
!1083 = !DINamespace(name: "manually_drop", scope: !202)
!1084 = !{!1085}
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1082, file: !2, baseType: !205, size: 64, align: 64)
!1086 = !DISubroutineType(types: !1087)
!1087 = !{!1082, !205}
!1088 = !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h71877091d9c1537fE", scope: !1082, file: !1081, line: 70, type: !1086, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !208)
!1089 = !{!1079}
!1090 = !DILocation(line: 70, column: 22, scope: !1080, inlinedAt: !1091)
!1091 = !DILocation(line: 1178, column: 24, scope: !1072, inlinedAt: !1078)
!1092 = !DILocation(line: 1104, column: 22, scope: !1043, inlinedAt: !1046)
!1093 = !DILocation(line: 1121, column: 13, scope: !1057, inlinedAt: !1059)
!1094 = !DILocalVariable(name: "self", arg: 1, scope: !1095, file: !1081, line: 152, type: !1102)
!1095 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h22b0eb43af82420bE", scope: !1096, file: !1081, line: 152, type: !1097, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !208, retainedNodes: !1101)
!1096 = !DINamespace(name: "{impl#2}", scope: !1083)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{!1099, !1100}
!1099 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1100 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1082, size: 64, align: 64, dwarfAddressSpace: 0)
!1101 = !{!1094}
!1102 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !1082, size: 64, align: 64, dwarfAddressSpace: 0)
!1103 = !DILocation(line: 152, column: 14, scope: !1095, inlinedAt: !1091)
!1104 = !DILocalVariable(name: "self", scope: !1105, file: !980, line: 106, type: !981, align: 8)
!1105 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !981, file: !980, line: 106, type: !1106, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1108, retainedNodes: !1109)
!1106 = !DISubroutineType(types: !1107)
!1107 = !{!960, !981}
!1108 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !981, file: !980, line: 106, type: !1106, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !963)
!1109 = !{!1104}
!1110 = !DILocation(line: 106, column: 25, scope: !1105, inlinedAt: !1111)
!1111 = !DILocation(line: 1178, column: 52, scope: !1072, inlinedAt: !1078)
!1112 = !DILocation(line: 1104, column: 14, scope: !1043, inlinedAt: !1046)
!1113 = !DILocalVariable(name: "pointer", arg: 1, scope: !1114, file: !980, line: 194, type: !985)
!1114 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hc4d0b294be708685E", scope: !1115, file: !980, line: 194, type: !1116, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1118)
!1115 = !DINamespace(name: "{impl#11}", scope: !982)
!1116 = !DISubroutineType(types: !1117)
!1117 = !{!981, !985}
!1118 = !{!1113}
!1119 = !DILocation(line: 194, column: 13, scope: !1114, inlinedAt: !1120)
!1120 = !DILocation(line: 184, column: 9, scope: !1121, inlinedAt: !1127)
!1121 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h625b1768071257fcE", scope: !1122, file: !980, line: 183, type: !1123, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1125)
!1122 = !DINamespace(name: "{impl#10}", scope: !982)
!1123 = !DISubroutineType(types: !1124)
!1124 = !{!981, !1075}
!1125 = !{!1126}
!1126 = !DILocalVariable(name: "reference", arg: 1, scope: !1121, file: !980, line: 183, type: !960)
!1127 = !DILocation(line: 1122, column: 10, scope: !1057, inlinedAt: !1059)
!1128 = !DILocalVariable(name: "self", scope: !1129, file: !980, line: 106, type: !981, align: 8)
!1129 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !981, file: !980, line: 106, type: !1106, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1108, retainedNodes: !1130)
!1130 = !{!1128}
!1131 = !DILocation(line: 106, column: 25, scope: !1129, inlinedAt: !1132)
!1132 = !DILocation(line: 1105, column: 17, scope: !1043, inlinedAt: !1046)
!1133 = !DILocalVariable(name: "self", arg: 1, scope: !1134, file: !390, line: 325, type: !985)
!1134 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !985, file: !390, line: 325, type: !1135, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1137, retainedNodes: !1138)
!1135 = !DISubroutineType(types: !1136)
!1136 = !{!960, !985}
!1137 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !985, file: !390, line: 325, type: !1135, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !963)
!1138 = !{!1133}
!1139 = !DILocation(line: 325, column: 25, scope: !1134, inlinedAt: !1140)
!1140 = !DILocation(line: 107, column: 22, scope: !1129, inlinedAt: !1132)
!1141 = !DILocation(line: 71, column: 9, scope: !1080, inlinedAt: !1091)
!1142 = !DILocalVariable(name: "self", arg: 1, scope: !1143, file: !390, line: 325, type: !985)
!1143 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !985, file: !390, line: 325, type: !1135, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1137, retainedNodes: !1144)
!1144 = !{!1142}
!1145 = !DILocation(line: 325, column: 25, scope: !1143, inlinedAt: !1146)
!1146 = !DILocation(line: 107, column: 22, scope: !1105, inlinedAt: !1111)
!1147 = !DILocation(line: 326, column: 9, scope: !1143, inlinedAt: !1146)
!1148 = !DILocation(line: 183, column: 13, scope: !1121, inlinedAt: !1127)
!1149 = !DILocalVariable(name: "reference", arg: 1, scope: !1150, file: !390, line: 809, type: !960)
!1150 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h70098c9dc2ee62f8E", scope: !1151, file: !390, line: 809, type: !1152, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1154)
!1151 = !DINamespace(name: "{impl#17}", scope: !291)
!1152 = !DISubroutineType(types: !1153)
!1153 = !{!985, !1075}
!1154 = !{!1149}
!1155 = !DILocation(line: 809, column: 13, scope: !1150, inlinedAt: !1156)
!1156 = !DILocation(line: 184, column: 20, scope: !1121, inlinedAt: !1127)
!1157 = !DILocation(line: 811, column: 18, scope: !1150, inlinedAt: !1156)
!1158 = !DILocation(line: 326, column: 9, scope: !1134, inlinedAt: !1140)
!1159 = !DILocation(line: 1105, column: 9, scope: !1043, inlinedAt: !1046)
!1160 = !DILocation(line: 1053, column: 6, scope: !1027)
!1161 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h7775ce2c2d1493ffE", scope: !303, file: !268, line: 250, type: !1162, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1164)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{null, !324, !391, !279}
!1164 = !{!1165, !1166, !1167}
!1165 = !DILocalVariable(name: "self", arg: 1, scope: !1161, file: !268, line: 250, type: !324)
!1166 = !DILocalVariable(name: "ptr", arg: 2, scope: !1161, file: !268, line: 250, type: !391)
!1167 = !DILocalVariable(name: "layout", arg: 3, scope: !1161, file: !268, line: 250, type: !279)
!1168 = !DILocation(line: 250, column: 26, scope: !1161)
!1169 = !DILocation(line: 250, column: 33, scope: !1161)
!1170 = !DILocalVariable(name: "self", arg: 1, scope: !1171, file: !390, line: 325, type: !391)
!1171 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !396, retainedNodes: !1172)
!1172 = !{!1170}
!1173 = !DILocation(line: 325, column: 25, scope: !1171, inlinedAt: !1174)
!1174 = !DILocation(line: 254, column: 34, scope: !1161)
!1175 = !DILocation(line: 250, column: 51, scope: !1161)
!1176 = !DILocalVariable(name: "self", arg: 1, scope: !1177, file: !333, line: 128, type: !671)
!1177 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !1178)
!1178 = !{!1176}
!1179 = !DILocation(line: 128, column: 23, scope: !1177, inlinedAt: !1180)
!1180 = !DILocation(line: 251, column: 19, scope: !1161)
!1181 = !DILocation(line: 251, column: 12, scope: !1161)
!1182 = !DILocation(line: 251, column: 9, scope: !1161)
!1183 = !DILocation(line: 326, column: 9, scope: !1171, inlinedAt: !1174)
!1184 = !DILocalVariable(name: "ptr", arg: 1, scope: !1185, file: !268, line: 116, type: !273)
!1185 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hec4d4b84ceaeb78cE", scope: !269, file: !268, line: 116, type: !1186, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1188)
!1186 = !DISubroutineType(types: !1187)
!1187 = !{null, !273, !279}
!1188 = !{!1184, !1189}
!1189 = !DILocalVariable(name: "layout", scope: !1185, file: !268, line: 116, type: !279, align: 8)
!1190 = !DILocation(line: 116, column: 23, scope: !1185, inlinedAt: !1191)
!1191 = !DILocation(line: 254, column: 22, scope: !1161)
!1192 = !DILocation(line: 254, column: 44, scope: !1161)
!1193 = !DILocation(line: 116, column: 37, scope: !1185, inlinedAt: !1191)
!1194 = !DILocalVariable(name: "self", scope: !1195, file: !333, line: 128, type: !671, align: 8)
!1195 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !1196)
!1196 = !{!1194}
!1197 = !DILocation(line: 128, column: 23, scope: !1195, inlinedAt: !1198)
!1198 = !DILocation(line: 117, column: 41, scope: !1185, inlinedAt: !1191)
!1199 = !DILocalVariable(name: "self", scope: !1200, file: !333, line: 139, type: !671, align: 8)
!1200 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17hf2701dcc8889f17fE", scope: !279, file: !333, line: 139, type: !666, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !1201)
!1201 = !{!1199}
!1202 = !DILocation(line: 139, column: 24, scope: !1200, inlinedAt: !1203)
!1203 = !DILocation(line: 117, column: 56, scope: !1185, inlinedAt: !1191)
!1204 = !DILocalVariable(name: "self", arg: 1, scope: !1205, file: !345, line: 95, type: !285)
!1205 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17ha88298d857b6aa69E", scope: !285, file: !345, line: 95, type: !722, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !724, retainedNodes: !1206)
!1206 = !{!1204}
!1207 = !DILocation(line: 95, column: 27, scope: !1205, inlinedAt: !1208)
!1208 = !DILocation(line: 140, column: 20, scope: !1200, inlinedAt: !1203)
!1209 = !DILocation(line: 96, column: 9, scope: !1205, inlinedAt: !1208)
!1210 = !DILocation(line: 117, column: 14, scope: !1185, inlinedAt: !1191)
!1211 = !DILocation(line: 256, column: 6, scope: !1161)
!1212 = distinct !DISubprogram(name: "drop<i32, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h0b82efa5aff64059E", scope: !1213, file: !955, line: 1227, type: !1214, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !972, retainedNodes: !1217)
!1213 = !DINamespace(name: "{impl#8}", scope: !957)
!1214 = !DISubroutineType(types: !1215)
!1215 = !{null, !1216}
!1216 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1217 = !{!1218, !1219, !1221}
!1218 = !DILocalVariable(name: "self", arg: 1, scope: !1212, file: !955, line: 1227, type: !1216)
!1219 = !DILocalVariable(name: "ptr", scope: !1220, file: !955, line: 1230, type: !981, align: 8)
!1220 = distinct !DILexicalBlock(scope: !1212, file: !955, line: 1230, column: 9)
!1221 = !DILocalVariable(name: "layout", scope: !1222, file: !955, line: 1233, type: !279, align: 8)
!1222 = distinct !DILexicalBlock(scope: !1220, file: !955, line: 1233, column: 13)
!1223 = !DILocation(line: 1227, column: 13, scope: !1212)
!1224 = !DILocation(line: 1233, column: 17, scope: !1222)
!1225 = !DILocalVariable(name: "self", arg: 1, scope: !1226, file: !333, line: 128, type: !671)
!1226 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h2a2c8358a76f7578E", scope: !279, file: !333, line: 128, type: !666, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !1227)
!1227 = !{!1225}
!1228 = !DILocation(line: 128, column: 23, scope: !1226, inlinedAt: !1229)
!1229 = !DILocation(line: 1234, column: 23, scope: !1222)
!1230 = !DILocalVariable(name: "self", arg: 1, scope: !1231, file: !390, line: 325, type: !391)
!1231 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !396, retainedNodes: !1232)
!1232 = !{!1230}
!1233 = !DILocation(line: 325, column: 25, scope: !1231, inlinedAt: !1234)
!1234 = !DILocation(line: 142, column: 60, scope: !1235, inlinedAt: !1248)
!1235 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h545eba449d75d7f7E", scope: !981, file: !980, line: 139, type: !1236, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1244, declaration: !1243, retainedNodes: !1246)
!1236 = !DISubroutineType(types: !1237)
!1237 = !{!1238, !981}
!1238 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !982, file: !2, size: 64, align: 64, elements: !1239, templateParams: !299, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1239 = !{!1240, !1241}
!1240 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1238, file: !2, baseType: !391, size: 64, align: 64)
!1241 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1238, file: !2, baseType: !1242, align: 8)
!1242 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !991, file: !2, align: 8, elements: !23, templateParams: !299, identifier: "74c925ef05305f202bb19a00dc87a715")
!1243 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h545eba449d75d7f7E", scope: !981, file: !980, line: 139, type: !1236, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1244)
!1244 = !{!964, !1245}
!1245 = !DITemplateTypeParameter(name: "U", type: !140)
!1246 = !{!1247}
!1247 = !DILocalVariable(name: "self", scope: !1235, file: !980, line: 139, type: !981, align: 8)
!1248 = !DILocation(line: 1235, column: 50, scope: !1222)
!1249 = !DILocalVariable(name: "unique", scope: !1250, file: !390, line: 796, type: !1238, align: 8)
!1250 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h47f6197222a897c8E", scope: !1251, file: !390, line: 796, type: !1252, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1254)
!1251 = !DINamespace(name: "{impl#16}", scope: !291)
!1252 = !DISubroutineType(types: !1253)
!1253 = !{!391, !1238}
!1254 = !{!1249}
!1255 = !DILocation(line: 796, column: 13, scope: !1250, inlinedAt: !1256)
!1256 = !DILocation(line: 1235, column: 35, scope: !1222)
!1257 = !DILocalVariable(name: "self", scope: !1258, file: !980, line: 106, type: !1238, align: 8)
!1258 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7201d7aaa7a5ae8fE", scope: !1238, file: !980, line: 106, type: !1259, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !1261, retainedNodes: !1262)
!1259 = !DISubroutineType(types: !1260)
!1260 = !{!273, !1238}
!1261 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7201d7aaa7a5ae8fE", scope: !1238, file: !980, line: 106, type: !1259, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!1262 = !{!1257}
!1263 = !DILocation(line: 106, column: 25, scope: !1258, inlinedAt: !1264)
!1264 = !DILocation(line: 799, column: 48, scope: !1250, inlinedAt: !1256)
!1265 = !DILocalVariable(name: "self", arg: 1, scope: !1266, file: !390, line: 325, type: !391)
!1266 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h706fb62821433c20E", scope: !391, file: !390, line: 325, type: !394, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !396, retainedNodes: !1267)
!1267 = !{!1265}
!1268 = !DILocation(line: 325, column: 25, scope: !1266, inlinedAt: !1269)
!1269 = !DILocation(line: 107, column: 22, scope: !1258, inlinedAt: !1264)
!1270 = !DILocation(line: 1230, column: 13, scope: !1220)
!1271 = !DILocalVariable(name: "self", scope: !1272, file: !980, line: 106, type: !981, align: 8)
!1272 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h4108993b524788bdE", scope: !981, file: !980, line: 106, type: !1106, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1108, retainedNodes: !1273)
!1273 = !{!1271}
!1274 = !DILocation(line: 106, column: 25, scope: !1272, inlinedAt: !1275)
!1275 = !DILocation(line: 1233, column: 52, scope: !1220)
!1276 = !DILocation(line: 139, column: 26, scope: !1235, inlinedAt: !1248)
!1277 = !DILocation(line: 1230, column: 19, scope: !1212)
!1278 = !DILocalVariable(name: "self", arg: 1, scope: !1279, file: !390, line: 325, type: !985)
!1279 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !985, file: !390, line: 325, type: !1135, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1137, retainedNodes: !1280)
!1280 = !{!1278}
!1281 = !DILocation(line: 325, column: 25, scope: !1279, inlinedAt: !1282)
!1282 = !DILocation(line: 107, column: 22, scope: !1272, inlinedAt: !1275)
!1283 = !DILocalVariable(name: "self", arg: 1, scope: !1284, file: !390, line: 448, type: !985)
!1284 = distinct !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0844521f81654fdfE", scope: !985, file: !390, line: 448, type: !1285, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1244, declaration: !1287, retainedNodes: !1288)
!1285 = !DISubroutineType(types: !1286)
!1286 = !{!391, !985}
!1287 = !DISubprogram(name: "cast<i32, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0844521f81654fdfE", scope: !985, file: !390, line: 448, type: !1285, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1244)
!1288 = !{!1283}
!1289 = !DILocation(line: 448, column: 26, scope: !1284, inlinedAt: !1290)
!1290 = !DILocation(line: 142, column: 53, scope: !1235, inlinedAt: !1248)
!1291 = !DILocalVariable(name: "self", arg: 1, scope: !1292, file: !390, line: 325, type: !985)
!1292 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17he0f2d88a7f2e0333E", scope: !985, file: !390, line: 325, type: !1135, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1137, retainedNodes: !1293)
!1293 = !{!1291}
!1294 = !DILocation(line: 325, column: 25, scope: !1292, inlinedAt: !1295)
!1295 = !DILocation(line: 450, column: 46, scope: !1284, inlinedAt: !1290)
!1296 = !DILocation(line: 1233, column: 48, scope: !1220)
!1297 = !DILocalVariable(name: "t", arg: 1, scope: !1298, file: !333, line: 197, type: !988)
!1298 = distinct !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hb3a0d41b71457f5aE", scope: !279, file: !333, line: 197, type: !1299, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, declaration: !1301, retainedNodes: !1302)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{!279, !988}
!1301 = !DISubprogram(name: "for_value_raw<i32>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hb3a0d41b71457f5aE", scope: !279, file: !333, line: 197, type: !1299, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !963)
!1302 = !{!1297, !1303, !1305}
!1303 = !DILocalVariable(name: "size", scope: !1304, file: !333, line: 199, type: !9, align: 8)
!1304 = distinct !DILexicalBlock(scope: !1298, file: !333, line: 199, column: 9)
!1305 = !DILocalVariable(name: "align", scope: !1304, file: !333, line: 199, type: !9, align: 8)
!1306 = !DILocation(line: 197, column: 50, scope: !1298, inlinedAt: !1307)
!1307 = !DILocation(line: 1233, column: 26, scope: !1220)
!1308 = !DILocalVariable(name: "val", arg: 1, scope: !1309, file: !201, line: 392, type: !988)
!1309 = distinct !DISubprogram(name: "size_of_val_raw<i32>", linkageName: "_ZN4core3mem15size_of_val_raw17h227accbdb71e6ed6E", scope: !202, file: !201, line: 392, type: !1310, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1312)
!1310 = !DISubroutineType(types: !1311)
!1311 = !{!9, !988}
!1312 = !{!1308}
!1313 = !DILocation(line: 392, column: 48, scope: !1309, inlinedAt: !1314)
!1314 = !DILocation(line: 199, column: 39, scope: !1298, inlinedAt: !1307)
!1315 = !DILocalVariable(name: "val", arg: 1, scope: !1316, file: !201, line: 534, type: !988)
!1316 = distinct !DISubprogram(name: "align_of_val_raw<i32>", linkageName: "_ZN4core3mem16align_of_val_raw17hcf706cf0bcbdf8eeE", scope: !202, file: !201, line: 534, type: !1310, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1317)
!1317 = !{!1315}
!1318 = !DILocation(line: 534, column: 49, scope: !1316, inlinedAt: !1319)
!1319 = !DILocation(line: 199, column: 64, scope: !1298, inlinedAt: !1307)
!1320 = !DILocation(line: 394, column: 14, scope: !1309, inlinedAt: !1314)
!1321 = !DILocation(line: 536, column: 14, scope: !1316, inlinedAt: !1319)
!1322 = !DILocation(line: 199, column: 38, scope: !1298, inlinedAt: !1307)
!1323 = !DILocation(line: 199, column: 14, scope: !1304, inlinedAt: !1307)
!1324 = !DILocalVariable(name: "size", arg: 1, scope: !1325, file: !333, line: 118, type: !9)
!1325 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha530b6d308a96593E", scope: !279, file: !333, line: 118, type: !334, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !336, retainedNodes: !1326)
!1326 = !{!1324, !1327}
!1327 = !DILocalVariable(name: "align", arg: 2, scope: !1325, file: !333, line: 118, type: !9)
!1328 = !DILocation(line: 118, column: 51, scope: !1325, inlinedAt: !1329)
!1329 = !DILocation(line: 201, column: 18, scope: !1304, inlinedAt: !1307)
!1330 = !DILocation(line: 199, column: 20, scope: !1304, inlinedAt: !1307)
!1331 = !DILocation(line: 118, column: 64, scope: !1325, inlinedAt: !1329)
!1332 = !DILocalVariable(name: "align", arg: 1, scope: !1333, file: !345, line: 77, type: !9)
!1333 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h9a7565b3f5732be7E", scope: !285, file: !345, line: 77, type: !346, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !348, retainedNodes: !1334)
!1334 = !{!1332}
!1335 = !DILocation(line: 77, column: 39, scope: !1333, inlinedAt: !1336)
!1336 = !DILocation(line: 120, column: 40, scope: !1325, inlinedAt: !1329)
!1337 = !DILocalVariable(name: "align", arg: 1, scope: !1338, file: !345, line: 80, type: !9)
!1338 = !DILexicalBlockFile(scope: !1339, file: !345, discriminator: 0)
!1339 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !356, file: !355, line: 2507, type: !358, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1340)
!1340 = !{!1337}
!1341 = !DILocation(line: 80, column: 13, scope: !1338, inlinedAt: !1342)
!1342 = !DILocation(line: 2519, column: 13, scope: !1343, inlinedAt: !1336)
!1343 = !DILexicalBlockFile(scope: !1333, file: !355, discriminator: 0)
!1344 = !DILocalVariable(name: "self", arg: 1, scope: !1345, file: !366, line: 1267, type: !9)
!1345 = !DILexicalBlockFile(scope: !1346, file: !366, discriminator: 0)
!1346 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !369, file: !368, line: 2169, type: !371, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1347)
!1347 = !{!1344}
!1348 = !DILocation(line: 1267, column: 5, scope: !1345, inlinedAt: !1349)
!1349 = !DILocation(line: 82, column: 41, scope: !1338, inlinedAt: !1342)
!1350 = !DILocalVariable(name: "self", arg: 1, scope: !1351, file: !366, line: 1267, type: !9)
!1351 = !DILexicalBlockFile(scope: !1352, file: !366, discriminator: 0)
!1352 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !369, file: !368, line: 106, type: !380, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1353)
!1353 = !{!1350}
!1354 = !DILocation(line: 1267, column: 5, scope: !1351, inlinedAt: !1355)
!1355 = !DILocation(line: 2170, column: 18, scope: !1346, inlinedAt: !1349)
!1356 = !DILocation(line: 120, column: 18, scope: !1325, inlinedAt: !1329)
!1357 = !DILocation(line: 129, column: 9, scope: !1226, inlinedAt: !1229)
!1358 = !DILocation(line: 1234, column: 16, scope: !1222)
!1359 = !DILocation(line: 1234, column: 13, scope: !1222)
!1360 = !DILocation(line: 450, column: 41, scope: !1284, inlinedAt: !1290)
!1361 = !DILocalVariable(name: "ptr", arg: 1, scope: !1362, file: !390, line: 197, type: !273)
!1362 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !451, retainedNodes: !1363)
!1363 = !{!1361}
!1364 = !DILocation(line: 197, column: 39, scope: !1362, inlinedAt: !1365)
!1365 = !DILocation(line: 450, column: 18, scope: !1284, inlinedAt: !1290)
!1366 = !DILocalVariable(name: "ptr", arg: 1, scope: !1367, file: !390, line: 200, type: !273)
!1367 = !DILexicalBlockFile(scope: !1368, file: !390, discriminator: 0)
!1368 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !458, file: !355, line: 2507, type: !460, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1369)
!1369 = !{!1366}
!1370 = !DILocation(line: 200, column: 13, scope: !1367, inlinedAt: !1371)
!1371 = !DILocation(line: 2519, column: 13, scope: !1372, inlinedAt: !1365)
!1372 = !DILexicalBlockFile(scope: !1362, file: !355, discriminator: 0)
!1373 = !DILocalVariable(name: "self", arg: 1, scope: !1374, file: !438, line: 34, type: !273)
!1374 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1375)
!1375 = !{!1373}
!1376 = !DILocation(line: 34, column: 26, scope: !1374, inlinedAt: !1377)
!1377 = !DILocation(line: 200, column: 138, scope: !1367, inlinedAt: !1371)
!1378 = !DILocation(line: 201, column: 13, scope: !1362, inlinedAt: !1365)
!1379 = !DILocation(line: 326, column: 9, scope: !1231, inlinedAt: !1234)
!1380 = !DILocalVariable(name: "ptr", arg: 1, scope: !1381, file: !980, line: 88, type: !273)
!1381 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7d1d50addb8c90f7E", scope: !1238, file: !980, line: 88, type: !1382, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !1384, retainedNodes: !1385)
!1382 = !DISubroutineType(types: !1383)
!1383 = !{!1238, !273}
!1384 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7d1d50addb8c90f7E", scope: !1238, file: !980, line: 88, type: !1382, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !299)
!1385 = !{!1380}
!1386 = !DILocation(line: 88, column: 39, scope: !1381, inlinedAt: !1387)
!1387 = !DILocation(line: 142, column: 18, scope: !1235, inlinedAt: !1248)
!1388 = !DILocalVariable(name: "ptr", arg: 1, scope: !1389, file: !390, line: 197, type: !273)
!1389 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !451, retainedNodes: !1390)
!1390 = !{!1388}
!1391 = !DILocation(line: 197, column: 39, scope: !1389, inlinedAt: !1392)
!1392 = !DILocation(line: 90, column: 36, scope: !1381, inlinedAt: !1387)
!1393 = !DILocalVariable(name: "ptr", arg: 1, scope: !1394, file: !390, line: 200, type: !273)
!1394 = !DILexicalBlockFile(scope: !1395, file: !390, discriminator: 0)
!1395 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !458, file: !355, line: 2507, type: !460, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1396)
!1396 = !{!1393}
!1397 = !DILocation(line: 200, column: 13, scope: !1394, inlinedAt: !1398)
!1398 = !DILocation(line: 2519, column: 13, scope: !1399, inlinedAt: !1392)
!1399 = !DILexicalBlockFile(scope: !1389, file: !355, discriminator: 0)
!1400 = !DILocalVariable(name: "self", arg: 1, scope: !1401, file: !438, line: 34, type: !273)
!1401 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1402)
!1402 = !{!1400}
!1403 = !DILocation(line: 34, column: 26, scope: !1401, inlinedAt: !1404)
!1404 = !DILocation(line: 200, column: 138, scope: !1394, inlinedAt: !1398)
!1405 = !DILocation(line: 201, column: 13, scope: !1389, inlinedAt: !1392)
!1406 = !DILocation(line: 326, column: 9, scope: !1266, inlinedAt: !1269)
!1407 = !DILocalVariable(name: "ptr", arg: 1, scope: !1408, file: !390, line: 197, type: !273)
!1408 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hd2255ec2540f9369E", scope: !391, file: !390, line: 197, type: !449, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, declaration: !451, retainedNodes: !1409)
!1409 = !{!1407}
!1410 = !DILocation(line: 197, column: 39, scope: !1408, inlinedAt: !1411)
!1411 = !DILocation(line: 799, column: 18, scope: !1250, inlinedAt: !1256)
!1412 = !DILocalVariable(name: "ptr", arg: 1, scope: !1413, file: !390, line: 200, type: !273)
!1413 = !DILexicalBlockFile(scope: !1414, file: !390, discriminator: 0)
!1414 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h19d16506beaf6f50E", scope: !458, file: !355, line: 2507, type: !460, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1415)
!1415 = !{!1412}
!1416 = !DILocation(line: 200, column: 13, scope: !1413, inlinedAt: !1417)
!1417 = !DILocation(line: 2519, column: 13, scope: !1418, inlinedAt: !1411)
!1418 = !DILexicalBlockFile(scope: !1408, file: !355, discriminator: 0)
!1419 = !DILocalVariable(name: "self", arg: 1, scope: !1420, file: !438, line: 34, type: !273)
!1420 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17heacc11daddd98f18E", scope: !468, file: !438, line: 34, type: !469, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !299, retainedNodes: !1421)
!1421 = !{!1419}
!1422 = !DILocation(line: 34, column: 26, scope: !1420, inlinedAt: !1423)
!1423 = !DILocation(line: 200, column: 138, scope: !1413, inlinedAt: !1417)
!1424 = !DILocation(line: 201, column: 13, scope: !1408, inlinedAt: !1411)
!1425 = !DILocation(line: 1235, column: 17, scope: !1222)
!1426 = !DILocation(line: 1238, column: 6, scope: !1212)
!1427 = distinct !DISubprogram(name: "main", linkageName: "_ZN17uaf_df_mail_lillo4main17h4176784ef8447810E", scope: !1429, file: !1428, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1430)
!1428 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "2be001c90fe6ae8c802d427e37a8342b")
!1429 = !DINamespace(name: "uaf_df_mail_lillo", scope: null)
!1430 = !{!1431, !1433, !1435, !1437, !1439, !1441, !1443}
!1431 = !DILocalVariable(name: "a", scope: !1432, file: !1428, line: 4, type: !205, align: 8)
!1432 = distinct !DILexicalBlock(scope: !1427, file: !1428, line: 4, column: 7)
!1433 = !DILocalVariable(name: "p", scope: !1434, file: !1428, line: 5, type: !960, align: 8)
!1434 = distinct !DILexicalBlock(scope: !1432, file: !1428, line: 5, column: 7)
!1435 = !DILocalVariable(name: "v", scope: !1436, file: !1428, line: 9, type: !160, align: 4)
!1436 = distinct !DILexicalBlock(scope: !1434, file: !1428, line: 9, column: 20)
!1437 = !DILocalVariable(name: "b", scope: !1438, file: !1428, line: 11, type: !205, align: 8)
!1438 = distinct !DILexicalBlock(scope: !1434, file: !1428, line: 11, column: 11)
!1439 = !DILocalVariable(name: "c", scope: !1440, file: !1428, line: 15, type: !205, align: 8)
!1440 = distinct !DILexicalBlock(scope: !1434, file: !1428, line: 15, column: 7)
!1441 = !DILocalVariable(name: "d", scope: !1442, file: !1428, line: 18, type: !205, align: 8)
!1442 = distinct !DILexicalBlock(scope: !1440, file: !1428, line: 18, column: 7)
!1443 = !DILocalVariable(name: "q", scope: !1444, file: !1428, line: 19, type: !960, align: 8)
!1444 = distinct !DILexicalBlock(scope: !1442, file: !1428, line: 19, column: 7)
!1445 = !DILocation(line: 4, column: 15, scope: !1427)
!1446 = !DILocalVariable(name: "x", arg: 1, scope: !1447, file: !955, line: 215, type: !160)
!1447 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h5d2c84a7647011e9E", scope: !1448, file: !955, line: 215, type: !1449, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !963, retainedNodes: !1451)
!1448 = !DINamespace(name: "{impl#0}", scope: !957)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{!205, !160}
!1451 = !{!1446}
!1452 = !DILocation(line: 215, column: 16, scope: !1447, inlinedAt: !1453)
!1453 = distinct !DILocation(line: 4, column: 15, scope: !1427)
!1454 = !DILocation(line: 217, column: 9, scope: !1447, inlinedAt: !1453)
!1455 = !DILocation(line: 215, column: 5, scope: !1447, inlinedAt: !1453)
!1456 = !DILocation(line: 217, column: 18, scope: !1447, inlinedAt: !1453)
!1457 = !DILocation(line: 4, column: 11, scope: !1432)
!1458 = !DILocation(line: 5, column: 15, scope: !1432)
!1459 = !DILocation(line: 5, column: 11, scope: !1434)
!1460 = !DILocation(line: 7, column: 10, scope: !1434)
!1461 = !DILocation(line: 11, column: 28, scope: !1434)
!1462 = !DILocation(line: 11, column: 15, scope: !1438)
!1463 = !DILocation(line: 12, column: 11, scope: !1438)
!1464 = !DILocation(line: 8, column: 20, scope: !1434)
!1465 = !DILocation(line: 9, column: 28, scope: !1434)
!1466 = !DILocation(line: 15, column: 24, scope: !1434)
!1467 = !DILocation(line: 15, column: 11, scope: !1440)
!1468 = !DILocation(line: 16, column: 7, scope: !1440)
!1469 = !DILocation(line: 215, column: 16, scope: !1447, inlinedAt: !1470)
!1470 = distinct !DILocation(line: 18, column: 15, scope: !1440)
!1471 = !DILocation(line: 217, column: 9, scope: !1447, inlinedAt: !1470)
!1472 = !DILocation(line: 215, column: 5, scope: !1447, inlinedAt: !1470)
!1473 = !DILocation(line: 217, column: 18, scope: !1447, inlinedAt: !1470)
!1474 = !DILocation(line: 18, column: 15, scope: !1440)
!1475 = !DILocation(line: 18, column: 11, scope: !1442)
!1476 = !DILocation(line: 19, column: 15, scope: !1442)
!1477 = !DILocation(line: 19, column: 11, scope: !1444)
!1478 = !DILocation(line: 20, column: 4, scope: !1427)
!1479 = !DILocation(line: 9, column: 24, scope: !1436)
!1480 = !DILocation(line: 7, column: 7, scope: !1434)
