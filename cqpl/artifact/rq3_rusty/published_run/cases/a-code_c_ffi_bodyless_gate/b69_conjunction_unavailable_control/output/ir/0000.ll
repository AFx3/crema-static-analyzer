; ModuleID = '/tmp/project/target/debug/deps/b69_conjunction_unavailable_control-cb402819be45cf4d.ll'
source_filename = "223c5sir0sev3t7j"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hea4615e2fd1c08e8E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h68a8b2c4457d3761E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6eb5485f301ba1b0E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17h627df65b2cf491f6E(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h6e3a8d0fa31df86eE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6eb5485f301ba1b0E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h5fef611f55a05931E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h68a8b2c4457d3761E"(ptr %_1) unnamed_addr #2 !dbg !200 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !209, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !210, metadata !DIExpression()), !dbg !214
  %0 = load ptr, ptr %_1, align 8, !dbg !214, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h702dfc10d09ccd0eE(ptr %0), !dbg !214
  ret i32 %_0, !dbg !214
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h627df65b2cf491f6E(ptr %_1) unnamed_addr #2 !dbg !215 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !217, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !218, metadata !DIExpression()), !dbg !221
  call void %_1(), !dbg !221
  ret void, !dbg !221
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h702dfc10d09ccd0eE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !222 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !226, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !227, metadata !DIExpression()), !dbg !228
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !228

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !228, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !228
  %4 = load i32, ptr %3, align 8, !dbg !228, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !228
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !228
  resume { ptr, i32 } %6, !dbg !228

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
  ret i32 %_0, !dbg !228
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !229 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !236, metadata !DIExpression()), !dbg !239
  %_6 = load ptr, ptr %_1, align 8, !dbg !239, !noundef !23
  br label %bb3, !dbg !239

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E"(ptr align 8 %_1), !dbg !239
  ret void, !dbg !239

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E"(ptr align 8 %_1) #11
          to label %bb1 unwind label %terminate, !dbg !239

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !239
  unreachable, !dbg !239

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !239, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !239
  %6 = load i32, ptr %5, align 8, !dbg !239, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !239
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !239
  resume { ptr, i32 } %8, !dbg !239
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hea4615e2fd1c08e8E"(ptr align 8 %_1) unnamed_addr #2 !dbg !240 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !244, metadata !DIExpression()), !dbg !247
  ret void, !dbg !247
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @_ZN4core4hint9black_box17hd004e9e15b108151E(ptr align 1 %dummy) unnamed_addr #2 !dbg !248 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !252, metadata !DIExpression()), !dbg !253
  store ptr %dummy, ptr %0, align 8, !dbg !254
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !254, !srcloc !131
  %_0 = load ptr, ptr %0, align 8, !dbg !254, !nonnull !23, !align !255, !noundef !23
  ret ptr %_0, !dbg !256
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h5fef611f55a05931E"() unnamed_addr #2 !dbg !257 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !262, metadata !DIExpression()), !dbg !264
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !263, metadata !DIExpression()), !dbg !264
  ret i8 0, !dbg !265
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h9a19e3701dbbd2f9E(i64 %size, i64 %align) unnamed_addr #2 !dbg !266 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !300
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !326, metadata !DIExpression()), !dbg !300
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !300
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !274, metadata !DIExpression()), !dbg !329
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !330, metadata !DIExpression()), !dbg !338
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !300
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !275, metadata !DIExpression()), !dbg !340
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !341
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !342, metadata !DIExpression()), !dbg !349
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !351, metadata !DIExpression()), !dbg !360
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !363, metadata !DIExpression()), !dbg !374
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !376, metadata !DIExpression()), !dbg !383
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !276, metadata !DIExpression()), !dbg !385
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !327, metadata !DIExpression()), !dbg !386
  call void @llvm.dbg.declare(metadata ptr %self, metadata !387, metadata !DIExpression()), !dbg !397
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !406
  store i64 %size, ptr %0, align 8, !dbg !406
  store i64 %align, ptr %layout, align 8, !dbg !406
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !407
  %2 = load i64, ptr %1, align 8, !dbg !407, !range !408, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !407
  %4 = load i64, ptr %3, align 8, !dbg !407, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hb2e3850c33890593E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !407
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !407
  %6 = load ptr, ptr %_4, align 8, !dbg !409, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !409
  %8 = icmp eq i64 %7, 0, !dbg !409
  %_5 = select i1 %8, i64 1, i64 0, !dbg !409
  %9 = icmp eq i64 %_5, 0, !dbg !410
  br i1 %9, label %bb3, label %bb1, !dbg !410

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !411
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !411, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !411
  %ptr.1 = load i64, ptr %11, align 8, !dbg !411, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !411
  store ptr %ptr.0, ptr %12, align 8, !dbg !411
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !411
  store i64 %ptr.1, ptr %13, align 8, !dbg !411
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !287, metadata !DIExpression()), !dbg !412
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !404, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !414, metadata !DIExpression()), !dbg !420
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !422, metadata !DIExpression()), !dbg !432
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !434
  store ptr %ptr.0, ptr %14, align 8, !dbg !434
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !434
  store i64 %ptr.1, ptr %15, align 8, !dbg !434
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !435, metadata !DIExpression()), !dbg !443
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !445
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !446, metadata !DIExpression()), !dbg !452
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !454, metadata !DIExpression()), !dbg !462
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !465, metadata !DIExpression()), !dbg !471
  store ptr %ptr.0, ptr %self, align 8, !dbg !473
  %_16 = load ptr, ptr %self, align 8, !dbg !474, !noundef !23
  ret ptr %_16, !dbg !475

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !476
  %17 = load i64, ptr %16, align 8, !dbg !476, !range !408, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !476
  %19 = load i64, ptr %18, align 8, !dbg !476, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #13, !dbg !476
  unreachable, !dbg !476

bb2:                                              ; No predecessors!
  unreachable, !dbg !409
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hb2e3850c33890593E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !477 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !491, metadata !DIExpression()), !dbg !513
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !514
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !521, metadata !DIExpression()), !dbg !514
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !523
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !529, metadata !DIExpression()), !dbg !523
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !531
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !540, metadata !DIExpression()), !dbg !531
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !542
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !547, metadata !DIExpression()), !dbg !542
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !555, metadata !DIExpression()), !dbg !593
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !595, metadata !DIExpression()), !dbg !623
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !625, metadata !DIExpression()), !dbg !647
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !643, metadata !DIExpression()), !dbg !649
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !650, metadata !DIExpression()), !dbg !659
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !482, metadata !DIExpression()), !dbg !661
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !659
  store i64 %layout.0, ptr %1, align 8, !dbg !659
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !659
  store i64 %layout.1, ptr %2, align 8, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !483, metadata !DIExpression()), !dbg !662
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !663, metadata !DIExpression()), !dbg !671
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !673, metadata !DIExpression()), !dbg !679
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !681, metadata !DIExpression()), !dbg !685
  %3 = zext i1 %zeroed to i8, !dbg !659
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !659
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !484, metadata !DIExpression()), !dbg !687
  call void @llvm.dbg.declare(metadata ptr %data, metadata !520, metadata !DIExpression()), !dbg !688
  call void @llvm.dbg.declare(metadata ptr %data, metadata !689, metadata !DIExpression()), !dbg !692
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !487, metadata !DIExpression()), !dbg !694
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !620, metadata !DIExpression()), !dbg !695
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !590, metadata !DIExpression()), !dbg !696
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !697
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !485, metadata !DIExpression()), !dbg !698
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !699, metadata !DIExpression()), !dbg !703
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !705, metadata !DIExpression()), !dbg !709
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !711, metadata !DIExpression()), !dbg !715
  %4 = icmp eq i64 %layout.1, 0, !dbg !717
  br i1 %4, label %bb2, label %bb1, !dbg !717

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !718
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !719, metadata !DIExpression()), !dbg !725
  store i64 %layout.0, ptr %_18, align 8, !dbg !727
  %_19 = load i64, ptr %_18, align 8, !dbg !727, !range !408, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !727
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !727
  %_22 = and i1 %_20, %_21, !dbg !727
  call void @llvm.assume(i1 %_22), !dbg !727
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !727
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !728, metadata !DIExpression()), !dbg !733
  %ptr = inttoptr i64 %_19 to ptr, !dbg !735
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !735
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !736, metadata !DIExpression()), !dbg !739
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !741, metadata !DIExpression()), !dbg !745
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !748, metadata !DIExpression()), !dbg !751
  store ptr %ptr, ptr %data, align 8, !dbg !753
  %_27 = load ptr, ptr %data, align 8, !dbg !754, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !754
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !528, metadata !DIExpression()), !dbg !755
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !756, metadata !DIExpression()), !dbg !763
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !765
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !539, metadata !DIExpression()), !dbg !766
  store ptr %_27, ptr %_30, align 8, !dbg !767
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !767
  store i64 0, ptr %5, align 8, !dbg !767
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !768
  %7 = load ptr, ptr %6, align 8, !dbg !768, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !768
  %9 = load i64, ptr %8, align 8, !dbg !768, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !768
  store ptr %7, ptr %10, align 8, !dbg !768
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !768
  store i64 %9, ptr %11, align 8, !dbg !768
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !768
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !768, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !768
  %ptr.1 = load i64, ptr %13, align 8, !dbg !768, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !768
  store ptr %ptr.0, ptr %14, align 8, !dbg !768
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !768
  store i64 %ptr.1, ptr %15, align 8, !dbg !768
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !769, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !777, metadata !DIExpression()), !dbg !783
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !786, metadata !DIExpression()), !dbg !791
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !793
  store ptr %ptr.0, ptr %16, align 8, !dbg !793
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !793
  store i64 %ptr.1, ptr %17, align 8, !dbg !793
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !794
  %19 = load ptr, ptr %18, align 8, !dbg !794, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !794
  %21 = load i64, ptr %20, align 8, !dbg !794, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !794
  store ptr %19, ptr %22, align 8, !dbg !794
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !794
  store i64 %21, ptr %23, align 8, !dbg !794
  br label %bb10, !dbg !795

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !796

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !797
  %25 = load ptr, ptr %24, align 8, !dbg !797, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !797
  %27 = load i64, ptr %26, align 8, !dbg !797
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !797
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !797
  ret { ptr, i64 } %29, !dbg !797

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !553, metadata !DIExpression()), !dbg !799
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !800, metadata !DIExpression()), !dbg !803
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !805, metadata !DIExpression()), !dbg !808
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !553, metadata !DIExpression()), !dbg !799
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !800, metadata !DIExpression()), !dbg !803
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !805, metadata !DIExpression()), !dbg !808
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !810, metadata !DIExpression()), !dbg !813
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !815
  store i8 %30, ptr %0, align 1, !dbg !815
  %_40 = load i8, ptr %0, align 1, !dbg !815, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !816
  %_45 = load i64, ptr %_44, align 8, !dbg !816, !range !408, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !816
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !816
  %_48 = and i1 %_46, %_47, !dbg !816
  call void @llvm.assume(i1 %_48), !dbg !816
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #14, !dbg !817
  store ptr %31, ptr %raw_ptr, align 8, !dbg !817
  br label %bb5, !dbg !818

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !819
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !820, metadata !DIExpression()), !dbg !823
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !819
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !825, metadata !DIExpression()), !dbg !828
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !819
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !830, metadata !DIExpression()), !dbg !833
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !819
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !820, metadata !DIExpression()), !dbg !823
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !819
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !825, metadata !DIExpression()), !dbg !828
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !819
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !830, metadata !DIExpression()), !dbg !833
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !835, metadata !DIExpression()), !dbg !838
  store i64 %layout.0, ptr %_35, align 8, !dbg !840
  %_36 = load i64, ptr %_35, align 8, !dbg !840, !range !408, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !840
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !840
  %_39 = and i1 %_37, %_38, !dbg !840
  call void @llvm.assume(i1 %_39), !dbg !840
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #14, !dbg !841
  store ptr %32, ptr %raw_ptr, align 8, !dbg !841
  br label %bb5, !dbg !818

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !842, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !842
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !843, metadata !DIExpression()), !dbg !849
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !850, metadata !DIExpression()), !dbg !853
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !855, metadata !DIExpression()), !dbg !859
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !861, metadata !DIExpression()), !dbg !866
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !868, metadata !DIExpression()), !dbg !871
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !873, metadata !DIExpression()), !dbg !876
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !878, metadata !DIExpression()), !dbg !882
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !885, metadata !DIExpression()), !dbg !888
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !890
  %_50 = icmp eq i64 %_52, 0, !dbg !891
  %_49 = xor i1 %_50, true, !dbg !892
  br i1 %_49, label %bb14, label %bb15, !dbg !892

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !893
  br label %bb16, !dbg !894

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !895
  %33 = load ptr, ptr %_51, align 8, !dbg !896, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !896
  br label %bb16, !dbg !894

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !897, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !897
  %36 = icmp eq i64 %35, 0, !dbg !897
  %_56 = select i1 %36, i64 0, i64 1, !dbg !897
  %37 = icmp eq i64 %_56, 0, !dbg !898
  br i1 %37, label %bb17, label %bb18, !dbg !898

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !899
  br label %bb19, !dbg !900

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !901, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !901
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !591, metadata !DIExpression()), !dbg !902
  store ptr %v, ptr %self6, align 8, !dbg !903
  br label %bb19, !dbg !904

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !905, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !905
  %40 = icmp eq i64 %39, 0, !dbg !905
  %_58 = select i1 %40, i64 1, i64 0, !dbg !905
  %41 = icmp eq i64 %_58, 0, !dbg !906
  br i1 %41, label %bb21, label %bb20, !dbg !906

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !907, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !907
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !621, metadata !DIExpression()), !dbg !908
  store ptr %v24, ptr %_8, align 8, !dbg !909
  br label %bb6, !dbg !910

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !911
  br label %bb6, !dbg !912

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !624, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !624
  %44 = icmp eq i64 %43, 0, !dbg !624
  %_12 = select i1 %44, i64 1, i64 0, !dbg !624
  %45 = icmp eq i64 %_12, 0, !dbg !624
  br i1 %45, label %bb7, label %bb9, !dbg !624

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !624, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !624
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !489, metadata !DIExpression()), !dbg !913
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !511, metadata !DIExpression()), !dbg !914
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !702, metadata !DIExpression()), !dbg !915
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !916, metadata !DIExpression()), !dbg !919
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !921
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !708, metadata !DIExpression()), !dbg !922
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !923, metadata !DIExpression()), !dbg !926
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !928
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !714, metadata !DIExpression()), !dbg !929
  store ptr %ptr26, ptr %_65, align 8, !dbg !930
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !930
  store i64 %layout.1, ptr %46, align 8, !dbg !930
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !931
  %48 = load ptr, ptr %47, align 8, !dbg !931, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !931
  %50 = load i64, ptr %49, align 8, !dbg !931, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !931
  store ptr %48, ptr %51, align 8, !dbg !931
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !931
  store i64 %50, ptr %52, align 8, !dbg !931
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !931
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !931, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !931
  %ptr.131 = load i64, ptr %54, align 8, !dbg !931, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !931
  store ptr %ptr.030, ptr %55, align 8, !dbg !931
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !931
  store i64 %ptr.131, ptr %56, align 8, !dbg !931
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !932, metadata !DIExpression()), !dbg !935
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !937, metadata !DIExpression()), !dbg !941
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !944, metadata !DIExpression()), !dbg !947
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !949
  store ptr %ptr.030, ptr %57, align 8, !dbg !949
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !949
  store i64 %ptr.131, ptr %58, align 8, !dbg !949
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !950
  %60 = load ptr, ptr %59, align 8, !dbg !950, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !950
  %62 = load i64, ptr %61, align 8, !dbg !950, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !950
  store ptr %60, ptr %63, align 8, !dbg !950
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !950
  store i64 %62, ptr %64, align 8, !dbg !950
  br label %bb10, !dbg !951

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !952
  br label %bb10, !dbg !797

