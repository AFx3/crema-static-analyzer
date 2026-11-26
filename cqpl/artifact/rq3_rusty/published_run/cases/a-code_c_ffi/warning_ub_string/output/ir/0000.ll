; ModuleID = '/tmp/project/target/debug/deps/warning_UB-d0569186cf23b87c.ll'
source_filename = "376vnm3n3b58gg1j"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<bool>" = type {}
%"alloc::alloc::Global" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h32c1a45e3091d712E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h660cc63eb8bb5801E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he93c0a3c327e68d5E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17hf0b68430b35b1e08E(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17ha3b1f546aabf1fcfE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he93c0a3c327e68d5E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hcc2b7109d74564e0E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h660cc63eb8bb5801E"(ptr %_1) unnamed_addr #2 !dbg !200 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !209, metadata !DIExpression()), !dbg !214
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !210, metadata !DIExpression()), !dbg !214
  %0 = load ptr, ptr %_1, align 8, !dbg !214, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h7ecb57183452e7cbE(ptr %0), !dbg !214
  ret i32 %_0, !dbg !214
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h7ecb57183452e7cbE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !215 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !219, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !220, metadata !DIExpression()), !dbg !221
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !221

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !221, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !221
  %4 = load i32, ptr %3, align 8, !dbg !221, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !221
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !221
  resume { ptr, i32 } %6, !dbg !221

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
  ret i32 %_0, !dbg !221
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hf0b68430b35b1e08E(ptr %_1) unnamed_addr #2 !dbg !222 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !224, metadata !DIExpression()), !dbg !228
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !225, metadata !DIExpression()), !dbg !228
  call void %_1(), !dbg !228
  ret void, !dbg !228
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h32c1a45e3091d712E"(ptr align 8 %_1) unnamed_addr #2 !dbg !229 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !234, metadata !DIExpression()), !dbg !237
  ret void, !dbg !237
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hcc2b7109d74564e0E"() unnamed_addr #2 !dbg !238 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !243, metadata !DIExpression()), !dbg !245
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !244, metadata !DIExpression()), !dbg !245
  ret i8 0, !dbg !246
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE(i64 %size, i64 %align) unnamed_addr #2 !dbg !247 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !281
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !307, metadata !DIExpression()), !dbg !281
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !281
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !255, metadata !DIExpression()), !dbg !310
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !311, metadata !DIExpression()), !dbg !319
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !281
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !321
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !318, metadata !DIExpression()), !dbg !322
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !323, metadata !DIExpression()), !dbg !330
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !332, metadata !DIExpression()), !dbg !341
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !344, metadata !DIExpression()), !dbg !355
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !357, metadata !DIExpression()), !dbg !364
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !257, metadata !DIExpression()), !dbg !366
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !308, metadata !DIExpression()), !dbg !367
  call void @llvm.dbg.declare(metadata ptr %self, metadata !368, metadata !DIExpression()), !dbg !378
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !387
  store i64 %size, ptr %0, align 8, !dbg !387
  store i64 %align, ptr %layout, align 8, !dbg !387
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !388
  %2 = load i64, ptr %1, align 8, !dbg !388, !range !389, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !388
  %4 = load i64, ptr %3, align 8, !dbg !388, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !388
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !388
  %6 = load ptr, ptr %_4, align 8, !dbg !390, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !390
  %8 = icmp eq i64 %7, 0, !dbg !390
  %_5 = select i1 %8, i64 1, i64 0, !dbg !390
  %9 = icmp eq i64 %_5, 0, !dbg !391
  br i1 %9, label %bb3, label %bb1, !dbg !391

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !392
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !392, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !392
  %ptr.1 = load i64, ptr %11, align 8, !dbg !392, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !392
  store ptr %ptr.0, ptr %12, align 8, !dbg !392
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !392
  store i64 %ptr.1, ptr %13, align 8, !dbg !392
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !268, metadata !DIExpression()), !dbg !393
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !385, metadata !DIExpression()), !dbg !394
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !395, metadata !DIExpression()), !dbg !401
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !403, metadata !DIExpression()), !dbg !413
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !415
  store ptr %ptr.0, ptr %14, align 8, !dbg !415
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !415
  store i64 %ptr.1, ptr %15, align 8, !dbg !415
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !416, metadata !DIExpression()), !dbg !424
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !426
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !427, metadata !DIExpression()), !dbg !433
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !435, metadata !DIExpression()), !dbg !443
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !446, metadata !DIExpression()), !dbg !452
  store ptr %ptr.0, ptr %self, align 8, !dbg !454
  %_16 = load ptr, ptr %self, align 8, !dbg !455, !noundef !23
  ret ptr %_16, !dbg !456

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !457
  %17 = load i64, ptr %16, align 8, !dbg !457, !range !389, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !457
  %19 = load i64, ptr %18, align 8, !dbg !457, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #9, !dbg !457
  unreachable, !dbg !457

bb2:                                              ; No predecessors!
  unreachable, !dbg !390
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !458 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !472, metadata !DIExpression()), !dbg !494
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !495
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !502, metadata !DIExpression()), !dbg !495
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !504
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !510, metadata !DIExpression()), !dbg !504
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !512
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !521, metadata !DIExpression()), !dbg !512
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !523
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !528, metadata !DIExpression()), !dbg !523
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !536, metadata !DIExpression()), !dbg !574
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !576, metadata !DIExpression()), !dbg !604
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !606, metadata !DIExpression()), !dbg !628
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !624, metadata !DIExpression()), !dbg !630
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !631, metadata !DIExpression()), !dbg !640
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !463, metadata !DIExpression()), !dbg !642
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !640
  store i64 %layout.0, ptr %1, align 8, !dbg !640
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !640
  store i64 %layout.1, ptr %2, align 8, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !464, metadata !DIExpression()), !dbg !643
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !644, metadata !DIExpression()), !dbg !652
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !654, metadata !DIExpression()), !dbg !660
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !662, metadata !DIExpression()), !dbg !666
  %3 = zext i1 %zeroed to i8, !dbg !640
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !465, metadata !DIExpression()), !dbg !668
  call void @llvm.dbg.declare(metadata ptr %data, metadata !501, metadata !DIExpression()), !dbg !669
  call void @llvm.dbg.declare(metadata ptr %data, metadata !670, metadata !DIExpression()), !dbg !673
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !468, metadata !DIExpression()), !dbg !675
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !601, metadata !DIExpression()), !dbg !676
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !571, metadata !DIExpression()), !dbg !677
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !678
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !466, metadata !DIExpression()), !dbg !679
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !680, metadata !DIExpression()), !dbg !684
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !686, metadata !DIExpression()), !dbg !690
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !692, metadata !DIExpression()), !dbg !696
  %4 = icmp eq i64 %layout.1, 0, !dbg !698
  br i1 %4, label %bb2, label %bb1, !dbg !698

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !699
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !700, metadata !DIExpression()), !dbg !706
  store i64 %layout.0, ptr %_18, align 8, !dbg !708
  %_19 = load i64, ptr %_18, align 8, !dbg !708, !range !389, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !708
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !708
  %_22 = and i1 %_20, %_21, !dbg !708
  call void @llvm.assume(i1 %_22), !dbg !708
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !708
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !709, metadata !DIExpression()), !dbg !714
  %ptr = inttoptr i64 %_19 to ptr, !dbg !716
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !716
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !717, metadata !DIExpression()), !dbg !720
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !722, metadata !DIExpression()), !dbg !726
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !729, metadata !DIExpression()), !dbg !732
  store ptr %ptr, ptr %data, align 8, !dbg !734
  %_27 = load ptr, ptr %data, align 8, !dbg !735, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !735
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !509, metadata !DIExpression()), !dbg !736
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !737, metadata !DIExpression()), !dbg !744
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !746
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !520, metadata !DIExpression()), !dbg !747
  store ptr %_27, ptr %_30, align 8, !dbg !748
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !748
  store i64 0, ptr %5, align 8, !dbg !748
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !749
  %7 = load ptr, ptr %6, align 8, !dbg !749, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !749
  %9 = load i64, ptr %8, align 8, !dbg !749, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !749
  store ptr %7, ptr %10, align 8, !dbg !749
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !749
  store i64 %9, ptr %11, align 8, !dbg !749
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !749
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !749, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !749
  %ptr.1 = load i64, ptr %13, align 8, !dbg !749, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !749
  store ptr %ptr.0, ptr %14, align 8, !dbg !749
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !749
  store i64 %ptr.1, ptr %15, align 8, !dbg !749
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !750, metadata !DIExpression()), !dbg !756
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !758, metadata !DIExpression()), !dbg !764
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !767, metadata !DIExpression()), !dbg !772
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !774
  store ptr %ptr.0, ptr %16, align 8, !dbg !774
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !774
  store i64 %ptr.1, ptr %17, align 8, !dbg !774
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !775
  %19 = load ptr, ptr %18, align 8, !dbg !775, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !775
  %21 = load i64, ptr %20, align 8, !dbg !775, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !775
  store ptr %19, ptr %22, align 8, !dbg !775
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !775
  store i64 %21, ptr %23, align 8, !dbg !775
  br label %bb10, !dbg !776

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !777

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !778
  %25 = load ptr, ptr %24, align 8, !dbg !778, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !778
  %27 = load i64, ptr %26, align 8, !dbg !778
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !778
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !778
  ret { ptr, i64 } %29, !dbg !778

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !534, metadata !DIExpression()), !dbg !780
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !781, metadata !DIExpression()), !dbg !784
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !786, metadata !DIExpression()), !dbg !789
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !534, metadata !DIExpression()), !dbg !780
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !781, metadata !DIExpression()), !dbg !784
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !786, metadata !DIExpression()), !dbg !789
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !791, metadata !DIExpression()), !dbg !794
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !796
  store i8 %30, ptr %0, align 1, !dbg !796
  %_40 = load i8, ptr %0, align 1, !dbg !796, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !797
  %_45 = load i64, ptr %_44, align 8, !dbg !797, !range !389, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !797
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !797
  %_48 = and i1 %_46, %_47, !dbg !797
  call void @llvm.assume(i1 %_48), !dbg !797
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #10, !dbg !798
  store ptr %31, ptr %raw_ptr, align 8, !dbg !798
  br label %bb5, !dbg !799

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !801, metadata !DIExpression()), !dbg !804
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !806, metadata !DIExpression()), !dbg !809
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !811, metadata !DIExpression()), !dbg !814
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !801, metadata !DIExpression()), !dbg !804
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !806, metadata !DIExpression()), !dbg !809
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !800
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !811, metadata !DIExpression()), !dbg !814
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !816, metadata !DIExpression()), !dbg !819
  store i64 %layout.0, ptr %_35, align 8, !dbg !821
  %_36 = load i64, ptr %_35, align 8, !dbg !821, !range !389, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !821
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !821
  %_39 = and i1 %_37, %_38, !dbg !821
  call void @llvm.assume(i1 %_39), !dbg !821
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #10, !dbg !822
  store ptr %32, ptr %raw_ptr, align 8, !dbg !822
  br label %bb5, !dbg !799

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !823, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !824, metadata !DIExpression()), !dbg !830
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !831, metadata !DIExpression()), !dbg !834
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !836, metadata !DIExpression()), !dbg !840
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !842, metadata !DIExpression()), !dbg !847
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !849, metadata !DIExpression()), !dbg !852
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !854, metadata !DIExpression()), !dbg !857
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !859, metadata !DIExpression()), !dbg !863
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !866, metadata !DIExpression()), !dbg !869
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !871
  %_50 = icmp eq i64 %_52, 0, !dbg !872
  %_49 = xor i1 %_50, true, !dbg !873
  br i1 %_49, label %bb14, label %bb15, !dbg !873

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !874
  br label %bb16, !dbg !875

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !876
  %33 = load ptr, ptr %_51, align 8, !dbg !877, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !877
  br label %bb16, !dbg !875

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !878, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !878
  %36 = icmp eq i64 %35, 0, !dbg !878
  %_56 = select i1 %36, i64 0, i64 1, !dbg !878
  %37 = icmp eq i64 %_56, 0, !dbg !879
  br i1 %37, label %bb17, label %bb18, !dbg !879

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !880
  br label %bb19, !dbg !881

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !882, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !882
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !572, metadata !DIExpression()), !dbg !883
  store ptr %v, ptr %self6, align 8, !dbg !884
  br label %bb19, !dbg !885

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !886, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !886
  %40 = icmp eq i64 %39, 0, !dbg !886
  %_58 = select i1 %40, i64 1, i64 0, !dbg !886
  %41 = icmp eq i64 %_58, 0, !dbg !887
  br i1 %41, label %bb21, label %bb20, !dbg !887

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !888, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !888
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !602, metadata !DIExpression()), !dbg !889
  store ptr %v24, ptr %_8, align 8, !dbg !890
  br label %bb6, !dbg !891

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !892
  br label %bb6, !dbg !893

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !605, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !605
  %44 = icmp eq i64 %43, 0, !dbg !605
  %_12 = select i1 %44, i64 1, i64 0, !dbg !605
  %45 = icmp eq i64 %_12, 0, !dbg !605
  br i1 %45, label %bb7, label %bb9, !dbg !605

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !605, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !605
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !470, metadata !DIExpression()), !dbg !894
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !492, metadata !DIExpression()), !dbg !895
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !683, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !897, metadata !DIExpression()), !dbg !900
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !902
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !689, metadata !DIExpression()), !dbg !903
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !904, metadata !DIExpression()), !dbg !907
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !909
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !695, metadata !DIExpression()), !dbg !910
  store ptr %ptr26, ptr %_65, align 8, !dbg !911
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !911
  store i64 %layout.1, ptr %46, align 8, !dbg !911
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !912
  %48 = load ptr, ptr %47, align 8, !dbg !912, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !912
  %50 = load i64, ptr %49, align 8, !dbg !912, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !912
  store ptr %48, ptr %51, align 8, !dbg !912
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !912
  store i64 %50, ptr %52, align 8, !dbg !912
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !912
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !912, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !912
  %ptr.131 = load i64, ptr %54, align 8, !dbg !912, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !912
  store ptr %ptr.030, ptr %55, align 8, !dbg !912
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !912
  store i64 %ptr.131, ptr %56, align 8, !dbg !912
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !913, metadata !DIExpression()), !dbg !916
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !918, metadata !DIExpression()), !dbg !922
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !925, metadata !DIExpression()), !dbg !928
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !930
  store ptr %ptr.030, ptr %57, align 8, !dbg !930
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !930
  store i64 %ptr.131, ptr %58, align 8, !dbg !930
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !931
  %60 = load ptr, ptr %59, align 8, !dbg !931, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !931
  %62 = load i64, ptr %61, align 8, !dbg !931, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !931
  store ptr %60, ptr %63, align 8, !dbg !931
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !931
  store i64 %62, ptr %64, align 8, !dbg !931
  br label %bb10, !dbg !932

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !933
  br label %bb10, !dbg !778

