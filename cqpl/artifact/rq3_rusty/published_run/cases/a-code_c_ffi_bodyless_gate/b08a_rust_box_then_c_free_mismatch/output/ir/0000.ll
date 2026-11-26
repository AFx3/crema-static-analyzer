; ModuleID = '/tmp/project/target/debug/deps/b08a_rust_box_then_c_free_mismatch-ca580361661b301a.ll'
source_filename = "1psbi708n2sq8mwi"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<[u8; 32]>" = type {}
%"alloc::alloc::Global" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb735934e76154dd4E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f68ac8ae54bf742E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hfc8dc8c04abbb312E(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17habd40ebfeffb90caE(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h6c02583e9121a8a5E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !147, metadata !DIExpression()), !dbg !153
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !148, metadata !DIExpression()), !dbg !154
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !149, metadata !DIExpression()), !dbg !155
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !150, metadata !DIExpression()), !dbg !156
  store ptr %main, ptr %_8, align 8, !dbg !157
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !158
  store i64 %0, ptr %_5, align 8, !dbg !158
  %v = load i64, ptr %_5, align 8, !dbg !159, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !159
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !151, metadata !DIExpression()), !dbg !160
  ret i64 %v, !dbg !161
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hfc8dc8c04abbb312E(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h39853b22dfaa1d92E"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f68ac8ae54bf742E"(ptr %_1) unnamed_addr #2 !dbg !205 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !214, metadata !DIExpression()), !dbg !219
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !215, metadata !DIExpression()), !dbg !219
  %0 = load ptr, ptr %_1, align 8, !dbg !219, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h2db19b85d2c03466E(ptr %0), !dbg !219
  ret i32 %_0, !dbg !219
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h2db19b85d2c03466E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !220 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !224, metadata !DIExpression()), !dbg !226
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !225, metadata !DIExpression()), !dbg !226
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !226

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !226, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !226
  %4 = load i32, ptr %3, align 8, !dbg !226, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !226
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !226
  resume { ptr, i32 } %6, !dbg !226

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
  ret i32 %_0, !dbg !226
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17habd40ebfeffb90caE(ptr %_1) unnamed_addr #2 !dbg !227 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !229, metadata !DIExpression()), !dbg !233
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !230, metadata !DIExpression()), !dbg !233
  call void %_1(), !dbg !233
  ret void, !dbg !233
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb735934e76154dd4E"(ptr align 8 %_1) unnamed_addr #2 !dbg !234 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !239, metadata !DIExpression()), !dbg !242
  ret void, !dbg !242
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h39853b22dfaa1d92E"() unnamed_addr #2 !dbg !243 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !248, metadata !DIExpression()), !dbg !250
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !249, metadata !DIExpression()), !dbg !250
  ret i8 0, !dbg !251
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17ha62ba3cdcd98f4f6E(i64 %size, i64 %align) unnamed_addr #2 !dbg !252 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !312, metadata !DIExpression()), !dbg !286
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !260, metadata !DIExpression()), !dbg !315
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !316, metadata !DIExpression()), !dbg !324
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !286
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !261, metadata !DIExpression()), !dbg !326
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !323, metadata !DIExpression()), !dbg !327
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !328, metadata !DIExpression()), !dbg !335
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !337, metadata !DIExpression()), !dbg !346
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !349, metadata !DIExpression()), !dbg !360
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !362, metadata !DIExpression()), !dbg !369
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !262, metadata !DIExpression()), !dbg !371
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !313, metadata !DIExpression()), !dbg !372
  call void @llvm.dbg.declare(metadata ptr %self, metadata !373, metadata !DIExpression()), !dbg !383
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !392
  store i64 %size, ptr %0, align 8, !dbg !392
  store i64 %align, ptr %layout, align 8, !dbg !392
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !393
  %2 = load i64, ptr %1, align 8, !dbg !393, !range !394, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !393
  %4 = load i64, ptr %3, align 8, !dbg !393, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h4c90201c695a90a9E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !393
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !393
  %6 = load ptr, ptr %_4, align 8, !dbg !395, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !395
  %8 = icmp eq i64 %7, 0, !dbg !395
  %_5 = select i1 %8, i64 1, i64 0, !dbg !395
  %9 = icmp eq i64 %_5, 0, !dbg !396
  br i1 %9, label %bb3, label %bb1, !dbg !396

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !397
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !397, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !397
  %ptr.1 = load i64, ptr %11, align 8, !dbg !397, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !397
  store ptr %ptr.0, ptr %12, align 8, !dbg !397
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !397
  store i64 %ptr.1, ptr %13, align 8, !dbg !397
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !273, metadata !DIExpression()), !dbg !398
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !390, metadata !DIExpression()), !dbg !399
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !400, metadata !DIExpression()), !dbg !406
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !408, metadata !DIExpression()), !dbg !418
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !420
  store ptr %ptr.0, ptr %14, align 8, !dbg !420
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !420
  store i64 %ptr.1, ptr %15, align 8, !dbg !420
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !421, metadata !DIExpression()), !dbg !429
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !431
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !432, metadata !DIExpression()), !dbg !438
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !440, metadata !DIExpression()), !dbg !448
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !451, metadata !DIExpression()), !dbg !457
  store ptr %ptr.0, ptr %self, align 8, !dbg !459
  %_16 = load ptr, ptr %self, align 8, !dbg !460, !noundef !23
  ret ptr %_16, !dbg !461

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !462
  %17 = load i64, ptr %16, align 8, !dbg !462, !range !394, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !462
  %19 = load i64, ptr %18, align 8, !dbg !462, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #10, !dbg !462
  unreachable, !dbg !462

bb2:                                              ; No predecessors!
  unreachable, !dbg !395
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h4c90201c695a90a9E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !463 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !477, metadata !DIExpression()), !dbg !499
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !500
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !507, metadata !DIExpression()), !dbg !500
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !509
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !515, metadata !DIExpression()), !dbg !509
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !517
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !526, metadata !DIExpression()), !dbg !517
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !528
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !528
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !541, metadata !DIExpression()), !dbg !579
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !581, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !611, metadata !DIExpression()), !dbg !633
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !629, metadata !DIExpression()), !dbg !635
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !636, metadata !DIExpression()), !dbg !645
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !645
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !468, metadata !DIExpression()), !dbg !647
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !645
  store i64 %layout.0, ptr %1, align 8, !dbg !645
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !645
  store i64 %layout.1, ptr %2, align 8, !dbg !645
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !469, metadata !DIExpression()), !dbg !648
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !645
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !649, metadata !DIExpression()), !dbg !657
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !645
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !659, metadata !DIExpression()), !dbg !665
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !645
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !667, metadata !DIExpression()), !dbg !671
  %3 = zext i1 %zeroed to i8, !dbg !645
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !645
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !470, metadata !DIExpression()), !dbg !673
  call void @llvm.dbg.declare(metadata ptr %data, metadata !506, metadata !DIExpression()), !dbg !674
  call void @llvm.dbg.declare(metadata ptr %data, metadata !675, metadata !DIExpression()), !dbg !678
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !473, metadata !DIExpression()), !dbg !680
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !606, metadata !DIExpression()), !dbg !681
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !576, metadata !DIExpression()), !dbg !682
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !683
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !471, metadata !DIExpression()), !dbg !684
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !685, metadata !DIExpression()), !dbg !689
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !691, metadata !DIExpression()), !dbg !695
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !697, metadata !DIExpression()), !dbg !701
  %4 = icmp eq i64 %layout.1, 0, !dbg !703
  br i1 %4, label %bb2, label %bb1, !dbg !703

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !704
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !705, metadata !DIExpression()), !dbg !711
  store i64 %layout.0, ptr %_18, align 8, !dbg !713
  %_19 = load i64, ptr %_18, align 8, !dbg !713, !range !394, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !713
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !713
  %_22 = and i1 %_20, %_21, !dbg !713
  call void @llvm.assume(i1 %_22), !dbg !713
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !713
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !714, metadata !DIExpression()), !dbg !719
  %ptr = inttoptr i64 %_19 to ptr, !dbg !721
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !721
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !722, metadata !DIExpression()), !dbg !725
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !727, metadata !DIExpression()), !dbg !731
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !734, metadata !DIExpression()), !dbg !737
  store ptr %ptr, ptr %data, align 8, !dbg !739
  %_27 = load ptr, ptr %data, align 8, !dbg !740, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !740
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !514, metadata !DIExpression()), !dbg !741
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !742, metadata !DIExpression()), !dbg !749
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !751
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !525, metadata !DIExpression()), !dbg !752
  store ptr %_27, ptr %_30, align 8, !dbg !753
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !753
  store i64 0, ptr %5, align 8, !dbg !753
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !754
  %7 = load ptr, ptr %6, align 8, !dbg !754, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !754
  %9 = load i64, ptr %8, align 8, !dbg !754, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !754
  store ptr %7, ptr %10, align 8, !dbg !754
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !754
  store i64 %9, ptr %11, align 8, !dbg !754
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !754
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !754, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !754
  %ptr.1 = load i64, ptr %13, align 8, !dbg !754, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !754
  store ptr %ptr.0, ptr %14, align 8, !dbg !754
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !754
  store i64 %ptr.1, ptr %15, align 8, !dbg !754
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !755, metadata !DIExpression()), !dbg !761
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !763, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !772, metadata !DIExpression()), !dbg !777
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !779
  store ptr %ptr.0, ptr %16, align 8, !dbg !779
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !779
  store i64 %ptr.1, ptr %17, align 8, !dbg !779
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !780
  %19 = load ptr, ptr %18, align 8, !dbg !780, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !780
  %21 = load i64, ptr %20, align 8, !dbg !780, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !780
  store ptr %19, ptr %22, align 8, !dbg !780
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !780
  store i64 %21, ptr %23, align 8, !dbg !780
  br label %bb10, !dbg !781

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !782

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !783
  %25 = load ptr, ptr %24, align 8, !dbg !783, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !783
  %27 = load i64, ptr %26, align 8, !dbg !783
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !783
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !783
  ret { ptr, i64 } %29, !dbg !783

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !539, metadata !DIExpression()), !dbg !785
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !786, metadata !DIExpression()), !dbg !789
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !791, metadata !DIExpression()), !dbg !794
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !539, metadata !DIExpression()), !dbg !785
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !786, metadata !DIExpression()), !dbg !789
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !791, metadata !DIExpression()), !dbg !794
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !796, metadata !DIExpression()), !dbg !799
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !801
  store i8 %30, ptr %0, align 1, !dbg !801
  %_40 = load i8, ptr %0, align 1, !dbg !801, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !802
  %_45 = load i64, ptr %_44, align 8, !dbg !802, !range !394, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !802
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !802
  %_48 = and i1 %_46, %_47, !dbg !802
  call void @llvm.assume(i1 %_48), !dbg !802
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #11, !dbg !803
  store ptr %31, ptr %raw_ptr, align 8, !dbg !803
  br label %bb5, !dbg !804

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !806, metadata !DIExpression()), !dbg !809
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !811, metadata !DIExpression()), !dbg !814
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !816, metadata !DIExpression()), !dbg !819
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !806, metadata !DIExpression()), !dbg !809
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !811, metadata !DIExpression()), !dbg !814
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !805
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !816, metadata !DIExpression()), !dbg !819
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !821, metadata !DIExpression()), !dbg !824
  store i64 %layout.0, ptr %_35, align 8, !dbg !826
  %_36 = load i64, ptr %_35, align 8, !dbg !826, !range !394, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !826
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !826
  %_39 = and i1 %_37, %_38, !dbg !826
  call void @llvm.assume(i1 %_39), !dbg !826
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #11, !dbg !827
  store ptr %32, ptr %raw_ptr, align 8, !dbg !827
  br label %bb5, !dbg !804

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !828, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !829, metadata !DIExpression()), !dbg !835
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !836, metadata !DIExpression()), !dbg !839
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !841, metadata !DIExpression()), !dbg !845
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !847, metadata !DIExpression()), !dbg !852
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !854, metadata !DIExpression()), !dbg !857
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !859, metadata !DIExpression()), !dbg !862
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !864, metadata !DIExpression()), !dbg !868
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !871, metadata !DIExpression()), !dbg !874
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !876
  %_50 = icmp eq i64 %_52, 0, !dbg !877
  %_49 = xor i1 %_50, true, !dbg !878
  br i1 %_49, label %bb14, label %bb15, !dbg !878

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !879
  br label %bb16, !dbg !880

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !881
  %33 = load ptr, ptr %_51, align 8, !dbg !882, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !882
  br label %bb16, !dbg !880

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !883, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !883
  %36 = icmp eq i64 %35, 0, !dbg !883
  %_56 = select i1 %36, i64 0, i64 1, !dbg !883
  %37 = icmp eq i64 %_56, 0, !dbg !884
  br i1 %37, label %bb17, label %bb18, !dbg !884

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !885
  br label %bb19, !dbg !886

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !887, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !887
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !577, metadata !DIExpression()), !dbg !888
  store ptr %v, ptr %self6, align 8, !dbg !889
  br label %bb19, !dbg !890

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !891, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !891
  %40 = icmp eq i64 %39, 0, !dbg !891
  %_58 = select i1 %40, i64 1, i64 0, !dbg !891
  %41 = icmp eq i64 %_58, 0, !dbg !892
  br i1 %41, label %bb21, label %bb20, !dbg !892

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !893, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !893
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !607, metadata !DIExpression()), !dbg !894
  store ptr %v24, ptr %_8, align 8, !dbg !895
  br label %bb6, !dbg !896

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !897
  br label %bb6, !dbg !898

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !610, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !610
  %44 = icmp eq i64 %43, 0, !dbg !610
  %_12 = select i1 %44, i64 1, i64 0, !dbg !610
  %45 = icmp eq i64 %_12, 0, !dbg !610
  br i1 %45, label %bb7, label %bb9, !dbg !610

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !610, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !610
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !475, metadata !DIExpression()), !dbg !899
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !497, metadata !DIExpression()), !dbg !900
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !688, metadata !DIExpression()), !dbg !901
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !902, metadata !DIExpression()), !dbg !905
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !907
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !694, metadata !DIExpression()), !dbg !908
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !909, metadata !DIExpression()), !dbg !912
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !914
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !700, metadata !DIExpression()), !dbg !915
  store ptr %ptr26, ptr %_65, align 8, !dbg !916
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !916
  store i64 %layout.1, ptr %46, align 8, !dbg !916
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !917
  %48 = load ptr, ptr %47, align 8, !dbg !917, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !917
  %50 = load i64, ptr %49, align 8, !dbg !917, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !917
  store ptr %48, ptr %51, align 8, !dbg !917
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !917
  store i64 %50, ptr %52, align 8, !dbg !917
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !917
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !917, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !917
  %ptr.131 = load i64, ptr %54, align 8, !dbg !917, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !917
  store ptr %ptr.030, ptr %55, align 8, !dbg !917
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !917
  store i64 %ptr.131, ptr %56, align 8, !dbg !917
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !918, metadata !DIExpression()), !dbg !921
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !923, metadata !DIExpression()), !dbg !927
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !930, metadata !DIExpression()), !dbg !933
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !935
  store ptr %ptr.030, ptr %57, align 8, !dbg !935
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !935
  store i64 %ptr.131, ptr %58, align 8, !dbg !935
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !936
  %60 = load ptr, ptr %59, align 8, !dbg !936, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !936
  %62 = load i64, ptr %61, align 8, !dbg !936, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !936
  store ptr %60, ptr %63, align 8, !dbg !936
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !936
  store i64 %62, ptr %64, align 8, !dbg !936
  br label %bb10, !dbg !937

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !938
  br label %bb10, !dbg !783