bb8:                                              ; No predecessors!
  unreachable, !dbg !624
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h51b2db4dbb39939eE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !953 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !957, metadata !DIExpression()), !dbg !960
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !958, metadata !DIExpression()), !dbg !961
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !962, metadata !DIExpression()), !dbg !965
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !959, metadata !DIExpression()), !dbg !967
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !968, metadata !DIExpression()), !dbg !971
  %2 = icmp eq i64 %layout.1, 0, !dbg !973
  br i1 %2, label %bb2, label %bb1, !dbg !973

bb2:                                              ; preds = %start
  br label %bb3, !dbg !974

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !975
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !976, metadata !DIExpression()), !dbg !982
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !981, metadata !DIExpression()), !dbg !985
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !986, metadata !DIExpression()), !dbg !989
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !991, metadata !DIExpression()), !dbg !994
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !981, metadata !DIExpression()), !dbg !985
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !986, metadata !DIExpression()), !dbg !989
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !984
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !991, metadata !DIExpression()), !dbg !994
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !996, metadata !DIExpression()), !dbg !999
  store i64 %layout.0, ptr %_8, align 8, !dbg !1001
  %_9 = load i64, ptr %_8, align 8, !dbg !1001, !range !408, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1001
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1001
  %_12 = and i1 %_10, %_11, !dbg !1001
  call void @llvm.assume(i1 %_12), !dbg !1001
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #14, !dbg !1002
  br label %bb3, !dbg !974

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1003
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E"(ptr align 8 %self) unnamed_addr #2 !dbg !1004 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1012, metadata !DIExpression()), !dbg !1026
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1022, metadata !DIExpression()), !dbg !1027
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1028, metadata !DIExpression()), !dbg !1031
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1033, metadata !DIExpression()), !dbg !1036
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1048, metadata !DIExpression()), !dbg !1054
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1056, metadata !DIExpression()), !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1064, metadata !DIExpression()), !dbg !1067
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1056, metadata !DIExpression()), !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1048, metadata !DIExpression()), !dbg !1054
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1013, metadata !DIExpression()), !dbg !1069
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1070, metadata !DIExpression()), !dbg !1073
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1046, metadata !DIExpression()), !dbg !1075
  %ptr = load ptr, ptr %self, align 8, !dbg !1076, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1076
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1013, metadata !DIExpression()), !dbg !1069
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1070, metadata !DIExpression()), !dbg !1073
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1077, metadata !DIExpression()), !dbg !1080
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1046, metadata !DIExpression()), !dbg !1075
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1082, metadata !DIExpression()), !dbg !1088
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1090, metadata !DIExpression()), !dbg !1093
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1096, metadata !DIExpression()), !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1107, metadata !DIExpression()), !dbg !1114
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1116, metadata !DIExpression()), !dbg !1119
  store i64 1, ptr %1, align 8, !dbg !1121
  %_10 = load i64, ptr %1, align 8, !dbg !1121, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1122
  %_11 = load i64, ptr %0, align 8, !dbg !1122, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1123
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1102, metadata !DIExpression()), !dbg !1124
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1125, metadata !DIExpression()), !dbg !1129
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1123
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1104, metadata !DIExpression()), !dbg !1131
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1128, metadata !DIExpression()), !dbg !1132
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1133, metadata !DIExpression()), !dbg !1136
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1138, metadata !DIExpression()), !dbg !1142
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1145, metadata !DIExpression()), !dbg !1149
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1151, metadata !DIExpression()), !dbg !1155
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1157
  store i64 %_10, ptr %2, align 8, !dbg !1157
  store i64 %_11, ptr %layout, align 8, !dbg !1157
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1158
  %_5 = load i64, ptr %3, align 8, !dbg !1158, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1159
  br i1 %4, label %bb3, label %bb1, !dbg !1159

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1160

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1162, metadata !DIExpression()), !dbg !1165
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1167, metadata !DIExpression()), !dbg !1171
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1174, metadata !DIExpression()), !dbg !1177
  store ptr %ptr, ptr %self1, align 8, !dbg !1179
  %_22 = load ptr, ptr %self1, align 8, !dbg !1180, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1180
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1181, metadata !DIExpression()), !dbg !1187
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1189, metadata !DIExpression()), !dbg !1192
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1194, metadata !DIExpression()), !dbg !1198
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1201, metadata !DIExpression()), !dbg !1204
  store ptr %_22, ptr %unique, align 8, !dbg !1206
  %_27 = load ptr, ptr %unique, align 8, !dbg !1207, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1208, metadata !DIExpression()), !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1213, metadata !DIExpression()), !dbg !1217
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1220, metadata !DIExpression()), !dbg !1223
  store ptr %_27, ptr %_8, align 8, !dbg !1225
  %5 = load ptr, ptr %_8, align 8, !dbg !1226, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1226
  %7 = load i64, ptr %6, align 8, !dbg !1226, !range !408, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1226
  %9 = load i64, ptr %8, align 8, !dbg !1226, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h51b2db4dbb39939eE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1226
  br label %bb4, !dbg !1160

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1227
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b69_conjunction_unavailable_control4main17h9ff73fc1cc9851feE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1228 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i8, align 1
  %1 = alloca { ptr, i32 }, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_7 = alloca i8, align 1
  %_5 = alloca ptr, align 8
  %x = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %x, metadata !1232, metadata !DIExpression()), !dbg !1236
  store i8 0, ptr %_7, align 1, !dbg !1237
  store i8 1, ptr %_7, align 1, !dbg !1238
  store i8 7, ptr %x.dbg.spill.i, align 1
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1239, metadata !DIExpression()), !dbg !1245
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h9a19e3701dbbd2f9E(i64 1, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit" unwind label %cleanup.i, !dbg !1247

cleanup.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !1248, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1248
  %8 = load i32, ptr %7, align 8, !dbg !1248, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !1248
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !1248
  resume { ptr, i32 } %10, !dbg !1248

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit": ; preds = %start
  store i8 7, ptr %_4.i, align 1, !dbg !1249
  store ptr %_4.i, ptr %x, align 8, !dbg !1238
  %_8 = load ptr, ptr %x, align 8, !dbg !1250, !noundef !23
  store ptr %_8, ptr %p.dbg.spill, align 8, !dbg !1250
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1234, metadata !DIExpression()), !dbg !1251
  invoke void @d3_observe(ptr %_8, ptr %_8)
          to label %bb2 unwind label %cleanup, !dbg !1252

bb7:                                              ; preds = %cleanup
  %11 = load i8, ptr %_7, align 1, !dbg !1253, !range !1254, !noundef !23
  %12 = trunc i8 %11 to i1, !dbg !1253
  br i1 %12, label %bb6, label %bb5, !dbg !1253

cleanup:                                          ; preds = %bb3, %bb2, %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit"
  %13 = landingpad { ptr, i32 }
          cleanup
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  %16 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %15, ptr %17, align 8
  br label %bb7

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE.exit"
  store i8 0, ptr %_7, align 1, !dbg !1255
  %_6 = load ptr, ptr %x, align 8, !dbg !1255, !nonnull !23, !align !255, !noundef !23
  %18 = invoke align 1 ptr @_ZN4core4hint9black_box17hd004e9e15b108151E(ptr align 1 %_6)
          to label %bb3 unwind label %cleanup, !dbg !1256

bb3:                                              ; preds = %bb2
  store ptr %18, ptr %_5, align 8, !dbg !1256
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E"(ptr align 8 %_5)
          to label %bb4 unwind label %cleanup, !dbg !1257

bb4:                                              ; preds = %bb3
  store i8 0, ptr %_7, align 1, !dbg !1253
  ret void, !dbg !1258

bb5:                                              ; preds = %bb6, %bb7
  %19 = load ptr, ptr %1, align 8, !dbg !1259, !noundef !23
  %20 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !1259
  %21 = load i32, ptr %20, align 8, !dbg !1259, !noundef !23
  %22 = insertvalue { ptr, i32 } poison, ptr %19, 0, !dbg !1259
  %23 = insertvalue { ptr, i32 } %22, i32 %21, 1, !dbg !1259
  resume { ptr, i32 } %23, !dbg !1259

bb6:                                              ; preds = %bb7
  invoke void @"_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E"(ptr align 8 %x) #11
          to label %bb5 unwind label %terminate, !dbg !1253