bb8:                                              ; No predecessors!
  unreachable, !dbg !605
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h4a0949f76c9ea37fE"(ptr align 1 %b) unnamed_addr #2 !dbg !934 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !943, metadata !DIExpression()), !dbg !947
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !948, metadata !DIExpression()), !dbg !972
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !974, metadata !DIExpression()), !dbg !985
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !987, metadata !DIExpression()), !dbg !996
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !998, metadata !DIExpression()), !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1006, metadata !DIExpression()), !dbg !1020
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !971, metadata !DIExpression()), !dbg !1022
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !983, metadata !DIExpression()), !dbg !1023
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1024, metadata !DIExpression()), !dbg !1033
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1034, metadata !DIExpression()), !dbg !1041
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !957, metadata !DIExpression()), !dbg !1043
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1044, metadata !DIExpression()), !dbg !1050
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1059, metadata !DIExpression()), !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1064, metadata !DIExpression()), !dbg !1070
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !957, metadata !DIExpression()), !dbg !1043
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1059, metadata !DIExpression()), !dbg !1062
  store ptr %b, ptr %self, align 8, !dbg !1072
  %self1 = load ptr, ptr %self, align 8, !dbg !1021, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1021
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1034, metadata !DIExpression()), !dbg !1041
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1073, metadata !DIExpression()), !dbg !1076
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1078
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1057, metadata !DIExpression()), !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1080, metadata !DIExpression()), !dbg !1086
  store ptr %self1, ptr %leaked, align 8, !dbg !1088
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1089, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1090
  %_0 = load ptr, ptr %_2, align 8, !dbg !973, !noundef !23
  ret ptr %_0, !dbg !1091
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN10warning_UB4main17h6525b71e3686b204E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1092 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i8, align 1
  %raw.dbg.spill = alloca ptr, align 8, !dbg !1102
  %a.dbg.spill = alloca ptr, align 8, !dbg !1102
  store i8 1, ptr %x.dbg.spill.i, align 1
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !1103, metadata !DIExpression()), !dbg !1109
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE(i64 1, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E.exit" unwind label %cleanup.i, !dbg !1111

cleanup.i:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %3, ptr %4, align 8
  %5 = load ptr, ptr %0, align 8, !dbg !1112, !noundef !23
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1112
  %7 = load i32, ptr %6, align 8, !dbg !1112, !noundef !23
  %8 = insertvalue { ptr, i32 } poison, ptr %5, 0, !dbg !1112
  %9 = insertvalue { ptr, i32 } %8, i32 %7, 1, !dbg !1112
  resume { ptr, i32 } %9, !dbg !1112

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E.exit": ; preds = %start
  store i8 1, ptr %_4.i, align 1, !dbg !1113
  store ptr %_4.i, ptr %a.dbg.spill, align 8, !dbg !1102
  call void @llvm.dbg.declare(metadata ptr %a.dbg.spill, metadata !1096, metadata !DIExpression()), !dbg !1114
  %_3 = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h4a0949f76c9ea37fE"(ptr align 1 %_4.i), !dbg !1115
  store ptr %_3, ptr %raw.dbg.spill, align 8, !dbg !1115
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1098, metadata !DIExpression()), !dbg !1116
  call void @free_str(ptr %_3), !dbg !1117
  ret void, !dbg !1118
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: cold noreturn nonlazybind uwtable
declare void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64, i64) unnamed_addr #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #5

; Function Attrs: nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc(i64, i64 allocalign) unnamed_addr #6

; Function Attrs: nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable
declare noalias ptr @__rust_alloc_zeroed(i64, i64 allocalign) unnamed_addr #7