bb8:                                              ; No predecessors!
  unreachable, !dbg !610
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8faf85656e853f14E"(ptr align 1 %b) unnamed_addr #2 !dbg !939 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8; 32]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[u8; 32]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !951, metadata !DIExpression()), !dbg !955
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !956, metadata !DIExpression()), !dbg !980
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !982, metadata !DIExpression()), !dbg !993
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !995, metadata !DIExpression()), !dbg !1004
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1006, metadata !DIExpression()), !dbg !1012
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1014, metadata !DIExpression()), !dbg !1028
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !979, metadata !DIExpression()), !dbg !1030
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !991, metadata !DIExpression()), !dbg !1031
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1032, metadata !DIExpression()), !dbg !1041
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !965, metadata !DIExpression()), !dbg !1051
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1052, metadata !DIExpression()), !dbg !1058
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1067, metadata !DIExpression()), !dbg !1070
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1072, metadata !DIExpression()), !dbg !1078
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !965, metadata !DIExpression()), !dbg !1051
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1067, metadata !DIExpression()), !dbg !1070
  store ptr %b, ptr %self, align 8, !dbg !1080
  %self1 = load ptr, ptr %self, align 8, !dbg !1029, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1029
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1042, metadata !DIExpression()), !dbg !1049
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1081, metadata !DIExpression()), !dbg !1084
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1086
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1065, metadata !DIExpression()), !dbg !1087
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1088, metadata !DIExpression()), !dbg !1094
  store ptr %self1, ptr %leaked, align 8, !dbg !1096
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1097, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1098
  %_0 = load ptr, ptr %_2, align 8, !dbg !981, !noundef !23
  ret ptr %_0, !dbg !1099
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b08a_rust_box_then_c_free_mismatch4main17ha3ca330a54a0e60aE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1100 {
start:
  %0 = alloca { ptr, i32 }, align 8, !dbg !1106
  %self.dbg.spill.i = alloca ptr, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_3 = alloca [32 x i8], align 1
  %1 = getelementptr inbounds [32 x i8], ptr %_3, i64 0, i64 0, !dbg !1114
  call void @llvm.memset.p0.i64(ptr align 1 %1, i8 7, i64 32, i1 false), !dbg !1114
  call void @llvm.dbg.declare(metadata ptr %_3, metadata !1112, metadata !DIExpression()), !dbg !1106
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17ha62ba3cdcd98f4f6E(i64 32, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hdc58e91d5212dc09E.exit" unwind label %cleanup.i, !dbg !1115

cleanup.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !1116, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1116
  %8 = load i32, ptr %7, align 8, !dbg !1116, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !1116
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !1116
  resume { ptr, i32 } %10, !dbg !1116

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hdc58e91d5212dc09E.exit": ; preds = %start
  %11 = load <32 x i8>, ptr %_3, align 1, !dbg !1117
  store <32 x i8> %11, ptr %_4.i, align 1, !dbg !1117
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8faf85656e853f14E"(ptr align 1 %_4.i), !dbg !1118
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1104, metadata !DIExpression()), !dbg !1119
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1120, metadata !DIExpression()), !dbg !1128
  call void @free(ptr %p), !dbg !1130
  ret void, !dbg !1131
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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #8

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #9 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h6c02583e9121a8a5E(ptr @_ZN34b08a_rust_box_then_c_free_mismatch4main17ha3ca330a54a0e60aE, i64 %3, ptr %1, i8 0)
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
attributes #8 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nonlazybind "target-cpu"="x86-64" }
attributes #10 = { noreturn }
attributes #11 = { nounwind }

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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !109, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/1psbi708n2sq8mwi", directory: "/tmp/project")
!32 = !{!33, !40}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !34, file: !2, baseType: !36, size: 8, align: 8, flags: DIFlagEnumClass, elements: !37)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!37 = !{!38, !39}
!38 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!39 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!40 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !41, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagEnumClass, elements: !44)
!41 = !DINamespace(name: "alignment", scope: !42)
!42 = !DINamespace(name: "ptr", scope: !35)
!43 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108}
!45 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!109 = !{!0}
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hfc8dc8c04abbb312E", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!112 = !DINamespace(name: "backtrace", scope: !113)
!113 = !DINamespace(name: "sys_common", scope: !17)
!114 = !DISubroutineType(types: !115)
!115 = !{null, !20}
!116 = !{!117, !118}
!117 = !DILocalVariable(name: "f", arg: 1, scope: !110, file: !111, line: 131, type: !20)
!118 = !DILocalVariable(name: "result", scope: !119, file: !111, line: 135, type: !7, align: 1)
!119 = distinct !DILexicalBlock(scope: !110, file: !111, line: 135, column: 5)
!120 = !{!121, !122}
!121 = !DITemplateTypeParameter(name: "F", type: !20)
!122 = !DITemplateTypeParameter(name: "T", type: !7)
!123 = !DILocalVariable(name: "dummy", scope: !124, file: !125, line: 292, type: !7, align: 1)
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h5c09e2bd78e67940E", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
!125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!126 = !DINamespace(name: "hint", scope: !35)
!127 = !DISubroutineType(types: !128)
!128 = !{null, !7}
!129 = !{!123}
!130 = !{!122}
!131 = !DILocation(line: 292, column: 27, scope: !124, inlinedAt: !132)
!132 = !DILocation(line: 138, column: 5, scope: !119)
!133 = !DILocation(line: 131, column: 43, scope: !110)
!134 = !DILocation(line: 135, column: 9, scope: !119)
!135 = !DILocation(line: 135, column: 18, scope: !110)
!136 = !DILocation(line: 293, column: 5, scope: !124, inlinedAt: !132)
!137 = !{i32 2007965}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h6c02583e9121a8a5E", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
!140 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!141 = !DISubroutineType(types: !142)
!142 = !{!143, !20, !143, !144, !36}
!143 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!144 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !145, size: 64, align: 64, dwarfAddressSpace: 0)
!145 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!146 = !{!147, !148, !149, !150, !151}
!147 = !DILocalVariable(name: "main", arg: 1, scope: !139, file: !140, line: 160, type: !20)
!148 = !DILocalVariable(name: "argc", arg: 2, scope: !139, file: !140, line: 161, type: !143)
!149 = !DILocalVariable(name: "argv", arg: 3, scope: !139, file: !140, line: 162, type: !144)
!150 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !139, file: !140, line: 163, type: !36)
!151 = !DILocalVariable(name: "v", scope: !152, file: !140, line: 165, type: !143, align: 8)
!152 = distinct !DILexicalBlock(scope: !139, file: !140, line: 165, column: 5)
!153 = !DILocation(line: 160, column: 5, scope: !139)
!154 = !DILocation(line: 161, column: 5, scope: !139)
!155 = !DILocation(line: 162, column: 5, scope: !139)
!156 = !DILocation(line: 163, column: 5, scope: !139)
!157 = !DILocation(line: 166, column: 10, scope: !139)
!158 = !DILocation(line: 165, column: 17, scope: !139)
!159 = !DILocation(line: 165, column: 12, scope: !139)
!160 = !DILocation(line: 165, column: 12, scope: !152)
!161 = !DILocation(line: 172, column: 2, scope: !139)
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
!163 = !DISubroutineType(types: !164)
!164 = !{!165, !166}
!165 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!167 = !{!168}
!168 = !DILocalVariable(name: "main", scope: !162, file: !140, line: 160, type: !20, align: 8)
!169 = !DILocation(line: 160, column: 5, scope: !162)
!170 = !DILocation(line: 166, column: 77, scope: !162)
!171 = !DILocation(line: 166, column: 18, scope: !162)
!172 = !DILocalVariable(name: "self", arg: 1, scope: !173, file: !174, line: 1888, type: !175)
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h073e305970a2f7f2E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
!174 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !176, file: !2, size: 8, align: 8, elements: !177, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!176 = !DINamespace(name: "process", scope: !17)
!177 = !{!178}
!178 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !175, file: !2, baseType: !179, size: 8, align: 8)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !180, file: !2, size: 8, align: 8, elements: !184, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!180 = !DINamespace(name: "process_common", scope: !181)
!181 = !DINamespace(name: "process", scope: !182)
!182 = !DINamespace(name: "unix", scope: !183)
!183 = !DINamespace(name: "sys", scope: !17)
!184 = !{!185}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !179, file: !2, baseType: !36, size: 8, align: 8)
!186 = !DISubroutineType(types: !187)
!187 = !{!165, !175}
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h073e305970a2f7f2E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217heec8316c37310608E", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217heec8316c37310608E", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f68ac8ae54bf742E", scope: !207, file: !206, line: 250, type: !210, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !213)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!207 = !DINamespace(name: "FnOnce", scope: !208)
!208 = !DINamespace(name: "function", scope: !209)
!209 = !DINamespace(name: "ops", scope: !35)
!210 = !DISubroutineType(types: !211)
!211 = !{!165, !212}
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !{!214, !215}
!214 = !DILocalVariable(arg: 1, scope: !205, file: !206, line: 250, type: !212)
!215 = !DILocalVariable(arg: 2, scope: !205, file: !206, line: 250, type: !7)
!216 = !{!217, !218}
!217 = !DITemplateTypeParameter(name: "Self", type: !14)
!218 = !DITemplateTypeParameter(name: "Args", type: !7)
!219 = !DILocation(line: 250, column: 5, scope: !205)
!220 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h2db19b85d2c03466E", scope: !207, file: !206, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !223)
!221 = !DISubroutineType(types: !222)
!222 = !{!165, !14}
!223 = !{!224, !225}
!224 = !DILocalVariable(arg: 1, scope: !220, file: !206, line: 250, type: !14)
!225 = !DILocalVariable(arg: 2, scope: !220, file: !206, line: 250, type: !7)
!226 = !DILocation(line: 250, column: 5, scope: !220)
!227 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17habd40ebfeffb90caE", scope: !207, file: !206, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !231, retainedNodes: !228)
!228 = !{!229, !230}
!229 = !DILocalVariable(arg: 1, scope: !227, file: !206, line: 250, type: !20)
!230 = !DILocalVariable(arg: 2, scope: !227, file: !206, line: 250, type: !7)
!231 = !{!232, !218}
!232 = !DITemplateTypeParameter(name: "Self", type: !20)
!233 = !DILocation(line: 250, column: 5, scope: !227)
!234 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb735934e76154dd4E", scope: !42, file: !235, line: 497, type: !236, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !240, retainedNodes: !238)
!235 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!236 = !DISubroutineType(types: !237)
!237 = !{null, !212}
!238 = !{!239}
!239 = !DILocalVariable(arg: 1, scope: !234, file: !235, line: 497, type: !212)
!240 = !{!241}
!241 = !DITemplateTypeParameter(name: "T", type: !14)
!242 = !DILocation(line: 497, column: 1, scope: !234)
!243 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h39853b22dfaa1d92E", scope: !244, file: !174, line: 2252, type: !245, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !247)
!244 = !DINamespace(name: "{impl#53}", scope: !176)
!245 = !DISubroutineType(types: !246)
!246 = !{!175, !7}
!247 = !{!248, !249}
!248 = !DILocalVariable(name: "self", scope: !243, file: !174, line: 2252, type: !7, align: 1)
!249 = !DILocalVariable(arg: 1, scope: !243, file: !174, line: 2252, type: !7)
!250 = !DILocation(line: 2252, column: 15, scope: !243)
!251 = !DILocation(line: 2254, column: 6, scope: !243)
!252 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17ha62ba3cdcd98f4f6E", scope: !254, file: !253, line: 328, type: !256, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !259)
!253 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!254 = !DINamespace(name: "alloc", scope: !255)
!255 = !DINamespace(name: "alloc", scope: null)
!256 = !DISubroutineType(types: !257)
!257 = !{!258, !9, !9}
!258 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!259 = !{!260, !261, !262, !273}
!260 = !DILocalVariable(name: "size", arg: 1, scope: !252, file: !253, line: 328, type: !9)
!261 = !DILocalVariable(name: "align", arg: 2, scope: !252, file: !253, line: 328, type: !9)
!262 = !DILocalVariable(name: "layout", scope: !263, file: !253, line: 329, type: !264, align: 8)
!263 = distinct !DILexicalBlock(scope: !252, file: !253, line: 329, column: 5)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !265, file: !2, size: 128, align: 64, elements: !267, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!265 = !DINamespace(name: "layout", scope: !266)
!266 = !DINamespace(name: "alloc", scope: !35)
!267 = !{!268, !269}
!268 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !264, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !264, file: !2, baseType: !270, size: 64, align: 64)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !271, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!271 = !{!272}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !270, file: !2, baseType: !40, size: 64, align: 64)
!273 = !DILocalVariable(name: "ptr", scope: !274, file: !253, line: 331, type: !275, align: 8)
!274 = distinct !DILexicalBlock(scope: !263, file: !253, line: 331, column: 9)
!275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !276, file: !2, size: 128, align: 64, elements: !277, templateParams: !284, identifier: "ea95251820f559e0bdd42ec243da4f79")
!276 = !DINamespace(name: "non_null", scope: !42)
!277 = !{!278}
!278 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !275, file: !2, baseType: !279, size: 128, align: 64)
!279 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !280, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!280 = !{!281, !283}
!281 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !279, file: !2, baseType: !282, size: 64, align: 64)
!282 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !279, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!284 = !{!285}
!285 = !DITemplateTypeParameter(name: "T", type: !36)
!286 = !DILocation(line: 240, column: 17, scope: !287, inlinedAt: !314)
!287 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hee4729ff3a12ed5bE", scope: !288, file: !253, line: 240, type: !289, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !311)
!288 = !DINamespace(name: "{impl#1}", scope: !254)
!289 = !DISubroutineType(types: !290)
!290 = !{!291, !309, !264}
!291 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !292, file: !2, size: 128, align: 64, elements: !293, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!292 = !DINamespace(name: "result", scope: !35)
!293 = !{!294}
!294 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !291, file: !2, size: 128, align: 64, elements: !295, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !308)
!295 = !{!296, !304}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !294, file: !2, baseType: !297, size: 128, align: 64)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !291, file: !2, size: 128, align: 64, elements: !298, templateParams: !300, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!298 = !{!299}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !297, file: !2, baseType: !275, size: 128, align: 64)
!300 = !{!301, !302}
!301 = !DITemplateTypeParameter(name: "T", type: !275)
!302 = !DITemplateTypeParameter(name: "E", type: !303)
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !266, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!304 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !294, file: !2, baseType: !305, size: 128, align: 64, extraData: i128 0)
!305 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !291, file: !2, size: 128, align: 64, elements: !306, templateParams: !300, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!306 = !{!307}
!307 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !305, file: !2, baseType: !303, align: 8)
!308 = !DIDerivedType(tag: DW_TAG_member, scope: !291, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!309 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !310, size: 64, align: 64, dwarfAddressSpace: 0)
!310 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !254, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!311 = !{!312, !313}
!312 = !DILocalVariable(name: "self", scope: !287, file: !253, line: 240, type: !309, align: 8)
!313 = !DILocalVariable(name: "layout", arg: 2, scope: !287, file: !253, line: 240, type: !264)
!314 = !DILocation(line: 330, column: 18, scope: !263)
!315 = !DILocation(line: 328, column: 27, scope: !252)
!316 = !DILocalVariable(name: "size", arg: 1, scope: !317, file: !318, line: 118, type: !9)
!317 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h3357f967390d335aE", scope: !264, file: !318, line: 118, type: !319, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !321, retainedNodes: !322)
!318 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!319 = !DISubroutineType(types: !320)
!320 = !{!264, !9, !9}
!321 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h3357f967390d335aE", scope: !264, file: !318, line: 118, type: !319, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!322 = !{!316, !323}
!323 = !DILocalVariable(name: "align", arg: 2, scope: !317, file: !318, line: 118, type: !9)
!324 = !DILocation(line: 118, column: 51, scope: !317, inlinedAt: !325)
!325 = !DILocation(line: 329, column: 27, scope: !252)
!326 = !DILocation(line: 328, column: 40, scope: !252)
!327 = !DILocation(line: 118, column: 64, scope: !317, inlinedAt: !325)
!328 = !DILocalVariable(name: "align", arg: 1, scope: !329, file: !330, line: 77, type: !9)
!329 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h122c5a464d7a6d40E", scope: !270, file: !330, line: 77, type: !331, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !333, retainedNodes: !334)
!330 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!331 = !DISubroutineType(types: !332)
!332 = !{!270, !9}
!333 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h122c5a464d7a6d40E", scope: !270, file: !330, line: 77, type: !331, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!334 = !{!328}
!335 = !DILocation(line: 77, column: 39, scope: !329, inlinedAt: !336)
!336 = !DILocation(line: 120, column: 40, scope: !317, inlinedAt: !325)
!337 = !DILocalVariable(name: "align", arg: 1, scope: !338, file: !330, line: 80, type: !9)
!338 = !DILexicalBlockFile(scope: !339, file: !330, discriminator: 0)
!339 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !341, file: !340, line: 2507, type: !343, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !345)
!340 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!341 = !DINamespace(name: "new_unchecked", scope: !342)
!342 = !DINamespace(name: "{impl#0}", scope: !41)
!343 = !DISubroutineType(types: !344)
!344 = !{null, !9}
!345 = !{!337}
!346 = !DILocation(line: 80, column: 13, scope: !338, inlinedAt: !347)
!347 = !DILocation(line: 2519, column: 13, scope: !348, inlinedAt: !336)
!348 = !DILexicalBlockFile(scope: !329, file: !340, discriminator: 0)
!349 = !DILocalVariable(name: "self", arg: 1, scope: !350, file: !351, line: 1267, type: !9)
!350 = !DILexicalBlockFile(scope: !352, file: !351, discriminator: 0)
!351 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!352 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !354, file: !353, line: 2169, type: !356, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !359)
!353 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!354 = !DINamespace(name: "{impl#11}", scope: !355)
!355 = !DINamespace(name: "num", scope: !35)
!356 = !DISubroutineType(types: !357)
!357 = !{!358, !9}
!358 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!359 = !{!349}
!360 = !DILocation(line: 1267, column: 5, scope: !350, inlinedAt: !361)
!361 = !DILocation(line: 82, column: 41, scope: !338, inlinedAt: !347)
!362 = !DILocalVariable(name: "self", arg: 1, scope: !363, file: !351, line: 1267, type: !9)
!363 = !DILexicalBlockFile(scope: !364, file: !351, discriminator: 0)
!364 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !354, file: !353, line: 106, type: !365, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !368)
!365 = !DISubroutineType(types: !366)
!366 = !{!367, !9}
!367 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!368 = !{!362}
!369 = !DILocation(line: 1267, column: 5, scope: !363, inlinedAt: !370)
!370 = !DILocation(line: 2170, column: 18, scope: !352, inlinedAt: !361)
!371 = !DILocation(line: 329, column: 9, scope: !263)
!372 = !DILocation(line: 240, column: 24, scope: !287, inlinedAt: !314)
!373 = !DILocalVariable(name: "self", arg: 1, scope: !374, file: !375, line: 325, type: !376)
!374 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcd9ced2aefcd0b5dE", scope: !376, file: !375, line: 325, type: !379, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !381, retainedNodes: !382)
!375 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!376 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !276, file: !2, size: 64, align: 64, elements: !377, templateParams: !284, identifier: "90e58bc23055dca9c3925004006e86")
!377 = !{!378}
!378 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !376, file: !2, baseType: !145, size: 64, align: 64)
!379 = !DISubroutineType(types: !380)
!380 = !{!258, !376}
!381 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcd9ced2aefcd0b5dE", scope: !376, file: !375, line: 325, type: !379, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!382 = !{!373}
!383 = !DILocation(line: 325, column: 25, scope: !374, inlinedAt: !384)
!384 = !DILocation(line: 582, column: 32, scope: !385, inlinedAt: !391)
!385 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h2de20cd5a2cacab7E", scope: !275, file: !375, line: 581, type: !386, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !388, retainedNodes: !389)
!386 = !DISubroutineType(types: !387)
!387 = !{!258, !275}
!388 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h2de20cd5a2cacab7E", scope: !275, file: !375, line: 581, type: !386, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!389 = !{!390}
!390 = !DILocalVariable(name: "self", arg: 1, scope: !385, file: !375, line: 581, type: !275)
!391 = !DILocation(line: 331, column: 24, scope: !274)
!392 = !DILocation(line: 120, column: 18, scope: !317, inlinedAt: !325)
!393 = !DILocation(line: 241, column: 9, scope: !287, inlinedAt: !314)
!394 = !{i64 1, i64 -9223372036854775807}
!395 = !DILocation(line: 330, column: 11, scope: !263)
!396 = !DILocation(line: 330, column: 5, scope: !263)
!397 = !DILocation(line: 331, column: 12, scope: !263)
!398 = !DILocation(line: 331, column: 12, scope: !274)
!399 = !DILocation(line: 581, column: 29, scope: !385, inlinedAt: !391)
!400 = !DILocalVariable(name: "self", arg: 1, scope: !401, file: !375, line: 561, type: !275)
!401 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hbc667e2bd44b3c92E", scope: !275, file: !375, line: 561, type: !402, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !404, retainedNodes: !405)
!402 = !DISubroutineType(types: !403)
!403 = !{!376, !275}
!404 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hbc667e2bd44b3c92E", scope: !275, file: !375, line: 561, type: !402, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!405 = !{!400}
!406 = !DILocation(line: 561, column: 34, scope: !401, inlinedAt: !407)
!407 = !DILocation(line: 582, column: 14, scope: !385, inlinedAt: !391)
!408 = !DILocalVariable(name: "self", arg: 1, scope: !409, file: !375, line: 325, type: !275)
!409 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7ec50f5b878e1a83E", scope: !275, file: !375, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !416, retainedNodes: !417)
!410 = !DISubroutineType(types: !411)
!411 = !{!412, !275}
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !413, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!413 = !{!414, !415}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !412, file: !2, baseType: !282, size: 64, align: 64)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !412, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!416 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h7ec50f5b878e1a83E", scope: !275, file: !375, line: 325, type: !410, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!417 = !{!408}
!418 = !DILocation(line: 325, column: 25, scope: !409, inlinedAt: !419)
!419 = !DILocation(line: 563, column: 46, scope: !401, inlinedAt: !407)
!420 = !DILocation(line: 326, column: 9, scope: !409, inlinedAt: !419)
!421 = !DILocalVariable(name: "self", arg: 1, scope: !422, file: !423, line: 2015, type: !412)
!422 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hbaee7ba011e4d553E", scope: !424, file: !423, line: 2015, type: !426, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !428)
!423 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!424 = !DINamespace(name: "{impl#1}", scope: !425)
!425 = !DINamespace(name: "mut_ptr", scope: !42)
!426 = !DISubroutineType(types: !427)
!427 = !{!258, !412}
!428 = !{!421}
!429 = !DILocation(line: 2015, column: 29, scope: !422, inlinedAt: !430)
!430 = !DILocation(line: 563, column: 55, scope: !401, inlinedAt: !407)
!431 = !DILocation(line: 2016, column: 9, scope: !422, inlinedAt: !430)
!432 = !DILocalVariable(name: "ptr", arg: 1, scope: !433, file: !375, line: 197, type: !258)
!433 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8f895701e7eb7aacE", scope: !376, file: !375, line: 197, type: !434, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !436, retainedNodes: !437)
!434 = !DISubroutineType(types: !435)
!435 = !{!376, !258}
!436 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8f895701e7eb7aacE", scope: !376, file: !375, line: 197, type: !434, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!437 = !{!432}
!438 = !DILocation(line: 197, column: 39, scope: !433, inlinedAt: !439)
!439 = !DILocation(line: 563, column: 18, scope: !401, inlinedAt: !407)
!440 = !DILocalVariable(name: "ptr", arg: 1, scope: !441, file: !375, line: 200, type: !258)
!441 = !DILexicalBlockFile(scope: !442, file: !375, discriminator: 0)
!442 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1b01306dd7ac5cdcE", scope: !443, file: !340, line: 2507, type: !445, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !447)
!443 = !DINamespace(name: "new_unchecked", scope: !444)
!444 = !DINamespace(name: "{impl#3}", scope: !276)
!445 = !DISubroutineType(types: !446)
!446 = !{null, !258}
!447 = !{!440}
!448 = !DILocation(line: 200, column: 13, scope: !441, inlinedAt: !449)
!449 = !DILocation(line: 2519, column: 13, scope: !450, inlinedAt: !439)
!450 = !DILexicalBlockFile(scope: !433, file: !340, discriminator: 0)
!451 = !DILocalVariable(name: "self", arg: 1, scope: !452, file: !423, line: 34, type: !258)
!452 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0e86e06d2ff3ae44E", scope: !453, file: !423, line: 34, type: !454, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !456)
!453 = !DINamespace(name: "{impl#0}", scope: !425)
!454 = !DISubroutineType(types: !455)
!455 = !{!358, !258}
!456 = !{!451}
!457 = !DILocation(line: 34, column: 26, scope: !452, inlinedAt: !458)
!458 = !DILocation(line: 200, column: 138, scope: !441, inlinedAt: !449)
!459 = !DILocation(line: 201, column: 13, scope: !433, inlinedAt: !439)
!460 = !DILocation(line: 326, column: 9, scope: !374, inlinedAt: !384)
!461 = !DILocation(line: 334, column: 2, scope: !252)
!462 = !DILocation(line: 332, column: 19, scope: !263)
!463 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h4c90201c695a90a9E", scope: !310, file: !253, line: 176, type: !464, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !466, retainedNodes: !467)
!464 = !DISubroutineType(types: !465)
!465 = !{!291, !309, !264, !358}
!466 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h4c90201c695a90a9E", scope: !310, file: !253, line: 176, type: !464, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!467 = !{!468, !469, !470, !471, !473, !475, !477, !497}
!468 = !DILocalVariable(name: "self", arg: 1, scope: !463, file: !253, line: 176, type: !309)
!469 = !DILocalVariable(name: "layout", arg: 2, scope: !463, file: !253, line: 176, type: !264)
!470 = !DILocalVariable(name: "zeroed", arg: 3, scope: !463, file: !253, line: 176, type: !358)
!471 = !DILocalVariable(name: "size", scope: !472, file: !253, line: 180, type: !9, align: 8)
!472 = distinct !DILexicalBlock(scope: !463, file: !253, line: 180, column: 13)
!473 = !DILocalVariable(name: "raw_ptr", scope: !474, file: !253, line: 181, type: !258, align: 8)
!474 = distinct !DILexicalBlock(scope: !472, file: !253, line: 181, column: 17)
!475 = !DILocalVariable(name: "ptr", scope: !476, file: !253, line: 182, type: !376, align: 8)
!476 = distinct !DILexicalBlock(scope: !474, file: !253, line: 182, column: 17)
!477 = !DILocalVariable(name: "residual", scope: !478, file: !253, line: 182, type: !479, align: 1)
!478 = distinct !DILexicalBlock(scope: !474, file: !253, line: 182, column: 66)
!479 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !292, file: !2, align: 8, elements: !480, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!480 = !{!481}
!481 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !479, file: !2, align: 8, elements: !482, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!482 = !{!483, !493}
!483 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !481, file: !2, baseType: !484, align: 8)
!484 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !479, file: !2, align: 8, elements: !485, templateParams: !491, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!485 = !{!486}
!486 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !484, file: !2, baseType: !487, align: 8)
!487 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !488, file: !2, align: 8, elements: !489, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!488 = !DINamespace(name: "convert", scope: !35)
!489 = !{!490}
!490 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !487, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!491 = !{!492, !302}
!492 = !DITemplateTypeParameter(name: "T", type: !487)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !481, file: !2, baseType: !494, align: 8)
!494 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !479, file: !2, align: 8, elements: !495, templateParams: !491, identifier: "2d78e01b790a412d9e5db3ec421de039")
!495 = !{!496}
!496 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !494, file: !2, baseType: !303, align: 8)
!497 = !DILocalVariable(name: "val", scope: !498, file: !253, line: 182, type: !376, align: 8)
!498 = distinct !DILexicalBlock(scope: !474, file: !253, line: 182, column: 27)
!499 = !DILocation(line: 182, column: 66, scope: !478)
!500 = !DILocation(line: 517, column: 57, scope: !501, inlinedAt: !508)
!501 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h7059e8215d523166E", scope: !275, file: !375, line: 517, type: !502, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !504, retainedNodes: !505)
!502 = !DISubroutineType(types: !503)
!503 = !{!275, !376, !9}
!504 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h7059e8215d523166E", scope: !275, file: !375, line: 517, type: !502, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!505 = !{!506, !507}
!506 = !DILocalVariable(name: "data", arg: 1, scope: !501, file: !375, line: 517, type: !376)
!507 = !DILocalVariable(name: "len", scope: !501, file: !375, line: 517, type: !9, align: 8)
!508 = !DILocation(line: 178, column: 21, scope: !463)
!509 = !DILocation(line: 773, column: 56, scope: !510, inlinedAt: !516)
!510 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h5ce26fc2a12bd6ccE", scope: !42, file: !235, line: 773, type: !511, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !513)
!511 = !DISubroutineType(types: !512)
!512 = !{!412, !258, !9}
!513 = !{!514, !515}
!514 = !DILocalVariable(name: "data", arg: 1, scope: !510, file: !235, line: 773, type: !258)
!515 = !DILocalVariable(name: "len", scope: !510, file: !235, line: 773, type: !9, align: 8)
!516 = !DILocation(line: 519, column: 38, scope: !501, inlinedAt: !508)
!517 = !DILocation(line: 130, column: 5, scope: !518, inlinedAt: !527)
!518 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hca6113473a327c70E", scope: !520, file: !519, line: 128, type: !521, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !524)
!519 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!520 = !DINamespace(name: "metadata", scope: !42)
!521 = !DISubroutineType(types: !522)
!522 = !{!412, !523, !9}
!523 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!524 = !{!525, !526}
!525 = !DILocalVariable(name: "data_address", arg: 1, scope: !518, file: !519, line: 129, type: !523)
!526 = !DILocalVariable(name: "metadata", scope: !518, file: !519, line: 130, type: !9, align: 8)
!527 = !DILocation(line: 774, column: 5, scope: !510, inlinedAt: !516)
!528 = !DILocation(line: 1536, column: 32, scope: !529, inlinedAt: !534)
!529 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h5d3c6ce4ab48b7bdE", scope: !42, file: !235, line: 1536, type: !530, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !532)
!530 = !DISubroutineType(types: !531)
!531 = !{!36, !145}
!532 = !{!533}
!533 = !DILocalVariable(name: "src", scope: !529, file: !235, line: 1536, type: !145, align: 8)
!534 = !DILocation(line: 96, column: 9, scope: !535, inlinedAt: !540)
!535 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17hc980fd16fbc7d392E", scope: !254, file: !253, line: 92, type: !536, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !538)
!536 = !DISubroutineType(types: !537)
!537 = !{!258, !264}
!538 = !{!539}
!539 = !DILocalVariable(name: "layout", scope: !535, file: !253, line: 92, type: !264, align: 8)
!540 = !DILocation(line: 181, column: 73, scope: !472)
!541 = !DILocalVariable(name: "err", scope: !542, file: !543, line: 1207, type: !303, align: 1)
!542 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h4e0c1ed3d66f3c1bE", scope: !544, file: !543, line: 1207, type: !558, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !568, declaration: !574, retainedNodes: !575)
!543 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!544 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !545, file: !2, size: 64, align: 64, elements: !546, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!545 = !DINamespace(name: "option", scope: !35)
!546 = !{!547}
!547 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !544, file: !2, size: 64, align: 64, elements: !548, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !557)
!548 = !{!549, !553}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !547, file: !2, baseType: !550, size: 64, align: 64, extraData: i128 0)
!550 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !544, file: !2, size: 64, align: 64, elements: !23, templateParams: !551, identifier: "153bcace1956b6211e8959704a624e41")
!551 = !{!552}
!552 = !DITemplateTypeParameter(name: "T", type: !376)
!553 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !547, file: !2, baseType: !554, size: 64, align: 64)
!554 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !544, file: !2, size: 64, align: 64, elements: !555, templateParams: !551, identifier: "7dd11dd161ed51293720a52a1a2243b")
!555 = !{!556}
!556 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !554, file: !2, baseType: !376, size: 64, align: 64)
!557 = !DIDerivedType(tag: DW_TAG_member, scope: !544, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!558 = !DISubroutineType(types: !559)
!559 = !{!560, !544, !303}
!560 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !292, file: !2, size: 64, align: 64, elements: !561, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!561 = !{!562}
!562 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !560, file: !2, size: 64, align: 64, elements: !563, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !573)
!563 = !{!564, !569}
!564 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !562, file: !2, baseType: !565, size: 64, align: 64)
!565 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !560, file: !2, size: 64, align: 64, elements: !566, templateParams: !568, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!566 = !{!567}
!567 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !565, file: !2, baseType: !376, size: 64, align: 64)
!568 = !{!552, !302}
!569 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !562, file: !2, baseType: !570, size: 64, align: 64, extraData: i128 0)
!570 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !560, file: !2, size: 64, align: 64, elements: !571, templateParams: !568, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!571 = !{!572}
!572 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !570, file: !2, baseType: !303, align: 8)
!573 = !DIDerivedType(tag: DW_TAG_member, scope: !560, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!574 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h4e0c1ed3d66f3c1bE", scope: !544, file: !543, line: 1207, type: !558, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !568)
!575 = !{!576, !541, !577}
!576 = !DILocalVariable(name: "self", arg: 1, scope: !542, file: !543, line: 1207, type: !544)
!577 = !DILocalVariable(name: "v", scope: !578, file: !543, line: 1209, type: !376, align: 8)
!578 = distinct !DILexicalBlock(scope: !542, file: !543, line: 1209, column: 13)
!579 = !DILocation(line: 1207, column: 27, scope: !542, inlinedAt: !580)
!580 = !DILocation(line: 182, column: 49, scope: !474)
!581 = !DILocalVariable(name: "e", scope: !582, file: !583, line: 1950, type: !303, align: 1)
!582 = distinct !DILexicalBlock(scope: !584, file: !583, line: 1950, column: 13)
!583 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!584 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h69ca9f6d2a272414E", scope: !585, file: !583, line: 1947, type: !586, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !568, retainedNodes: !605)
!585 = !DINamespace(name: "{impl#26}", scope: !292)
!586 = !DISubroutineType(types: !587)
!587 = !{!588, !560}
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !589, file: !2, size: 64, align: 64, elements: !590, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!589 = !DINamespace(name: "control_flow", scope: !209)
!590 = !{!591}
!591 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !588, file: !2, size: 64, align: 64, elements: !592, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !604)
!592 = !{!593, !600}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !591, file: !2, baseType: !594, size: 64, align: 64)
!594 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !588, file: !2, size: 64, align: 64, elements: !595, templateParams: !597, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!595 = !{!596}
!596 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !594, file: !2, baseType: !376, size: 64, align: 64)
!597 = !{!598, !599}
!598 = !DITemplateTypeParameter(name: "B", type: !479)
!599 = !DITemplateTypeParameter(name: "C", type: !376)
!600 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !591, file: !2, baseType: !601, size: 64, align: 64, extraData: i128 0)
!601 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !588, file: !2, size: 64, align: 64, elements: !602, templateParams: !597, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!602 = !{!603}
!603 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !601, file: !2, baseType: !479, align: 8)
!604 = !DIDerivedType(tag: DW_TAG_member, scope: !588, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!605 = !{!606, !607, !581}
!606 = !DILocalVariable(name: "self", arg: 1, scope: !584, file: !583, line: 1947, type: !560)
!607 = !DILocalVariable(name: "v", scope: !608, file: !583, line: 1949, type: !376, align: 8)
!608 = distinct !DILexicalBlock(scope: !584, file: !583, line: 1949, column: 13)
!609 = !DILocation(line: 1950, column: 17, scope: !582, inlinedAt: !610)
!610 = !DILocation(line: 182, column: 27, scope: !474)
!611 = !DILocalVariable(name: "residual", scope: !612, file: !583, line: 1959, type: !479, align: 1)
!612 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h7de577aee0a54a96E", scope: !613, file: !583, line: 1959, type: !614, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !631, retainedNodes: !628)
!613 = !DINamespace(name: "{impl#27}", scope: !292)
!614 = !DISubroutineType(types: !615)
!615 = !{!291, !479, !616}
!616 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !617, size: 64, align: 64, dwarfAddressSpace: 0)
!617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !618, file: !2, size: 192, align: 64, elements: !620, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!618 = !DINamespace(name: "location", scope: !619)
!619 = !DINamespace(name: "panic", scope: !35)
!620 = !{!621, !626, !627}
!621 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !617, file: !2, baseType: !622, size: 128, align: 64)
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !623, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!623 = !{!624, !625}
!624 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !622, file: !2, baseType: !282, size: 64, align: 64)
!625 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !622, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!626 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !617, file: !2, baseType: !367, size: 32, align: 32, offset: 128)
!627 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !617, file: !2, baseType: !367, size: 32, align: 32, offset: 160)
!628 = !{!611, !629}
!629 = !DILocalVariable(name: "e", scope: !630, file: !583, line: 1961, type: !303, align: 1)
!630 = distinct !DILexicalBlock(scope: !612, file: !583, line: 1961, column: 13)
!631 = !{!301, !302, !632}
!632 = !DITemplateTypeParameter(name: "F", type: !303)
!633 = !DILocation(line: 1959, column: 22, scope: !612, inlinedAt: !634)
!634 = !DILocation(line: 182, column: 27, scope: !478)
!635 = !DILocation(line: 1961, column: 17, scope: !630, inlinedAt: !634)
!636 = !DILocalVariable(name: "t", scope: !637, file: !638, line: 725, type: !303, align: 1)
!637 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h683ac48da295b14aE", scope: !639, file: !638, line: 725, type: !640, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !643, retainedNodes: !642)
!638 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!639 = !DINamespace(name: "{impl#4}", scope: !488)
!640 = !DISubroutineType(types: !641)
!641 = !{null, !303}
!642 = !{!636}
!643 = !{!644}
!644 = !DITemplateTypeParameter(name: "T", type: !303)
!645 = !DILocation(line: 725, column: 13, scope: !637, inlinedAt: !646)
!646 = !DILocation(line: 1961, column: 27, scope: !630, inlinedAt: !634)
!647 = !DILocation(line: 176, column: 19, scope: !463)
!648 = !DILocation(line: 176, column: 26, scope: !463)
!649 = !DILocalVariable(name: "self", arg: 1, scope: !650, file: !318, line: 128, type: !656)
!650 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a4cb73b5205898E", scope: !264, file: !318, line: 128, type: !651, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !654, retainedNodes: !655)
!651 = !DISubroutineType(types: !652)
!652 = !{!9, !653}
!653 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !264, size: 64, align: 64, dwarfAddressSpace: 0)
!654 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a4cb73b5205898E", scope: !264, file: !318, line: 128, type: !651, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!655 = !{!649}
!656 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !264, size: 64, align: 64, dwarfAddressSpace: 0)
!657 = !DILocation(line: 128, column: 23, scope: !650, inlinedAt: !658)
!658 = !DILocation(line: 177, column: 22, scope: !463)
!659 = !DILocalVariable(name: "self", arg: 1, scope: !660, file: !318, line: 214, type: !656)
!660 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6c232071be19d0b2E", scope: !264, file: !318, line: 214, type: !661, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !663, retainedNodes: !664)
!661 = !DISubroutineType(types: !662)
!662 = !{!376, !653}
!663 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6c232071be19d0b2E", scope: !264, file: !318, line: 214, type: !661, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!664 = !{!659}
!665 = !DILocation(line: 214, column: 27, scope: !660, inlinedAt: !666)
!666 = !DILocation(line: 178, column: 58, scope: !463)
!667 = !DILocalVariable(name: "self", arg: 1, scope: !668, file: !318, line: 139, type: !656)
!668 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ac8a7e7f9ff5f19E", scope: !264, file: !318, line: 139, type: !651, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !670)
!669 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ac8a7e7f9ff5f19E", scope: !264, file: !318, line: 139, type: !651, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!670 = !{!667}
!671 = !DILocation(line: 139, column: 24, scope: !668, inlinedAt: !672)
!672 = !DILocation(line: 216, column: 76, scope: !660, inlinedAt: !666)
!673 = !DILocation(line: 176, column: 42, scope: !463)
!674 = !DILocation(line: 517, column: 39, scope: !501, inlinedAt: !508)
!675 = !DILocalVariable(name: "self", arg: 1, scope: !676, file: !375, line: 325, type: !376)
!676 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcd9ced2aefcd0b5dE", scope: !376, file: !375, line: 325, type: !379, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !381, retainedNodes: !677)
!677 = !{!675}
!678 = !DILocation(line: 325, column: 25, scope: !676, inlinedAt: !679)
!679 = !DILocation(line: 519, column: 75, scope: !501, inlinedAt: !508)
!680 = !DILocation(line: 181, column: 21, scope: !474)
!681 = !DILocation(line: 1947, column: 15, scope: !584, inlinedAt: !610)
!682 = !DILocation(line: 1207, column: 21, scope: !542, inlinedAt: !580)
!683 = !DILocation(line: 129, column: 9, scope: !650, inlinedAt: !658)
!684 = !DILocation(line: 180, column: 13, scope: !472)
!685 = !DILocalVariable(name: "len", arg: 2, scope: !686, file: !375, line: 517, type: !9)
!686 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h7059e8215d523166E", scope: !275, file: !375, line: 517, type: !502, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !504, retainedNodes: !687)
!687 = !{!688, !685}
!688 = !DILocalVariable(name: "data", arg: 1, scope: !686, file: !375, line: 517, type: !376)
!689 = !DILocation(line: 517, column: 57, scope: !686, inlinedAt: !690)
!690 = !DILocation(line: 183, column: 20, scope: !476)
!691 = !DILocalVariable(name: "len", arg: 2, scope: !692, file: !235, line: 773, type: !9)
!692 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h5ce26fc2a12bd6ccE", scope: !42, file: !235, line: 773, type: !511, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !693)
!693 = !{!694, !691}
!694 = !DILocalVariable(name: "data", arg: 1, scope: !692, file: !235, line: 773, type: !258)
!695 = !DILocation(line: 773, column: 56, scope: !692, inlinedAt: !696)
!696 = !DILocation(line: 519, column: 38, scope: !686, inlinedAt: !690)
!697 = !DILocalVariable(name: "metadata", arg: 2, scope: !698, file: !519, line: 130, type: !9)
!698 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hca6113473a327c70E", scope: !520, file: !519, line: 128, type: !521, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !699)
!699 = !{!700, !697}
!700 = !DILocalVariable(name: "data_address", arg: 1, scope: !698, file: !519, line: 129, type: !523)
!701 = !DILocation(line: 130, column: 5, scope: !698, inlinedAt: !702)
!702 = !DILocation(line: 774, column: 5, scope: !692, inlinedAt: !696)
!703 = !DILocation(line: 177, column: 9, scope: !463)
!704 = !DILocation(line: 140, column: 9, scope: !668, inlinedAt: !672)
!705 = !DILocalVariable(name: "self", arg: 1, scope: !706, file: !330, line: 95, type: !270)
!706 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hacc3e7d190248094E", scope: !270, file: !330, line: 95, type: !707, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !709, retainedNodes: !710)
!707 = !DISubroutineType(types: !708)
!708 = !{!9, !270}
!709 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hacc3e7d190248094E", scope: !270, file: !330, line: 95, type: !707, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!710 = !{!705}
!711 = !DILocation(line: 95, column: 27, scope: !706, inlinedAt: !712)
!712 = !DILocation(line: 140, column: 20, scope: !668, inlinedAt: !672)
!713 = !DILocation(line: 96, column: 9, scope: !706, inlinedAt: !712)
!714 = !DILocalVariable(name: "addr", arg: 1, scope: !715, file: !235, line: 600, type: !9)
!715 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hbc146c873edcabeeE", scope: !42, file: !235, line: 600, type: !716, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !718)
!716 = !DISubroutineType(types: !717)
!717 = !{!258, !9}
!718 = !{!714}
!719 = !DILocation(line: 600, column: 29, scope: !715, inlinedAt: !720)
!720 = !DILocation(line: 216, column: 41, scope: !660, inlinedAt: !666)
!721 = !DILocation(line: 606, column: 14, scope: !715, inlinedAt: !720)
!722 = !DILocalVariable(name: "ptr", arg: 1, scope: !723, file: !375, line: 197, type: !258)
!723 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8f895701e7eb7aacE", scope: !376, file: !375, line: 197, type: !434, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !436, retainedNodes: !724)
!724 = !{!722}
!725 = !DILocation(line: 197, column: 39, scope: !723, inlinedAt: !726)
!726 = !DILocation(line: 216, column: 18, scope: !660, inlinedAt: !666)
!727 = !DILocalVariable(name: "ptr", arg: 1, scope: !728, file: !375, line: 200, type: !258)
!728 = !DILexicalBlockFile(scope: !729, file: !375, discriminator: 0)
!729 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1b01306dd7ac5cdcE", scope: !443, file: !340, line: 2507, type: !445, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !730)
!730 = !{!727}
!731 = !DILocation(line: 200, column: 13, scope: !728, inlinedAt: !732)
!732 = !DILocation(line: 2519, column: 13, scope: !733, inlinedAt: !726)
!733 = !DILexicalBlockFile(scope: !723, file: !340, discriminator: 0)
!734 = !DILocalVariable(name: "self", arg: 1, scope: !735, file: !423, line: 34, type: !258)
!735 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0e86e06d2ff3ae44E", scope: !453, file: !423, line: 34, type: !454, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !736)
!736 = !{!734}
!737 = !DILocation(line: 34, column: 26, scope: !735, inlinedAt: !738)
!738 = !DILocation(line: 200, column: 138, scope: !728, inlinedAt: !732)
!739 = !DILocation(line: 201, column: 13, scope: !723, inlinedAt: !726)
!740 = !DILocation(line: 326, column: 9, scope: !676, inlinedAt: !679)
!741 = !DILocation(line: 773, column: 42, scope: !510, inlinedAt: !516)
!742 = !DILocalVariable(name: "self", arg: 1, scope: !743, file: !423, line: 58, type: !258)
!743 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hbfef17071ee2f218E", scope: !453, file: !423, line: 58, type: !744, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !747, retainedNodes: !746)
!744 = !DISubroutineType(types: !745)
!745 = !{!523, !258}
!746 = !{!742}
!747 = !{!285, !748}
!748 = !DITemplateTypeParameter(name: "U", type: !7)
!749 = !DILocation(line: 58, column: 26, scope: !743, inlinedAt: !750)
!750 = !DILocation(line: 774, column: 29, scope: !510, inlinedAt: !516)
!751 = !DILocation(line: 59, column: 9, scope: !743, inlinedAt: !750)
!752 = !DILocation(line: 129, column: 5, scope: !518, inlinedAt: !527)
!753 = !DILocation(line: 135, column: 36, scope: !518, inlinedAt: !527)
!754 = !DILocation(line: 135, column: 14, scope: !518, inlinedAt: !527)
!755 = !DILocalVariable(name: "ptr", arg: 1, scope: !756, file: !375, line: 197, type: !412)
!756 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h893a3c52d6d962adE", scope: !275, file: !375, line: 197, type: !757, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !759, retainedNodes: !760)
!757 = !DISubroutineType(types: !758)
!758 = !{!275, !412}
!759 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h893a3c52d6d962adE", scope: !275, file: !375, line: 197, type: !757, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!760 = !{!755}
!761 = !DILocation(line: 197, column: 39, scope: !756, inlinedAt: !762)
!762 = !DILocation(line: 519, column: 18, scope: !501, inlinedAt: !508)
!763 = !DILocalVariable(name: "ptr", arg: 1, scope: !764, file: !375, line: 200, type: !412)
!764 = !DILexicalBlockFile(scope: !765, file: !375, discriminator: 0)
!765 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he6f5c27cf458904bE", scope: !443, file: !340, line: 2507, type: !766, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !768)
!766 = !DISubroutineType(types: !767)
!767 = !{null, !412}
!768 = !{!763}
!769 = !DILocation(line: 200, column: 13, scope: !764, inlinedAt: !770)
!770 = !DILocation(line: 2519, column: 13, scope: !771, inlinedAt: !762)
!771 = !DILexicalBlockFile(scope: !756, file: !340, discriminator: 0)
!772 = !DILocalVariable(name: "self", arg: 1, scope: !773, file: !423, line: 34, type: !412)
!773 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8090599864603ed0E", scope: !453, file: !423, line: 34, type: !774, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !776)
!774 = !DISubroutineType(types: !775)
!775 = !{!358, !412}
!776 = !{!772}
!777 = !DILocation(line: 34, column: 26, scope: !773, inlinedAt: !778)
!778 = !DILocation(line: 200, column: 138, scope: !764, inlinedAt: !770)
!779 = !DILocation(line: 201, column: 13, scope: !756, inlinedAt: !762)
!780 = !DILocation(line: 178, column: 18, scope: !463)
!781 = !DILocation(line: 178, column: 72, scope: !463)
!782 = !DILocation(line: 181, column: 34, scope: !472)
!783 = !DILocation(line: 186, column: 6, scope: !463)
!784 = !DILocation(line: 181, column: 79, scope: !472)
!785 = !DILocation(line: 92, column: 21, scope: !535, inlinedAt: !540)
!786 = !DILocalVariable(name: "self", scope: !787, file: !318, line: 128, type: !656, align: 8)
!787 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a4cb73b5205898E", scope: !264, file: !318, line: 128, type: !651, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !654, retainedNodes: !788)
!788 = !{!786}
!789 = !DILocation(line: 128, column: 23, scope: !787, inlinedAt: !790)
!790 = !DILocation(line: 98, column: 29, scope: !535, inlinedAt: !540)
!791 = !DILocalVariable(name: "self", scope: !792, file: !318, line: 139, type: !656, align: 8)
!792 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ac8a7e7f9ff5f19E", scope: !264, file: !318, line: 139, type: !651, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !793)
!793 = !{!791}
!794 = !DILocation(line: 139, column: 24, scope: !792, inlinedAt: !795)
!795 = !DILocation(line: 98, column: 44, scope: !535, inlinedAt: !540)
!796 = !DILocalVariable(name: "self", arg: 1, scope: !797, file: !330, line: 95, type: !270)
!797 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hacc3e7d190248094E", scope: !270, file: !330, line: 95, type: !707, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !709, retainedNodes: !798)
!798 = !{!796}
!799 = !DILocation(line: 95, column: 27, scope: !797, inlinedAt: !800)
!800 = !DILocation(line: 140, column: 20, scope: !792, inlinedAt: !795)
!801 = !DILocation(line: 1543, column: 9, scope: !529, inlinedAt: !534)
!802 = !DILocation(line: 96, column: 9, scope: !797, inlinedAt: !800)
!803 = !DILocation(line: 98, column: 9, scope: !535, inlinedAt: !540)
!804 = !DILocation(line: 181, column: 31, scope: !472)
!805 = !DILocation(line: 181, column: 56, scope: !472)
!806 = !DILocalVariable(name: "layout", scope: !807, file: !253, line: 169, type: !264, align: 8)
!807 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h9beb5c7ec628c95dE", scope: !254, file: !253, line: 169, type: !536, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !808)
!808 = !{!806}
!809 = !DILocation(line: 169, column: 28, scope: !807, inlinedAt: !810)
!810 = !DILocation(line: 181, column: 43, scope: !472)
!811 = !DILocalVariable(name: "self", scope: !812, file: !318, line: 128, type: !656, align: 8)
!812 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a4cb73b5205898E", scope: !264, file: !318, line: 128, type: !651, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !654, retainedNodes: !813)
!813 = !{!811}
!814 = !DILocation(line: 128, column: 23, scope: !812, inlinedAt: !815)
!815 = !DILocation(line: 170, column: 41, scope: !807, inlinedAt: !810)
!816 = !DILocalVariable(name: "self", scope: !817, file: !318, line: 139, type: !656, align: 8)
!817 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ac8a7e7f9ff5f19E", scope: !264, file: !318, line: 139, type: !651, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !669, retainedNodes: !818)
!818 = !{!816}
!819 = !DILocation(line: 139, column: 24, scope: !817, inlinedAt: !820)
!820 = !DILocation(line: 170, column: 56, scope: !807, inlinedAt: !810)
!821 = !DILocalVariable(name: "self", arg: 1, scope: !822, file: !330, line: 95, type: !270)
!822 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hacc3e7d190248094E", scope: !270, file: !330, line: 95, type: !707, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !709, retainedNodes: !823)
!823 = !{!821}
!824 = !DILocation(line: 95, column: 27, scope: !822, inlinedAt: !825)
!825 = !DILocation(line: 140, column: 20, scope: !817, inlinedAt: !820)
!826 = !DILocation(line: 96, column: 9, scope: !822, inlinedAt: !825)
!827 = !DILocation(line: 170, column: 14, scope: !807, inlinedAt: !810)
!828 = !DILocation(line: 182, column: 40, scope: !474)
!829 = !DILocalVariable(name: "ptr", arg: 1, scope: !830, file: !375, line: 222, type: !258)
!830 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h415cd80b164bcd9bE", scope: !376, file: !375, line: 222, type: !831, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !833, retainedNodes: !834)
!831 = !DISubroutineType(types: !832)
!832 = !{!544, !258}
!833 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h415cd80b164bcd9bE", scope: !376, file: !375, line: 222, type: !831, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !284)
!834 = !{!829}
!835 = !DILocation(line: 222, column: 22, scope: !830, inlinedAt: !610)
!836 = !DILocalVariable(name: "self", arg: 1, scope: !837, file: !423, line: 34, type: !258)
!837 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0e86e06d2ff3ae44E", scope: !453, file: !423, line: 34, type: !454, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !838)
!838 = !{!836}
!839 = !DILocation(line: 34, column: 26, scope: !837, inlinedAt: !840)
!840 = !DILocation(line: 223, column: 17, scope: !830, inlinedAt: !610)
!841 = !DILocalVariable(name: "ptr", arg: 1, scope: !842, file: !423, line: 36, type: !258)
!842 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hb5af6dff13f45ab7E", scope: !843, file: !423, line: 36, type: !454, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !844)
!843 = !DINamespace(name: "is_null", scope: !453)
!844 = !{!841}
!845 = !DILocation(line: 36, column: 25, scope: !842, inlinedAt: !846)
!846 = !DILocation(line: 51, column: 18, scope: !837, inlinedAt: !840)
!847 = !DILocalVariable(name: "self", arg: 1, scope: !848, file: !423, line: 210, type: !258)
!848 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hc421e7870cedd593E", scope: !453, file: !423, line: 210, type: !849, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !851)
!849 = !DISubroutineType(types: !850)
!850 = !{!9, !258}
!851 = !{!847}
!852 = !DILocation(line: 210, column: 17, scope: !848, inlinedAt: !853)
!853 = !DILocation(line: 37, column: 17, scope: !842, inlinedAt: !846)
!854 = !DILocalVariable(name: "self", arg: 1, scope: !855, file: !423, line: 58, type: !258)
!855 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hbfef17071ee2f218E", scope: !453, file: !423, line: 58, type: !744, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !747, retainedNodes: !856)
!856 = !{!854}
!857 = !DILocation(line: 58, column: 26, scope: !855, inlinedAt: !858)
!858 = !DILocation(line: 214, column: 38, scope: !848, inlinedAt: !853)
!859 = !DILocalVariable(name: "ptr", arg: 1, scope: !860, file: !375, line: 197, type: !258)
!860 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8f895701e7eb7aacE", scope: !376, file: !375, line: 197, type: !434, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !436, retainedNodes: !861)
!861 = !{!859}
!862 = !DILocation(line: 197, column: 39, scope: !860, inlinedAt: !863)
!863 = !DILocation(line: 225, column: 27, scope: !830, inlinedAt: !610)
!864 = !DILocalVariable(name: "ptr", arg: 1, scope: !865, file: !375, line: 200, type: !258)
!865 = !DILexicalBlockFile(scope: !866, file: !375, discriminator: 0)
!866 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h1b01306dd7ac5cdcE", scope: !443, file: !340, line: 2507, type: !445, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !867)
!867 = !{!864}
!868 = !DILocation(line: 200, column: 13, scope: !865, inlinedAt: !869)
!869 = !DILocation(line: 2519, column: 13, scope: !870, inlinedAt: !863)
!870 = !DILexicalBlockFile(scope: !860, file: !340, discriminator: 0)
!871 = !DILocalVariable(name: "self", arg: 1, scope: !872, file: !423, line: 34, type: !258)
!872 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0e86e06d2ff3ae44E", scope: !453, file: !423, line: 34, type: !454, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !873)
!873 = !{!871}
!874 = !DILocation(line: 34, column: 26, scope: !872, inlinedAt: !875)
!875 = !DILocation(line: 200, column: 138, scope: !865, inlinedAt: !869)
!876 = !DILocation(line: 214, column: 18, scope: !848, inlinedAt: !853)
!877 = !DILocation(line: 37, column: 13, scope: !842, inlinedAt: !846)
!878 = !DILocation(line: 223, column: 12, scope: !830, inlinedAt: !610)
!879 = !DILocation(line: 227, column: 13, scope: !830, inlinedAt: !610)
!880 = !DILocation(line: 223, column: 9, scope: !830, inlinedAt: !610)
!881 = !DILocation(line: 201, column: 13, scope: !860, inlinedAt: !863)
!882 = !DILocation(line: 225, column: 13, scope: !830, inlinedAt: !610)
!883 = !DILocation(line: 1208, column: 15, scope: !542, inlinedAt: !580)
!884 = !DILocation(line: 1208, column: 9, scope: !542, inlinedAt: !580)
!885 = !DILocation(line: 1210, column: 21, scope: !542, inlinedAt: !580)
!886 = !DILocation(line: 1210, column: 28, scope: !542, inlinedAt: !580)
!887 = !DILocation(line: 1209, column: 18, scope: !542, inlinedAt: !580)
!888 = !DILocation(line: 1209, column: 18, scope: !578, inlinedAt: !580)
!889 = !DILocation(line: 1209, column: 24, scope: !578, inlinedAt: !580)
!890 = !DILocation(line: 1209, column: 28, scope: !542, inlinedAt: !580)
!891 = !DILocation(line: 1948, column: 15, scope: !584, inlinedAt: !610)
!892 = !DILocation(line: 1948, column: 9, scope: !584, inlinedAt: !610)
!893 = !DILocation(line: 1949, column: 16, scope: !584, inlinedAt: !610)
!894 = !DILocation(line: 1949, column: 16, scope: !608, inlinedAt: !610)
!895 = !DILocation(line: 1949, column: 22, scope: !608, inlinedAt: !610)
!896 = !DILocation(line: 1949, column: 45, scope: !584, inlinedAt: !610)
!897 = !DILocation(line: 1950, column: 23, scope: !582, inlinedAt: !610)
!898 = !DILocation(line: 1950, column: 48, scope: !584, inlinedAt: !610)
!899 = !DILocation(line: 182, column: 21, scope: !476)
!900 = !DILocation(line: 182, column: 27, scope: !498)
!901 = !DILocation(line: 517, column: 39, scope: !686, inlinedAt: !690)
!902 = !DILocalVariable(name: "self", arg: 1, scope: !903, file: !375, line: 325, type: !376)
!903 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hcd9ced2aefcd0b5dE", scope: !376, file: !375, line: 325, type: !379, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !381, retainedNodes: !904)
!904 = !{!902}
!905 = !DILocation(line: 325, column: 25, scope: !903, inlinedAt: !906)
!906 = !DILocation(line: 519, column: 75, scope: !686, inlinedAt: !690)
!907 = !DILocation(line: 326, column: 9, scope: !903, inlinedAt: !906)
!908 = !DILocation(line: 773, column: 42, scope: !692, inlinedAt: !696)
!909 = !DILocalVariable(name: "self", arg: 1, scope: !910, file: !423, line: 58, type: !258)
!910 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hbfef17071ee2f218E", scope: !453, file: !423, line: 58, type: !744, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !747, retainedNodes: !911)
!911 = !{!909}
!912 = !DILocation(line: 58, column: 26, scope: !910, inlinedAt: !913)
!913 = !DILocation(line: 774, column: 29, scope: !692, inlinedAt: !696)
!914 = !DILocation(line: 59, column: 9, scope: !910, inlinedAt: !913)
!915 = !DILocation(line: 129, column: 5, scope: !698, inlinedAt: !702)
!916 = !DILocation(line: 135, column: 36, scope: !698, inlinedAt: !702)
!917 = !DILocation(line: 135, column: 14, scope: !698, inlinedAt: !702)
!918 = !DILocalVariable(name: "ptr", arg: 1, scope: !919, file: !375, line: 197, type: !412)
!919 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h893a3c52d6d962adE", scope: !275, file: !375, line: 197, type: !757, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, declaration: !759, retainedNodes: !920)
!920 = !{!918}
!921 = !DILocation(line: 197, column: 39, scope: !919, inlinedAt: !922)
!922 = !DILocation(line: 519, column: 18, scope: !686, inlinedAt: !690)
!923 = !DILocalVariable(name: "ptr", arg: 1, scope: !924, file: !375, line: 200, type: !412)
!924 = !DILexicalBlockFile(scope: !925, file: !375, discriminator: 0)
!925 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he6f5c27cf458904bE", scope: !443, file: !340, line: 2507, type: !766, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !926)
!926 = !{!923}
!927 = !DILocation(line: 200, column: 13, scope: !924, inlinedAt: !928)
!928 = !DILocation(line: 2519, column: 13, scope: !929, inlinedAt: !922)
!929 = !DILexicalBlockFile(scope: !919, file: !340, discriminator: 0)
!930 = !DILocalVariable(name: "self", arg: 1, scope: !931, file: !423, line: 34, type: !412)
!931 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8090599864603ed0E", scope: !453, file: !423, line: 34, type: !774, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !284, retainedNodes: !932)
!932 = !{!930}
!933 = !DILocation(line: 34, column: 26, scope: !931, inlinedAt: !934)
!934 = !DILocation(line: 200, column: 138, scope: !924, inlinedAt: !928)
!935 = !DILocation(line: 201, column: 13, scope: !919, inlinedAt: !922)
!936 = !DILocation(line: 183, column: 17, scope: !476)
!937 = !DILocation(line: 184, column: 13, scope: !463)
!938 = !DILocation(line: 1961, column: 23, scope: !630, inlinedAt: !634)
!939 = distinct !DISubprogram(name: "into_raw<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8faf85656e853f14E", scope: !941, file: !940, line: 1051, type: !943, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !952, retainedNodes: !950)
!940 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!941 = !DINamespace(name: "{impl#7}", scope: !942)
!942 = !DINamespace(name: "boxed", scope: !255)
!943 = !DISubroutineType(types: !944)
!944 = !{!945, !949}
!945 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 32]", baseType: !946, size: 64, align: 64, dwarfAddressSpace: 0)
!946 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 256, align: 8, elements: !947)
!947 = !{!948}
!948 = !DISubrange(count: 32, lowerBound: 0)
!949 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 32], alloc::alloc::Global>", baseType: !946, size: 64, align: 64, dwarfAddressSpace: 0)
!950 = !{!951}
!951 = !DILocalVariable(name: "b", arg: 1, scope: !939, file: !940, line: 1051, type: !949)
!952 = !{!953, !954}
!953 = !DITemplateTypeParameter(name: "T", type: !946)
!954 = !DITemplateTypeParameter(name: "A", type: !310)
!955 = !DILocation(line: 1051, column: 21, scope: !939)
!956 = !DILocalVariable(name: "b", arg: 1, scope: !957, file: !940, line: 1103, type: !949)
!957 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h8fbaafad31749d3dE", scope: !941, file: !940, line: 1103, type: !958, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !952, retainedNodes: !964)
!958 = !DISubroutineType(types: !959)
!959 = !{!960, !949}
!960 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 32], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !961, templateParams: !23, identifier: "934fdadc8dfd452a163f55225cddb2d9")
!961 = !{!962, !963}
!962 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !960, file: !2, baseType: !945, size: 64, align: 64)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !960, file: !2, baseType: !310, align: 8, offset: 64)
!964 = !{!956, !965, !979}
!965 = !DILocalVariable(name: "leaked", scope: !966, file: !940, line: 1104, type: !967, align: 8)
!966 = distinct !DILexicalBlock(scope: !957, file: !940, line: 1104, column: 9)
!967 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 32]>", scope: !968, file: !2, size: 64, align: 64, elements: !969, templateParams: !975, identifier: "5029236b340b618a3a68f96ac9c60e0")
!968 = !DINamespace(name: "unique", scope: !42)
!969 = !{!970, !976}
!970 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !967, file: !2, baseType: !971, size: 64, align: 64)
!971 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 32]>", scope: !276, file: !2, size: 64, align: 64, elements: !972, templateParams: !975, identifier: "2fac62897be48f7cb0d21ce7c2e9d9fb")
!972 = !{!973}
!973 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !971, file: !2, baseType: !974, size: 64, align: 64)
!974 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 32]", baseType: !946, size: 64, align: 64, dwarfAddressSpace: 0)
!975 = !{!953}
!976 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !967, file: !2, baseType: !977, align: 8)
!977 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 32]>", scope: !978, file: !2, align: 8, elements: !23, templateParams: !975, identifier: "e40163b96166ba59de7424857be20323")
!978 = !DINamespace(name: "marker", scope: !35)
!979 = !DILocalVariable(name: "alloc", scope: !966, file: !940, line: 1104, type: !310, align: 1)
!980 = !DILocation(line: 1103, column: 36, scope: !957, inlinedAt: !981)
!981 = !DILocation(line: 1052, column: 9, scope: !939)
!982 = !DILocalVariable(name: "b", arg: 1, scope: !983, file: !940, line: 1115, type: !949)
!983 = distinct !DISubprogram(name: "into_unique<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h9985cdc645a10b2eE", scope: !941, file: !940, line: 1115, type: !984, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !952, retainedNodes: !990)
!984 = !DISubroutineType(types: !985)
!985 = !{!986, !949}
!986 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 32]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !987, templateParams: !23, identifier: "7d6af2d7f9f9c4f8b6c367347804dd2b")
!987 = !{!988, !989}
!988 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !986, file: !2, baseType: !967, size: 64, align: 64)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !986, file: !2, baseType: !310, align: 8, offset: 64)
!990 = !{!982, !991}
!991 = !DILocalVariable(name: "alloc", scope: !992, file: !940, line: 1121, type: !310, align: 1)
!992 = distinct !DILexicalBlock(scope: !983, file: !940, line: 1121, column: 9)
!993 = !DILocation(line: 1115, column: 24, scope: !983, inlinedAt: !994)
!994 = !DILocation(line: 1104, column: 31, scope: !957, inlinedAt: !981)
!995 = !DILocalVariable(name: "src", scope: !996, file: !235, line: 1146, type: !1003, align: 8)
!996 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hb89dc455f02c81f8E", scope: !42, file: !235, line: 1146, type: !997, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1001, retainedNodes: !1000)
!997 = !DISubroutineType(types: !998)
!998 = !{null, !999}
!999 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !310, size: 64, align: 64, dwarfAddressSpace: 0)
!1000 = !{!995}
!1001 = !{!1002}
!1002 = !DITemplateTypeParameter(name: "T", type: !310)
!1003 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !310, size: 64, align: 64, dwarfAddressSpace: 0)
!1004 = !DILocation(line: 1146, column: 29, scope: !996, inlinedAt: !1005)
!1005 = !DILocation(line: 1121, column: 30, scope: !983, inlinedAt: !994)
!1006 = !DILocalVariable(name: "b", arg: 1, scope: !1007, file: !940, line: 1174, type: !949)
!1007 = distinct !DISubprogram(name: "leak<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h44be1ea3e35d3cf1E", scope: !941, file: !940, line: 1174, type: !1008, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !952, retainedNodes: !1011)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{!1010, !949}
!1010 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 32]", baseType: !946, size: 64, align: 64, dwarfAddressSpace: 0)
!1011 = !{!1006}
!1012 = !DILocation(line: 1174, column: 21, scope: !1007, inlinedAt: !1013)
!1013 = !DILocation(line: 1122, column: 23, scope: !992, inlinedAt: !994)
!1014 = !DILocalVariable(name: "value", arg: 1, scope: !1015, file: !1016, line: 70, type: !949)
!1015 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hf4658dee351489cbE", scope: !1017, file: !1016, line: 70, type: !1024, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1022, declaration: !1026, retainedNodes: !1027)
!1016 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1017 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", scope: !1018, file: !2, size: 64, align: 64, elements: !1020, templateParams: !1022, identifier: "7c32dd0e6f7055e6c61a429025aca581")
!1018 = !DINamespace(name: "manually_drop", scope: !1019)
!1019 = !DINamespace(name: "mem", scope: !35)
!1020 = !{!1021}
!1021 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1017, file: !2, baseType: !949, size: 64, align: 64)
!1022 = !{!1023}
!1023 = !DITemplateTypeParameter(name: "T", type: !949)
!1024 = !DISubroutineType(types: !1025)
!1025 = !{!1017, !949}
!1026 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hf4658dee351489cbE", scope: !1017, file: !1016, line: 70, type: !1024, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1022)
!1027 = !{!1014}
!1028 = !DILocation(line: 70, column: 22, scope: !1015, inlinedAt: !1029)
!1029 = !DILocation(line: 1178, column: 24, scope: !1007, inlinedAt: !1013)
!1030 = !DILocation(line: 1104, column: 22, scope: !966, inlinedAt: !981)
!1031 = !DILocation(line: 1121, column: 13, scope: !992, inlinedAt: !994)
!1032 = !DILocalVariable(name: "self", arg: 1, scope: !1033, file: !1016, line: 152, type: !1040)
!1033 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h0baf3f74fcaaf7f8E", scope: !1034, file: !1016, line: 152, type: !1035, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1022, retainedNodes: !1039)
!1034 = !DINamespace(name: "{impl#2}", scope: !1018)
!1035 = !DISubroutineType(types: !1036)
!1036 = !{!1037, !1038}
!1037 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 32], alloc::alloc::Global>", baseType: !949, size: 64, align: 64, dwarfAddressSpace: 0)
!1038 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", baseType: !1017, size: 64, align: 64, dwarfAddressSpace: 0)
!1039 = !{!1032}
!1040 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", baseType: !1017, size: 64, align: 64, dwarfAddressSpace: 0)
!1041 = !DILocation(line: 152, column: 14, scope: !1033, inlinedAt: !1029)
!1042 = !DILocalVariable(name: "self", scope: !1043, file: !1044, line: 106, type: !967, align: 8)
!1043 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7e5da19964cfb95fE", scope: !967, file: !1044, line: 106, type: !1045, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, declaration: !1047, retainedNodes: !1048)
!1044 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1045 = !DISubroutineType(types: !1046)
!1046 = !{!945, !967}
!1047 = !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7e5da19964cfb95fE", scope: !967, file: !1044, line: 106, type: !1045, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !975)
!1048 = !{!1042}
!1049 = !DILocation(line: 106, column: 25, scope: !1043, inlinedAt: !1050)
!1050 = !DILocation(line: 1178, column: 52, scope: !1007, inlinedAt: !1013)
!1051 = !DILocation(line: 1104, column: 14, scope: !966, inlinedAt: !981)
!1052 = !DILocalVariable(name: "pointer", arg: 1, scope: !1053, file: !1044, line: 194, type: !971)
!1053 = distinct !DISubprogram(name: "from<[u8; 32]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h18573ff9ff44bdadE", scope: !1054, file: !1044, line: 194, type: !1055, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1057)
!1054 = !DINamespace(name: "{impl#11}", scope: !968)
!1055 = !DISubroutineType(types: !1056)
!1056 = !{!967, !971}
!1057 = !{!1052}
!1058 = !DILocation(line: 194, column: 13, scope: !1053, inlinedAt: !1059)
!1059 = !DILocation(line: 184, column: 9, scope: !1060, inlinedAt: !1066)
!1060 = distinct !DISubprogram(name: "from<[u8; 32]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h0b719eccf2d24391E", scope: !1061, file: !1044, line: 183, type: !1062, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1064)
!1061 = !DINamespace(name: "{impl#10}", scope: !968)
!1062 = !DISubroutineType(types: !1063)
!1063 = !{!967, !1010}
!1064 = !{!1065}
!1065 = !DILocalVariable(name: "reference", arg: 1, scope: !1060, file: !1044, line: 183, type: !945)
!1066 = !DILocation(line: 1122, column: 10, scope: !992, inlinedAt: !994)
!1067 = !DILocalVariable(name: "self", scope: !1068, file: !1044, line: 106, type: !967, align: 8)
!1068 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7e5da19964cfb95fE", scope: !967, file: !1044, line: 106, type: !1045, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, declaration: !1047, retainedNodes: !1069)
!1069 = !{!1067}
!1070 = !DILocation(line: 106, column: 25, scope: !1068, inlinedAt: !1071)
!1071 = !DILocation(line: 1105, column: 17, scope: !966, inlinedAt: !981)
!1072 = !DILocalVariable(name: "self", arg: 1, scope: !1073, file: !375, line: 325, type: !971)
!1073 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8da812b7ccaff14eE", scope: !971, file: !375, line: 325, type: !1074, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, declaration: !1076, retainedNodes: !1077)
!1074 = !DISubroutineType(types: !1075)
!1075 = !{!945, !971}
!1076 = !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8da812b7ccaff14eE", scope: !971, file: !375, line: 325, type: !1074, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !975)
!1077 = !{!1072}
!1078 = !DILocation(line: 325, column: 25, scope: !1073, inlinedAt: !1079)
!1079 = !DILocation(line: 107, column: 22, scope: !1068, inlinedAt: !1071)
!1080 = !DILocation(line: 71, column: 9, scope: !1015, inlinedAt: !1029)
!1081 = !DILocalVariable(name: "self", arg: 1, scope: !1082, file: !375, line: 325, type: !971)
!1082 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8da812b7ccaff14eE", scope: !971, file: !375, line: 325, type: !1074, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, declaration: !1076, retainedNodes: !1083)
!1083 = !{!1081}
!1084 = !DILocation(line: 325, column: 25, scope: !1082, inlinedAt: !1085)
!1085 = !DILocation(line: 107, column: 22, scope: !1043, inlinedAt: !1050)
!1086 = !DILocation(line: 326, column: 9, scope: !1082, inlinedAt: !1085)
!1087 = !DILocation(line: 183, column: 13, scope: !1060, inlinedAt: !1066)
!1088 = !DILocalVariable(name: "reference", arg: 1, scope: !1089, file: !375, line: 809, type: !945)
!1089 = distinct !DISubprogram(name: "from<[u8; 32]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hc073b74957bfe9b5E", scope: !1090, file: !375, line: 809, type: !1091, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1093)
!1090 = !DINamespace(name: "{impl#17}", scope: !276)
!1091 = !DISubroutineType(types: !1092)
!1092 = !{!971, !1010}
!1093 = !{!1088}
!1094 = !DILocation(line: 809, column: 13, scope: !1089, inlinedAt: !1095)
!1095 = !DILocation(line: 184, column: 20, scope: !1060, inlinedAt: !1066)
!1096 = !DILocation(line: 811, column: 18, scope: !1089, inlinedAt: !1095)
!1097 = !DILocation(line: 326, column: 9, scope: !1073, inlinedAt: !1079)
!1098 = !DILocation(line: 1105, column: 9, scope: !966, inlinedAt: !981)
!1099 = !DILocation(line: 1053, column: 6, scope: !939)
!1100 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b08a_rust_box_then_c_free_mismatch4main17ha3ca330a54a0e60aE", scope: !1102, file: !1101, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1103)
!1101 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "0585becde72a3bfec21dd1307d6be7a1")
!1102 = !DINamespace(name: "b08a_rust_box_then_c_free_mismatch", scope: null)
!1103 = !{!1104}
!1104 = !DILocalVariable(name: "p", scope: !1105, file: !1101, line: 8, type: !945, align: 8)
!1105 = distinct !DILexicalBlock(scope: !1100, file: !1101, line: 8, column: 5)
!1106 = !DILocation(line: 215, column: 16, scope: !1107, inlinedAt: !1113)
!1107 = distinct !DISubprogram(name: "new<[u8; 32]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hdc58e91d5212dc09E", scope: !1108, file: !940, line: 215, type: !1109, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1111)
!1108 = !DINamespace(name: "{impl#0}", scope: !942)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!949, !946}
!1111 = !{!1112}
!1112 = !DILocalVariable(name: "x", arg: 1, scope: !1107, file: !940, line: 215, type: !946)
!1113 = distinct !DILocation(line: 8, column: 27, scope: !1100)
!1114 = !DILocation(line: 8, column: 36, scope: !1100)
!1115 = !DILocation(line: 217, column: 9, scope: !1107, inlinedAt: !1113)
!1116 = !DILocation(line: 215, column: 5, scope: !1107, inlinedAt: !1113)
!1117 = !DILocation(line: 217, column: 18, scope: !1107, inlinedAt: !1113)
!1118 = !DILocation(line: 8, column: 13, scope: !1100)
!1119 = !DILocation(line: 8, column: 9, scope: !1105)
!1120 = !DILocalVariable(name: "self", arg: 1, scope: !1121, file: !423, line: 58, type: !945)
!1121 = distinct !DISubprogram(name: "cast<[u8; 32], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8575ff0034f4be54E", scope: !453, file: !423, line: 58, type: !1122, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1126, retainedNodes: !1125)
!1122 = !DISubroutineType(types: !1123)
!1123 = !{!1124, !945}
!1124 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1125 = !{!1120}
!1126 = !{!953, !1127}
!1127 = !DITemplateTypeParameter(name: "U", type: !33)
!1128 = !DILocation(line: 58, column: 26, scope: !1121, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 10, column: 14, scope: !1105)
!1130 = !DILocation(line: 10, column: 9, scope: !1105)
!1131 = !DILocation(line: 12, column: 2, scope: !1100)