terminate:                                        ; preds = %bb6
  %24 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %25 = extractvalue { ptr, i32 } %24, 0
  %26 = extractvalue { ptr, i32 } %24, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #12, !dbg !1259
  unreachable, !dbg !1259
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
declare void @d3_observe(ptr, ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #10 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h6e3a8d0fa31df86eE(ptr @_ZN35b69_conjunction_unavailable_control4main17h9ff73fc1cc9851feE, i64 %3, ptr %1, i8 0)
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
attributes #10 = { nonlazybind "target-cpu"="x86-64" }
attributes #11 = { noinline }
attributes #12 = { noinline noreturn nounwind }
attributes #13 = { noreturn }
attributes #14 = { nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/223c5sir0sev3t7j", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6eb5485f301ba1b0E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hb9a76270d09308cdE", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 903942}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h6e3a8d0fa31df86eE", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h882d5dc2facc2207E", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hfcf63176a0f14a30E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hfcf63176a0f14a30E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h534715c2f7e3a65eE", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h534715c2f7e3a65eE", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h68a8b2c4457d3761E", scope: !202, file: !201, line: 250, type: !205, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !208)
!201 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!202 = !DINamespace(name: "FnOnce", scope: !203)
!203 = !DINamespace(name: "function", scope: !204)
!204 = !DINamespace(name: "ops", scope: !36)
!205 = !DISubroutineType(types: !206)
!206 = !{!160, !207}
!207 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!208 = !{!209, !210}
!209 = !DILocalVariable(arg: 1, scope: !200, file: !201, line: 250, type: !207)
!210 = !DILocalVariable(arg: 2, scope: !200, file: !201, line: 250, type: !7)
!211 = !{!212, !213}
!212 = !DITemplateTypeParameter(name: "Self", type: !14)
!213 = !DITemplateTypeParameter(name: "Args", type: !7)
!214 = !DILocation(line: 250, column: 5, scope: !200)
!215 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h627df65b2cf491f6E", scope: !202, file: !201, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !219, retainedNodes: !216)
!216 = !{!217, !218}
!217 = !DILocalVariable(arg: 1, scope: !215, file: !201, line: 250, type: !20)
!218 = !DILocalVariable(arg: 2, scope: !215, file: !201, line: 250, type: !7)
!219 = !{!220, !213}
!220 = !DITemplateTypeParameter(name: "Self", type: !20)
!221 = !DILocation(line: 250, column: 5, scope: !215)
!222 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h702dfc10d09ccd0eE", scope: !202, file: !201, line: 250, type: !223, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !225)
!223 = !DISubroutineType(types: !224)
!224 = !{!160, !14}
!225 = !{!226, !227}
!226 = !DILocalVariable(arg: 1, scope: !222, file: !201, line: 250, type: !14)
!227 = !DILocalVariable(arg: 2, scope: !222, file: !201, line: 250, type: !7)
!228 = !DILocation(line: 250, column: 5, scope: !222)
!229 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<u8, alloc::alloc::Global>>", linkageName: "_ZN4core3ptr48drop_in_place$LT$alloc..boxed..Box$LT$u8$GT$$GT$17h552a0150b1215bd9E", scope: !35, file: !230, line: 497, type: !231, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !237, retainedNodes: !235)
!230 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!231 = !DISubroutineType(types: !232)
!232 = !{null, !233}
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !234, size: 64, align: 64, dwarfAddressSpace: 0)
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!235 = !{!236}
!236 = !DILocalVariable(arg: 1, scope: !229, file: !230, line: 497, type: !233)
!237 = !{!238}
!238 = !DITemplateTypeParameter(name: "T", type: !234)
!239 = !DILocation(line: 497, column: 1, scope: !229)
!240 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hea4615e2fd1c08e8E", scope: !35, file: !230, line: 497, type: !241, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !245, retainedNodes: !243)
!241 = !DISubroutineType(types: !242)
!242 = !{null, !207}
!243 = !{!244}
!244 = !DILocalVariable(arg: 1, scope: !240, file: !230, line: 497, type: !207)
!245 = !{!246}
!246 = !DITemplateTypeParameter(name: "T", type: !14)
!247 = !DILocation(line: 497, column: 1, scope: !240)
!248 = distinct !DISubprogram(name: "black_box<alloc::boxed::Box<u8, alloc::alloc::Global>>", linkageName: "_ZN4core4hint9black_box17hd004e9e15b108151E", scope: !120, file: !119, line: 292, type: !249, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !237, retainedNodes: !251)
!249 = !DISubroutineType(types: !250)
!250 = !{!234, !234}
!251 = !{!252}
!252 = !DILocalVariable(name: "dummy", arg: 1, scope: !248, file: !119, line: 292, type: !234)
!253 = !DILocation(line: 292, column: 27, scope: !248)
!254 = !DILocation(line: 293, column: 5, scope: !248)
!255 = !{i64 1}
!256 = !DILocation(line: 294, column: 2, scope: !248)
!257 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h5fef611f55a05931E", scope: !258, file: !169, line: 2252, type: !259, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !261)
!258 = !DINamespace(name: "{impl#53}", scope: !171)
!259 = !DISubroutineType(types: !260)
!260 = !{!170, !7}
!261 = !{!262, !263}
!262 = !DILocalVariable(name: "self", scope: !257, file: !169, line: 2252, type: !7, align: 1)
!263 = !DILocalVariable(arg: 1, scope: !257, file: !169, line: 2252, type: !7)
!264 = !DILocation(line: 2252, column: 15, scope: !257)
!265 = !DILocation(line: 2254, column: 6, scope: !257)
!266 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h9a19e3701dbbd2f9E", scope: !268, file: !267, line: 328, type: !270, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !273)
!267 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!268 = !DINamespace(name: "alloc", scope: !269)
!269 = !DINamespace(name: "alloc", scope: null)
!270 = !DISubroutineType(types: !271)
!271 = !{!272, !9, !9}
!272 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!273 = !{!274, !275, !276, !287}
!274 = !DILocalVariable(name: "size", arg: 1, scope: !266, file: !267, line: 328, type: !9)
!275 = !DILocalVariable(name: "align", arg: 2, scope: !266, file: !267, line: 328, type: !9)
!276 = !DILocalVariable(name: "layout", scope: !277, file: !267, line: 329, type: !278, align: 8)
!277 = distinct !DILexicalBlock(scope: !266, file: !267, line: 329, column: 5)
!278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !279, file: !2, size: 128, align: 64, elements: !281, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!279 = !DINamespace(name: "layout", scope: !280)
!280 = !DINamespace(name: "alloc", scope: !36)
!281 = !{!282, !283}
!282 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !278, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !278, file: !2, baseType: !284, size: 64, align: 64)
!284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !285, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!285 = !{!286}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !284, file: !2, baseType: !33, size: 64, align: 64)
!287 = !DILocalVariable(name: "ptr", scope: !288, file: !267, line: 331, type: !289, align: 8)
!288 = distinct !DILexicalBlock(scope: !277, file: !267, line: 331, column: 9)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !290, file: !2, size: 128, align: 64, elements: !291, templateParams: !298, identifier: "ea95251820f559e0bdd42ec243da4f79")
!290 = !DINamespace(name: "non_null", scope: !35)
!291 = !{!292}
!292 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !289, file: !2, baseType: !293, size: 128, align: 64)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !294, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!294 = !{!295, !297}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !293, file: !2, baseType: !296, size: 64, align: 64)
!296 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !293, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!298 = !{!299}
!299 = !DITemplateTypeParameter(name: "T", type: !140)
!300 = !DILocation(line: 240, column: 17, scope: !301, inlinedAt: !328)
!301 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hee26a4074e8cb9c0E", scope: !302, file: !267, line: 240, type: !303, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !325)
!302 = !DINamespace(name: "{impl#1}", scope: !268)
!303 = !DISubroutineType(types: !304)
!304 = !{!305, !323, !278}
!305 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !306, file: !2, size: 128, align: 64, elements: !307, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!306 = !DINamespace(name: "result", scope: !36)
!307 = !{!308}
!308 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !305, file: !2, size: 128, align: 64, elements: !309, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !322)
!309 = !{!310, !318}
!310 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !308, file: !2, baseType: !311, size: 128, align: 64)
!311 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !305, file: !2, size: 128, align: 64, elements: !312, templateParams: !314, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!312 = !{!313}
!313 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !311, file: !2, baseType: !289, size: 128, align: 64)
!314 = !{!315, !316}
!315 = !DITemplateTypeParameter(name: "T", type: !289)
!316 = !DITemplateTypeParameter(name: "E", type: !317)
!317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !280, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!318 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !308, file: !2, baseType: !319, size: 128, align: 64, extraData: i128 0)
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !305, file: !2, size: 128, align: 64, elements: !320, templateParams: !314, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!320 = !{!321}
!321 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !319, file: !2, baseType: !317, align: 8)
!322 = !DIDerivedType(tag: DW_TAG_member, scope: !305, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!323 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !324, size: 64, align: 64, dwarfAddressSpace: 0)
!324 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !268, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!325 = !{!326, !327}
!326 = !DILocalVariable(name: "self", scope: !301, file: !267, line: 240, type: !323, align: 8)
!327 = !DILocalVariable(name: "layout", arg: 2, scope: !301, file: !267, line: 240, type: !278)
!328 = !DILocation(line: 330, column: 18, scope: !277)
!329 = !DILocation(line: 328, column: 27, scope: !266)
!330 = !DILocalVariable(name: "size", arg: 1, scope: !331, file: !332, line: 118, type: !9)
!331 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4dcab637fc168441E", scope: !278, file: !332, line: 118, type: !333, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !335, retainedNodes: !336)
!332 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!333 = !DISubroutineType(types: !334)
!334 = !{!278, !9, !9}
!335 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4dcab637fc168441E", scope: !278, file: !332, line: 118, type: !333, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!336 = !{!330, !337}
!337 = !DILocalVariable(name: "align", arg: 2, scope: !331, file: !332, line: 118, type: !9)
!338 = !DILocation(line: 118, column: 51, scope: !331, inlinedAt: !339)
!339 = !DILocation(line: 329, column: 27, scope: !266)
!340 = !DILocation(line: 328, column: 40, scope: !266)
!341 = !DILocation(line: 118, column: 64, scope: !331, inlinedAt: !339)
!342 = !DILocalVariable(name: "align", arg: 1, scope: !343, file: !344, line: 77, type: !9)
!343 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hbb5ed61c3b1fb13cE", scope: !284, file: !344, line: 77, type: !345, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !347, retainedNodes: !348)
!344 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!345 = !DISubroutineType(types: !346)
!346 = !{!284, !9}
!347 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hbb5ed61c3b1fb13cE", scope: !284, file: !344, line: 77, type: !345, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!348 = !{!342}
!349 = !DILocation(line: 77, column: 39, scope: !343, inlinedAt: !350)
!350 = !DILocation(line: 120, column: 40, scope: !331, inlinedAt: !339)
!351 = !DILocalVariable(name: "align", arg: 1, scope: !352, file: !344, line: 80, type: !9)
!352 = !DILexicalBlockFile(scope: !353, file: !344, discriminator: 0)
!353 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !355, file: !354, line: 2507, type: !357, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !359)
!354 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!355 = !DINamespace(name: "new_unchecked", scope: !356)
!356 = !DINamespace(name: "{impl#0}", scope: !34)
!357 = !DISubroutineType(types: !358)
!358 = !{null, !9}
!359 = !{!351}
!360 = !DILocation(line: 80, column: 13, scope: !352, inlinedAt: !361)
!361 = !DILocation(line: 2519, column: 13, scope: !362, inlinedAt: !350)
!362 = !DILexicalBlockFile(scope: !343, file: !354, discriminator: 0)
!363 = !DILocalVariable(name: "self", arg: 1, scope: !364, file: !365, line: 1267, type: !9)
!364 = !DILexicalBlockFile(scope: !366, file: !365, discriminator: 0)
!365 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!366 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !368, file: !367, line: 2169, type: !370, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !373)
!367 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!368 = !DINamespace(name: "{impl#11}", scope: !369)
!369 = !DINamespace(name: "num", scope: !36)
!370 = !DISubroutineType(types: !371)
!371 = !{!372, !9}
!372 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!373 = !{!363}
!374 = !DILocation(line: 1267, column: 5, scope: !364, inlinedAt: !375)
!375 = !DILocation(line: 82, column: 41, scope: !352, inlinedAt: !361)
!376 = !DILocalVariable(name: "self", arg: 1, scope: !377, file: !365, line: 1267, type: !9)
!377 = !DILexicalBlockFile(scope: !378, file: !365, discriminator: 0)
!378 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !368, file: !367, line: 106, type: !379, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !382)
!379 = !DISubroutineType(types: !380)
!380 = !{!381, !9}
!381 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!382 = !{!376}
!383 = !DILocation(line: 1267, column: 5, scope: !377, inlinedAt: !384)
!384 = !DILocation(line: 2170, column: 18, scope: !366, inlinedAt: !375)
!385 = !DILocation(line: 329, column: 9, scope: !277)
!386 = !DILocation(line: 240, column: 24, scope: !301, inlinedAt: !328)
!387 = !DILocalVariable(name: "self", arg: 1, scope: !388, file: !389, line: 325, type: !390)
!388 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !396)
!389 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!390 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !290, file: !2, size: 64, align: 64, elements: !391, templateParams: !298, identifier: "90e58bc23055dca9c3925004006e86")
!391 = !{!392}
!392 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !390, file: !2, baseType: !139, size: 64, align: 64)
!393 = !DISubroutineType(types: !394)
!394 = !{!272, !390}
!395 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!396 = !{!387}
!397 = !DILocation(line: 325, column: 25, scope: !388, inlinedAt: !398)
!398 = !DILocation(line: 582, column: 32, scope: !399, inlinedAt: !405)
!399 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h1574a357e2423952E", scope: !289, file: !389, line: 581, type: !400, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !402, retainedNodes: !403)
!400 = !DISubroutineType(types: !401)
!401 = !{!272, !289}
!402 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h1574a357e2423952E", scope: !289, file: !389, line: 581, type: !400, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!403 = !{!404}
!404 = !DILocalVariable(name: "self", arg: 1, scope: !399, file: !389, line: 581, type: !289)
!405 = !DILocation(line: 331, column: 24, scope: !288)
!406 = !DILocation(line: 120, column: 18, scope: !331, inlinedAt: !339)
!407 = !DILocation(line: 241, column: 9, scope: !301, inlinedAt: !328)
!408 = !{i64 1, i64 -9223372036854775807}
!409 = !DILocation(line: 330, column: 11, scope: !277)
!410 = !DILocation(line: 330, column: 5, scope: !277)
!411 = !DILocation(line: 331, column: 12, scope: !277)
!412 = !DILocation(line: 331, column: 12, scope: !288)
!413 = !DILocation(line: 581, column: 29, scope: !399, inlinedAt: !405)
!414 = !DILocalVariable(name: "self", arg: 1, scope: !415, file: !389, line: 561, type: !289)
!415 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h0ad8c5ce401a9ab6E", scope: !289, file: !389, line: 561, type: !416, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !418, retainedNodes: !419)
!416 = !DISubroutineType(types: !417)
!417 = !{!390, !289}
!418 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h0ad8c5ce401a9ab6E", scope: !289, file: !389, line: 561, type: !416, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!419 = !{!414}
!420 = !DILocation(line: 561, column: 34, scope: !415, inlinedAt: !421)
!421 = !DILocation(line: 582, column: 14, scope: !399, inlinedAt: !405)
!422 = !DILocalVariable(name: "self", arg: 1, scope: !423, file: !389, line: 325, type: !289)
!423 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h937281a8d3375b78E", scope: !289, file: !389, line: 325, type: !424, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !430, retainedNodes: !431)
!424 = !DISubroutineType(types: !425)
!425 = !{!426, !289}
!426 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !427, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!427 = !{!428, !429}
!428 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !426, file: !2, baseType: !296, size: 64, align: 64)
!429 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !426, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!430 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h937281a8d3375b78E", scope: !289, file: !389, line: 325, type: !424, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!431 = !{!422}
!432 = !DILocation(line: 325, column: 25, scope: !423, inlinedAt: !433)
!433 = !DILocation(line: 563, column: 46, scope: !415, inlinedAt: !421)
!434 = !DILocation(line: 326, column: 9, scope: !423, inlinedAt: !433)
!435 = !DILocalVariable(name: "self", arg: 1, scope: !436, file: !437, line: 2015, type: !426)
!436 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hee0fa79192e9b691E", scope: !438, file: !437, line: 2015, type: !440, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !442)
!437 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!438 = !DINamespace(name: "{impl#1}", scope: !439)
!439 = !DINamespace(name: "mut_ptr", scope: !35)
!440 = !DISubroutineType(types: !441)
!441 = !{!272, !426}
!442 = !{!435}
!443 = !DILocation(line: 2015, column: 29, scope: !436, inlinedAt: !444)
!444 = !DILocation(line: 563, column: 55, scope: !415, inlinedAt: !421)
!445 = !DILocation(line: 2016, column: 9, scope: !436, inlinedAt: !444)
!446 = !DILocalVariable(name: "ptr", arg: 1, scope: !447, file: !389, line: 197, type: !272)
!447 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !450, retainedNodes: !451)
!448 = !DISubroutineType(types: !449)
!449 = !{!390, !272}
!450 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!451 = !{!446}
!452 = !DILocation(line: 197, column: 39, scope: !447, inlinedAt: !453)
!453 = !DILocation(line: 563, column: 18, scope: !415, inlinedAt: !421)
!454 = !DILocalVariable(name: "ptr", arg: 1, scope: !455, file: !389, line: 200, type: !272)
!455 = !DILexicalBlockFile(scope: !456, file: !389, discriminator: 0)
!456 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !457, file: !354, line: 2507, type: !459, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !461)
!457 = !DINamespace(name: "new_unchecked", scope: !458)
!458 = !DINamespace(name: "{impl#3}", scope: !290)
!459 = !DISubroutineType(types: !460)
!460 = !{null, !272}
!461 = !{!454}
!462 = !DILocation(line: 200, column: 13, scope: !455, inlinedAt: !463)
!463 = !DILocation(line: 2519, column: 13, scope: !464, inlinedAt: !453)
!464 = !DILexicalBlockFile(scope: !447, file: !354, discriminator: 0)
!465 = !DILocalVariable(name: "self", arg: 1, scope: !466, file: !437, line: 34, type: !272)
!466 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !470)
!467 = !DINamespace(name: "{impl#0}", scope: !439)
!468 = !DISubroutineType(types: !469)
!469 = !{!372, !272}
!470 = !{!465}
!471 = !DILocation(line: 34, column: 26, scope: !466, inlinedAt: !472)
!472 = !DILocation(line: 200, column: 138, scope: !455, inlinedAt: !463)
!473 = !DILocation(line: 201, column: 13, scope: !447, inlinedAt: !453)
!474 = !DILocation(line: 326, column: 9, scope: !388, inlinedAt: !398)
!475 = !DILocation(line: 334, column: 2, scope: !266)
!476 = !DILocation(line: 332, column: 19, scope: !277)
!477 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hb2e3850c33890593E", scope: !324, file: !267, line: 176, type: !478, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !480, retainedNodes: !481)
!478 = !DISubroutineType(types: !479)
!479 = !{!305, !323, !278, !372}
!480 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hb2e3850c33890593E", scope: !324, file: !267, line: 176, type: !478, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!481 = !{!482, !483, !484, !485, !487, !489, !491, !511}
!482 = !DILocalVariable(name: "self", arg: 1, scope: !477, file: !267, line: 176, type: !323)
!483 = !DILocalVariable(name: "layout", arg: 2, scope: !477, file: !267, line: 176, type: !278)
!484 = !DILocalVariable(name: "zeroed", arg: 3, scope: !477, file: !267, line: 176, type: !372)
!485 = !DILocalVariable(name: "size", scope: !486, file: !267, line: 180, type: !9, align: 8)
!486 = distinct !DILexicalBlock(scope: !477, file: !267, line: 180, column: 13)
!487 = !DILocalVariable(name: "raw_ptr", scope: !488, file: !267, line: 181, type: !272, align: 8)
!488 = distinct !DILexicalBlock(scope: !486, file: !267, line: 181, column: 17)
!489 = !DILocalVariable(name: "ptr", scope: !490, file: !267, line: 182, type: !390, align: 8)
!490 = distinct !DILexicalBlock(scope: !488, file: !267, line: 182, column: 17)
!491 = !DILocalVariable(name: "residual", scope: !492, file: !267, line: 182, type: !493, align: 1)
!492 = distinct !DILexicalBlock(scope: !488, file: !267, line: 182, column: 66)
!493 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !306, file: !2, align: 8, elements: !494, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!494 = !{!495}
!495 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !493, file: !2, align: 8, elements: !496, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!496 = !{!497, !507}
!497 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !495, file: !2, baseType: !498, align: 8)
!498 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !493, file: !2, align: 8, elements: !499, templateParams: !505, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!499 = !{!500}
!500 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !498, file: !2, baseType: !501, align: 8)
!501 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !502, file: !2, align: 8, elements: !503, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!502 = !DINamespace(name: "convert", scope: !36)
!503 = !{!504}
!504 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !501, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!505 = !{!506, !316}
!506 = !DITemplateTypeParameter(name: "T", type: !501)
!507 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !495, file: !2, baseType: !508, align: 8)
!508 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !493, file: !2, align: 8, elements: !509, templateParams: !505, identifier: "2d78e01b790a412d9e5db3ec421de039")
!509 = !{!510}
!510 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !508, file: !2, baseType: !317, align: 8)
!511 = !DILocalVariable(name: "val", scope: !512, file: !267, line: 182, type: !390, align: 8)
!512 = distinct !DILexicalBlock(scope: !488, file: !267, line: 182, column: 27)
!513 = !DILocation(line: 182, column: 66, scope: !492)
!514 = !DILocation(line: 517, column: 57, scope: !515, inlinedAt: !522)
!515 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h223e67eafd3b50c8E", scope: !289, file: !389, line: 517, type: !516, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !518, retainedNodes: !519)
!516 = !DISubroutineType(types: !517)
!517 = !{!289, !390, !9}
!518 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h223e67eafd3b50c8E", scope: !289, file: !389, line: 517, type: !516, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!519 = !{!520, !521}
!520 = !DILocalVariable(name: "data", arg: 1, scope: !515, file: !389, line: 517, type: !390)
!521 = !DILocalVariable(name: "len", scope: !515, file: !389, line: 517, type: !9, align: 8)
!522 = !DILocation(line: 178, column: 21, scope: !477)
!523 = !DILocation(line: 773, column: 56, scope: !524, inlinedAt: !530)
!524 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h334a4995ba06ad8fE", scope: !35, file: !230, line: 773, type: !525, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !527)
!525 = !DISubroutineType(types: !526)
!526 = !{!426, !272, !9}
!527 = !{!528, !529}
!528 = !DILocalVariable(name: "data", arg: 1, scope: !524, file: !230, line: 773, type: !272)
!529 = !DILocalVariable(name: "len", scope: !524, file: !230, line: 773, type: !9, align: 8)
!530 = !DILocation(line: 519, column: 38, scope: !515, inlinedAt: !522)
!531 = !DILocation(line: 130, column: 5, scope: !532, inlinedAt: !541)
!532 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb16c6e98d7a45205E", scope: !534, file: !533, line: 128, type: !535, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !538)
!533 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!534 = !DINamespace(name: "metadata", scope: !35)
!535 = !DISubroutineType(types: !536)
!536 = !{!426, !537, !9}
!537 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!538 = !{!539, !540}
!539 = !DILocalVariable(name: "data_address", arg: 1, scope: !532, file: !533, line: 129, type: !537)
!540 = !DILocalVariable(name: "metadata", scope: !532, file: !533, line: 130, type: !9, align: 8)
!541 = !DILocation(line: 774, column: 5, scope: !524, inlinedAt: !530)
!542 = !DILocation(line: 1536, column: 32, scope: !543, inlinedAt: !548)
!543 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17hadb5c781e840e47aE", scope: !35, file: !230, line: 1536, type: !544, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !546)
!544 = !DISubroutineType(types: !545)
!545 = !{!140, !139}
!546 = !{!547}
!547 = !DILocalVariable(name: "src", scope: !543, file: !230, line: 1536, type: !139, align: 8)
!548 = !DILocation(line: 96, column: 9, scope: !549, inlinedAt: !554)
!549 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h093fa5a18d8ba160E", scope: !268, file: !267, line: 92, type: !550, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !552)
!550 = !DISubroutineType(types: !551)
!551 = !{!272, !278}
!552 = !{!553}
!553 = !DILocalVariable(name: "layout", scope: !549, file: !267, line: 92, type: !278, align: 8)
!554 = !DILocation(line: 181, column: 73, scope: !486)
!555 = !DILocalVariable(name: "err", scope: !556, file: !557, line: 1207, type: !317, align: 1)
!556 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hb1294155dcd6d5deE", scope: !558, file: !557, line: 1207, type: !572, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !582, declaration: !588, retainedNodes: !589)
!557 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!558 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !559, file: !2, size: 64, align: 64, elements: !560, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!559 = !DINamespace(name: "option", scope: !36)
!560 = !{!561}
!561 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !558, file: !2, size: 64, align: 64, elements: !562, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !571)
!562 = !{!563, !567}
!563 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !561, file: !2, baseType: !564, size: 64, align: 64, extraData: i128 0)
!564 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !558, file: !2, size: 64, align: 64, elements: !23, templateParams: !565, identifier: "153bcace1956b6211e8959704a624e41")
!565 = !{!566}
!566 = !DITemplateTypeParameter(name: "T", type: !390)
!567 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !561, file: !2, baseType: !568, size: 64, align: 64)
!568 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !558, file: !2, size: 64, align: 64, elements: !569, templateParams: !565, identifier: "7dd11dd161ed51293720a52a1a2243b")
!569 = !{!570}
!570 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !568, file: !2, baseType: !390, size: 64, align: 64)
!571 = !DIDerivedType(tag: DW_TAG_member, scope: !558, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!572 = !DISubroutineType(types: !573)
!573 = !{!574, !558, !317}
!574 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !306, file: !2, size: 64, align: 64, elements: !575, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!575 = !{!576}
!576 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !574, file: !2, size: 64, align: 64, elements: !577, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !587)
!577 = !{!578, !583}
!578 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !576, file: !2, baseType: !579, size: 64, align: 64)
!579 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !574, file: !2, size: 64, align: 64, elements: !580, templateParams: !582, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!580 = !{!581}
!581 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !579, file: !2, baseType: !390, size: 64, align: 64)
!582 = !{!566, !316}
!583 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !576, file: !2, baseType: !584, size: 64, align: 64, extraData: i128 0)
!584 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !574, file: !2, size: 64, align: 64, elements: !585, templateParams: !582, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!585 = !{!586}
!586 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !584, file: !2, baseType: !317, align: 8)
!587 = !DIDerivedType(tag: DW_TAG_member, scope: !574, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!588 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hb1294155dcd6d5deE", scope: !558, file: !557, line: 1207, type: !572, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !582)
!589 = !{!590, !555, !591}
!590 = !DILocalVariable(name: "self", arg: 1, scope: !556, file: !557, line: 1207, type: !558)
!591 = !DILocalVariable(name: "v", scope: !592, file: !557, line: 1209, type: !390, align: 8)
!592 = distinct !DILexicalBlock(scope: !556, file: !557, line: 1209, column: 13)
!593 = !DILocation(line: 1207, column: 27, scope: !556, inlinedAt: !594)
!594 = !DILocation(line: 182, column: 49, scope: !488)
!595 = !DILocalVariable(name: "e", scope: !596, file: !597, line: 1950, type: !317, align: 1)
!596 = distinct !DILexicalBlock(scope: !598, file: !597, line: 1950, column: 13)
!597 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!598 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17hd397d2fd68f0e5b5E", scope: !599, file: !597, line: 1947, type: !600, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !582, retainedNodes: !619)
!599 = !DINamespace(name: "{impl#26}", scope: !306)
!600 = !DISubroutineType(types: !601)
!601 = !{!602, !574}
!602 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !603, file: !2, size: 64, align: 64, elements: !604, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!603 = !DINamespace(name: "control_flow", scope: !204)
!604 = !{!605}
!605 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !602, file: !2, size: 64, align: 64, elements: !606, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !618)
!606 = !{!607, !614}
!607 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !605, file: !2, baseType: !608, size: 64, align: 64)
!608 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !602, file: !2, size: 64, align: 64, elements: !609, templateParams: !611, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!609 = !{!610}
!610 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !608, file: !2, baseType: !390, size: 64, align: 64)
!611 = !{!612, !613}
!612 = !DITemplateTypeParameter(name: "B", type: !493)
!613 = !DITemplateTypeParameter(name: "C", type: !390)
!614 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !605, file: !2, baseType: !615, size: 64, align: 64, extraData: i128 0)
!615 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !602, file: !2, size: 64, align: 64, elements: !616, templateParams: !611, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!616 = !{!617}
!617 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !615, file: !2, baseType: !493, align: 8)
!618 = !DIDerivedType(tag: DW_TAG_member, scope: !602, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!619 = !{!620, !621, !595}
!620 = !DILocalVariable(name: "self", arg: 1, scope: !598, file: !597, line: 1947, type: !574)
!621 = !DILocalVariable(name: "v", scope: !622, file: !597, line: 1949, type: !390, align: 8)
!622 = distinct !DILexicalBlock(scope: !598, file: !597, line: 1949, column: 13)
!623 = !DILocation(line: 1950, column: 17, scope: !596, inlinedAt: !624)
!624 = !DILocation(line: 182, column: 27, scope: !488)
!625 = !DILocalVariable(name: "residual", scope: !626, file: !597, line: 1959, type: !493, align: 1)
!626 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17hbacc26932f482078E", scope: !627, file: !597, line: 1959, type: !628, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !645, retainedNodes: !642)
!627 = !DINamespace(name: "{impl#27}", scope: !306)
!628 = !DISubroutineType(types: !629)
!629 = !{!305, !493, !630}
!630 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !631, size: 64, align: 64, dwarfAddressSpace: 0)
!631 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !632, file: !2, size: 192, align: 64, elements: !634, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!632 = !DINamespace(name: "location", scope: !633)
!633 = !DINamespace(name: "panic", scope: !36)
!634 = !{!635, !640, !641}
!635 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !631, file: !2, baseType: !636, size: 128, align: 64)
!636 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !637, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!637 = !{!638, !639}
!638 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !636, file: !2, baseType: !296, size: 64, align: 64)
!639 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !636, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!640 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !631, file: !2, baseType: !381, size: 32, align: 32, offset: 128)
!641 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !631, file: !2, baseType: !381, size: 32, align: 32, offset: 160)
!642 = !{!625, !643}
!643 = !DILocalVariable(name: "e", scope: !644, file: !597, line: 1961, type: !317, align: 1)
!644 = distinct !DILexicalBlock(scope: !626, file: !597, line: 1961, column: 13)
!645 = !{!315, !316, !646}
!646 = !DITemplateTypeParameter(name: "F", type: !317)
!647 = !DILocation(line: 1959, column: 22, scope: !626, inlinedAt: !648)
!648 = !DILocation(line: 182, column: 27, scope: !492)
!649 = !DILocation(line: 1961, column: 17, scope: !644, inlinedAt: !648)
!650 = !DILocalVariable(name: "t", scope: !651, file: !652, line: 725, type: !317, align: 1)
!651 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h9d3af8a5d2c7ba72E", scope: !653, file: !652, line: 725, type: !654, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !657, retainedNodes: !656)
!652 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!653 = !DINamespace(name: "{impl#4}", scope: !502)
!654 = !DISubroutineType(types: !655)
!655 = !{null, !317}
!656 = !{!650}
!657 = !{!658}
!658 = !DITemplateTypeParameter(name: "T", type: !317)
!659 = !DILocation(line: 725, column: 13, scope: !651, inlinedAt: !660)
!660 = !DILocation(line: 1961, column: 27, scope: !644, inlinedAt: !648)
!661 = !DILocation(line: 176, column: 19, scope: !477)
!662 = !DILocation(line: 176, column: 26, scope: !477)
!663 = !DILocalVariable(name: "self", arg: 1, scope: !664, file: !332, line: 128, type: !670)
!664 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !668, retainedNodes: !669)
!665 = !DISubroutineType(types: !666)
!666 = !{!9, !667}
!667 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !278, size: 64, align: 64, dwarfAddressSpace: 0)
!668 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!669 = !{!663}
!670 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !278, size: 64, align: 64, dwarfAddressSpace: 0)
!671 = !DILocation(line: 128, column: 23, scope: !664, inlinedAt: !672)
!672 = !DILocation(line: 177, column: 22, scope: !477)
!673 = !DILocalVariable(name: "self", arg: 1, scope: !674, file: !332, line: 214, type: !670)
!674 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h9a2243bee95e53a7E", scope: !278, file: !332, line: 214, type: !675, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !677, retainedNodes: !678)
!675 = !DISubroutineType(types: !676)
!676 = !{!390, !667}
!677 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h9a2243bee95e53a7E", scope: !278, file: !332, line: 214, type: !675, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!678 = !{!673}
!679 = !DILocation(line: 214, column: 27, scope: !674, inlinedAt: !680)
!680 = !DILocation(line: 178, column: 58, scope: !477)
!681 = !DILocalVariable(name: "self", arg: 1, scope: !682, file: !332, line: 139, type: !670)
!682 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8dcffd8b6ab0c43eE", scope: !278, file: !332, line: 139, type: !665, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !683, retainedNodes: !684)
!683 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8dcffd8b6ab0c43eE", scope: !278, file: !332, line: 139, type: !665, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!684 = !{!681}
!685 = !DILocation(line: 139, column: 24, scope: !682, inlinedAt: !686)
!686 = !DILocation(line: 216, column: 76, scope: !674, inlinedAt: !680)
!687 = !DILocation(line: 176, column: 42, scope: !477)
!688 = !DILocation(line: 517, column: 39, scope: !515, inlinedAt: !522)
!689 = !DILocalVariable(name: "self", arg: 1, scope: !690, file: !389, line: 325, type: !390)
!690 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !691)
!691 = !{!689}
!692 = !DILocation(line: 325, column: 25, scope: !690, inlinedAt: !693)
!693 = !DILocation(line: 519, column: 75, scope: !515, inlinedAt: !522)
!694 = !DILocation(line: 181, column: 21, scope: !488)
!695 = !DILocation(line: 1947, column: 15, scope: !598, inlinedAt: !624)
!696 = !DILocation(line: 1207, column: 21, scope: !556, inlinedAt: !594)
!697 = !DILocation(line: 129, column: 9, scope: !664, inlinedAt: !672)
!698 = !DILocation(line: 180, column: 13, scope: !486)
!699 = !DILocalVariable(name: "len", arg: 2, scope: !700, file: !389, line: 517, type: !9)
!700 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h223e67eafd3b50c8E", scope: !289, file: !389, line: 517, type: !516, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !518, retainedNodes: !701)
!701 = !{!702, !699}
!702 = !DILocalVariable(name: "data", arg: 1, scope: !700, file: !389, line: 517, type: !390)
!703 = !DILocation(line: 517, column: 57, scope: !700, inlinedAt: !704)
!704 = !DILocation(line: 183, column: 20, scope: !490)
!705 = !DILocalVariable(name: "len", arg: 2, scope: !706, file: !230, line: 773, type: !9)
!706 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h334a4995ba06ad8fE", scope: !35, file: !230, line: 773, type: !525, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !707)
!707 = !{!708, !705}
!708 = !DILocalVariable(name: "data", arg: 1, scope: !706, file: !230, line: 773, type: !272)
!709 = !DILocation(line: 773, column: 56, scope: !706, inlinedAt: !710)
!710 = !DILocation(line: 519, column: 38, scope: !700, inlinedAt: !704)
!711 = !DILocalVariable(name: "metadata", arg: 2, scope: !712, file: !533, line: 130, type: !9)
!712 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hb16c6e98d7a45205E", scope: !534, file: !533, line: 128, type: !535, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !713)
!713 = !{!714, !711}
!714 = !DILocalVariable(name: "data_address", arg: 1, scope: !712, file: !533, line: 129, type: !537)
!715 = !DILocation(line: 130, column: 5, scope: !712, inlinedAt: !716)
!716 = !DILocation(line: 774, column: 5, scope: !706, inlinedAt: !710)
!717 = !DILocation(line: 177, column: 9, scope: !477)
!718 = !DILocation(line: 140, column: 9, scope: !682, inlinedAt: !686)
!719 = !DILocalVariable(name: "self", arg: 1, scope: !720, file: !344, line: 95, type: !284)
!720 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc163ecd7e6f9dda8E", scope: !284, file: !344, line: 95, type: !721, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !723, retainedNodes: !724)
!721 = !DISubroutineType(types: !722)
!722 = !{!9, !284}
!723 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc163ecd7e6f9dda8E", scope: !284, file: !344, line: 95, type: !721, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!724 = !{!719}
!725 = !DILocation(line: 95, column: 27, scope: !720, inlinedAt: !726)
!726 = !DILocation(line: 140, column: 20, scope: !682, inlinedAt: !686)
!727 = !DILocation(line: 96, column: 9, scope: !720, inlinedAt: !726)
!728 = !DILocalVariable(name: "addr", arg: 1, scope: !729, file: !230, line: 600, type: !9)
!729 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h096807afc3a1e2a2E", scope: !35, file: !230, line: 600, type: !730, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !732)
!730 = !DISubroutineType(types: !731)
!731 = !{!272, !9}
!732 = !{!728}
!733 = !DILocation(line: 600, column: 29, scope: !729, inlinedAt: !734)
!734 = !DILocation(line: 216, column: 41, scope: !674, inlinedAt: !680)
!735 = !DILocation(line: 606, column: 14, scope: !729, inlinedAt: !734)
!736 = !DILocalVariable(name: "ptr", arg: 1, scope: !737, file: !389, line: 197, type: !272)
!737 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !450, retainedNodes: !738)
!738 = !{!736}
!739 = !DILocation(line: 197, column: 39, scope: !737, inlinedAt: !740)
!740 = !DILocation(line: 216, column: 18, scope: !674, inlinedAt: !680)
!741 = !DILocalVariable(name: "ptr", arg: 1, scope: !742, file: !389, line: 200, type: !272)
!742 = !DILexicalBlockFile(scope: !743, file: !389, discriminator: 0)
!743 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !457, file: !354, line: 2507, type: !459, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !744)
!744 = !{!741}
!745 = !DILocation(line: 200, column: 13, scope: !742, inlinedAt: !746)
!746 = !DILocation(line: 2519, column: 13, scope: !747, inlinedAt: !740)
!747 = !DILexicalBlockFile(scope: !737, file: !354, discriminator: 0)
!748 = !DILocalVariable(name: "self", arg: 1, scope: !749, file: !437, line: 34, type: !272)
!749 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !750)
!750 = !{!748}
!751 = !DILocation(line: 34, column: 26, scope: !749, inlinedAt: !752)
!752 = !DILocation(line: 200, column: 138, scope: !742, inlinedAt: !746)
!753 = !DILocation(line: 201, column: 13, scope: !737, inlinedAt: !740)
!754 = !DILocation(line: 326, column: 9, scope: !690, inlinedAt: !693)
!755 = !DILocation(line: 773, column: 42, scope: !524, inlinedAt: !530)
!756 = !DILocalVariable(name: "self", arg: 1, scope: !757, file: !437, line: 58, type: !272)
!757 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h10254173e329ef24E", scope: !467, file: !437, line: 58, type: !758, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !761, retainedNodes: !760)
!758 = !DISubroutineType(types: !759)
!759 = !{!537, !272}
!760 = !{!756}
!761 = !{!299, !762}
!762 = !DITemplateTypeParameter(name: "U", type: !7)
!763 = !DILocation(line: 58, column: 26, scope: !757, inlinedAt: !764)
!764 = !DILocation(line: 774, column: 29, scope: !524, inlinedAt: !530)
!765 = !DILocation(line: 59, column: 9, scope: !757, inlinedAt: !764)
!766 = !DILocation(line: 129, column: 5, scope: !532, inlinedAt: !541)
!767 = !DILocation(line: 135, column: 36, scope: !532, inlinedAt: !541)
!768 = !DILocation(line: 135, column: 14, scope: !532, inlinedAt: !541)
!769 = !DILocalVariable(name: "ptr", arg: 1, scope: !770, file: !389, line: 197, type: !426)
!770 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h627b5acbda79add8E", scope: !289, file: !389, line: 197, type: !771, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !773, retainedNodes: !774)
!771 = !DISubroutineType(types: !772)
!772 = !{!289, !426}
!773 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h627b5acbda79add8E", scope: !289, file: !389, line: 197, type: !771, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!774 = !{!769}
!775 = !DILocation(line: 197, column: 39, scope: !770, inlinedAt: !776)
!776 = !DILocation(line: 519, column: 18, scope: !515, inlinedAt: !522)
!777 = !DILocalVariable(name: "ptr", arg: 1, scope: !778, file: !389, line: 200, type: !426)
!778 = !DILexicalBlockFile(scope: !779, file: !389, discriminator: 0)
!779 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h4a51a2c86123183cE", scope: !457, file: !354, line: 2507, type: !780, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !782)
!780 = !DISubroutineType(types: !781)
!781 = !{null, !426}
!782 = !{!777}
!783 = !DILocation(line: 200, column: 13, scope: !778, inlinedAt: !784)
!784 = !DILocation(line: 2519, column: 13, scope: !785, inlinedAt: !776)
!785 = !DILexicalBlockFile(scope: !770, file: !354, discriminator: 0)
!786 = !DILocalVariable(name: "self", arg: 1, scope: !787, file: !437, line: 34, type: !426)
!787 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h170b7ef591ef3938E", scope: !467, file: !437, line: 34, type: !788, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !790)
!788 = !DISubroutineType(types: !789)
!789 = !{!372, !426}
!790 = !{!786}
!791 = !DILocation(line: 34, column: 26, scope: !787, inlinedAt: !792)
!792 = !DILocation(line: 200, column: 138, scope: !778, inlinedAt: !784)
!793 = !DILocation(line: 201, column: 13, scope: !770, inlinedAt: !776)
!794 = !DILocation(line: 178, column: 18, scope: !477)
!795 = !DILocation(line: 178, column: 72, scope: !477)
!796 = !DILocation(line: 181, column: 34, scope: !486)
!797 = !DILocation(line: 186, column: 6, scope: !477)
!798 = !DILocation(line: 181, column: 79, scope: !486)
!799 = !DILocation(line: 92, column: 21, scope: !549, inlinedAt: !554)
!800 = !DILocalVariable(name: "self", scope: !801, file: !332, line: 128, type: !670, align: 8)
!801 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !668, retainedNodes: !802)
!802 = !{!800}
!803 = !DILocation(line: 128, column: 23, scope: !801, inlinedAt: !804)
!804 = !DILocation(line: 98, column: 29, scope: !549, inlinedAt: !554)
!805 = !DILocalVariable(name: "self", scope: !806, file: !332, line: 139, type: !670, align: 8)
!806 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8dcffd8b6ab0c43eE", scope: !278, file: !332, line: 139, type: !665, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !683, retainedNodes: !807)
!807 = !{!805}
!808 = !DILocation(line: 139, column: 24, scope: !806, inlinedAt: !809)
!809 = !DILocation(line: 98, column: 44, scope: !549, inlinedAt: !554)
!810 = !DILocalVariable(name: "self", arg: 1, scope: !811, file: !344, line: 95, type: !284)
!811 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc163ecd7e6f9dda8E", scope: !284, file: !344, line: 95, type: !721, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !723, retainedNodes: !812)
!812 = !{!810}
!813 = !DILocation(line: 95, column: 27, scope: !811, inlinedAt: !814)
!814 = !DILocation(line: 140, column: 20, scope: !806, inlinedAt: !809)
!815 = !DILocation(line: 1543, column: 9, scope: !543, inlinedAt: !548)
!816 = !DILocation(line: 96, column: 9, scope: !811, inlinedAt: !814)
!817 = !DILocation(line: 98, column: 9, scope: !549, inlinedAt: !554)
!818 = !DILocation(line: 181, column: 31, scope: !486)
!819 = !DILocation(line: 181, column: 56, scope: !486)
!820 = !DILocalVariable(name: "layout", scope: !821, file: !267, line: 169, type: !278, align: 8)
!821 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h9c0ccabcaa54f5e1E", scope: !268, file: !267, line: 169, type: !550, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !822)
!822 = !{!820}
!823 = !DILocation(line: 169, column: 28, scope: !821, inlinedAt: !824)
!824 = !DILocation(line: 181, column: 43, scope: !486)
!825 = !DILocalVariable(name: "self", scope: !826, file: !332, line: 128, type: !670, align: 8)
!826 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !668, retainedNodes: !827)
!827 = !{!825}
!828 = !DILocation(line: 128, column: 23, scope: !826, inlinedAt: !829)
!829 = !DILocation(line: 170, column: 41, scope: !821, inlinedAt: !824)
!830 = !DILocalVariable(name: "self", scope: !831, file: !332, line: 139, type: !670, align: 8)
!831 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8dcffd8b6ab0c43eE", scope: !278, file: !332, line: 139, type: !665, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !683, retainedNodes: !832)
!832 = !{!830}
!833 = !DILocation(line: 139, column: 24, scope: !831, inlinedAt: !834)
!834 = !DILocation(line: 170, column: 56, scope: !821, inlinedAt: !824)
!835 = !DILocalVariable(name: "self", arg: 1, scope: !836, file: !344, line: 95, type: !284)
!836 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc163ecd7e6f9dda8E", scope: !284, file: !344, line: 95, type: !721, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !723, retainedNodes: !837)
!837 = !{!835}
!838 = !DILocation(line: 95, column: 27, scope: !836, inlinedAt: !839)
!839 = !DILocation(line: 140, column: 20, scope: !831, inlinedAt: !834)
!840 = !DILocation(line: 96, column: 9, scope: !836, inlinedAt: !839)
!841 = !DILocation(line: 170, column: 14, scope: !821, inlinedAt: !824)
!842 = !DILocation(line: 182, column: 40, scope: !488)
!843 = !DILocalVariable(name: "ptr", arg: 1, scope: !844, file: !389, line: 222, type: !272)
!844 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17ha49cd2b0f13509fdE", scope: !390, file: !389, line: 222, type: !845, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !847, retainedNodes: !848)
!845 = !DISubroutineType(types: !846)
!846 = !{!558, !272}
!847 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17ha49cd2b0f13509fdE", scope: !390, file: !389, line: 222, type: !845, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!848 = !{!843}
!849 = !DILocation(line: 222, column: 22, scope: !844, inlinedAt: !624)
!850 = !DILocalVariable(name: "self", arg: 1, scope: !851, file: !437, line: 34, type: !272)
!851 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !852)
!852 = !{!850}
!853 = !DILocation(line: 34, column: 26, scope: !851, inlinedAt: !854)
!854 = !DILocation(line: 223, column: 17, scope: !844, inlinedAt: !624)
!855 = !DILocalVariable(name: "ptr", arg: 1, scope: !856, file: !437, line: 36, type: !272)
!856 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hac91ce8ca8450e83E", scope: !857, file: !437, line: 36, type: !468, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !858)
!857 = !DINamespace(name: "is_null", scope: !467)
!858 = !{!855}
!859 = !DILocation(line: 36, column: 25, scope: !856, inlinedAt: !860)
!860 = !DILocation(line: 51, column: 18, scope: !851, inlinedAt: !854)
!861 = !DILocalVariable(name: "self", arg: 1, scope: !862, file: !437, line: 210, type: !272)
!862 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17ha2e8cb70ad798bc9E", scope: !467, file: !437, line: 210, type: !863, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !865)
!863 = !DISubroutineType(types: !864)
!864 = !{!9, !272}
!865 = !{!861}
!866 = !DILocation(line: 210, column: 17, scope: !862, inlinedAt: !867)
!867 = !DILocation(line: 37, column: 17, scope: !856, inlinedAt: !860)
!868 = !DILocalVariable(name: "self", arg: 1, scope: !869, file: !437, line: 58, type: !272)
!869 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h10254173e329ef24E", scope: !467, file: !437, line: 58, type: !758, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !761, retainedNodes: !870)
!870 = !{!868}
!871 = !DILocation(line: 58, column: 26, scope: !869, inlinedAt: !872)
!872 = !DILocation(line: 214, column: 38, scope: !862, inlinedAt: !867)
!873 = !DILocalVariable(name: "ptr", arg: 1, scope: !874, file: !389, line: 197, type: !272)
!874 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !450, retainedNodes: !875)
!875 = !{!873}
!876 = !DILocation(line: 197, column: 39, scope: !874, inlinedAt: !877)
!877 = !DILocation(line: 225, column: 27, scope: !844, inlinedAt: !624)
!878 = !DILocalVariable(name: "ptr", arg: 1, scope: !879, file: !389, line: 200, type: !272)
!879 = !DILexicalBlockFile(scope: !880, file: !389, discriminator: 0)
!880 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !457, file: !354, line: 2507, type: !459, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !881)
!881 = !{!878}
!882 = !DILocation(line: 200, column: 13, scope: !879, inlinedAt: !883)
!883 = !DILocation(line: 2519, column: 13, scope: !884, inlinedAt: !877)
!884 = !DILexicalBlockFile(scope: !874, file: !354, discriminator: 0)
!885 = !DILocalVariable(name: "self", arg: 1, scope: !886, file: !437, line: 34, type: !272)
!886 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !887)
!887 = !{!885}
!888 = !DILocation(line: 34, column: 26, scope: !886, inlinedAt: !889)
!889 = !DILocation(line: 200, column: 138, scope: !879, inlinedAt: !883)
!890 = !DILocation(line: 214, column: 18, scope: !862, inlinedAt: !867)
!891 = !DILocation(line: 37, column: 13, scope: !856, inlinedAt: !860)
!892 = !DILocation(line: 223, column: 12, scope: !844, inlinedAt: !624)
!893 = !DILocation(line: 227, column: 13, scope: !844, inlinedAt: !624)
!894 = !DILocation(line: 223, column: 9, scope: !844, inlinedAt: !624)
!895 = !DILocation(line: 201, column: 13, scope: !874, inlinedAt: !877)
!896 = !DILocation(line: 225, column: 13, scope: !844, inlinedAt: !624)
!897 = !DILocation(line: 1208, column: 15, scope: !556, inlinedAt: !594)
!898 = !DILocation(line: 1208, column: 9, scope: !556, inlinedAt: !594)
!899 = !DILocation(line: 1210, column: 21, scope: !556, inlinedAt: !594)
!900 = !DILocation(line: 1210, column: 28, scope: !556, inlinedAt: !594)
!901 = !DILocation(line: 1209, column: 18, scope: !556, inlinedAt: !594)
!902 = !DILocation(line: 1209, column: 18, scope: !592, inlinedAt: !594)
!903 = !DILocation(line: 1209, column: 24, scope: !592, inlinedAt: !594)
!904 = !DILocation(line: 1209, column: 28, scope: !556, inlinedAt: !594)
!905 = !DILocation(line: 1948, column: 15, scope: !598, inlinedAt: !624)
!906 = !DILocation(line: 1948, column: 9, scope: !598, inlinedAt: !624)
!907 = !DILocation(line: 1949, column: 16, scope: !598, inlinedAt: !624)
!908 = !DILocation(line: 1949, column: 16, scope: !622, inlinedAt: !624)
!909 = !DILocation(line: 1949, column: 22, scope: !622, inlinedAt: !624)
!910 = !DILocation(line: 1949, column: 45, scope: !598, inlinedAt: !624)
!911 = !DILocation(line: 1950, column: 23, scope: !596, inlinedAt: !624)
!912 = !DILocation(line: 1950, column: 48, scope: !598, inlinedAt: !624)
!913 = !DILocation(line: 182, column: 21, scope: !490)
!914 = !DILocation(line: 182, column: 27, scope: !512)
!915 = !DILocation(line: 517, column: 39, scope: !700, inlinedAt: !704)
!916 = !DILocalVariable(name: "self", arg: 1, scope: !917, file: !389, line: 325, type: !390)
!917 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !918)
!918 = !{!916}
!919 = !DILocation(line: 325, column: 25, scope: !917, inlinedAt: !920)
!920 = !DILocation(line: 519, column: 75, scope: !700, inlinedAt: !704)
!921 = !DILocation(line: 326, column: 9, scope: !917, inlinedAt: !920)
!922 = !DILocation(line: 773, column: 42, scope: !706, inlinedAt: !710)
!923 = !DILocalVariable(name: "self", arg: 1, scope: !924, file: !437, line: 58, type: !272)
!924 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h10254173e329ef24E", scope: !467, file: !437, line: 58, type: !758, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !761, retainedNodes: !925)
!925 = !{!923}
!926 = !DILocation(line: 58, column: 26, scope: !924, inlinedAt: !927)
!927 = !DILocation(line: 774, column: 29, scope: !706, inlinedAt: !710)
!928 = !DILocation(line: 59, column: 9, scope: !924, inlinedAt: !927)
!929 = !DILocation(line: 129, column: 5, scope: !712, inlinedAt: !716)
!930 = !DILocation(line: 135, column: 36, scope: !712, inlinedAt: !716)
!931 = !DILocation(line: 135, column: 14, scope: !712, inlinedAt: !716)
!932 = !DILocalVariable(name: "ptr", arg: 1, scope: !933, file: !389, line: 197, type: !426)
!933 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h627b5acbda79add8E", scope: !289, file: !389, line: 197, type: !771, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !773, retainedNodes: !934)
!934 = !{!932}
!935 = !DILocation(line: 197, column: 39, scope: !933, inlinedAt: !936)
!936 = !DILocation(line: 519, column: 18, scope: !700, inlinedAt: !704)
!937 = !DILocalVariable(name: "ptr", arg: 1, scope: !938, file: !389, line: 200, type: !426)
!938 = !DILexicalBlockFile(scope: !939, file: !389, discriminator: 0)
!939 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h4a51a2c86123183cE", scope: !457, file: !354, line: 2507, type: !780, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !940)
!940 = !{!937}
!941 = !DILocation(line: 200, column: 13, scope: !938, inlinedAt: !942)
!942 = !DILocation(line: 2519, column: 13, scope: !943, inlinedAt: !936)
!943 = !DILexicalBlockFile(scope: !933, file: !354, discriminator: 0)
!944 = !DILocalVariable(name: "self", arg: 1, scope: !945, file: !437, line: 34, type: !426)
!945 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h170b7ef591ef3938E", scope: !467, file: !437, line: 34, type: !788, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !946)
!946 = !{!944}
!947 = !DILocation(line: 34, column: 26, scope: !945, inlinedAt: !948)
!948 = !DILocation(line: 200, column: 138, scope: !938, inlinedAt: !942)
!949 = !DILocation(line: 201, column: 13, scope: !933, inlinedAt: !936)
!950 = !DILocation(line: 183, column: 17, scope: !490)
!951 = !DILocation(line: 184, column: 13, scope: !477)
!952 = !DILocation(line: 1961, column: 23, scope: !644, inlinedAt: !648)
!953 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h51b2db4dbb39939eE", scope: !302, file: !267, line: 250, type: !954, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !956)
!954 = !DISubroutineType(types: !955)
!955 = !{null, !323, !390, !278}
!956 = !{!957, !958, !959}
!957 = !DILocalVariable(name: "self", arg: 1, scope: !953, file: !267, line: 250, type: !323)
!958 = !DILocalVariable(name: "ptr", arg: 2, scope: !953, file: !267, line: 250, type: !390)
!959 = !DILocalVariable(name: "layout", arg: 3, scope: !953, file: !267, line: 250, type: !278)
!960 = !DILocation(line: 250, column: 26, scope: !953)
!961 = !DILocation(line: 250, column: 33, scope: !953)
!962 = !DILocalVariable(name: "self", arg: 1, scope: !963, file: !389, line: 325, type: !390)
!963 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !964)
!964 = !{!962}
!965 = !DILocation(line: 325, column: 25, scope: !963, inlinedAt: !966)
!966 = !DILocation(line: 254, column: 34, scope: !953)
!967 = !DILocation(line: 250, column: 51, scope: !953)
!968 = !DILocalVariable(name: "self", arg: 1, scope: !969, file: !332, line: 128, type: !670)
!969 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !668, retainedNodes: !970)
!970 = !{!968}
!971 = !DILocation(line: 128, column: 23, scope: !969, inlinedAt: !972)
!972 = !DILocation(line: 251, column: 19, scope: !953)
!973 = !DILocation(line: 251, column: 12, scope: !953)
!974 = !DILocation(line: 251, column: 9, scope: !953)
!975 = !DILocation(line: 326, column: 9, scope: !963, inlinedAt: !966)
!976 = !DILocalVariable(name: "ptr", arg: 1, scope: !977, file: !267, line: 116, type: !272)
!977 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h96088d885fe04e2eE", scope: !268, file: !267, line: 116, type: !978, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !980)
!978 = !DISubroutineType(types: !979)
!979 = !{null, !272, !278}
!980 = !{!976, !981}
!981 = !DILocalVariable(name: "layout", scope: !977, file: !267, line: 116, type: !278, align: 8)
!982 = !DILocation(line: 116, column: 23, scope: !977, inlinedAt: !983)
!983 = !DILocation(line: 254, column: 22, scope: !953)
!984 = !DILocation(line: 254, column: 44, scope: !953)
!985 = !DILocation(line: 116, column: 37, scope: !977, inlinedAt: !983)
!986 = !DILocalVariable(name: "self", scope: !987, file: !332, line: 128, type: !670, align: 8)
!987 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !668, retainedNodes: !988)
!988 = !{!986}
!989 = !DILocation(line: 128, column: 23, scope: !987, inlinedAt: !990)
!990 = !DILocation(line: 117, column: 41, scope: !977, inlinedAt: !983)
!991 = !DILocalVariable(name: "self", scope: !992, file: !332, line: 139, type: !670, align: 8)
!992 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h8dcffd8b6ab0c43eE", scope: !278, file: !332, line: 139, type: !665, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !683, retainedNodes: !993)
!993 = !{!991}
!994 = !DILocation(line: 139, column: 24, scope: !992, inlinedAt: !995)
!995 = !DILocation(line: 117, column: 56, scope: !977, inlinedAt: !983)
!996 = !DILocalVariable(name: "self", arg: 1, scope: !997, file: !344, line: 95, type: !284)
!997 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc163ecd7e6f9dda8E", scope: !284, file: !344, line: 95, type: !721, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !723, retainedNodes: !998)
!998 = !{!996}
!999 = !DILocation(line: 95, column: 27, scope: !997, inlinedAt: !1000)
!1000 = !DILocation(line: 140, column: 20, scope: !992, inlinedAt: !995)
!1001 = !DILocation(line: 96, column: 9, scope: !997, inlinedAt: !1000)
!1002 = !DILocation(line: 117, column: 14, scope: !977, inlinedAt: !983)
!1003 = !DILocation(line: 256, column: 6, scope: !953)
!1004 = distinct !DISubprogram(name: "drop<u8, alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h97c084e07fd9c3d8E", scope: !1006, file: !1005, line: 1227, type: !1008, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1024, retainedNodes: !1011)
!1005 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1006 = !DINamespace(name: "{impl#8}", scope: !1007)
!1007 = !DINamespace(name: "boxed", scope: !269)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{null, !1010}
!1010 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<u8, alloc::alloc::Global>", baseType: !234, size: 64, align: 64, dwarfAddressSpace: 0)
!1011 = !{!1012, !1013, !1022}
!1012 = !DILocalVariable(name: "self", arg: 1, scope: !1004, file: !1005, line: 1227, type: !1010)
!1013 = !DILocalVariable(name: "ptr", scope: !1014, file: !1005, line: 1230, type: !1015, align: 8)
!1014 = distinct !DILexicalBlock(scope: !1004, file: !1005, line: 1230, column: 9)
!1015 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1016, file: !2, size: 64, align: 64, elements: !1017, templateParams: !298, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1016 = !DINamespace(name: "unique", scope: !35)
!1017 = !{!1018, !1019}
!1018 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1015, file: !2, baseType: !390, size: 64, align: 64)
!1019 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1015, file: !2, baseType: !1020, align: 8)
!1020 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1021, file: !2, align: 8, elements: !23, templateParams: !298, identifier: "74c925ef05305f202bb19a00dc87a715")
!1021 = !DINamespace(name: "marker", scope: !36)
!1022 = !DILocalVariable(name: "layout", scope: !1023, file: !1005, line: 1233, type: !278, align: 8)
!1023 = distinct !DILexicalBlock(scope: !1014, file: !1005, line: 1233, column: 13)
!1024 = !{!299, !1025}
!1025 = !DITemplateTypeParameter(name: "A", type: !324)
!1026 = !DILocation(line: 1227, column: 13, scope: !1004)
!1027 = !DILocation(line: 1233, column: 17, scope: !1023)
!1028 = !DILocalVariable(name: "self", arg: 1, scope: !1029, file: !332, line: 128, type: !670)
!1029 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h212c517c598eed9bE", scope: !278, file: !332, line: 128, type: !665, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !668, retainedNodes: !1030)
!1030 = !{!1028}
!1031 = !DILocation(line: 128, column: 23, scope: !1029, inlinedAt: !1032)
!1032 = !DILocation(line: 1234, column: 23, scope: !1023)
!1033 = !DILocalVariable(name: "self", arg: 1, scope: !1034, file: !389, line: 325, type: !390)
!1034 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !1035)
!1035 = !{!1033}
!1036 = !DILocation(line: 325, column: 25, scope: !1034, inlinedAt: !1037)
!1037 = !DILocation(line: 142, column: 60, scope: !1038, inlinedAt: !1047)
!1038 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb8fbcd93217e90acE", scope: !1015, file: !1039, line: 139, type: !1040, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1043, declaration: !1042, retainedNodes: !1045)
!1039 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1040 = !DISubroutineType(types: !1041)
!1041 = !{!1015, !1015}
!1042 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb8fbcd93217e90acE", scope: !1015, file: !1039, line: 139, type: !1040, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1043)
!1043 = !{!299, !1044}
!1044 = !DITemplateTypeParameter(name: "U", type: !140)
!1045 = !{!1046}
!1046 = !DILocalVariable(name: "self", scope: !1038, file: !1039, line: 139, type: !1015, align: 8)
!1047 = !DILocation(line: 1235, column: 50, scope: !1023)
!1048 = !DILocalVariable(name: "unique", scope: !1049, file: !389, line: 796, type: !1015, align: 8)
!1049 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h12c5d83dc30aa087E", scope: !1050, file: !389, line: 796, type: !1051, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1053)
!1050 = !DINamespace(name: "{impl#16}", scope: !290)
!1051 = !DISubroutineType(types: !1052)
!1052 = !{!390, !1015}
!1053 = !{!1048}
!1054 = !DILocation(line: 796, column: 13, scope: !1049, inlinedAt: !1055)
!1055 = !DILocation(line: 1235, column: 35, scope: !1023)
!1056 = !DILocalVariable(name: "self", scope: !1057, file: !1039, line: 106, type: !1015, align: 8)
!1057 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hb217b3dc5cf5cbf6E", scope: !1015, file: !1039, line: 106, type: !1058, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !1060, retainedNodes: !1061)
!1058 = !DISubroutineType(types: !1059)
!1059 = !{!272, !1015}
!1060 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hb217b3dc5cf5cbf6E", scope: !1015, file: !1039, line: 106, type: !1058, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!1061 = !{!1056}
!1062 = !DILocation(line: 106, column: 25, scope: !1057, inlinedAt: !1063)
!1063 = !DILocation(line: 799, column: 48, scope: !1049, inlinedAt: !1055)
!1064 = !DILocalVariable(name: "self", arg: 1, scope: !1065, file: !389, line: 325, type: !390)
!1065 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !1066)
!1066 = !{!1064}
!1067 = !DILocation(line: 325, column: 25, scope: !1065, inlinedAt: !1068)
!1068 = !DILocation(line: 107, column: 22, scope: !1057, inlinedAt: !1063)
!1069 = !DILocation(line: 1230, column: 13, scope: !1014)
!1070 = !DILocalVariable(name: "self", scope: !1071, file: !1039, line: 106, type: !1015, align: 8)
!1071 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hb217b3dc5cf5cbf6E", scope: !1015, file: !1039, line: 106, type: !1058, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !1060, retainedNodes: !1072)
!1072 = !{!1070}
!1073 = !DILocation(line: 106, column: 25, scope: !1071, inlinedAt: !1074)
!1074 = !DILocation(line: 1233, column: 52, scope: !1014)
!1075 = !DILocation(line: 139, column: 26, scope: !1038, inlinedAt: !1047)
!1076 = !DILocation(line: 1230, column: 19, scope: !1004)
!1077 = !DILocalVariable(name: "self", arg: 1, scope: !1078, file: !389, line: 325, type: !390)
!1078 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !1079)
!1079 = !{!1077}
!1080 = !DILocation(line: 325, column: 25, scope: !1078, inlinedAt: !1081)
!1081 = !DILocation(line: 107, column: 22, scope: !1071, inlinedAt: !1074)
!1082 = !DILocalVariable(name: "self", arg: 1, scope: !1083, file: !389, line: 448, type: !390)
!1083 = distinct !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hd764dd98954f2c7eE", scope: !390, file: !389, line: 448, type: !1084, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1043, declaration: !1086, retainedNodes: !1087)
!1084 = !DISubroutineType(types: !1085)
!1085 = !{!390, !390}
!1086 = !DISubprogram(name: "cast<u8, u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hd764dd98954f2c7eE", scope: !390, file: !389, line: 448, type: !1084, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1043)
!1087 = !{!1082}
!1088 = !DILocation(line: 448, column: 26, scope: !1083, inlinedAt: !1089)
!1089 = !DILocation(line: 142, column: 53, scope: !1038, inlinedAt: !1047)
!1090 = !DILocalVariable(name: "self", arg: 1, scope: !1091, file: !389, line: 325, type: !390)
!1091 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hdf56a90d6331481dE", scope: !390, file: !389, line: 325, type: !393, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !395, retainedNodes: !1092)
!1092 = !{!1090}
!1093 = !DILocation(line: 325, column: 25, scope: !1091, inlinedAt: !1094)
!1094 = !DILocation(line: 450, column: 46, scope: !1083, inlinedAt: !1089)
!1095 = !DILocation(line: 1233, column: 48, scope: !1014)
!1096 = !DILocalVariable(name: "t", arg: 1, scope: !1097, file: !332, line: 197, type: !139)
!1097 = distinct !DISubprogram(name: "for_value_raw<u8>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f757baab90019c9E", scope: !278, file: !332, line: 197, type: !1098, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !1100, retainedNodes: !1101)
!1098 = !DISubroutineType(types: !1099)
!1099 = !{!278, !139}
!1100 = !DISubprogram(name: "for_value_raw<u8>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f757baab90019c9E", scope: !278, file: !332, line: 197, type: !1098, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!1101 = !{!1096, !1102, !1104}
!1102 = !DILocalVariable(name: "size", scope: !1103, file: !332, line: 199, type: !9, align: 8)
!1103 = distinct !DILexicalBlock(scope: !1097, file: !332, line: 199, column: 9)
!1104 = !DILocalVariable(name: "align", scope: !1103, file: !332, line: 199, type: !9, align: 8)
!1105 = !DILocation(line: 197, column: 50, scope: !1097, inlinedAt: !1106)
!1106 = !DILocation(line: 1233, column: 26, scope: !1014)
!1107 = !DILocalVariable(name: "val", arg: 1, scope: !1108, file: !1109, line: 392, type: !139)
!1108 = distinct !DISubprogram(name: "size_of_val_raw<u8>", linkageName: "_ZN4core3mem15size_of_val_raw17hb1d45dd0addb8e8aE", scope: !1110, file: !1109, line: 392, type: !1111, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1113)
!1109 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!1110 = !DINamespace(name: "mem", scope: !36)
!1111 = !DISubroutineType(types: !1112)
!1112 = !{!9, !139}
!1113 = !{!1107}
!1114 = !DILocation(line: 392, column: 48, scope: !1108, inlinedAt: !1115)
!1115 = !DILocation(line: 199, column: 39, scope: !1097, inlinedAt: !1106)
!1116 = !DILocalVariable(name: "val", arg: 1, scope: !1117, file: !1109, line: 534, type: !139)
!1117 = distinct !DISubprogram(name: "align_of_val_raw<u8>", linkageName: "_ZN4core3mem16align_of_val_raw17h362f7065c1572170E", scope: !1110, file: !1109, line: 534, type: !1111, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1118)
!1118 = !{!1116}
!1119 = !DILocation(line: 534, column: 49, scope: !1117, inlinedAt: !1120)
!1120 = !DILocation(line: 199, column: 64, scope: !1097, inlinedAt: !1106)
!1121 = !DILocation(line: 394, column: 14, scope: !1108, inlinedAt: !1115)
!1122 = !DILocation(line: 536, column: 14, scope: !1117, inlinedAt: !1120)
!1123 = !DILocation(line: 199, column: 38, scope: !1097, inlinedAt: !1106)
!1124 = !DILocation(line: 199, column: 14, scope: !1103, inlinedAt: !1106)
!1125 = !DILocalVariable(name: "size", arg: 1, scope: !1126, file: !332, line: 118, type: !9)
!1126 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4dcab637fc168441E", scope: !278, file: !332, line: 118, type: !333, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !335, retainedNodes: !1127)
!1127 = !{!1125, !1128}
!1128 = !DILocalVariable(name: "align", arg: 2, scope: !1126, file: !332, line: 118, type: !9)
!1129 = !DILocation(line: 118, column: 51, scope: !1126, inlinedAt: !1130)
!1130 = !DILocation(line: 201, column: 18, scope: !1103, inlinedAt: !1106)
!1131 = !DILocation(line: 199, column: 20, scope: !1103, inlinedAt: !1106)
!1132 = !DILocation(line: 118, column: 64, scope: !1126, inlinedAt: !1130)
!1133 = !DILocalVariable(name: "align", arg: 1, scope: !1134, file: !344, line: 77, type: !9)
!1134 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hbb5ed61c3b1fb13cE", scope: !284, file: !344, line: 77, type: !345, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !347, retainedNodes: !1135)
!1135 = !{!1133}
!1136 = !DILocation(line: 77, column: 39, scope: !1134, inlinedAt: !1137)
!1137 = !DILocation(line: 120, column: 40, scope: !1126, inlinedAt: !1130)
!1138 = !DILocalVariable(name: "align", arg: 1, scope: !1139, file: !344, line: 80, type: !9)
!1139 = !DILexicalBlockFile(scope: !1140, file: !344, discriminator: 0)
!1140 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !355, file: !354, line: 2507, type: !357, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1141)
!1141 = !{!1138}
!1142 = !DILocation(line: 80, column: 13, scope: !1139, inlinedAt: !1143)
!1143 = !DILocation(line: 2519, column: 13, scope: !1144, inlinedAt: !1137)
!1144 = !DILexicalBlockFile(scope: !1134, file: !354, discriminator: 0)
!1145 = !DILocalVariable(name: "self", arg: 1, scope: !1146, file: !365, line: 1267, type: !9)
!1146 = !DILexicalBlockFile(scope: !1147, file: !365, discriminator: 0)
!1147 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !368, file: !367, line: 2169, type: !370, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1148)
!1148 = !{!1145}
!1149 = !DILocation(line: 1267, column: 5, scope: !1146, inlinedAt: !1150)
!1150 = !DILocation(line: 82, column: 41, scope: !1139, inlinedAt: !1143)
!1151 = !DILocalVariable(name: "self", arg: 1, scope: !1152, file: !365, line: 1267, type: !9)
!1152 = !DILexicalBlockFile(scope: !1153, file: !365, discriminator: 0)
!1153 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !368, file: !367, line: 106, type: !379, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1154)
!1154 = !{!1151}
!1155 = !DILocation(line: 1267, column: 5, scope: !1152, inlinedAt: !1156)
!1156 = !DILocation(line: 2170, column: 18, scope: !1147, inlinedAt: !1150)
!1157 = !DILocation(line: 120, column: 18, scope: !1126, inlinedAt: !1130)
!1158 = !DILocation(line: 129, column: 9, scope: !1029, inlinedAt: !1032)
!1159 = !DILocation(line: 1234, column: 16, scope: !1023)
!1160 = !DILocation(line: 1234, column: 13, scope: !1023)
!1161 = !DILocation(line: 450, column: 41, scope: !1083, inlinedAt: !1089)
!1162 = !DILocalVariable(name: "ptr", arg: 1, scope: !1163, file: !389, line: 197, type: !272)
!1163 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !450, retainedNodes: !1164)
!1164 = !{!1162}
!1165 = !DILocation(line: 197, column: 39, scope: !1163, inlinedAt: !1166)
!1166 = !DILocation(line: 450, column: 18, scope: !1083, inlinedAt: !1089)
!1167 = !DILocalVariable(name: "ptr", arg: 1, scope: !1168, file: !389, line: 200, type: !272)
!1168 = !DILexicalBlockFile(scope: !1169, file: !389, discriminator: 0)
!1169 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !457, file: !354, line: 2507, type: !459, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1170)
!1170 = !{!1167}
!1171 = !DILocation(line: 200, column: 13, scope: !1168, inlinedAt: !1172)
!1172 = !DILocation(line: 2519, column: 13, scope: !1173, inlinedAt: !1166)
!1173 = !DILexicalBlockFile(scope: !1163, file: !354, discriminator: 0)
!1174 = !DILocalVariable(name: "self", arg: 1, scope: !1175, file: !437, line: 34, type: !272)
!1175 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1176)
!1176 = !{!1174}
!1177 = !DILocation(line: 34, column: 26, scope: !1175, inlinedAt: !1178)
!1178 = !DILocation(line: 200, column: 138, scope: !1168, inlinedAt: !1172)
!1179 = !DILocation(line: 201, column: 13, scope: !1163, inlinedAt: !1166)
!1180 = !DILocation(line: 326, column: 9, scope: !1034, inlinedAt: !1037)
!1181 = !DILocalVariable(name: "ptr", arg: 1, scope: !1182, file: !1039, line: 88, type: !272)
!1182 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7740cbd1d99d98a4E", scope: !1015, file: !1039, line: 88, type: !1183, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !1185, retainedNodes: !1186)
!1183 = !DISubroutineType(types: !1184)
!1184 = !{!1015, !272}
!1185 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h7740cbd1d99d98a4E", scope: !1015, file: !1039, line: 88, type: !1183, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !298)
!1186 = !{!1181}
!1187 = !DILocation(line: 88, column: 39, scope: !1182, inlinedAt: !1188)
!1188 = !DILocation(line: 142, column: 18, scope: !1038, inlinedAt: !1047)
!1189 = !DILocalVariable(name: "ptr", arg: 1, scope: !1190, file: !389, line: 197, type: !272)
!1190 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !450, retainedNodes: !1191)
!1191 = !{!1189}
!1192 = !DILocation(line: 197, column: 39, scope: !1190, inlinedAt: !1193)
!1193 = !DILocation(line: 90, column: 36, scope: !1182, inlinedAt: !1188)
!1194 = !DILocalVariable(name: "ptr", arg: 1, scope: !1195, file: !389, line: 200, type: !272)
!1195 = !DILexicalBlockFile(scope: !1196, file: !389, discriminator: 0)
!1196 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !457, file: !354, line: 2507, type: !459, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1197)
!1197 = !{!1194}
!1198 = !DILocation(line: 200, column: 13, scope: !1195, inlinedAt: !1199)
!1199 = !DILocation(line: 2519, column: 13, scope: !1200, inlinedAt: !1193)
!1200 = !DILexicalBlockFile(scope: !1190, file: !354, discriminator: 0)
!1201 = !DILocalVariable(name: "self", arg: 1, scope: !1202, file: !437, line: 34, type: !272)
!1202 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1203)
!1203 = !{!1201}
!1204 = !DILocation(line: 34, column: 26, scope: !1202, inlinedAt: !1205)
!1205 = !DILocation(line: 200, column: 138, scope: !1195, inlinedAt: !1199)
!1206 = !DILocation(line: 201, column: 13, scope: !1190, inlinedAt: !1193)
!1207 = !DILocation(line: 326, column: 9, scope: !1065, inlinedAt: !1068)
!1208 = !DILocalVariable(name: "ptr", arg: 1, scope: !1209, file: !389, line: 197, type: !272)
!1209 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h881237ba777a823eE", scope: !390, file: !389, line: 197, type: !448, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, declaration: !450, retainedNodes: !1210)
!1210 = !{!1208}
!1211 = !DILocation(line: 197, column: 39, scope: !1209, inlinedAt: !1212)
!1212 = !DILocation(line: 799, column: 18, scope: !1049, inlinedAt: !1055)
!1213 = !DILocalVariable(name: "ptr", arg: 1, scope: !1214, file: !389, line: 200, type: !272)
!1214 = !DILexicalBlockFile(scope: !1215, file: !389, discriminator: 0)
!1215 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h5315a6dcd0c5dac5E", scope: !457, file: !354, line: 2507, type: !459, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1216)
!1216 = !{!1213}
!1217 = !DILocation(line: 200, column: 13, scope: !1214, inlinedAt: !1218)
!1218 = !DILocation(line: 2519, column: 13, scope: !1219, inlinedAt: !1212)
!1219 = !DILexicalBlockFile(scope: !1209, file: !354, discriminator: 0)
!1220 = !DILocalVariable(name: "self", arg: 1, scope: !1221, file: !437, line: 34, type: !272)
!1221 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hde5923e5abdaaa75E", scope: !467, file: !437, line: 34, type: !468, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1222)
!1222 = !{!1220}
!1223 = !DILocation(line: 34, column: 26, scope: !1221, inlinedAt: !1224)
!1224 = !DILocation(line: 200, column: 138, scope: !1214, inlinedAt: !1218)
!1225 = !DILocation(line: 201, column: 13, scope: !1209, inlinedAt: !1212)
!1226 = !DILocation(line: 1235, column: 17, scope: !1023)
!1227 = !DILocation(line: 1238, column: 6, scope: !1004)
!1228 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b69_conjunction_unavailable_control4main17h9ff73fc1cc9851feE", scope: !1230, file: !1229, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1231)
!1229 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "d77e5cfc808467cc981a9dfece85a5f4")
!1230 = !DINamespace(name: "b69_conjunction_unavailable_control", scope: null)
!1231 = !{!1232, !1234}
!1232 = !DILocalVariable(name: "x", scope: !1233, file: !1229, line: 3, type: !234, align: 8)
!1233 = distinct !DILexicalBlock(scope: !1228, file: !1229, line: 3, column: 13)
!1234 = !DILocalVariable(name: "p", scope: !1235, file: !1229, line: 3, type: !272, align: 8)
!1235 = distinct !DILexicalBlock(scope: !1233, file: !1229, line: 3, column: 41)
!1236 = !DILocation(line: 3, column: 17, scope: !1233)
!1237 = !DILocation(line: 3, column: 17, scope: !1228)
!1238 = !DILocation(line: 3, column: 25, scope: !1228)
!1239 = !DILocalVariable(name: "x", arg: 1, scope: !1240, file: !1005, line: 215, type: !140)
!1240 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h9273dd1afc784ffeE", scope: !1241, file: !1005, line: 215, type: !1242, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !298, retainedNodes: !1244)
!1241 = !DINamespace(name: "{impl#0}", scope: !1007)
!1242 = !DISubroutineType(types: !1243)
!1243 = !{!234, !140}
!1244 = !{!1239}
!1245 = !DILocation(line: 215, column: 16, scope: !1240, inlinedAt: !1246)
!1246 = distinct !DILocation(line: 3, column: 25, scope: !1228)
!1247 = !DILocation(line: 217, column: 9, scope: !1240, inlinedAt: !1246)
!1248 = !DILocation(line: 215, column: 5, scope: !1240, inlinedAt: !1246)
!1249 = !DILocation(line: 217, column: 18, scope: !1240, inlinedAt: !1246)
!1250 = !DILocation(line: 3, column: 49, scope: !1233)
!1251 = !DILocation(line: 3, column: 45, scope: !1235)
!1252 = !DILocation(line: 4, column: 10, scope: !1235)
!1253 = !DILocation(line: 4, column: 55, scope: !1228)
!1254 = !{i8 0, i8 2}
!1255 = !DILocation(line: 4, column: 51, scope: !1235)
!1256 = !DILocation(line: 4, column: 30, scope: !1235)
!1257 = !DILocation(line: 4, column: 53, scope: !1235)
!1258 = !DILocation(line: 4, column: 56, scope: !1228)
!1259 = !DILocation(line: 3, column: 1, scope: !1228)