; Function Attrs: nonlazybind uwtable
declare void @free_str(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #8 {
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
attributes #4 = { cold noreturn nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #6 = { nounwind nonlazybind allockind("alloc,uninitialized,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #7 = { nounwind nonlazybind allockind("alloc,zeroed,aligned") allocsize(0) uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #8 = { nonlazybind "target-cpu"="x86-64" }
attributes #9 = { noreturn }
attributes #10 = { nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/376vnm3n3b58gg1j", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17he93c0a3c327e68d5E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hc3c0ae57f39bba9eE", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 1664016}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17ha3b1f546aabf1fcfE", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd48e83d9f5bf38afE", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h716eeb3da83358efE", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h716eeb3da83358efE", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h873ad8d49647d9bcE", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h873ad8d49647d9bcE", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h660cc63eb8bb5801E", scope: !202, file: !201, line: 250, type: !205, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !208)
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
!215 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h7ecb57183452e7cbE", scope: !202, file: !201, line: 250, type: !216, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !218)
!216 = !DISubroutineType(types: !217)
!217 = !{!160, !14}
!218 = !{!219, !220}
!219 = !DILocalVariable(arg: 1, scope: !215, file: !201, line: 250, type: !14)
!220 = !DILocalVariable(arg: 2, scope: !215, file: !201, line: 250, type: !7)
!221 = !DILocation(line: 250, column: 5, scope: !215)
!222 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hf0b68430b35b1e08E", scope: !202, file: !201, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !226, retainedNodes: !223)
!223 = !{!224, !225}
!224 = !DILocalVariable(arg: 1, scope: !222, file: !201, line: 250, type: !20)
!225 = !DILocalVariable(arg: 2, scope: !222, file: !201, line: 250, type: !7)
!226 = !{!227, !213}
!227 = !DITemplateTypeParameter(name: "Self", type: !20)
!228 = !DILocation(line: 250, column: 5, scope: !222)
!229 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h32c1a45e3091d712E", scope: !35, file: !230, line: 497, type: !231, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !233)
!230 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!231 = !DISubroutineType(types: !232)
!232 = !{null, !207}
!233 = !{!234}
!234 = !DILocalVariable(arg: 1, scope: !229, file: !230, line: 497, type: !207)
!235 = !{!236}
!236 = !DITemplateTypeParameter(name: "T", type: !14)
!237 = !DILocation(line: 497, column: 1, scope: !229)
!238 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hcc2b7109d74564e0E", scope: !239, file: !169, line: 2252, type: !240, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !242)
!239 = !DINamespace(name: "{impl#53}", scope: !171)
!240 = !DISubroutineType(types: !241)
!241 = !{!170, !7}
!242 = !{!243, !244}
!243 = !DILocalVariable(name: "self", scope: !238, file: !169, line: 2252, type: !7, align: 1)
!244 = !DILocalVariable(arg: 1, scope: !238, file: !169, line: 2252, type: !7)
!245 = !DILocation(line: 2252, column: 15, scope: !238)
!246 = !DILocation(line: 2254, column: 6, scope: !238)
!247 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17hf7e55119919fadfaE", scope: !249, file: !248, line: 328, type: !251, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !254)
!248 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!249 = !DINamespace(name: "alloc", scope: !250)
!250 = !DINamespace(name: "alloc", scope: null)
!251 = !DISubroutineType(types: !252)
!252 = !{!253, !9, !9}
!253 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!254 = !{!255, !256, !257, !268}
!255 = !DILocalVariable(name: "size", arg: 1, scope: !247, file: !248, line: 328, type: !9)
!256 = !DILocalVariable(name: "align", arg: 2, scope: !247, file: !248, line: 328, type: !9)
!257 = !DILocalVariable(name: "layout", scope: !258, file: !248, line: 329, type: !259, align: 8)
!258 = distinct !DILexicalBlock(scope: !247, file: !248, line: 329, column: 5)
!259 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !260, file: !2, size: 128, align: 64, elements: !262, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!260 = !DINamespace(name: "layout", scope: !261)
!261 = !DINamespace(name: "alloc", scope: !36)
!262 = !{!263, !264}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !259, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !259, file: !2, baseType: !265, size: 64, align: 64)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !266, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!266 = !{!267}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !265, file: !2, baseType: !33, size: 64, align: 64)
!268 = !DILocalVariable(name: "ptr", scope: !269, file: !248, line: 331, type: !270, align: 8)
!269 = distinct !DILexicalBlock(scope: !258, file: !248, line: 331, column: 9)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !271, file: !2, size: 128, align: 64, elements: !272, templateParams: !279, identifier: "ea95251820f559e0bdd42ec243da4f79")
!271 = !DINamespace(name: "non_null", scope: !35)
!272 = !{!273}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !270, file: !2, baseType: !274, size: 128, align: 64)
!274 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !275, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!275 = !{!276, !278}
!276 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !274, file: !2, baseType: !277, size: 64, align: 64)
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !274, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!279 = !{!280}
!280 = !DITemplateTypeParameter(name: "T", type: !140)
!281 = !DILocation(line: 240, column: 17, scope: !282, inlinedAt: !309)
!282 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hfcff78bf6dd0888dE", scope: !283, file: !248, line: 240, type: !284, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !306)
!283 = !DINamespace(name: "{impl#1}", scope: !249)
!284 = !DISubroutineType(types: !285)
!285 = !{!286, !304, !259}
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !287, file: !2, size: 128, align: 64, elements: !288, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!287 = !DINamespace(name: "result", scope: !36)
!288 = !{!289}
!289 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !286, file: !2, size: 128, align: 64, elements: !290, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !303)
!290 = !{!291, !299}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !289, file: !2, baseType: !292, size: 128, align: 64)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !286, file: !2, size: 128, align: 64, elements: !293, templateParams: !295, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!293 = !{!294}
!294 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !292, file: !2, baseType: !270, size: 128, align: 64)
!295 = !{!296, !297}
!296 = !DITemplateTypeParameter(name: "T", type: !270)
!297 = !DITemplateTypeParameter(name: "E", type: !298)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !261, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!299 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !289, file: !2, baseType: !300, size: 128, align: 64, extraData: i128 0)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !286, file: !2, size: 128, align: 64, elements: !301, templateParams: !295, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!301 = !{!302}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !300, file: !2, baseType: !298, align: 8)
!303 = !DIDerivedType(tag: DW_TAG_member, scope: !286, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!304 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !305, size: 64, align: 64, dwarfAddressSpace: 0)
!305 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !249, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!306 = !{!307, !308}
!307 = !DILocalVariable(name: "self", scope: !282, file: !248, line: 240, type: !304, align: 8)
!308 = !DILocalVariable(name: "layout", arg: 2, scope: !282, file: !248, line: 240, type: !259)
!309 = !DILocation(line: 330, column: 18, scope: !258)
!310 = !DILocation(line: 328, column: 27, scope: !247)
!311 = !DILocalVariable(name: "size", arg: 1, scope: !312, file: !313, line: 118, type: !9)
!312 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0996dc3135f2cf35E", scope: !259, file: !313, line: 118, type: !314, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !316, retainedNodes: !317)
!313 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!314 = !DISubroutineType(types: !315)
!315 = !{!259, !9, !9}
!316 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h0996dc3135f2cf35E", scope: !259, file: !313, line: 118, type: !314, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!317 = !{!311, !318}
!318 = !DILocalVariable(name: "align", arg: 2, scope: !312, file: !313, line: 118, type: !9)
!319 = !DILocation(line: 118, column: 51, scope: !312, inlinedAt: !320)
!320 = !DILocation(line: 329, column: 27, scope: !247)
!321 = !DILocation(line: 328, column: 40, scope: !247)
!322 = !DILocation(line: 118, column: 64, scope: !312, inlinedAt: !320)
!323 = !DILocalVariable(name: "align", arg: 1, scope: !324, file: !325, line: 77, type: !9)
!324 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !265, file: !325, line: 77, type: !326, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !328, retainedNodes: !329)
!325 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!326 = !DISubroutineType(types: !327)
!327 = !{!265, !9}
!328 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h97603529d40f81acE", scope: !265, file: !325, line: 77, type: !326, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!329 = !{!323}
!330 = !DILocation(line: 77, column: 39, scope: !324, inlinedAt: !331)
!331 = !DILocation(line: 120, column: 40, scope: !312, inlinedAt: !320)
!332 = !DILocalVariable(name: "align", arg: 1, scope: !333, file: !325, line: 80, type: !9)
!333 = !DILexicalBlockFile(scope: !334, file: !325, discriminator: 0)
!334 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !336, file: !335, line: 2507, type: !338, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !340)
!335 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!336 = !DINamespace(name: "new_unchecked", scope: !337)
!337 = !DINamespace(name: "{impl#0}", scope: !34)
!338 = !DISubroutineType(types: !339)
!339 = !{null, !9}
!340 = !{!332}
!341 = !DILocation(line: 80, column: 13, scope: !333, inlinedAt: !342)
!342 = !DILocation(line: 2519, column: 13, scope: !343, inlinedAt: !331)
!343 = !DILexicalBlockFile(scope: !324, file: !335, discriminator: 0)
!344 = !DILocalVariable(name: "self", arg: 1, scope: !345, file: !346, line: 1267, type: !9)
!345 = !DILexicalBlockFile(scope: !347, file: !346, discriminator: 0)
!346 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!347 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !349, file: !348, line: 2169, type: !351, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !354)
!348 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!349 = !DINamespace(name: "{impl#11}", scope: !350)
!350 = !DINamespace(name: "num", scope: !36)
!351 = !DISubroutineType(types: !352)
!352 = !{!353, !9}
!353 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!354 = !{!344}
!355 = !DILocation(line: 1267, column: 5, scope: !345, inlinedAt: !356)
!356 = !DILocation(line: 82, column: 41, scope: !333, inlinedAt: !342)
!357 = !DILocalVariable(name: "self", arg: 1, scope: !358, file: !346, line: 1267, type: !9)
!358 = !DILexicalBlockFile(scope: !359, file: !346, discriminator: 0)
!359 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !349, file: !348, line: 106, type: !360, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !363)
!360 = !DISubroutineType(types: !361)
!361 = !{!362, !9}
!362 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!363 = !{!357}
!364 = !DILocation(line: 1267, column: 5, scope: !358, inlinedAt: !365)
!365 = !DILocation(line: 2170, column: 18, scope: !347, inlinedAt: !356)
!366 = !DILocation(line: 329, column: 9, scope: !258)
!367 = !DILocation(line: 240, column: 24, scope: !282, inlinedAt: !309)
!368 = !DILocalVariable(name: "self", arg: 1, scope: !369, file: !370, line: 325, type: !371)
!369 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !371, file: !370, line: 325, type: !374, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !376, retainedNodes: !377)
!370 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!371 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !271, file: !2, size: 64, align: 64, elements: !372, templateParams: !279, identifier: "90e58bc23055dca9c3925004006e86")
!372 = !{!373}
!373 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !371, file: !2, baseType: !139, size: 64, align: 64)
!374 = !DISubroutineType(types: !375)
!375 = !{!253, !371}
!376 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !371, file: !370, line: 325, type: !374, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!377 = !{!368}
!378 = !DILocation(line: 325, column: 25, scope: !369, inlinedAt: !379)
!379 = !DILocation(line: 582, column: 32, scope: !380, inlinedAt: !386)
!380 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h0f72722aefcbf3bcE", scope: !270, file: !370, line: 581, type: !381, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !383, retainedNodes: !384)
!381 = !DISubroutineType(types: !382)
!382 = !{!253, !270}
!383 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h0f72722aefcbf3bcE", scope: !270, file: !370, line: 581, type: !381, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!384 = !{!385}
!385 = !DILocalVariable(name: "self", arg: 1, scope: !380, file: !370, line: 581, type: !270)
!386 = !DILocation(line: 331, column: 24, scope: !269)
!387 = !DILocation(line: 120, column: 18, scope: !312, inlinedAt: !320)
!388 = !DILocation(line: 241, column: 9, scope: !282, inlinedAt: !309)
!389 = !{i64 1, i64 -9223372036854775807}
!390 = !DILocation(line: 330, column: 11, scope: !258)
!391 = !DILocation(line: 330, column: 5, scope: !258)
!392 = !DILocation(line: 331, column: 12, scope: !258)
!393 = !DILocation(line: 331, column: 12, scope: !269)
!394 = !DILocation(line: 581, column: 29, scope: !380, inlinedAt: !386)
!395 = !DILocalVariable(name: "self", arg: 1, scope: !396, file: !370, line: 561, type: !270)
!396 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h6ebf2967cc510d1eE", scope: !270, file: !370, line: 561, type: !397, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !399, retainedNodes: !400)
!397 = !DISubroutineType(types: !398)
!398 = !{!371, !270}
!399 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h6ebf2967cc510d1eE", scope: !270, file: !370, line: 561, type: !397, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!400 = !{!395}
!401 = !DILocation(line: 561, column: 34, scope: !396, inlinedAt: !402)
!402 = !DILocation(line: 582, column: 14, scope: !380, inlinedAt: !386)
!403 = !DILocalVariable(name: "self", arg: 1, scope: !404, file: !370, line: 325, type: !270)
!404 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6f11e1673404f23fE", scope: !270, file: !370, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !411, retainedNodes: !412)
!405 = !DISubroutineType(types: !406)
!406 = !{!407, !270}
!407 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !408, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!408 = !{!409, !410}
!409 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !407, file: !2, baseType: !277, size: 64, align: 64)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !407, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!411 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h6f11e1673404f23fE", scope: !270, file: !370, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!412 = !{!403}
!413 = !DILocation(line: 325, column: 25, scope: !404, inlinedAt: !414)
!414 = !DILocation(line: 563, column: 46, scope: !396, inlinedAt: !402)
!415 = !DILocation(line: 326, column: 9, scope: !404, inlinedAt: !414)
!416 = !DILocalVariable(name: "self", arg: 1, scope: !417, file: !418, line: 2015, type: !407)
!417 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hcdd11a8bf1dcd5f4E", scope: !419, file: !418, line: 2015, type: !421, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !423)
!418 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!419 = !DINamespace(name: "{impl#1}", scope: !420)
!420 = !DINamespace(name: "mut_ptr", scope: !35)
!421 = !DISubroutineType(types: !422)
!422 = !{!253, !407}
!423 = !{!416}
!424 = !DILocation(line: 2015, column: 29, scope: !417, inlinedAt: !425)
!425 = !DILocation(line: 563, column: 55, scope: !396, inlinedAt: !402)
!426 = !DILocation(line: 2016, column: 9, scope: !417, inlinedAt: !425)
!427 = !DILocalVariable(name: "ptr", arg: 1, scope: !428, file: !370, line: 197, type: !253)
!428 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !371, file: !370, line: 197, type: !429, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !431, retainedNodes: !432)
!429 = !DISubroutineType(types: !430)
!430 = !{!371, !253}
!431 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !371, file: !370, line: 197, type: !429, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!432 = !{!427}
!433 = !DILocation(line: 197, column: 39, scope: !428, inlinedAt: !434)
!434 = !DILocation(line: 563, column: 18, scope: !396, inlinedAt: !402)
!435 = !DILocalVariable(name: "ptr", arg: 1, scope: !436, file: !370, line: 200, type: !253)
!436 = !DILexicalBlockFile(scope: !437, file: !370, discriminator: 0)
!437 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !438, file: !335, line: 2507, type: !440, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !442)
!438 = !DINamespace(name: "new_unchecked", scope: !439)
!439 = !DINamespace(name: "{impl#3}", scope: !271)
!440 = !DISubroutineType(types: !441)
!441 = !{null, !253}
!442 = !{!435}
!443 = !DILocation(line: 200, column: 13, scope: !436, inlinedAt: !444)
!444 = !DILocation(line: 2519, column: 13, scope: !445, inlinedAt: !434)
!445 = !DILexicalBlockFile(scope: !428, file: !335, discriminator: 0)
!446 = !DILocalVariable(name: "self", arg: 1, scope: !447, file: !418, line: 34, type: !253)
!447 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !448, file: !418, line: 34, type: !449, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !451)
!448 = !DINamespace(name: "{impl#0}", scope: !420)
!449 = !DISubroutineType(types: !450)
!450 = !{!353, !253}
!451 = !{!446}
!452 = !DILocation(line: 34, column: 26, scope: !447, inlinedAt: !453)
!453 = !DILocation(line: 200, column: 138, scope: !436, inlinedAt: !444)
!454 = !DILocation(line: 201, column: 13, scope: !428, inlinedAt: !434)
!455 = !DILocation(line: 326, column: 9, scope: !369, inlinedAt: !379)
!456 = !DILocation(line: 334, column: 2, scope: !247)
!457 = !DILocation(line: 332, column: 19, scope: !258)
!458 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E", scope: !305, file: !248, line: 176, type: !459, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !461, retainedNodes: !462)
!459 = !DISubroutineType(types: !460)
!460 = !{!286, !304, !259, !353}
!461 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17ha35a9f2dac41ba83E", scope: !305, file: !248, line: 176, type: !459, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!462 = !{!463, !464, !465, !466, !468, !470, !472, !492}
!463 = !DILocalVariable(name: "self", arg: 1, scope: !458, file: !248, line: 176, type: !304)
!464 = !DILocalVariable(name: "layout", arg: 2, scope: !458, file: !248, line: 176, type: !259)
!465 = !DILocalVariable(name: "zeroed", arg: 3, scope: !458, file: !248, line: 176, type: !353)
!466 = !DILocalVariable(name: "size", scope: !467, file: !248, line: 180, type: !9, align: 8)
!467 = distinct !DILexicalBlock(scope: !458, file: !248, line: 180, column: 13)
!468 = !DILocalVariable(name: "raw_ptr", scope: !469, file: !248, line: 181, type: !253, align: 8)
!469 = distinct !DILexicalBlock(scope: !467, file: !248, line: 181, column: 17)
!470 = !DILocalVariable(name: "ptr", scope: !471, file: !248, line: 182, type: !371, align: 8)
!471 = distinct !DILexicalBlock(scope: !469, file: !248, line: 182, column: 17)
!472 = !DILocalVariable(name: "residual", scope: !473, file: !248, line: 182, type: !474, align: 1)
!473 = distinct !DILexicalBlock(scope: !469, file: !248, line: 182, column: 66)
!474 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !287, file: !2, align: 8, elements: !475, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!475 = !{!476}
!476 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !474, file: !2, align: 8, elements: !477, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!477 = !{!478, !488}
!478 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !476, file: !2, baseType: !479, align: 8)
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !474, file: !2, align: 8, elements: !480, templateParams: !486, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!480 = !{!481}
!481 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !479, file: !2, baseType: !482, align: 8)
!482 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !483, file: !2, align: 8, elements: !484, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!483 = !DINamespace(name: "convert", scope: !36)
!484 = !{!485}
!485 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !482, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!486 = !{!487, !297}
!487 = !DITemplateTypeParameter(name: "T", type: !482)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !476, file: !2, baseType: !489, align: 8)
!489 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !474, file: !2, align: 8, elements: !490, templateParams: !486, identifier: "2d78e01b790a412d9e5db3ec421de039")
!490 = !{!491}
!491 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !489, file: !2, baseType: !298, align: 8)
!492 = !DILocalVariable(name: "val", scope: !493, file: !248, line: 182, type: !371, align: 8)
!493 = distinct !DILexicalBlock(scope: !469, file: !248, line: 182, column: 27)
!494 = !DILocation(line: 182, column: 66, scope: !473)
!495 = !DILocation(line: 517, column: 57, scope: !496, inlinedAt: !503)
!496 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17he3d720b7c911fd6dE", scope: !270, file: !370, line: 517, type: !497, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !499, retainedNodes: !500)
!497 = !DISubroutineType(types: !498)
!498 = !{!270, !371, !9}
!499 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17he3d720b7c911fd6dE", scope: !270, file: !370, line: 517, type: !497, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!500 = !{!501, !502}
!501 = !DILocalVariable(name: "data", arg: 1, scope: !496, file: !370, line: 517, type: !371)
!502 = !DILocalVariable(name: "len", scope: !496, file: !370, line: 517, type: !9, align: 8)
!503 = !DILocation(line: 178, column: 21, scope: !458)
!504 = !DILocation(line: 773, column: 56, scope: !505, inlinedAt: !511)
!505 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h89450f50c8cda0eeE", scope: !35, file: !230, line: 773, type: !506, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !508)
!506 = !DISubroutineType(types: !507)
!507 = !{!407, !253, !9}
!508 = !{!509, !510}
!509 = !DILocalVariable(name: "data", arg: 1, scope: !505, file: !230, line: 773, type: !253)
!510 = !DILocalVariable(name: "len", scope: !505, file: !230, line: 773, type: !9, align: 8)
!511 = !DILocation(line: 519, column: 38, scope: !496, inlinedAt: !503)
!512 = !DILocation(line: 130, column: 5, scope: !513, inlinedAt: !522)
!513 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0dfec1188c2b4d80E", scope: !515, file: !514, line: 128, type: !516, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !519)
!514 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!515 = !DINamespace(name: "metadata", scope: !35)
!516 = !DISubroutineType(types: !517)
!517 = !{!407, !518, !9}
!518 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!519 = !{!520, !521}
!520 = !DILocalVariable(name: "data_address", arg: 1, scope: !513, file: !514, line: 129, type: !518)
!521 = !DILocalVariable(name: "metadata", scope: !513, file: !514, line: 130, type: !9, align: 8)
!522 = !DILocation(line: 774, column: 5, scope: !505, inlinedAt: !511)
!523 = !DILocation(line: 1536, column: 32, scope: !524, inlinedAt: !529)
!524 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17hadbeca9a4a3cd47cE", scope: !35, file: !230, line: 1536, type: !525, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !527)
!525 = !DISubroutineType(types: !526)
!526 = !{!140, !139}
!527 = !{!528}
!528 = !DILocalVariable(name: "src", scope: !524, file: !230, line: 1536, type: !139, align: 8)
!529 = !DILocation(line: 96, column: 9, scope: !530, inlinedAt: !535)
!530 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17ha6802d9e9f2dffefE", scope: !249, file: !248, line: 92, type: !531, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !533)
!531 = !DISubroutineType(types: !532)
!532 = !{!253, !259}
!533 = !{!534}
!534 = !DILocalVariable(name: "layout", scope: !530, file: !248, line: 92, type: !259, align: 8)
!535 = !DILocation(line: 181, column: 73, scope: !467)
!536 = !DILocalVariable(name: "err", scope: !537, file: !538, line: 1207, type: !298, align: 1)
!537 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h3c6f51062cabe849E", scope: !539, file: !538, line: 1207, type: !553, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !563, declaration: !569, retainedNodes: !570)
!538 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!539 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !540, file: !2, size: 64, align: 64, elements: !541, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!540 = !DINamespace(name: "option", scope: !36)
!541 = !{!542}
!542 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !539, file: !2, size: 64, align: 64, elements: !543, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !552)
!543 = !{!544, !548}
!544 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !542, file: !2, baseType: !545, size: 64, align: 64, extraData: i128 0)
!545 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !539, file: !2, size: 64, align: 64, elements: !23, templateParams: !546, identifier: "153bcace1956b6211e8959704a624e41")
!546 = !{!547}
!547 = !DITemplateTypeParameter(name: "T", type: !371)
!548 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !542, file: !2, baseType: !549, size: 64, align: 64)
!549 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !539, file: !2, size: 64, align: 64, elements: !550, templateParams: !546, identifier: "7dd11dd161ed51293720a52a1a2243b")
!550 = !{!551}
!551 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !549, file: !2, baseType: !371, size: 64, align: 64)
!552 = !DIDerivedType(tag: DW_TAG_member, scope: !539, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!553 = !DISubroutineType(types: !554)
!554 = !{!555, !539, !298}
!555 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !287, file: !2, size: 64, align: 64, elements: !556, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!556 = !{!557}
!557 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !555, file: !2, size: 64, align: 64, elements: !558, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !568)
!558 = !{!559, !564}
!559 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !557, file: !2, baseType: !560, size: 64, align: 64)
!560 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !555, file: !2, size: 64, align: 64, elements: !561, templateParams: !563, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!561 = !{!562}
!562 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !560, file: !2, baseType: !371, size: 64, align: 64)
!563 = !{!547, !297}
!564 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !557, file: !2, baseType: !565, size: 64, align: 64, extraData: i128 0)
!565 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !555, file: !2, size: 64, align: 64, elements: !566, templateParams: !563, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!566 = !{!567}
!567 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !565, file: !2, baseType: !298, align: 8)
!568 = !DIDerivedType(tag: DW_TAG_member, scope: !555, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!569 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h3c6f51062cabe849E", scope: !539, file: !538, line: 1207, type: !553, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !563)
!570 = !{!571, !536, !572}
!571 = !DILocalVariable(name: "self", arg: 1, scope: !537, file: !538, line: 1207, type: !539)
!572 = !DILocalVariable(name: "v", scope: !573, file: !538, line: 1209, type: !371, align: 8)
!573 = distinct !DILexicalBlock(scope: !537, file: !538, line: 1209, column: 13)
!574 = !DILocation(line: 1207, column: 27, scope: !537, inlinedAt: !575)
!575 = !DILocation(line: 182, column: 49, scope: !469)
!576 = !DILocalVariable(name: "e", scope: !577, file: !578, line: 1950, type: !298, align: 1)
!577 = distinct !DILexicalBlock(scope: !579, file: !578, line: 1950, column: 13)
!578 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!579 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17hf1a21ffe6824451cE", scope: !580, file: !578, line: 1947, type: !581, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !563, retainedNodes: !600)
!580 = !DINamespace(name: "{impl#26}", scope: !287)
!581 = !DISubroutineType(types: !582)
!582 = !{!583, !555}
!583 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !584, file: !2, size: 64, align: 64, elements: !585, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!584 = !DINamespace(name: "control_flow", scope: !204)
!585 = !{!586}
!586 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !583, file: !2, size: 64, align: 64, elements: !587, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !599)
!587 = !{!588, !595}
!588 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !586, file: !2, baseType: !589, size: 64, align: 64)
!589 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !583, file: !2, size: 64, align: 64, elements: !590, templateParams: !592, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!590 = !{!591}
!591 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !589, file: !2, baseType: !371, size: 64, align: 64)
!592 = !{!593, !594}
!593 = !DITemplateTypeParameter(name: "B", type: !474)
!594 = !DITemplateTypeParameter(name: "C", type: !371)
!595 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !586, file: !2, baseType: !596, size: 64, align: 64, extraData: i128 0)
!596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !583, file: !2, size: 64, align: 64, elements: !597, templateParams: !592, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!597 = !{!598}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !596, file: !2, baseType: !474, align: 8)
!599 = !DIDerivedType(tag: DW_TAG_member, scope: !583, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!600 = !{!601, !602, !576}
!601 = !DILocalVariable(name: "self", arg: 1, scope: !579, file: !578, line: 1947, type: !555)
!602 = !DILocalVariable(name: "v", scope: !603, file: !578, line: 1949, type: !371, align: 8)
!603 = distinct !DILexicalBlock(scope: !579, file: !578, line: 1949, column: 13)
!604 = !DILocation(line: 1950, column: 17, scope: !577, inlinedAt: !605)
!605 = !DILocation(line: 182, column: 27, scope: !469)
!606 = !DILocalVariable(name: "residual", scope: !607, file: !578, line: 1959, type: !474, align: 1)
!607 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h6c36cb58528e6642E", scope: !608, file: !578, line: 1959, type: !609, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !626, retainedNodes: !623)
!608 = !DINamespace(name: "{impl#27}", scope: !287)
!609 = !DISubroutineType(types: !610)
!610 = !{!286, !474, !611}
!611 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !612, size: 64, align: 64, dwarfAddressSpace: 0)
!612 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !613, file: !2, size: 192, align: 64, elements: !615, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!613 = !DINamespace(name: "location", scope: !614)
!614 = !DINamespace(name: "panic", scope: !36)
!615 = !{!616, !621, !622}
!616 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !612, file: !2, baseType: !617, size: 128, align: 64)
!617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !618, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!618 = !{!619, !620}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !617, file: !2, baseType: !277, size: 64, align: 64)
!620 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !617, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!621 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !612, file: !2, baseType: !362, size: 32, align: 32, offset: 128)
!622 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !612, file: !2, baseType: !362, size: 32, align: 32, offset: 160)
!623 = !{!606, !624}
!624 = !DILocalVariable(name: "e", scope: !625, file: !578, line: 1961, type: !298, align: 1)
!625 = distinct !DILexicalBlock(scope: !607, file: !578, line: 1961, column: 13)
!626 = !{!296, !297, !627}
!627 = !DITemplateTypeParameter(name: "F", type: !298)
!628 = !DILocation(line: 1959, column: 22, scope: !607, inlinedAt: !629)
!629 = !DILocation(line: 182, column: 27, scope: !473)
!630 = !DILocation(line: 1961, column: 17, scope: !625, inlinedAt: !629)
!631 = !DILocalVariable(name: "t", scope: !632, file: !633, line: 725, type: !298, align: 1)
!632 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h7b1235b5dd08863fE", scope: !634, file: !633, line: 725, type: !635, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !638, retainedNodes: !637)
!633 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!634 = !DINamespace(name: "{impl#4}", scope: !483)
!635 = !DISubroutineType(types: !636)
!636 = !{null, !298}
!637 = !{!631}
!638 = !{!639}
!639 = !DITemplateTypeParameter(name: "T", type: !298)
!640 = !DILocation(line: 725, column: 13, scope: !632, inlinedAt: !641)
!641 = !DILocation(line: 1961, column: 27, scope: !625, inlinedAt: !629)
!642 = !DILocation(line: 176, column: 19, scope: !458)
!643 = !DILocation(line: 176, column: 26, scope: !458)
!644 = !DILocalVariable(name: "self", arg: 1, scope: !645, file: !313, line: 128, type: !651)
!645 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !259, file: !313, line: 128, type: !646, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !649, retainedNodes: !650)
!646 = !DISubroutineType(types: !647)
!647 = !{!9, !648}
!648 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !259, size: 64, align: 64, dwarfAddressSpace: 0)
!649 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !259, file: !313, line: 128, type: !646, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!650 = !{!644}
!651 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !259, size: 64, align: 64, dwarfAddressSpace: 0)
!652 = !DILocation(line: 128, column: 23, scope: !645, inlinedAt: !653)
!653 = !DILocation(line: 177, column: 22, scope: !458)
!654 = !DILocalVariable(name: "self", arg: 1, scope: !655, file: !313, line: 214, type: !651)
!655 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hd737e028d7059af1E", scope: !259, file: !313, line: 214, type: !656, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !658, retainedNodes: !659)
!656 = !DISubroutineType(types: !657)
!657 = !{!371, !648}
!658 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hd737e028d7059af1E", scope: !259, file: !313, line: 214, type: !656, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!659 = !{!654}
!660 = !DILocation(line: 214, column: 27, scope: !655, inlinedAt: !661)
!661 = !DILocation(line: 178, column: 58, scope: !458)
!662 = !DILocalVariable(name: "self", arg: 1, scope: !663, file: !313, line: 139, type: !651)
!663 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !259, file: !313, line: 139, type: !646, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !664, retainedNodes: !665)
!664 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !259, file: !313, line: 139, type: !646, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!665 = !{!662}
!666 = !DILocation(line: 139, column: 24, scope: !663, inlinedAt: !667)
!667 = !DILocation(line: 216, column: 76, scope: !655, inlinedAt: !661)
!668 = !DILocation(line: 176, column: 42, scope: !458)
!669 = !DILocation(line: 517, column: 39, scope: !496, inlinedAt: !503)
!670 = !DILocalVariable(name: "self", arg: 1, scope: !671, file: !370, line: 325, type: !371)
!671 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !371, file: !370, line: 325, type: !374, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !376, retainedNodes: !672)
!672 = !{!670}
!673 = !DILocation(line: 325, column: 25, scope: !671, inlinedAt: !674)
!674 = !DILocation(line: 519, column: 75, scope: !496, inlinedAt: !503)
!675 = !DILocation(line: 181, column: 21, scope: !469)
!676 = !DILocation(line: 1947, column: 15, scope: !579, inlinedAt: !605)
!677 = !DILocation(line: 1207, column: 21, scope: !537, inlinedAt: !575)
!678 = !DILocation(line: 129, column: 9, scope: !645, inlinedAt: !653)
!679 = !DILocation(line: 180, column: 13, scope: !467)
!680 = !DILocalVariable(name: "len", arg: 2, scope: !681, file: !370, line: 517, type: !9)
!681 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17he3d720b7c911fd6dE", scope: !270, file: !370, line: 517, type: !497, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !499, retainedNodes: !682)
!682 = !{!683, !680}
!683 = !DILocalVariable(name: "data", arg: 1, scope: !681, file: !370, line: 517, type: !371)
!684 = !DILocation(line: 517, column: 57, scope: !681, inlinedAt: !685)
!685 = !DILocation(line: 183, column: 20, scope: !471)
!686 = !DILocalVariable(name: "len", arg: 2, scope: !687, file: !230, line: 773, type: !9)
!687 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h89450f50c8cda0eeE", scope: !35, file: !230, line: 773, type: !506, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !688)
!688 = !{!689, !686}
!689 = !DILocalVariable(name: "data", arg: 1, scope: !687, file: !230, line: 773, type: !253)
!690 = !DILocation(line: 773, column: 56, scope: !687, inlinedAt: !691)
!691 = !DILocation(line: 519, column: 38, scope: !681, inlinedAt: !685)
!692 = !DILocalVariable(name: "metadata", arg: 2, scope: !693, file: !514, line: 130, type: !9)
!693 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h0dfec1188c2b4d80E", scope: !515, file: !514, line: 128, type: !516, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !694)
!694 = !{!695, !692}
!695 = !DILocalVariable(name: "data_address", arg: 1, scope: !693, file: !514, line: 129, type: !518)
!696 = !DILocation(line: 130, column: 5, scope: !693, inlinedAt: !697)
!697 = !DILocation(line: 774, column: 5, scope: !687, inlinedAt: !691)
!698 = !DILocation(line: 177, column: 9, scope: !458)
!699 = !DILocation(line: 140, column: 9, scope: !663, inlinedAt: !667)
!700 = !DILocalVariable(name: "self", arg: 1, scope: !701, file: !325, line: 95, type: !265)
!701 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !265, file: !325, line: 95, type: !702, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !704, retainedNodes: !705)
!702 = !DISubroutineType(types: !703)
!703 = !{!9, !265}
!704 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !265, file: !325, line: 95, type: !702, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!705 = !{!700}
!706 = !DILocation(line: 95, column: 27, scope: !701, inlinedAt: !707)
!707 = !DILocation(line: 140, column: 20, scope: !663, inlinedAt: !667)
!708 = !DILocation(line: 96, column: 9, scope: !701, inlinedAt: !707)
!709 = !DILocalVariable(name: "addr", arg: 1, scope: !710, file: !230, line: 600, type: !9)
!710 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h7a84f6f995053c6dE", scope: !35, file: !230, line: 600, type: !711, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !713)
!711 = !DISubroutineType(types: !712)
!712 = !{!253, !9}
!713 = !{!709}
!714 = !DILocation(line: 600, column: 29, scope: !710, inlinedAt: !715)
!715 = !DILocation(line: 216, column: 41, scope: !655, inlinedAt: !661)
!716 = !DILocation(line: 606, column: 14, scope: !710, inlinedAt: !715)
!717 = !DILocalVariable(name: "ptr", arg: 1, scope: !718, file: !370, line: 197, type: !253)
!718 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !371, file: !370, line: 197, type: !429, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !431, retainedNodes: !719)
!719 = !{!717}
!720 = !DILocation(line: 197, column: 39, scope: !718, inlinedAt: !721)
!721 = !DILocation(line: 216, column: 18, scope: !655, inlinedAt: !661)
!722 = !DILocalVariable(name: "ptr", arg: 1, scope: !723, file: !370, line: 200, type: !253)
!723 = !DILexicalBlockFile(scope: !724, file: !370, discriminator: 0)
!724 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !438, file: !335, line: 2507, type: !440, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !725)
!725 = !{!722}
!726 = !DILocation(line: 200, column: 13, scope: !723, inlinedAt: !727)
!727 = !DILocation(line: 2519, column: 13, scope: !728, inlinedAt: !721)
!728 = !DILexicalBlockFile(scope: !718, file: !335, discriminator: 0)
!729 = !DILocalVariable(name: "self", arg: 1, scope: !730, file: !418, line: 34, type: !253)
!730 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !448, file: !418, line: 34, type: !449, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !731)
!731 = !{!729}
!732 = !DILocation(line: 34, column: 26, scope: !730, inlinedAt: !733)
!733 = !DILocation(line: 200, column: 138, scope: !723, inlinedAt: !727)
!734 = !DILocation(line: 201, column: 13, scope: !718, inlinedAt: !721)
!735 = !DILocation(line: 326, column: 9, scope: !671, inlinedAt: !674)
!736 = !DILocation(line: 773, column: 42, scope: !505, inlinedAt: !511)
!737 = !DILocalVariable(name: "self", arg: 1, scope: !738, file: !418, line: 58, type: !253)
!738 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !448, file: !418, line: 58, type: !739, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !742, retainedNodes: !741)
!739 = !DISubroutineType(types: !740)
!740 = !{!518, !253}
!741 = !{!737}
!742 = !{!280, !743}
!743 = !DITemplateTypeParameter(name: "U", type: !7)
!744 = !DILocation(line: 58, column: 26, scope: !738, inlinedAt: !745)
!745 = !DILocation(line: 774, column: 29, scope: !505, inlinedAt: !511)
!746 = !DILocation(line: 59, column: 9, scope: !738, inlinedAt: !745)
!747 = !DILocation(line: 129, column: 5, scope: !513, inlinedAt: !522)
!748 = !DILocation(line: 135, column: 36, scope: !513, inlinedAt: !522)
!749 = !DILocation(line: 135, column: 14, scope: !513, inlinedAt: !522)
!750 = !DILocalVariable(name: "ptr", arg: 1, scope: !751, file: !370, line: 197, type: !407)
!751 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he8683aef514a6132E", scope: !270, file: !370, line: 197, type: !752, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !754, retainedNodes: !755)
!752 = !DISubroutineType(types: !753)
!753 = !{!270, !407}
!754 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he8683aef514a6132E", scope: !270, file: !370, line: 197, type: !752, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!755 = !{!750}
!756 = !DILocation(line: 197, column: 39, scope: !751, inlinedAt: !757)
!757 = !DILocation(line: 519, column: 18, scope: !496, inlinedAt: !503)
!758 = !DILocalVariable(name: "ptr", arg: 1, scope: !759, file: !370, line: 200, type: !407)
!759 = !DILexicalBlockFile(scope: !760, file: !370, discriminator: 0)
!760 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6f58bdb89f5ea48aE", scope: !438, file: !335, line: 2507, type: !761, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !763)
!761 = !DISubroutineType(types: !762)
!762 = !{null, !407}
!763 = !{!758}
!764 = !DILocation(line: 200, column: 13, scope: !759, inlinedAt: !765)
!765 = !DILocation(line: 2519, column: 13, scope: !766, inlinedAt: !757)
!766 = !DILexicalBlockFile(scope: !751, file: !335, discriminator: 0)
!767 = !DILocalVariable(name: "self", arg: 1, scope: !768, file: !418, line: 34, type: !407)
!768 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6319ee7e7a72623bE", scope: !448, file: !418, line: 34, type: !769, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !771)
!769 = !DISubroutineType(types: !770)
!770 = !{!353, !407}
!771 = !{!767}
!772 = !DILocation(line: 34, column: 26, scope: !768, inlinedAt: !773)
!773 = !DILocation(line: 200, column: 138, scope: !759, inlinedAt: !765)
!774 = !DILocation(line: 201, column: 13, scope: !751, inlinedAt: !757)
!775 = !DILocation(line: 178, column: 18, scope: !458)
!776 = !DILocation(line: 178, column: 72, scope: !458)
!777 = !DILocation(line: 181, column: 34, scope: !467)
!778 = !DILocation(line: 186, column: 6, scope: !458)
!779 = !DILocation(line: 181, column: 79, scope: !467)
!780 = !DILocation(line: 92, column: 21, scope: !530, inlinedAt: !535)
!781 = !DILocalVariable(name: "self", scope: !782, file: !313, line: 128, type: !651, align: 8)
!782 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !259, file: !313, line: 128, type: !646, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !649, retainedNodes: !783)
!783 = !{!781}
!784 = !DILocation(line: 128, column: 23, scope: !782, inlinedAt: !785)
!785 = !DILocation(line: 98, column: 29, scope: !530, inlinedAt: !535)
!786 = !DILocalVariable(name: "self", scope: !787, file: !313, line: 139, type: !651, align: 8)
!787 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !259, file: !313, line: 139, type: !646, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !664, retainedNodes: !788)
!788 = !{!786}
!789 = !DILocation(line: 139, column: 24, scope: !787, inlinedAt: !790)
!790 = !DILocation(line: 98, column: 44, scope: !530, inlinedAt: !535)
!791 = !DILocalVariable(name: "self", arg: 1, scope: !792, file: !325, line: 95, type: !265)
!792 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !265, file: !325, line: 95, type: !702, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !704, retainedNodes: !793)
!793 = !{!791}
!794 = !DILocation(line: 95, column: 27, scope: !792, inlinedAt: !795)
!795 = !DILocation(line: 140, column: 20, scope: !787, inlinedAt: !790)
!796 = !DILocation(line: 1543, column: 9, scope: !524, inlinedAt: !529)
!797 = !DILocation(line: 96, column: 9, scope: !792, inlinedAt: !795)
!798 = !DILocation(line: 98, column: 9, scope: !530, inlinedAt: !535)
!799 = !DILocation(line: 181, column: 31, scope: !467)
!800 = !DILocation(line: 181, column: 56, scope: !467)
!801 = !DILocalVariable(name: "layout", scope: !802, file: !248, line: 169, type: !259, align: 8)
!802 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h0df22896c6793412E", scope: !249, file: !248, line: 169, type: !531, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !803)
!803 = !{!801}
!804 = !DILocation(line: 169, column: 28, scope: !802, inlinedAt: !805)
!805 = !DILocation(line: 181, column: 43, scope: !467)
!806 = !DILocalVariable(name: "self", scope: !807, file: !313, line: 128, type: !651, align: 8)
!807 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h0d01c3d3e510f0d3E", scope: !259, file: !313, line: 128, type: !646, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !649, retainedNodes: !808)
!808 = !{!806}
!809 = !DILocation(line: 128, column: 23, scope: !807, inlinedAt: !810)
!810 = !DILocation(line: 170, column: 41, scope: !802, inlinedAt: !805)
!811 = !DILocalVariable(name: "self", scope: !812, file: !313, line: 139, type: !651, align: 8)
!812 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h7c855db2a2f72781E", scope: !259, file: !313, line: 139, type: !646, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !664, retainedNodes: !813)
!813 = !{!811}
!814 = !DILocation(line: 139, column: 24, scope: !812, inlinedAt: !815)
!815 = !DILocation(line: 170, column: 56, scope: !802, inlinedAt: !805)
!816 = !DILocalVariable(name: "self", arg: 1, scope: !817, file: !325, line: 95, type: !265)
!817 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hc92846131285380cE", scope: !265, file: !325, line: 95, type: !702, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !704, retainedNodes: !818)
!818 = !{!816}
!819 = !DILocation(line: 95, column: 27, scope: !817, inlinedAt: !820)
!820 = !DILocation(line: 140, column: 20, scope: !812, inlinedAt: !815)
!821 = !DILocation(line: 96, column: 9, scope: !817, inlinedAt: !820)
!822 = !DILocation(line: 170, column: 14, scope: !802, inlinedAt: !805)
!823 = !DILocation(line: 182, column: 40, scope: !469)
!824 = !DILocalVariable(name: "ptr", arg: 1, scope: !825, file: !370, line: 222, type: !253)
!825 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h52081ad52fd37652E", scope: !371, file: !370, line: 222, type: !826, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !828, retainedNodes: !829)
!826 = !DISubroutineType(types: !827)
!827 = !{!539, !253}
!828 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h52081ad52fd37652E", scope: !371, file: !370, line: 222, type: !826, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !279)
!829 = !{!824}
!830 = !DILocation(line: 222, column: 22, scope: !825, inlinedAt: !605)
!831 = !DILocalVariable(name: "self", arg: 1, scope: !832, file: !418, line: 34, type: !253)
!832 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !448, file: !418, line: 34, type: !449, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !833)
!833 = !{!831}
!834 = !DILocation(line: 34, column: 26, scope: !832, inlinedAt: !835)
!835 = !DILocation(line: 223, column: 17, scope: !825, inlinedAt: !605)
!836 = !DILocalVariable(name: "ptr", arg: 1, scope: !837, file: !418, line: 36, type: !253)
!837 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hba8aba3a6a017e12E", scope: !838, file: !418, line: 36, type: !449, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !839)
!838 = !DINamespace(name: "is_null", scope: !448)
!839 = !{!836}
!840 = !DILocation(line: 36, column: 25, scope: !837, inlinedAt: !841)
!841 = !DILocation(line: 51, column: 18, scope: !832, inlinedAt: !835)
!842 = !DILocalVariable(name: "self", arg: 1, scope: !843, file: !418, line: 210, type: !253)
!843 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hb17e272575a1a09cE", scope: !448, file: !418, line: 210, type: !844, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !846)
!844 = !DISubroutineType(types: !845)
!845 = !{!9, !253}
!846 = !{!842}
!847 = !DILocation(line: 210, column: 17, scope: !843, inlinedAt: !848)
!848 = !DILocation(line: 37, column: 17, scope: !837, inlinedAt: !841)
!849 = !DILocalVariable(name: "self", arg: 1, scope: !850, file: !418, line: 58, type: !253)
!850 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !448, file: !418, line: 58, type: !739, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !742, retainedNodes: !851)
!851 = !{!849}
!852 = !DILocation(line: 58, column: 26, scope: !850, inlinedAt: !853)
!853 = !DILocation(line: 214, column: 38, scope: !843, inlinedAt: !848)
!854 = !DILocalVariable(name: "ptr", arg: 1, scope: !855, file: !370, line: 197, type: !253)
!855 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h7f6fe77c136c4f9eE", scope: !371, file: !370, line: 197, type: !429, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !431, retainedNodes: !856)
!856 = !{!854}
!857 = !DILocation(line: 197, column: 39, scope: !855, inlinedAt: !858)
!858 = !DILocation(line: 225, column: 27, scope: !825, inlinedAt: !605)
!859 = !DILocalVariable(name: "ptr", arg: 1, scope: !860, file: !370, line: 200, type: !253)
!860 = !DILexicalBlockFile(scope: !861, file: !370, discriminator: 0)
!861 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha5ea1ff085ac6204E", scope: !438, file: !335, line: 2507, type: !440, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !862)
!862 = !{!859}
!863 = !DILocation(line: 200, column: 13, scope: !860, inlinedAt: !864)
!864 = !DILocation(line: 2519, column: 13, scope: !865, inlinedAt: !858)
!865 = !DILexicalBlockFile(scope: !855, file: !335, discriminator: 0)
!866 = !DILocalVariable(name: "self", arg: 1, scope: !867, file: !418, line: 34, type: !253)
!867 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf9add65daa3ee443E", scope: !448, file: !418, line: 34, type: !449, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !868)
!868 = !{!866}
!869 = !DILocation(line: 34, column: 26, scope: !867, inlinedAt: !870)
!870 = !DILocation(line: 200, column: 138, scope: !860, inlinedAt: !864)
!871 = !DILocation(line: 214, column: 18, scope: !843, inlinedAt: !848)
!872 = !DILocation(line: 37, column: 13, scope: !837, inlinedAt: !841)
!873 = !DILocation(line: 223, column: 12, scope: !825, inlinedAt: !605)
!874 = !DILocation(line: 227, column: 13, scope: !825, inlinedAt: !605)
!875 = !DILocation(line: 223, column: 9, scope: !825, inlinedAt: !605)
!876 = !DILocation(line: 201, column: 13, scope: !855, inlinedAt: !858)
!877 = !DILocation(line: 225, column: 13, scope: !825, inlinedAt: !605)
!878 = !DILocation(line: 1208, column: 15, scope: !537, inlinedAt: !575)
!879 = !DILocation(line: 1208, column: 9, scope: !537, inlinedAt: !575)
!880 = !DILocation(line: 1210, column: 21, scope: !537, inlinedAt: !575)
!881 = !DILocation(line: 1210, column: 28, scope: !537, inlinedAt: !575)
!882 = !DILocation(line: 1209, column: 18, scope: !537, inlinedAt: !575)
!883 = !DILocation(line: 1209, column: 18, scope: !573, inlinedAt: !575)
!884 = !DILocation(line: 1209, column: 24, scope: !573, inlinedAt: !575)
!885 = !DILocation(line: 1209, column: 28, scope: !537, inlinedAt: !575)
!886 = !DILocation(line: 1948, column: 15, scope: !579, inlinedAt: !605)
!887 = !DILocation(line: 1948, column: 9, scope: !579, inlinedAt: !605)
!888 = !DILocation(line: 1949, column: 16, scope: !579, inlinedAt: !605)
!889 = !DILocation(line: 1949, column: 16, scope: !603, inlinedAt: !605)
!890 = !DILocation(line: 1949, column: 22, scope: !603, inlinedAt: !605)
!891 = !DILocation(line: 1949, column: 45, scope: !579, inlinedAt: !605)
!892 = !DILocation(line: 1950, column: 23, scope: !577, inlinedAt: !605)
!893 = !DILocation(line: 1950, column: 48, scope: !579, inlinedAt: !605)
!894 = !DILocation(line: 182, column: 21, scope: !471)
!895 = !DILocation(line: 182, column: 27, scope: !493)
!896 = !DILocation(line: 517, column: 39, scope: !681, inlinedAt: !685)
!897 = !DILocalVariable(name: "self", arg: 1, scope: !898, file: !370, line: 325, type: !371)
!898 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h79f0f95f4a30b1dfE", scope: !371, file: !370, line: 325, type: !374, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !376, retainedNodes: !899)
!899 = !{!897}
!900 = !DILocation(line: 325, column: 25, scope: !898, inlinedAt: !901)
!901 = !DILocation(line: 519, column: 75, scope: !681, inlinedAt: !685)
!902 = !DILocation(line: 326, column: 9, scope: !898, inlinedAt: !901)
!903 = !DILocation(line: 773, column: 42, scope: !687, inlinedAt: !691)
!904 = !DILocalVariable(name: "self", arg: 1, scope: !905, file: !418, line: 58, type: !253)
!905 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2efc7fde0d52cad1E", scope: !448, file: !418, line: 58, type: !739, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !742, retainedNodes: !906)
!906 = !{!904}
!907 = !DILocation(line: 58, column: 26, scope: !905, inlinedAt: !908)
!908 = !DILocation(line: 774, column: 29, scope: !687, inlinedAt: !691)
!909 = !DILocation(line: 59, column: 9, scope: !905, inlinedAt: !908)
!910 = !DILocation(line: 129, column: 5, scope: !693, inlinedAt: !697)
!911 = !DILocation(line: 135, column: 36, scope: !693, inlinedAt: !697)
!912 = !DILocation(line: 135, column: 14, scope: !693, inlinedAt: !697)
!913 = !DILocalVariable(name: "ptr", arg: 1, scope: !914, file: !370, line: 197, type: !407)
!914 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17he8683aef514a6132E", scope: !270, file: !370, line: 197, type: !752, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, declaration: !754, retainedNodes: !915)
!915 = !{!913}
!916 = !DILocation(line: 197, column: 39, scope: !914, inlinedAt: !917)
!917 = !DILocation(line: 519, column: 18, scope: !681, inlinedAt: !685)
!918 = !DILocalVariable(name: "ptr", arg: 1, scope: !919, file: !370, line: 200, type: !407)
!919 = !DILexicalBlockFile(scope: !920, file: !370, discriminator: 0)
!920 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6f58bdb89f5ea48aE", scope: !438, file: !335, line: 2507, type: !761, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !921)
!921 = !{!918}
!922 = !DILocation(line: 200, column: 13, scope: !919, inlinedAt: !923)
!923 = !DILocation(line: 2519, column: 13, scope: !924, inlinedAt: !917)
!924 = !DILexicalBlockFile(scope: !914, file: !335, discriminator: 0)
!925 = !DILocalVariable(name: "self", arg: 1, scope: !926, file: !418, line: 34, type: !407)
!926 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h6319ee7e7a72623bE", scope: !448, file: !418, line: 34, type: !769, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !279, retainedNodes: !927)
!927 = !{!925}
!928 = !DILocation(line: 34, column: 26, scope: !926, inlinedAt: !929)
!929 = !DILocation(line: 200, column: 138, scope: !919, inlinedAt: !923)
!930 = !DILocation(line: 201, column: 13, scope: !914, inlinedAt: !917)
!931 = !DILocation(line: 183, column: 17, scope: !471)
!932 = !DILocation(line: 184, column: 13, scope: !458)
!933 = !DILocation(line: 1961, column: 23, scope: !625, inlinedAt: !629)
!934 = distinct !DISubprogram(name: "into_raw<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h4a0949f76c9ea37fE", scope: !936, file: !935, line: 1051, type: !938, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !944, retainedNodes: !942)
!935 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!936 = !DINamespace(name: "{impl#7}", scope: !937)
!937 = !DINamespace(name: "boxed", scope: !250)
!938 = !DISubroutineType(types: !939)
!939 = !{!940, !941}
!940 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut bool", baseType: !353, size: 64, align: 64, dwarfAddressSpace: 0)
!941 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<bool, alloc::alloc::Global>", baseType: !353, size: 64, align: 64, dwarfAddressSpace: 0)
!942 = !{!943}
!943 = !DILocalVariable(name: "b", arg: 1, scope: !934, file: !935, line: 1051, type: !941)
!944 = !{!945, !946}
!945 = !DITemplateTypeParameter(name: "T", type: !353)
!946 = !DITemplateTypeParameter(name: "A", type: !305)
!947 = !DILocation(line: 1051, column: 21, scope: !934)
!948 = !DILocalVariable(name: "b", arg: 1, scope: !949, file: !935, line: 1103, type: !941)
!949 = distinct !DISubprogram(name: "into_raw_with_allocator<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17ha99f88e382fd3560E", scope: !936, file: !935, line: 1103, type: !950, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !944, retainedNodes: !956)
!950 = !DISubroutineType(types: !951)
!951 = !{!952, !941}
!952 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut bool, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !953, templateParams: !23, identifier: "32b34ed20aa78da63cd7d7f4b83a0a3f")
!953 = !{!954, !955}
!954 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !952, file: !2, baseType: !940, size: 64, align: 64)
!955 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !952, file: !2, baseType: !305, align: 8, offset: 64)
!956 = !{!948, !957, !971}
!957 = !DILocalVariable(name: "leaked", scope: !958, file: !935, line: 1104, type: !959, align: 8)
!958 = distinct !DILexicalBlock(scope: !949, file: !935, line: 1104, column: 9)
!959 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<bool>", scope: !960, file: !2, size: 64, align: 64, elements: !961, templateParams: !967, identifier: "8e8ede9ddc016ee3f8d149190a261de0")
!960 = !DINamespace(name: "unique", scope: !35)
!961 = !{!962, !968}
!962 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !959, file: !2, baseType: !963, size: 64, align: 64)
!963 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<bool>", scope: !271, file: !2, size: 64, align: 64, elements: !964, templateParams: !967, identifier: "d7cf1ec751b6ac7732b3ecd0c5e3fa2e")
!964 = !{!965}
!965 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !963, file: !2, baseType: !966, size: 64, align: 64)
!966 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const bool", baseType: !353, size: 64, align: 64, dwarfAddressSpace: 0)
!967 = !{!945}
!968 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !959, file: !2, baseType: !969, align: 8)
!969 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<bool>", scope: !970, file: !2, align: 8, elements: !23, templateParams: !967, identifier: "e5709618f8756784eb2647141cbc845e")
!970 = !DINamespace(name: "marker", scope: !36)
!971 = !DILocalVariable(name: "alloc", scope: !958, file: !935, line: 1104, type: !305, align: 1)
!972 = !DILocation(line: 1103, column: 36, scope: !949, inlinedAt: !973)
!973 = !DILocation(line: 1052, column: 9, scope: !934)
!974 = !DILocalVariable(name: "b", arg: 1, scope: !975, file: !935, line: 1115, type: !941)
!975 = distinct !DISubprogram(name: "into_unique<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h442f3cefdda7a8b6E", scope: !936, file: !935, line: 1115, type: !976, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !944, retainedNodes: !982)
!976 = !DISubroutineType(types: !977)
!977 = !{!978, !941}
!978 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<bool>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !979, templateParams: !23, identifier: "5042976d146747fa28e2c2fd481bcbf4")
!979 = !{!980, !981}
!980 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !978, file: !2, baseType: !959, size: 64, align: 64)
!981 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !978, file: !2, baseType: !305, align: 8, offset: 64)
!982 = !{!974, !983}
!983 = !DILocalVariable(name: "alloc", scope: !984, file: !935, line: 1121, type: !305, align: 1)
!984 = distinct !DILexicalBlock(scope: !975, file: !935, line: 1121, column: 9)
!985 = !DILocation(line: 1115, column: 24, scope: !975, inlinedAt: !986)
!986 = !DILocation(line: 1104, column: 31, scope: !949, inlinedAt: !973)
!987 = !DILocalVariable(name: "src", scope: !988, file: !230, line: 1146, type: !995, align: 8)
!988 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h14b0fc27360e7c12E", scope: !35, file: !230, line: 1146, type: !989, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !993, retainedNodes: !992)
!989 = !DISubroutineType(types: !990)
!990 = !{null, !991}
!991 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !305, size: 64, align: 64, dwarfAddressSpace: 0)
!992 = !{!987}
!993 = !{!994}
!994 = !DITemplateTypeParameter(name: "T", type: !305)
!995 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !305, size: 64, align: 64, dwarfAddressSpace: 0)
!996 = !DILocation(line: 1146, column: 29, scope: !988, inlinedAt: !997)
!997 = !DILocation(line: 1121, column: 30, scope: !975, inlinedAt: !986)
!998 = !DILocalVariable(name: "b", arg: 1, scope: !999, file: !935, line: 1174, type: !941)
!999 = distinct !DISubprogram(name: "leak<bool, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h0018ceacc6f8d5bcE", scope: !936, file: !935, line: 1174, type: !1000, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !944, retainedNodes: !1003)
!1000 = !DISubroutineType(types: !1001)
!1001 = !{!1002, !941}
!1002 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut bool", baseType: !353, size: 64, align: 64, dwarfAddressSpace: 0)
!1003 = !{!998}
!1004 = !DILocation(line: 1174, column: 21, scope: !999, inlinedAt: !1005)
!1005 = !DILocation(line: 1122, column: 23, scope: !984, inlinedAt: !986)
!1006 = !DILocalVariable(name: "value", arg: 1, scope: !1007, file: !1008, line: 70, type: !941)
!1007 = distinct !DISubprogram(name: "new<alloc::boxed::Box<bool, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hd4d5107c1ecfedc9E", scope: !1009, file: !1008, line: 70, type: !1016, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1014, declaration: !1018, retainedNodes: !1019)
!1008 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1009 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<bool, alloc::alloc::Global>>", scope: !1010, file: !2, size: 64, align: 64, elements: !1012, templateParams: !1014, identifier: "a7eb9627a342d3053078c5784feceb03")
!1010 = !DINamespace(name: "manually_drop", scope: !1011)
!1011 = !DINamespace(name: "mem", scope: !36)
!1012 = !{!1013}
!1013 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1009, file: !2, baseType: !941, size: 64, align: 64)
!1014 = !{!1015}
!1015 = !DITemplateTypeParameter(name: "T", type: !941)
!1016 = !DISubroutineType(types: !1017)
!1017 = !{!1009, !941}
!1018 = !DISubprogram(name: "new<alloc::boxed::Box<bool, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hd4d5107c1ecfedc9E", scope: !1009, file: !1008, line: 70, type: !1016, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1014)
!1019 = !{!1006}
!1020 = !DILocation(line: 70, column: 22, scope: !1007, inlinedAt: !1021)
!1021 = !DILocation(line: 1178, column: 24, scope: !999, inlinedAt: !1005)
!1022 = !DILocation(line: 1104, column: 22, scope: !958, inlinedAt: !973)
!1023 = !DILocation(line: 1121, column: 13, scope: !984, inlinedAt: !986)
!1024 = !DILocalVariable(name: "self", arg: 1, scope: !1025, file: !1008, line: 152, type: !1032)
!1025 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<bool, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h19cf329c65738cacE", scope: !1026, file: !1008, line: 152, type: !1027, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1014, retainedNodes: !1031)
!1026 = !DINamespace(name: "{impl#2}", scope: !1010)
!1027 = !DISubroutineType(types: !1028)
!1028 = !{!1029, !1030}
!1029 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<bool, alloc::alloc::Global>", baseType: !941, size: 64, align: 64, dwarfAddressSpace: 0)
!1030 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<bool, alloc::alloc::Global>>", baseType: !1009, size: 64, align: 64, dwarfAddressSpace: 0)
!1031 = !{!1024}
!1032 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<bool, alloc::alloc::Global>>", baseType: !1009, size: 64, align: 64, dwarfAddressSpace: 0)
!1033 = !DILocation(line: 152, column: 14, scope: !1025, inlinedAt: !1021)
!1034 = !DILocalVariable(name: "self", scope: !1035, file: !1036, line: 106, type: !959, align: 8)
!1035 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0e21c0f8dffc49b5E", scope: !959, file: !1036, line: 106, type: !1037, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, declaration: !1039, retainedNodes: !1040)
!1036 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1037 = !DISubroutineType(types: !1038)
!1038 = !{!940, !959}
!1039 = !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0e21c0f8dffc49b5E", scope: !959, file: !1036, line: 106, type: !1037, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !967)
!1040 = !{!1034}
!1041 = !DILocation(line: 106, column: 25, scope: !1035, inlinedAt: !1042)
!1042 = !DILocation(line: 1178, column: 52, scope: !999, inlinedAt: !1005)
!1043 = !DILocation(line: 1104, column: 14, scope: !958, inlinedAt: !973)
!1044 = !DILocalVariable(name: "pointer", arg: 1, scope: !1045, file: !1036, line: 194, type: !963)
!1045 = distinct !DISubprogram(name: "from<bool>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h5f451945d54a6191E", scope: !1046, file: !1036, line: 194, type: !1047, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, retainedNodes: !1049)
!1046 = !DINamespace(name: "{impl#11}", scope: !960)
!1047 = !DISubroutineType(types: !1048)
!1048 = !{!959, !963}
!1049 = !{!1044}
!1050 = !DILocation(line: 194, column: 13, scope: !1045, inlinedAt: !1051)
!1051 = !DILocation(line: 184, column: 9, scope: !1052, inlinedAt: !1058)
!1052 = distinct !DISubprogram(name: "from<bool>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h649e46d7aa7fda74E", scope: !1053, file: !1036, line: 183, type: !1054, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, retainedNodes: !1056)
!1053 = !DINamespace(name: "{impl#10}", scope: !960)
!1054 = !DISubroutineType(types: !1055)
!1055 = !{!959, !1002}
!1056 = !{!1057}
!1057 = !DILocalVariable(name: "reference", arg: 1, scope: !1052, file: !1036, line: 183, type: !940)
!1058 = !DILocation(line: 1122, column: 10, scope: !984, inlinedAt: !986)
!1059 = !DILocalVariable(name: "self", scope: !1060, file: !1036, line: 106, type: !959, align: 8)
!1060 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h0e21c0f8dffc49b5E", scope: !959, file: !1036, line: 106, type: !1037, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, declaration: !1039, retainedNodes: !1061)
!1061 = !{!1059}
!1062 = !DILocation(line: 106, column: 25, scope: !1060, inlinedAt: !1063)
!1063 = !DILocation(line: 1105, column: 17, scope: !958, inlinedAt: !973)
!1064 = !DILocalVariable(name: "self", arg: 1, scope: !1065, file: !370, line: 325, type: !963)
!1065 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1263bc2880b8ef99E", scope: !963, file: !370, line: 325, type: !1066, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, declaration: !1068, retainedNodes: !1069)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{!940, !963}
!1068 = !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1263bc2880b8ef99E", scope: !963, file: !370, line: 325, type: !1066, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !967)
!1069 = !{!1064}
!1070 = !DILocation(line: 325, column: 25, scope: !1065, inlinedAt: !1071)
!1071 = !DILocation(line: 107, column: 22, scope: !1060, inlinedAt: !1063)
!1072 = !DILocation(line: 71, column: 9, scope: !1007, inlinedAt: !1021)
!1073 = !DILocalVariable(name: "self", arg: 1, scope: !1074, file: !370, line: 325, type: !963)
!1074 = distinct !DISubprogram(name: "as_ptr<bool>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h1263bc2880b8ef99E", scope: !963, file: !370, line: 325, type: !1066, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, declaration: !1068, retainedNodes: !1075)
!1075 = !{!1073}
!1076 = !DILocation(line: 325, column: 25, scope: !1074, inlinedAt: !1077)
!1077 = !DILocation(line: 107, column: 22, scope: !1035, inlinedAt: !1042)
!1078 = !DILocation(line: 326, column: 9, scope: !1074, inlinedAt: !1077)
!1079 = !DILocation(line: 183, column: 13, scope: !1052, inlinedAt: !1058)
!1080 = !DILocalVariable(name: "reference", arg: 1, scope: !1081, file: !370, line: 809, type: !940)
!1081 = distinct !DISubprogram(name: "from<bool>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h8b5c67d92c07722eE", scope: !1082, file: !370, line: 809, type: !1083, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, retainedNodes: !1085)
!1082 = !DINamespace(name: "{impl#17}", scope: !271)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!963, !1002}
!1085 = !{!1080}
!1086 = !DILocation(line: 809, column: 13, scope: !1081, inlinedAt: !1087)
!1087 = !DILocation(line: 184, column: 20, scope: !1052, inlinedAt: !1058)
!1088 = !DILocation(line: 811, column: 18, scope: !1081, inlinedAt: !1087)
!1089 = !DILocation(line: 326, column: 9, scope: !1065, inlinedAt: !1071)
!1090 = !DILocation(line: 1105, column: 9, scope: !958, inlinedAt: !973)
!1091 = !DILocation(line: 1053, column: 6, scope: !934)
!1092 = distinct !DISubprogram(name: "main", linkageName: "_ZN10warning_UB4main17h6525b71e3686b204E", scope: !1094, file: !1093, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1095)
!1093 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "ce01d32baef3332ffa4ea3d7d457ff61")
!1094 = !DINamespace(name: "warning_UB", scope: null)
!1095 = !{!1096, !1098}
!1096 = !DILocalVariable(name: "a", scope: !1097, file: !1093, line: 11, type: !941, align: 8)
!1097 = distinct !DILexicalBlock(scope: !1092, file: !1093, line: 11, column: 5)
!1098 = !DILocalVariable(name: "raw", scope: !1099, file: !1093, line: 13, type: !1100, align: 8)
!1099 = distinct !DILexicalBlock(scope: !1097, file: !1093, line: 13, column: 5)
!1100 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !1101, size: 64, align: 64, dwarfAddressSpace: 0)
!1101 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!1102 = !DILocation(line: 11, column: 13, scope: !1092)
!1103 = !DILocalVariable(name: "x", arg: 1, scope: !1104, file: !935, line: 215, type: !353)
!1104 = distinct !DISubprogram(name: "new<bool>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hd6d3a6b75eb22838E", scope: !1105, file: !935, line: 215, type: !1106, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !967, retainedNodes: !1108)
!1105 = !DINamespace(name: "{impl#0}", scope: !937)
!1106 = !DISubroutineType(types: !1107)
!1107 = !{!941, !353}
!1108 = !{!1103}
!1109 = !DILocation(line: 215, column: 16, scope: !1104, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 11, column: 13, scope: !1092)
!1111 = !DILocation(line: 217, column: 9, scope: !1104, inlinedAt: !1110)
!1112 = !DILocation(line: 215, column: 5, scope: !1104, inlinedAt: !1110)
!1113 = !DILocation(line: 217, column: 18, scope: !1104, inlinedAt: !1110)
!1114 = !DILocation(line: 11, column: 9, scope: !1097)
!1115 = !DILocation(line: 13, column: 15, scope: !1097)
!1116 = !DILocation(line: 13, column: 9, scope: !1099)
!1117 = !DILocation(line: 15, column: 9, scope: !1099)
!1118 = !DILocation(line: 18, column: 2, scope: !1092)
