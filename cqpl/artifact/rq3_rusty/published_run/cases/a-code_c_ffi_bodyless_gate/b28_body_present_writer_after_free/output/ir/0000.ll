; ModuleID = '/tmp/project/target/debug/deps/b28_body_present_writer_after_free-d6db8610291cbb68.ll'
source_filename = "2dz8lnjv012yc5gz"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h53a613d12b69542eE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f3fb53447994823E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd72a31fe78c5cee7E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd72a31fe78c5cee7E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6c10ec5f1585c0a0E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17heb322cdef0dd64f6E(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hf59982b51df8a66eE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd72a31fe78c5cee7E"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6c10ec5f1585c0a0E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9a90189fc3b98044E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h65c80899fc2c1285E(ptr align 1 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !210, metadata !DIExpression()), !dbg !213
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha37faa79c4e4c034E"(ptr align 8 %_x), !dbg !214
  ret void, !dbg !215
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f3fb53447994823E"(ptr %_1) unnamed_addr #2 !dbg !216 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !226, metadata !DIExpression()), !dbg !230
  %0 = load ptr, ptr %_1, align 8, !dbg !230, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hc399e258ed8ad7d8E(ptr %0), !dbg !230
  ret i32 %_0, !dbg !230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hc399e258ed8ad7d8E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !231 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !235, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !236, metadata !DIExpression()), !dbg !237
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd72a31fe78c5cee7E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !237

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !237, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !237
  %4 = load i32, ptr %3, align 8, !dbg !237, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !237
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !237
  resume { ptr, i32 } %6, !dbg !237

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
  ret i32 %_0, !dbg !237
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17heb322cdef0dd64f6E(ptr %_1) unnamed_addr #2 !dbg !238 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !240, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !241, metadata !DIExpression()), !dbg !244
  call void %_1(), !dbg !244
  ret void, !dbg !244
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha37faa79c4e4c034E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !245 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !252
  %_6 = load ptr, ptr %_1, align 8, !dbg !252, !noundef !23
  br label %bb3, !dbg !252

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hcd2871566f088a1bE"(ptr align 8 %_1), !dbg !252
  ret void, !dbg !252

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hcd2871566f088a1bE"(ptr align 8 %_1) #13
          to label %bb1 unwind label %terminate, !dbg !252

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !252
  unreachable, !dbg !252

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !252, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !252
  %6 = load i32, ptr %5, align 8, !dbg !252, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !252
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !252
  resume { ptr, i32 } %8, !dbg !252
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h53a613d12b69542eE"(ptr align 8 %_1) unnamed_addr #2 !dbg !253 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !257, metadata !DIExpression()), !dbg !260
  ret void, !dbg !260
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9a90189fc3b98044E"() unnamed_addr #2 !dbg !261 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !266, metadata !DIExpression()), !dbg !268
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !267, metadata !DIExpression()), !dbg !268
  ret i8 0, !dbg !269
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h38a9ee1166a09133E(i64 %size, i64 %align) unnamed_addr #2 !dbg !270 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !304
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !330, metadata !DIExpression()), !dbg !304
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !304
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !278, metadata !DIExpression()), !dbg !333
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !334, metadata !DIExpression()), !dbg !342
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !304
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !279, metadata !DIExpression()), !dbg !344
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !341, metadata !DIExpression()), !dbg !345
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !346, metadata !DIExpression()), !dbg !353
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !355, metadata !DIExpression()), !dbg !364
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !367, metadata !DIExpression()), !dbg !378
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !380, metadata !DIExpression()), !dbg !387
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !280, metadata !DIExpression()), !dbg !389
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !331, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.declare(metadata ptr %self, metadata !391, metadata !DIExpression()), !dbg !401
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !410
  store i64 %size, ptr %0, align 8, !dbg !410
  store i64 %align, ptr %layout, align 8, !dbg !410
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !411
  %2 = load i64, ptr %1, align 8, !dbg !411, !range !412, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !411
  %4 = load i64, ptr %3, align 8, !dbg !411, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h6cbbc4c1e4d17acbE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !411
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !411
  %6 = load ptr, ptr %_4, align 8, !dbg !413, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !413
  %8 = icmp eq i64 %7, 0, !dbg !413
  %_5 = select i1 %8, i64 1, i64 0, !dbg !413
  %9 = icmp eq i64 %_5, 0, !dbg !414
  br i1 %9, label %bb3, label %bb1, !dbg !414

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !415
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !415, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !415
  %ptr.1 = load i64, ptr %11, align 8, !dbg !415, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !415
  store ptr %ptr.0, ptr %12, align 8, !dbg !415
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !415
  store i64 %ptr.1, ptr %13, align 8, !dbg !415
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !291, metadata !DIExpression()), !dbg !416
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !408, metadata !DIExpression()), !dbg !417
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !418, metadata !DIExpression()), !dbg !424
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !426, metadata !DIExpression()), !dbg !436
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !438
  store ptr %ptr.0, ptr %14, align 8, !dbg !438
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !438
  store i64 %ptr.1, ptr %15, align 8, !dbg !438
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !439, metadata !DIExpression()), !dbg !447
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !449
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !450, metadata !DIExpression()), !dbg !456
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !458, metadata !DIExpression()), !dbg !466
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !469, metadata !DIExpression()), !dbg !475
  store ptr %ptr.0, ptr %self, align 8, !dbg !477
  %_16 = load ptr, ptr %self, align 8, !dbg !478, !noundef !23
  ret ptr %_16, !dbg !479

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !480
  %17 = load i64, ptr %16, align 8, !dbg !480, !range !412, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !480
  %19 = load i64, ptr %18, align 8, !dbg !480, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !480
  unreachable, !dbg !480

bb2:                                              ; No predecessors!
  unreachable, !dbg !413
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h6cbbc4c1e4d17acbE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !481 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !495, metadata !DIExpression()), !dbg !517
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !518
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !525, metadata !DIExpression()), !dbg !518
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !527
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !533, metadata !DIExpression()), !dbg !527
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !535
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !544, metadata !DIExpression()), !dbg !535
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !546
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !551, metadata !DIExpression()), !dbg !546
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !559, metadata !DIExpression()), !dbg !597
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !599, metadata !DIExpression()), !dbg !627
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !629, metadata !DIExpression()), !dbg !651
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !647, metadata !DIExpression()), !dbg !653
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !654, metadata !DIExpression()), !dbg !663
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !663
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !486, metadata !DIExpression()), !dbg !665
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !663
  store i64 %layout.0, ptr %1, align 8, !dbg !663
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !663
  store i64 %layout.1, ptr %2, align 8, !dbg !663
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !487, metadata !DIExpression()), !dbg !666
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !663
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !667, metadata !DIExpression()), !dbg !675
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !663
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !677, metadata !DIExpression()), !dbg !683
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !663
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !685, metadata !DIExpression()), !dbg !689
  %3 = zext i1 %zeroed to i8, !dbg !663
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !663
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !488, metadata !DIExpression()), !dbg !691
  call void @llvm.dbg.declare(metadata ptr %data, metadata !524, metadata !DIExpression()), !dbg !692
  call void @llvm.dbg.declare(metadata ptr %data, metadata !693, metadata !DIExpression()), !dbg !696
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !491, metadata !DIExpression()), !dbg !698
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !624, metadata !DIExpression()), !dbg !699
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !594, metadata !DIExpression()), !dbg !700
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !701
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !489, metadata !DIExpression()), !dbg !702
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !703, metadata !DIExpression()), !dbg !707
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !709, metadata !DIExpression()), !dbg !713
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !715, metadata !DIExpression()), !dbg !719
  %4 = icmp eq i64 %layout.1, 0, !dbg !721
  br i1 %4, label %bb2, label %bb1, !dbg !721

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !722
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !723, metadata !DIExpression()), !dbg !729
  store i64 %layout.0, ptr %_18, align 8, !dbg !731
  %_19 = load i64, ptr %_18, align 8, !dbg !731, !range !412, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !731
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !731
  %_22 = and i1 %_20, %_21, !dbg !731
  call void @llvm.assume(i1 %_22), !dbg !731
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !731
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !732, metadata !DIExpression()), !dbg !737
  %ptr = inttoptr i64 %_19 to ptr, !dbg !739
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !739
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !740, metadata !DIExpression()), !dbg !743
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !745, metadata !DIExpression()), !dbg !749
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !752, metadata !DIExpression()), !dbg !755
  store ptr %ptr, ptr %data, align 8, !dbg !757
  %_27 = load ptr, ptr %data, align 8, !dbg !758, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !758
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !532, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !760, metadata !DIExpression()), !dbg !767
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !769
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !543, metadata !DIExpression()), !dbg !770
  store ptr %_27, ptr %_30, align 8, !dbg !771
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !771
  store i64 0, ptr %5, align 8, !dbg !771
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !772
  %7 = load ptr, ptr %6, align 8, !dbg !772, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !772
  %9 = load i64, ptr %8, align 8, !dbg !772, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !772
  store ptr %7, ptr %10, align 8, !dbg !772
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !772
  store i64 %9, ptr %11, align 8, !dbg !772
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !772
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !772, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !772
  %ptr.1 = load i64, ptr %13, align 8, !dbg !772, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !772
  store ptr %ptr.0, ptr %14, align 8, !dbg !772
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !772
  store i64 %ptr.1, ptr %15, align 8, !dbg !772
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !773, metadata !DIExpression()), !dbg !779
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !781, metadata !DIExpression()), !dbg !787
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !790, metadata !DIExpression()), !dbg !795
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !797
  store ptr %ptr.0, ptr %16, align 8, !dbg !797
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !797
  store i64 %ptr.1, ptr %17, align 8, !dbg !797
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !798
  %19 = load ptr, ptr %18, align 8, !dbg !798, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !798
  %21 = load i64, ptr %20, align 8, !dbg !798, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !798
  store ptr %19, ptr %22, align 8, !dbg !798
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !798
  store i64 %21, ptr %23, align 8, !dbg !798
  br label %bb10, !dbg !799

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !800

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !801
  %25 = load ptr, ptr %24, align 8, !dbg !801, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !801
  %27 = load i64, ptr %26, align 8, !dbg !801
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !801
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !801
  ret { ptr, i64 } %29, !dbg !801

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !557, metadata !DIExpression()), !dbg !803
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !804, metadata !DIExpression()), !dbg !807
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !809, metadata !DIExpression()), !dbg !812
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !557, metadata !DIExpression()), !dbg !803
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !804, metadata !DIExpression()), !dbg !807
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !802
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !809, metadata !DIExpression()), !dbg !812
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !814, metadata !DIExpression()), !dbg !817
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !819
  store i8 %30, ptr %0, align 1, !dbg !819
  %_40 = load i8, ptr %0, align 1, !dbg !819, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !820
  %_45 = load i64, ptr %_44, align 8, !dbg !820, !range !412, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !820
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !820
  %_48 = and i1 %_46, %_47, !dbg !820
  call void @llvm.assume(i1 %_48), !dbg !820
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !821
  store ptr %31, ptr %raw_ptr, align 8, !dbg !821
  br label %bb5, !dbg !822

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !824, metadata !DIExpression()), !dbg !827
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !829, metadata !DIExpression()), !dbg !832
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !834, metadata !DIExpression()), !dbg !837
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !824, metadata !DIExpression()), !dbg !827
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !829, metadata !DIExpression()), !dbg !832
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !823
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !834, metadata !DIExpression()), !dbg !837
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !839, metadata !DIExpression()), !dbg !842
  store i64 %layout.0, ptr %_35, align 8, !dbg !844
  %_36 = load i64, ptr %_35, align 8, !dbg !844, !range !412, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !844
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !844
  %_39 = and i1 %_37, %_38, !dbg !844
  call void @llvm.assume(i1 %_39), !dbg !844
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !845
  store ptr %32, ptr %raw_ptr, align 8, !dbg !845
  br label %bb5, !dbg !822

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !846, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !846
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !847, metadata !DIExpression()), !dbg !853
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !854, metadata !DIExpression()), !dbg !857
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !859, metadata !DIExpression()), !dbg !863
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !865, metadata !DIExpression()), !dbg !870
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !872, metadata !DIExpression()), !dbg !875
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !877, metadata !DIExpression()), !dbg !880
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !882, metadata !DIExpression()), !dbg !886
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !889, metadata !DIExpression()), !dbg !892
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !894
  %_50 = icmp eq i64 %_52, 0, !dbg !895
  %_49 = xor i1 %_50, true, !dbg !896
  br i1 %_49, label %bb14, label %bb15, !dbg !896

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !897
  br label %bb16, !dbg !898

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !899
  %33 = load ptr, ptr %_51, align 8, !dbg !900, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !900
  br label %bb16, !dbg !898

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !901, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !901
  %36 = icmp eq i64 %35, 0, !dbg !901
  %_56 = select i1 %36, i64 0, i64 1, !dbg !901
  %37 = icmp eq i64 %_56, 0, !dbg !902
  br i1 %37, label %bb17, label %bb18, !dbg !902

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !903
  br label %bb19, !dbg !904

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !905, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !905
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !595, metadata !DIExpression()), !dbg !906
  store ptr %v, ptr %self6, align 8, !dbg !907
  br label %bb19, !dbg !908

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !909, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !909
  %40 = icmp eq i64 %39, 0, !dbg !909
  %_58 = select i1 %40, i64 1, i64 0, !dbg !909
  %41 = icmp eq i64 %_58, 0, !dbg !910
  br i1 %41, label %bb21, label %bb20, !dbg !910

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !911, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !911
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !625, metadata !DIExpression()), !dbg !912
  store ptr %v24, ptr %_8, align 8, !dbg !913
  br label %bb6, !dbg !914

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !915
  br label %bb6, !dbg !916

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !628, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !628
  %44 = icmp eq i64 %43, 0, !dbg !628
  %_12 = select i1 %44, i64 1, i64 0, !dbg !628
  %45 = icmp eq i64 %_12, 0, !dbg !628
  br i1 %45, label %bb7, label %bb9, !dbg !628

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !628, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !628
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !493, metadata !DIExpression()), !dbg !917
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !515, metadata !DIExpression()), !dbg !918
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !706, metadata !DIExpression()), !dbg !919
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !920, metadata !DIExpression()), !dbg !923
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !925
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !712, metadata !DIExpression()), !dbg !926
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !927, metadata !DIExpression()), !dbg !930
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !932
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !718, metadata !DIExpression()), !dbg !933
  store ptr %ptr26, ptr %_65, align 8, !dbg !934
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !934
  store i64 %layout.1, ptr %46, align 8, !dbg !934
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !935
  %48 = load ptr, ptr %47, align 8, !dbg !935, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !935
  %50 = load i64, ptr %49, align 8, !dbg !935, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !935
  store ptr %48, ptr %51, align 8, !dbg !935
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !935
  store i64 %50, ptr %52, align 8, !dbg !935
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !935
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !935, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !935
  %ptr.131 = load i64, ptr %54, align 8, !dbg !935, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !935
  store ptr %ptr.030, ptr %55, align 8, !dbg !935
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !935
  store i64 %ptr.131, ptr %56, align 8, !dbg !935
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !936, metadata !DIExpression()), !dbg !939
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !941, metadata !DIExpression()), !dbg !945
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !948, metadata !DIExpression()), !dbg !951
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !953
  store ptr %ptr.030, ptr %57, align 8, !dbg !953
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !953
  store i64 %ptr.131, ptr %58, align 8, !dbg !953
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !954
  %60 = load ptr, ptr %59, align 8, !dbg !954, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !954
  %62 = load i64, ptr %61, align 8, !dbg !954, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !954
  store ptr %60, ptr %63, align 8, !dbg !954
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !954
  store i64 %62, ptr %64, align 8, !dbg !954
  br label %bb10, !dbg !955

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !956
  br label %bb10, !dbg !801

bb8:                                              ; No predecessors!
  unreachable, !dbg !628
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h6865dd63d2740a6eE"(ptr %raw) unnamed_addr #2 !dbg !957 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !968, metadata !DIExpression()), !dbg !977
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !977
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !965, metadata !DIExpression()), !dbg !979
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !974, metadata !DIExpression()), !dbg !980
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !981, metadata !DIExpression()), !dbg !999
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1001, metadata !DIExpression()), !dbg !1007
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1009, metadata !DIExpression()), !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1018, metadata !DIExpression()), !dbg !1023
  store ptr %raw, ptr %_3, align 8, !dbg !1025
  %0 = load ptr, ptr %_3, align 8, !dbg !1026, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1026
  %1 = load ptr, ptr %_2, align 8, !dbg !1027, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1027
  %2 = load ptr, ptr %_0, align 8, !dbg !1028, !nonnull !23, !align !1029, !noundef !23
  ret ptr %2, !dbg !1028
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hf29befe0da618924E"(ptr align 1 %b) unnamed_addr #2 !dbg !1030 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1034, metadata !DIExpression()), !dbg !1035
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1036, metadata !DIExpression()), !dbg !1048
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1050, metadata !DIExpression()), !dbg !1061
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1063, metadata !DIExpression()), !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1074, metadata !DIExpression()), !dbg !1080
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1082, metadata !DIExpression()), !dbg !1093
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1047, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1059, metadata !DIExpression()), !dbg !1096
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1097, metadata !DIExpression()), !dbg !1106
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1107, metadata !DIExpression()), !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1045, metadata !DIExpression()), !dbg !1115
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1116, metadata !DIExpression()), !dbg !1122
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1131, metadata !DIExpression()), !dbg !1134
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1136, metadata !DIExpression()), !dbg !1142
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1045, metadata !DIExpression()), !dbg !1115
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1131, metadata !DIExpression()), !dbg !1134
  store ptr %b, ptr %self, align 8, !dbg !1144
  %self1 = load ptr, ptr %self, align 8, !dbg !1094, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1094
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1107, metadata !DIExpression()), !dbg !1113
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1145, metadata !DIExpression()), !dbg !1148
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1129, metadata !DIExpression()), !dbg !1151
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1152, metadata !DIExpression()), !dbg !1158
  store ptr %self1, ptr %leaked, align 8, !dbg !1160
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1161, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1162
  %_0 = load ptr, ptr %_2, align 8, !dbg !1049, !noundef !23
  ret ptr %_0, !dbg !1163
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17ha162ddc3f0ad6c2cE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1164 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1168, metadata !DIExpression()), !dbg !1171
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1169, metadata !DIExpression()), !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1173, metadata !DIExpression()), !dbg !1176
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1170, metadata !DIExpression()), !dbg !1178
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1179, metadata !DIExpression()), !dbg !1182
  %2 = icmp eq i64 %layout.1, 0, !dbg !1184
  br i1 %2, label %bb2, label %bb1, !dbg !1184

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1185

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1186
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1187, metadata !DIExpression()), !dbg !1193
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1192, metadata !DIExpression()), !dbg !1196
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1197, metadata !DIExpression()), !dbg !1200
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1202, metadata !DIExpression()), !dbg !1205
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1192, metadata !DIExpression()), !dbg !1196
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1197, metadata !DIExpression()), !dbg !1200
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1202, metadata !DIExpression()), !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1207, metadata !DIExpression()), !dbg !1210
  store i64 %layout.0, ptr %_8, align 8, !dbg !1212
  %_9 = load i64, ptr %_8, align 8, !dbg !1212, !range !412, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1212
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1212
  %_12 = and i1 %_10, %_11, !dbg !1212
  call void @llvm.assume(i1 %_12), !dbg !1212
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1213
  br label %bb3, !dbg !1185

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1214
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hcd2871566f088a1bE"(ptr align 8 %self) unnamed_addr #2 !dbg !1215 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<[u8; 8]>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1221, metadata !DIExpression()), !dbg !1226
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1224, metadata !DIExpression()), !dbg !1227
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1228, metadata !DIExpression()), !dbg !1231
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1233, metadata !DIExpression()), !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1252, metadata !DIExpression()), !dbg !1258
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1260, metadata !DIExpression()), !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1268, metadata !DIExpression()), !dbg !1271
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1260, metadata !DIExpression()), !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1252, metadata !DIExpression()), !dbg !1258
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1222, metadata !DIExpression()), !dbg !1273
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1274, metadata !DIExpression()), !dbg !1277
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1250, metadata !DIExpression()), !dbg !1279
  %ptr = load ptr, ptr %self, align 8, !dbg !1280, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1280
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1222, metadata !DIExpression()), !dbg !1273
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1274, metadata !DIExpression()), !dbg !1277
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1281, metadata !DIExpression()), !dbg !1284
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1250, metadata !DIExpression()), !dbg !1279
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1286, metadata !DIExpression()), !dbg !1292
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1294, metadata !DIExpression()), !dbg !1297
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1299
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1300, metadata !DIExpression()), !dbg !1309
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1311, metadata !DIExpression()), !dbg !1316
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1318, metadata !DIExpression()), !dbg !1321
  store i64 8, ptr %1, align 8, !dbg !1323
  %_10 = load i64, ptr %1, align 8, !dbg !1323, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1324
  %_11 = load i64, ptr %0, align 8, !dbg !1324, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1306, metadata !DIExpression()), !dbg !1326
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1327, metadata !DIExpression()), !dbg !1331
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1325
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1308, metadata !DIExpression()), !dbg !1333
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1330, metadata !DIExpression()), !dbg !1334
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1335, metadata !DIExpression()), !dbg !1338
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1340, metadata !DIExpression()), !dbg !1344
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1347, metadata !DIExpression()), !dbg !1351
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1353, metadata !DIExpression()), !dbg !1357
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1359
  store i64 %_10, ptr %2, align 8, !dbg !1359
  store i64 %_11, ptr %layout, align 8, !dbg !1359
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1360
  %_5 = load i64, ptr %3, align 8, !dbg !1360, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1361
  br i1 %4, label %bb3, label %bb1, !dbg !1361

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1362

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1363
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1364, metadata !DIExpression()), !dbg !1367
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1369, metadata !DIExpression()), !dbg !1373
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1376, metadata !DIExpression()), !dbg !1379
  store ptr %ptr, ptr %self1, align 8, !dbg !1381
  %_22 = load ptr, ptr %self1, align 8, !dbg !1382, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1382
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1383, metadata !DIExpression()), !dbg !1389
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1391, metadata !DIExpression()), !dbg !1394
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1396, metadata !DIExpression()), !dbg !1400
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1403, metadata !DIExpression()), !dbg !1406
  store ptr %_22, ptr %unique, align 8, !dbg !1408
  %_27 = load ptr, ptr %unique, align 8, !dbg !1409, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1409
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1410, metadata !DIExpression()), !dbg !1413
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1415, metadata !DIExpression()), !dbg !1419
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1422, metadata !DIExpression()), !dbg !1425
  store ptr %_27, ptr %_8, align 8, !dbg !1427
  %5 = load ptr, ptr %_8, align 8, !dbg !1428, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1428
  %7 = load i64, ptr %6, align 8, !dbg !1428, !range !412, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1428
  %9 = load i64, ptr %8, align 8, !dbg !1428, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17ha162ddc3f0ad6c2cE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1428
  br label %bb4, !dbg !1362

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1429
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b28_body_present_writer_after_free4main17hf63935931ab28ff7E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1430 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i = alloca ptr, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  %2 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1436
  call void @llvm.memset.p0.i64(ptr align 1 %2, i8 9, i64 8, i1 false), !dbg !1436
  %3 = load i64, ptr %_3, align 1, !dbg !1437
  store i64 %3, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1438, metadata !DIExpression()), !dbg !1444
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h38a9ee1166a09133E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h2ff8277df4dd653bE.exit" unwind label %cleanup.i, !dbg !1446

cleanup.i:                                        ; preds = %start
  %4 = landingpad { ptr, i32 }
          cleanup
  %5 = extractvalue { ptr, i32 } %4, 0
  %6 = extractvalue { ptr, i32 } %4, 1
  store ptr %5, ptr %0, align 8
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %6, ptr %7, align 8
  %8 = load ptr, ptr %0, align 8, !dbg !1447, !noundef !23
  %9 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1447
  %10 = load i32, ptr %9, align 8, !dbg !1447, !noundef !23
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0, !dbg !1447
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1, !dbg !1447
  resume { ptr, i32 } %12, !dbg !1447

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h2ff8277df4dd653bE.exit": ; preds = %start
  %13 = load <8 x i8>, ptr %x.i, align 1, !dbg !1448
  store <8 x i8> %13, ptr %_4.i, align 1, !dbg !1448
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hf29befe0da618924E"(ptr align 1 %_4.i), !dbg !1449
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1449
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1434, metadata !DIExpression()), !dbg !1450
  %_5 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h6865dd63d2740a6eE"(ptr %p), !dbg !1451
  call void @_ZN4core3mem4drop17h65c80899fc2c1285E(ptr align 1 %_5), !dbg !1452
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1453, metadata !DIExpression()), !dbg !1458
  call void @body_present_write_first(ptr %p), !dbg !1460
  ret void, !dbg !1461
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

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #9

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #10

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #11

; Function Attrs: nonlazybind uwtable
declare void @body_present_write_first(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hf59982b51df8a66eE(ptr @_ZN34b28_body_present_writer_after_free4main17hf63935931ab28ff7E, i64 %3, ptr %1, i8 0)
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
attributes #9 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #10 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #11 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #12 = { nonlazybind "target-cpu"="x86-64" }
attributes #13 = { noinline }
attributes #14 = { noinline noreturn nounwind }
attributes #15 = { noreturn }
attributes #16 = { nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/2dz8lnjv012yc5gz", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h6c10ec5f1585c0a0E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hf1134c54e6966173E", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 2042446}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hf59982b51df8a66eE", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hd72a31fe78c5cee7E", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h715350a30df2eb80E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h715350a30df2eb80E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hdfa0c8afee47bc82E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hdfa0c8afee47bc82E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h65c80899fc2c1285E", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
!201 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!202 = !DINamespace(name: "mem", scope: !36)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !140, size: 64, align: 8, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 8, lowerBound: 0)
!209 = !{!210}
!210 = !DILocalVariable(name: "_x", arg: 1, scope: !200, file: !201, line: 987, type: !205)
!211 = !{!212}
!212 = !DITemplateTypeParameter(name: "T", type: !205)
!213 = !DILocation(line: 987, column: 16, scope: !200)
!214 = !DILocation(line: 987, column: 24, scope: !200)
!215 = !DILocation(line: 987, column: 25, scope: !200)
!216 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f3fb53447994823E", scope: !218, file: !217, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !224)
!217 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!218 = !DINamespace(name: "FnOnce", scope: !219)
!219 = !DINamespace(name: "function", scope: !220)
!220 = !DINamespace(name: "ops", scope: !36)
!221 = !DISubroutineType(types: !222)
!222 = !{!160, !223}
!223 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!224 = !{!225, !226}
!225 = !DILocalVariable(arg: 1, scope: !216, file: !217, line: 250, type: !223)
!226 = !DILocalVariable(arg: 2, scope: !216, file: !217, line: 250, type: !7)
!227 = !{!228, !229}
!228 = !DITemplateTypeParameter(name: "Self", type: !14)
!229 = !DITemplateTypeParameter(name: "Args", type: !7)
!230 = !DILocation(line: 250, column: 5, scope: !216)
!231 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hc399e258ed8ad7d8E", scope: !218, file: !217, line: 250, type: !232, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !234)
!232 = !DISubroutineType(types: !233)
!233 = !{!160, !14}
!234 = !{!235, !236}
!235 = !DILocalVariable(arg: 1, scope: !231, file: !217, line: 250, type: !14)
!236 = !DILocalVariable(arg: 2, scope: !231, file: !217, line: 250, type: !7)
!237 = !DILocation(line: 250, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17heb322cdef0dd64f6E", scope: !218, file: !217, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !242, retainedNodes: !239)
!239 = !{!240, !241}
!240 = !DILocalVariable(arg: 1, scope: !238, file: !217, line: 250, type: !20)
!241 = !DILocalVariable(arg: 2, scope: !238, file: !217, line: 250, type: !7)
!242 = !{!243, !229}
!243 = !DITemplateTypeParameter(name: "Self", type: !20)
!244 = !DILocation(line: 250, column: 5, scope: !238)
!245 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha37faa79c4e4c034E", scope: !35, file: !246, line: 497, type: !247, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !250)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!250 = !{!251}
!251 = !DILocalVariable(arg: 1, scope: !245, file: !246, line: 497, type: !249)
!252 = !DILocation(line: 497, column: 1, scope: !245)
!253 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h53a613d12b69542eE", scope: !35, file: !246, line: 497, type: !254, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !258, retainedNodes: !256)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !223}
!256 = !{!257}
!257 = !DILocalVariable(arg: 1, scope: !253, file: !246, line: 497, type: !223)
!258 = !{!259}
!259 = !DITemplateTypeParameter(name: "T", type: !14)
!260 = !DILocation(line: 497, column: 1, scope: !253)
!261 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9a90189fc3b98044E", scope: !262, file: !169, line: 2252, type: !263, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !265)
!262 = !DINamespace(name: "{impl#53}", scope: !171)
!263 = !DISubroutineType(types: !264)
!264 = !{!170, !7}
!265 = !{!266, !267}
!266 = !DILocalVariable(name: "self", scope: !261, file: !169, line: 2252, type: !7, align: 1)
!267 = !DILocalVariable(arg: 1, scope: !261, file: !169, line: 2252, type: !7)
!268 = !DILocation(line: 2252, column: 15, scope: !261)
!269 = !DILocation(line: 2254, column: 6, scope: !261)
!270 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h38a9ee1166a09133E", scope: !272, file: !271, line: 328, type: !274, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !277)
!271 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!272 = !DINamespace(name: "alloc", scope: !273)
!273 = !DINamespace(name: "alloc", scope: null)
!274 = !DISubroutineType(types: !275)
!275 = !{!276, !9, !9}
!276 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!277 = !{!278, !279, !280, !291}
!278 = !DILocalVariable(name: "size", arg: 1, scope: !270, file: !271, line: 328, type: !9)
!279 = !DILocalVariable(name: "align", arg: 2, scope: !270, file: !271, line: 328, type: !9)
!280 = !DILocalVariable(name: "layout", scope: !281, file: !271, line: 329, type: !282, align: 8)
!281 = distinct !DILexicalBlock(scope: !270, file: !271, line: 329, column: 5)
!282 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !283, file: !2, size: 128, align: 64, elements: !285, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!283 = !DINamespace(name: "layout", scope: !284)
!284 = !DINamespace(name: "alloc", scope: !36)
!285 = !{!286, !287}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !282, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !282, file: !2, baseType: !288, size: 64, align: 64)
!288 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !289, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!289 = !{!290}
!290 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !288, file: !2, baseType: !33, size: 64, align: 64)
!291 = !DILocalVariable(name: "ptr", scope: !292, file: !271, line: 331, type: !293, align: 8)
!292 = distinct !DILexicalBlock(scope: !281, file: !271, line: 331, column: 9)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !294, file: !2, size: 128, align: 64, elements: !295, templateParams: !302, identifier: "ea95251820f559e0bdd42ec243da4f79")
!294 = !DINamespace(name: "non_null", scope: !35)
!295 = !{!296}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !293, file: !2, baseType: !297, size: 128, align: 64)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !298, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!298 = !{!299, !301}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !297, file: !2, baseType: !300, size: 64, align: 64)
!300 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !297, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!302 = !{!303}
!303 = !DITemplateTypeParameter(name: "T", type: !140)
!304 = !DILocation(line: 240, column: 17, scope: !305, inlinedAt: !332)
!305 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17ha6f31719b9a9fb4dE", scope: !306, file: !271, line: 240, type: !307, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !329)
!306 = !DINamespace(name: "{impl#1}", scope: !272)
!307 = !DISubroutineType(types: !308)
!308 = !{!309, !327, !282}
!309 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !310, file: !2, size: 128, align: 64, elements: !311, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!310 = !DINamespace(name: "result", scope: !36)
!311 = !{!312}
!312 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !309, file: !2, size: 128, align: 64, elements: !313, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !326)
!313 = !{!314, !322}
!314 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !312, file: !2, baseType: !315, size: 128, align: 64)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !309, file: !2, size: 128, align: 64, elements: !316, templateParams: !318, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!316 = !{!317}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !315, file: !2, baseType: !293, size: 128, align: 64)
!318 = !{!319, !320}
!319 = !DITemplateTypeParameter(name: "T", type: !293)
!320 = !DITemplateTypeParameter(name: "E", type: !321)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !284, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!322 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !312, file: !2, baseType: !323, size: 128, align: 64, extraData: i128 0)
!323 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !309, file: !2, size: 128, align: 64, elements: !324, templateParams: !318, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!324 = !{!325}
!325 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !323, file: !2, baseType: !321, align: 8)
!326 = !DIDerivedType(tag: DW_TAG_member, scope: !309, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!327 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !328, size: 64, align: 64, dwarfAddressSpace: 0)
!328 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !272, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!329 = !{!330, !331}
!330 = !DILocalVariable(name: "self", scope: !305, file: !271, line: 240, type: !327, align: 8)
!331 = !DILocalVariable(name: "layout", arg: 2, scope: !305, file: !271, line: 240, type: !282)
!332 = !DILocation(line: 330, column: 18, scope: !281)
!333 = !DILocation(line: 328, column: 27, scope: !270)
!334 = !DILocalVariable(name: "size", arg: 1, scope: !335, file: !336, line: 118, type: !9)
!335 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hfbcdfba5453c936aE", scope: !282, file: !336, line: 118, type: !337, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !339, retainedNodes: !340)
!336 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!337 = !DISubroutineType(types: !338)
!338 = !{!282, !9, !9}
!339 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hfbcdfba5453c936aE", scope: !282, file: !336, line: 118, type: !337, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!340 = !{!334, !341}
!341 = !DILocalVariable(name: "align", arg: 2, scope: !335, file: !336, line: 118, type: !9)
!342 = !DILocation(line: 118, column: 51, scope: !335, inlinedAt: !343)
!343 = !DILocation(line: 329, column: 27, scope: !270)
!344 = !DILocation(line: 328, column: 40, scope: !270)
!345 = !DILocation(line: 118, column: 64, scope: !335, inlinedAt: !343)
!346 = !DILocalVariable(name: "align", arg: 1, scope: !347, file: !348, line: 77, type: !9)
!347 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h56041c777b8005b0E", scope: !288, file: !348, line: 77, type: !349, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !351, retainedNodes: !352)
!348 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!349 = !DISubroutineType(types: !350)
!350 = !{!288, !9}
!351 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h56041c777b8005b0E", scope: !288, file: !348, line: 77, type: !349, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!352 = !{!346}
!353 = !DILocation(line: 77, column: 39, scope: !347, inlinedAt: !354)
!354 = !DILocation(line: 120, column: 40, scope: !335, inlinedAt: !343)
!355 = !DILocalVariable(name: "align", arg: 1, scope: !356, file: !348, line: 80, type: !9)
!356 = !DILexicalBlockFile(scope: !357, file: !348, discriminator: 0)
!357 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !359, file: !358, line: 2507, type: !361, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !363)
!358 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!359 = !DINamespace(name: "new_unchecked", scope: !360)
!360 = !DINamespace(name: "{impl#0}", scope: !34)
!361 = !DISubroutineType(types: !362)
!362 = !{null, !9}
!363 = !{!355}
!364 = !DILocation(line: 80, column: 13, scope: !356, inlinedAt: !365)
!365 = !DILocation(line: 2519, column: 13, scope: !366, inlinedAt: !354)
!366 = !DILexicalBlockFile(scope: !347, file: !358, discriminator: 0)
!367 = !DILocalVariable(name: "self", arg: 1, scope: !368, file: !369, line: 1267, type: !9)
!368 = !DILexicalBlockFile(scope: !370, file: !369, discriminator: 0)
!369 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!370 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !372, file: !371, line: 2169, type: !374, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !377)
!371 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!372 = !DINamespace(name: "{impl#11}", scope: !373)
!373 = !DINamespace(name: "num", scope: !36)
!374 = !DISubroutineType(types: !375)
!375 = !{!376, !9}
!376 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!377 = !{!367}
!378 = !DILocation(line: 1267, column: 5, scope: !368, inlinedAt: !379)
!379 = !DILocation(line: 82, column: 41, scope: !356, inlinedAt: !365)
!380 = !DILocalVariable(name: "self", arg: 1, scope: !381, file: !369, line: 1267, type: !9)
!381 = !DILexicalBlockFile(scope: !382, file: !369, discriminator: 0)
!382 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !372, file: !371, line: 106, type: !383, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !386)
!383 = !DISubroutineType(types: !384)
!384 = !{!385, !9}
!385 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!386 = !{!380}
!387 = !DILocation(line: 1267, column: 5, scope: !381, inlinedAt: !388)
!388 = !DILocation(line: 2170, column: 18, scope: !370, inlinedAt: !379)
!389 = !DILocation(line: 329, column: 9, scope: !281)
!390 = !DILocation(line: 240, column: 24, scope: !305, inlinedAt: !332)
!391 = !DILocalVariable(name: "self", arg: 1, scope: !392, file: !393, line: 325, type: !394)
!392 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !399, retainedNodes: !400)
!393 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!394 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !294, file: !2, size: 64, align: 64, elements: !395, templateParams: !302, identifier: "90e58bc23055dca9c3925004006e86")
!395 = !{!396}
!396 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !394, file: !2, baseType: !139, size: 64, align: 64)
!397 = !DISubroutineType(types: !398)
!398 = !{!276, !394}
!399 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!400 = !{!391}
!401 = !DILocation(line: 325, column: 25, scope: !392, inlinedAt: !402)
!402 = !DILocation(line: 582, column: 32, scope: !403, inlinedAt: !409)
!403 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h3ca67e2d5f51eed4E", scope: !293, file: !393, line: 581, type: !404, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !406, retainedNodes: !407)
!404 = !DISubroutineType(types: !405)
!405 = !{!276, !293}
!406 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h3ca67e2d5f51eed4E", scope: !293, file: !393, line: 581, type: !404, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!407 = !{!408}
!408 = !DILocalVariable(name: "self", arg: 1, scope: !403, file: !393, line: 581, type: !293)
!409 = !DILocation(line: 331, column: 24, scope: !292)
!410 = !DILocation(line: 120, column: 18, scope: !335, inlinedAt: !343)
!411 = !DILocation(line: 241, column: 9, scope: !305, inlinedAt: !332)
!412 = !{i64 1, i64 -9223372036854775807}
!413 = !DILocation(line: 330, column: 11, scope: !281)
!414 = !DILocation(line: 330, column: 5, scope: !281)
!415 = !DILocation(line: 331, column: 12, scope: !281)
!416 = !DILocation(line: 331, column: 12, scope: !292)
!417 = !DILocation(line: 581, column: 29, scope: !403, inlinedAt: !409)
!418 = !DILocalVariable(name: "self", arg: 1, scope: !419, file: !393, line: 561, type: !293)
!419 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hafc48fba3f36ead3E", scope: !293, file: !393, line: 561, type: !420, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !422, retainedNodes: !423)
!420 = !DISubroutineType(types: !421)
!421 = !{!394, !293}
!422 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hafc48fba3f36ead3E", scope: !293, file: !393, line: 561, type: !420, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!423 = !{!418}
!424 = !DILocation(line: 561, column: 34, scope: !419, inlinedAt: !425)
!425 = !DILocation(line: 582, column: 14, scope: !403, inlinedAt: !409)
!426 = !DILocalVariable(name: "self", arg: 1, scope: !427, file: !393, line: 325, type: !293)
!427 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h242e851441143b21E", scope: !293, file: !393, line: 325, type: !428, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !434, retainedNodes: !435)
!428 = !DISubroutineType(types: !429)
!429 = !{!430, !293}
!430 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !431, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!431 = !{!432, !433}
!432 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !430, file: !2, baseType: !300, size: 64, align: 64)
!433 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !430, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!434 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h242e851441143b21E", scope: !293, file: !393, line: 325, type: !428, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!435 = !{!426}
!436 = !DILocation(line: 325, column: 25, scope: !427, inlinedAt: !437)
!437 = !DILocation(line: 563, column: 46, scope: !419, inlinedAt: !425)
!438 = !DILocation(line: 326, column: 9, scope: !427, inlinedAt: !437)
!439 = !DILocalVariable(name: "self", arg: 1, scope: !440, file: !441, line: 2015, type: !430)
!440 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h736cee03c2697b9eE", scope: !442, file: !441, line: 2015, type: !444, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !446)
!441 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!442 = !DINamespace(name: "{impl#1}", scope: !443)
!443 = !DINamespace(name: "mut_ptr", scope: !35)
!444 = !DISubroutineType(types: !445)
!445 = !{!276, !430}
!446 = !{!439}
!447 = !DILocation(line: 2015, column: 29, scope: !440, inlinedAt: !448)
!448 = !DILocation(line: 563, column: 55, scope: !419, inlinedAt: !425)
!449 = !DILocation(line: 2016, column: 9, scope: !440, inlinedAt: !448)
!450 = !DILocalVariable(name: "ptr", arg: 1, scope: !451, file: !393, line: 197, type: !276)
!451 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !454, retainedNodes: !455)
!452 = !DISubroutineType(types: !453)
!453 = !{!394, !276}
!454 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!455 = !{!450}
!456 = !DILocation(line: 197, column: 39, scope: !451, inlinedAt: !457)
!457 = !DILocation(line: 563, column: 18, scope: !419, inlinedAt: !425)
!458 = !DILocalVariable(name: "ptr", arg: 1, scope: !459, file: !393, line: 200, type: !276)
!459 = !DILexicalBlockFile(scope: !460, file: !393, discriminator: 0)
!460 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2a55a9f08c28e160E", scope: !461, file: !358, line: 2507, type: !463, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !465)
!461 = !DINamespace(name: "new_unchecked", scope: !462)
!462 = !DINamespace(name: "{impl#3}", scope: !294)
!463 = !DISubroutineType(types: !464)
!464 = !{null, !276}
!465 = !{!458}
!466 = !DILocation(line: 200, column: 13, scope: !459, inlinedAt: !467)
!467 = !DILocation(line: 2519, column: 13, scope: !468, inlinedAt: !457)
!468 = !DILexicalBlockFile(scope: !451, file: !358, discriminator: 0)
!469 = !DILocalVariable(name: "self", arg: 1, scope: !470, file: !441, line: 34, type: !276)
!470 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !474)
!471 = !DINamespace(name: "{impl#0}", scope: !443)
!472 = !DISubroutineType(types: !473)
!473 = !{!376, !276}
!474 = !{!469}
!475 = !DILocation(line: 34, column: 26, scope: !470, inlinedAt: !476)
!476 = !DILocation(line: 200, column: 138, scope: !459, inlinedAt: !467)
!477 = !DILocation(line: 201, column: 13, scope: !451, inlinedAt: !457)
!478 = !DILocation(line: 326, column: 9, scope: !392, inlinedAt: !402)
!479 = !DILocation(line: 334, column: 2, scope: !270)
!480 = !DILocation(line: 332, column: 19, scope: !281)
!481 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h6cbbc4c1e4d17acbE", scope: !328, file: !271, line: 176, type: !482, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !484, retainedNodes: !485)
!482 = !DISubroutineType(types: !483)
!483 = !{!309, !327, !282, !376}
!484 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h6cbbc4c1e4d17acbE", scope: !328, file: !271, line: 176, type: !482, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!485 = !{!486, !487, !488, !489, !491, !493, !495, !515}
!486 = !DILocalVariable(name: "self", arg: 1, scope: !481, file: !271, line: 176, type: !327)
!487 = !DILocalVariable(name: "layout", arg: 2, scope: !481, file: !271, line: 176, type: !282)
!488 = !DILocalVariable(name: "zeroed", arg: 3, scope: !481, file: !271, line: 176, type: !376)
!489 = !DILocalVariable(name: "size", scope: !490, file: !271, line: 180, type: !9, align: 8)
!490 = distinct !DILexicalBlock(scope: !481, file: !271, line: 180, column: 13)
!491 = !DILocalVariable(name: "raw_ptr", scope: !492, file: !271, line: 181, type: !276, align: 8)
!492 = distinct !DILexicalBlock(scope: !490, file: !271, line: 181, column: 17)
!493 = !DILocalVariable(name: "ptr", scope: !494, file: !271, line: 182, type: !394, align: 8)
!494 = distinct !DILexicalBlock(scope: !492, file: !271, line: 182, column: 17)
!495 = !DILocalVariable(name: "residual", scope: !496, file: !271, line: 182, type: !497, align: 1)
!496 = distinct !DILexicalBlock(scope: !492, file: !271, line: 182, column: 66)
!497 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !310, file: !2, align: 8, elements: !498, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!498 = !{!499}
!499 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !497, file: !2, align: 8, elements: !500, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!500 = !{!501, !511}
!501 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !499, file: !2, baseType: !502, align: 8)
!502 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !497, file: !2, align: 8, elements: !503, templateParams: !509, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!503 = !{!504}
!504 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !502, file: !2, baseType: !505, align: 8)
!505 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !506, file: !2, align: 8, elements: !507, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!506 = !DINamespace(name: "convert", scope: !36)
!507 = !{!508}
!508 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !505, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!509 = !{!510, !320}
!510 = !DITemplateTypeParameter(name: "T", type: !505)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !499, file: !2, baseType: !512, align: 8)
!512 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !497, file: !2, align: 8, elements: !513, templateParams: !509, identifier: "2d78e01b790a412d9e5db3ec421de039")
!513 = !{!514}
!514 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !512, file: !2, baseType: !321, align: 8)
!515 = !DILocalVariable(name: "val", scope: !516, file: !271, line: 182, type: !394, align: 8)
!516 = distinct !DILexicalBlock(scope: !492, file: !271, line: 182, column: 27)
!517 = !DILocation(line: 182, column: 66, scope: !496)
!518 = !DILocation(line: 517, column: 57, scope: !519, inlinedAt: !526)
!519 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h26c837efcdce3360E", scope: !293, file: !393, line: 517, type: !520, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !522, retainedNodes: !523)
!520 = !DISubroutineType(types: !521)
!521 = !{!293, !394, !9}
!522 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h26c837efcdce3360E", scope: !293, file: !393, line: 517, type: !520, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!523 = !{!524, !525}
!524 = !DILocalVariable(name: "data", arg: 1, scope: !519, file: !393, line: 517, type: !394)
!525 = !DILocalVariable(name: "len", scope: !519, file: !393, line: 517, type: !9, align: 8)
!526 = !DILocation(line: 178, column: 21, scope: !481)
!527 = !DILocation(line: 773, column: 56, scope: !528, inlinedAt: !534)
!528 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h9761fc5f0a9829f1E", scope: !35, file: !246, line: 773, type: !529, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !531)
!529 = !DISubroutineType(types: !530)
!530 = !{!430, !276, !9}
!531 = !{!532, !533}
!532 = !DILocalVariable(name: "data", arg: 1, scope: !528, file: !246, line: 773, type: !276)
!533 = !DILocalVariable(name: "len", scope: !528, file: !246, line: 773, type: !9, align: 8)
!534 = !DILocation(line: 519, column: 38, scope: !519, inlinedAt: !526)
!535 = !DILocation(line: 130, column: 5, scope: !536, inlinedAt: !545)
!536 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h145e576fc17a6935E", scope: !538, file: !537, line: 128, type: !539, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !542)
!537 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!538 = !DINamespace(name: "metadata", scope: !35)
!539 = !DISubroutineType(types: !540)
!540 = !{!430, !541, !9}
!541 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!542 = !{!543, !544}
!543 = !DILocalVariable(name: "data_address", arg: 1, scope: !536, file: !537, line: 129, type: !541)
!544 = !DILocalVariable(name: "metadata", scope: !536, file: !537, line: 130, type: !9, align: 8)
!545 = !DILocation(line: 774, column: 5, scope: !528, inlinedAt: !534)
!546 = !DILocation(line: 1536, column: 32, scope: !547, inlinedAt: !552)
!547 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h7ca38417902b23e2E", scope: !35, file: !246, line: 1536, type: !548, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !550)
!548 = !DISubroutineType(types: !549)
!549 = !{!140, !139}
!550 = !{!551}
!551 = !DILocalVariable(name: "src", scope: !547, file: !246, line: 1536, type: !139, align: 8)
!552 = !DILocation(line: 96, column: 9, scope: !553, inlinedAt: !558)
!553 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17he9729fefa5798e3dE", scope: !272, file: !271, line: 92, type: !554, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !556)
!554 = !DISubroutineType(types: !555)
!555 = !{!276, !282}
!556 = !{!557}
!557 = !DILocalVariable(name: "layout", scope: !553, file: !271, line: 92, type: !282, align: 8)
!558 = !DILocation(line: 181, column: 73, scope: !490)
!559 = !DILocalVariable(name: "err", scope: !560, file: !561, line: 1207, type: !321, align: 1)
!560 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h800e53e096f92dd8E", scope: !562, file: !561, line: 1207, type: !576, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !586, declaration: !592, retainedNodes: !593)
!561 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!562 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !563, file: !2, size: 64, align: 64, elements: !564, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!563 = !DINamespace(name: "option", scope: !36)
!564 = !{!565}
!565 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !562, file: !2, size: 64, align: 64, elements: !566, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !575)
!566 = !{!567, !571}
!567 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !565, file: !2, baseType: !568, size: 64, align: 64, extraData: i128 0)
!568 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !562, file: !2, size: 64, align: 64, elements: !23, templateParams: !569, identifier: "153bcace1956b6211e8959704a624e41")
!569 = !{!570}
!570 = !DITemplateTypeParameter(name: "T", type: !394)
!571 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !565, file: !2, baseType: !572, size: 64, align: 64)
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !562, file: !2, size: 64, align: 64, elements: !573, templateParams: !569, identifier: "7dd11dd161ed51293720a52a1a2243b")
!573 = !{!574}
!574 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !572, file: !2, baseType: !394, size: 64, align: 64)
!575 = !DIDerivedType(tag: DW_TAG_member, scope: !562, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!576 = !DISubroutineType(types: !577)
!577 = !{!578, !562, !321}
!578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !310, file: !2, size: 64, align: 64, elements: !579, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!579 = !{!580}
!580 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !578, file: !2, size: 64, align: 64, elements: !581, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !591)
!581 = !{!582, !587}
!582 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !580, file: !2, baseType: !583, size: 64, align: 64)
!583 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !578, file: !2, size: 64, align: 64, elements: !584, templateParams: !586, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!584 = !{!585}
!585 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !583, file: !2, baseType: !394, size: 64, align: 64)
!586 = !{!570, !320}
!587 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !580, file: !2, baseType: !588, size: 64, align: 64, extraData: i128 0)
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !578, file: !2, size: 64, align: 64, elements: !589, templateParams: !586, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!589 = !{!590}
!590 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !588, file: !2, baseType: !321, align: 8)
!591 = !DIDerivedType(tag: DW_TAG_member, scope: !578, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!592 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h800e53e096f92dd8E", scope: !562, file: !561, line: 1207, type: !576, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !586)
!593 = !{!594, !559, !595}
!594 = !DILocalVariable(name: "self", arg: 1, scope: !560, file: !561, line: 1207, type: !562)
!595 = !DILocalVariable(name: "v", scope: !596, file: !561, line: 1209, type: !394, align: 8)
!596 = distinct !DILexicalBlock(scope: !560, file: !561, line: 1209, column: 13)
!597 = !DILocation(line: 1207, column: 27, scope: !560, inlinedAt: !598)
!598 = !DILocation(line: 182, column: 49, scope: !492)
!599 = !DILocalVariable(name: "e", scope: !600, file: !601, line: 1950, type: !321, align: 1)
!600 = distinct !DILexicalBlock(scope: !602, file: !601, line: 1950, column: 13)
!601 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!602 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h132a451560c52a46E", scope: !603, file: !601, line: 1947, type: !604, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !586, retainedNodes: !623)
!603 = !DINamespace(name: "{impl#26}", scope: !310)
!604 = !DISubroutineType(types: !605)
!605 = !{!606, !578}
!606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !607, file: !2, size: 64, align: 64, elements: !608, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!607 = !DINamespace(name: "control_flow", scope: !220)
!608 = !{!609}
!609 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !606, file: !2, size: 64, align: 64, elements: !610, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !622)
!610 = !{!611, !618}
!611 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !609, file: !2, baseType: !612, size: 64, align: 64)
!612 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !606, file: !2, size: 64, align: 64, elements: !613, templateParams: !615, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!613 = !{!614}
!614 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !612, file: !2, baseType: !394, size: 64, align: 64)
!615 = !{!616, !617}
!616 = !DITemplateTypeParameter(name: "B", type: !497)
!617 = !DITemplateTypeParameter(name: "C", type: !394)
!618 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !609, file: !2, baseType: !619, size: 64, align: 64, extraData: i128 0)
!619 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !606, file: !2, size: 64, align: 64, elements: !620, templateParams: !615, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!620 = !{!621}
!621 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !619, file: !2, baseType: !497, align: 8)
!622 = !DIDerivedType(tag: DW_TAG_member, scope: !606, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!623 = !{!624, !625, !599}
!624 = !DILocalVariable(name: "self", arg: 1, scope: !602, file: !601, line: 1947, type: !578)
!625 = !DILocalVariable(name: "v", scope: !626, file: !601, line: 1949, type: !394, align: 8)
!626 = distinct !DILexicalBlock(scope: !602, file: !601, line: 1949, column: 13)
!627 = !DILocation(line: 1950, column: 17, scope: !600, inlinedAt: !628)
!628 = !DILocation(line: 182, column: 27, scope: !492)
!629 = !DILocalVariable(name: "residual", scope: !630, file: !601, line: 1959, type: !497, align: 1)
!630 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h8224ccd2498f59d1E", scope: !631, file: !601, line: 1959, type: !632, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !649, retainedNodes: !646)
!631 = !DINamespace(name: "{impl#27}", scope: !310)
!632 = !DISubroutineType(types: !633)
!633 = !{!309, !497, !634}
!634 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !635, size: 64, align: 64, dwarfAddressSpace: 0)
!635 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !636, file: !2, size: 192, align: 64, elements: !638, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!636 = !DINamespace(name: "location", scope: !637)
!637 = !DINamespace(name: "panic", scope: !36)
!638 = !{!639, !644, !645}
!639 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !635, file: !2, baseType: !640, size: 128, align: 64)
!640 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !641, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!641 = !{!642, !643}
!642 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !640, file: !2, baseType: !300, size: 64, align: 64)
!643 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !640, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!644 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !635, file: !2, baseType: !385, size: 32, align: 32, offset: 128)
!645 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !635, file: !2, baseType: !385, size: 32, align: 32, offset: 160)
!646 = !{!629, !647}
!647 = !DILocalVariable(name: "e", scope: !648, file: !601, line: 1961, type: !321, align: 1)
!648 = distinct !DILexicalBlock(scope: !630, file: !601, line: 1961, column: 13)
!649 = !{!319, !320, !650}
!650 = !DITemplateTypeParameter(name: "F", type: !321)
!651 = !DILocation(line: 1959, column: 22, scope: !630, inlinedAt: !652)
!652 = !DILocation(line: 182, column: 27, scope: !496)
!653 = !DILocation(line: 1961, column: 17, scope: !648, inlinedAt: !652)
!654 = !DILocalVariable(name: "t", scope: !655, file: !656, line: 725, type: !321, align: 1)
!655 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h7ff966c8f5b0e171E", scope: !657, file: !656, line: 725, type: !658, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !661, retainedNodes: !660)
!656 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!657 = !DINamespace(name: "{impl#4}", scope: !506)
!658 = !DISubroutineType(types: !659)
!659 = !{null, !321}
!660 = !{!654}
!661 = !{!662}
!662 = !DITemplateTypeParameter(name: "T", type: !321)
!663 = !DILocation(line: 725, column: 13, scope: !655, inlinedAt: !664)
!664 = !DILocation(line: 1961, column: 27, scope: !648, inlinedAt: !652)
!665 = !DILocation(line: 176, column: 19, scope: !481)
!666 = !DILocation(line: 176, column: 26, scope: !481)
!667 = !DILocalVariable(name: "self", arg: 1, scope: !668, file: !336, line: 128, type: !674)
!668 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !672, retainedNodes: !673)
!669 = !DISubroutineType(types: !670)
!670 = !{!9, !671}
!671 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !282, size: 64, align: 64, dwarfAddressSpace: 0)
!672 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!673 = !{!667}
!674 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !282, size: 64, align: 64, dwarfAddressSpace: 0)
!675 = !DILocation(line: 128, column: 23, scope: !668, inlinedAt: !676)
!676 = !DILocation(line: 177, column: 22, scope: !481)
!677 = !DILocalVariable(name: "self", arg: 1, scope: !678, file: !336, line: 214, type: !674)
!678 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hdbaaf4179519b8c2E", scope: !282, file: !336, line: 214, type: !679, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !681, retainedNodes: !682)
!679 = !DISubroutineType(types: !680)
!680 = !{!394, !671}
!681 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17hdbaaf4179519b8c2E", scope: !282, file: !336, line: 214, type: !679, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!682 = !{!677}
!683 = !DILocation(line: 214, column: 27, scope: !678, inlinedAt: !684)
!684 = !DILocation(line: 178, column: 58, scope: !481)
!685 = !DILocalVariable(name: "self", arg: 1, scope: !686, file: !336, line: 139, type: !674)
!686 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0b4e847a75eb21b7E", scope: !282, file: !336, line: 139, type: !669, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !687, retainedNodes: !688)
!687 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0b4e847a75eb21b7E", scope: !282, file: !336, line: 139, type: !669, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!688 = !{!685}
!689 = !DILocation(line: 139, column: 24, scope: !686, inlinedAt: !690)
!690 = !DILocation(line: 216, column: 76, scope: !678, inlinedAt: !684)
!691 = !DILocation(line: 176, column: 42, scope: !481)
!692 = !DILocation(line: 517, column: 39, scope: !519, inlinedAt: !526)
!693 = !DILocalVariable(name: "self", arg: 1, scope: !694, file: !393, line: 325, type: !394)
!694 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !399, retainedNodes: !695)
!695 = !{!693}
!696 = !DILocation(line: 325, column: 25, scope: !694, inlinedAt: !697)
!697 = !DILocation(line: 519, column: 75, scope: !519, inlinedAt: !526)
!698 = !DILocation(line: 181, column: 21, scope: !492)
!699 = !DILocation(line: 1947, column: 15, scope: !602, inlinedAt: !628)
!700 = !DILocation(line: 1207, column: 21, scope: !560, inlinedAt: !598)
!701 = !DILocation(line: 129, column: 9, scope: !668, inlinedAt: !676)
!702 = !DILocation(line: 180, column: 13, scope: !490)
!703 = !DILocalVariable(name: "len", arg: 2, scope: !704, file: !393, line: 517, type: !9)
!704 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h26c837efcdce3360E", scope: !293, file: !393, line: 517, type: !520, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !522, retainedNodes: !705)
!705 = !{!706, !703}
!706 = !DILocalVariable(name: "data", arg: 1, scope: !704, file: !393, line: 517, type: !394)
!707 = !DILocation(line: 517, column: 57, scope: !704, inlinedAt: !708)
!708 = !DILocation(line: 183, column: 20, scope: !494)
!709 = !DILocalVariable(name: "len", arg: 2, scope: !710, file: !246, line: 773, type: !9)
!710 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h9761fc5f0a9829f1E", scope: !35, file: !246, line: 773, type: !529, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !711)
!711 = !{!712, !709}
!712 = !DILocalVariable(name: "data", arg: 1, scope: !710, file: !246, line: 773, type: !276)
!713 = !DILocation(line: 773, column: 56, scope: !710, inlinedAt: !714)
!714 = !DILocation(line: 519, column: 38, scope: !704, inlinedAt: !708)
!715 = !DILocalVariable(name: "metadata", arg: 2, scope: !716, file: !537, line: 130, type: !9)
!716 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h145e576fc17a6935E", scope: !538, file: !537, line: 128, type: !539, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !717)
!717 = !{!718, !715}
!718 = !DILocalVariable(name: "data_address", arg: 1, scope: !716, file: !537, line: 129, type: !541)
!719 = !DILocation(line: 130, column: 5, scope: !716, inlinedAt: !720)
!720 = !DILocation(line: 774, column: 5, scope: !710, inlinedAt: !714)
!721 = !DILocation(line: 177, column: 9, scope: !481)
!722 = !DILocation(line: 140, column: 9, scope: !686, inlinedAt: !690)
!723 = !DILocalVariable(name: "self", arg: 1, scope: !724, file: !348, line: 95, type: !288)
!724 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4cf7f75f9561a2d4E", scope: !288, file: !348, line: 95, type: !725, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !728)
!725 = !DISubroutineType(types: !726)
!726 = !{!9, !288}
!727 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4cf7f75f9561a2d4E", scope: !288, file: !348, line: 95, type: !725, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!728 = !{!723}
!729 = !DILocation(line: 95, column: 27, scope: !724, inlinedAt: !730)
!730 = !DILocation(line: 140, column: 20, scope: !686, inlinedAt: !690)
!731 = !DILocation(line: 96, column: 9, scope: !724, inlinedAt: !730)
!732 = !DILocalVariable(name: "addr", arg: 1, scope: !733, file: !246, line: 600, type: !9)
!733 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hcb0426465406f893E", scope: !35, file: !246, line: 600, type: !734, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !736)
!734 = !DISubroutineType(types: !735)
!735 = !{!276, !9}
!736 = !{!732}
!737 = !DILocation(line: 600, column: 29, scope: !733, inlinedAt: !738)
!738 = !DILocation(line: 216, column: 41, scope: !678, inlinedAt: !684)
!739 = !DILocation(line: 606, column: 14, scope: !733, inlinedAt: !738)
!740 = !DILocalVariable(name: "ptr", arg: 1, scope: !741, file: !393, line: 197, type: !276)
!741 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !454, retainedNodes: !742)
!742 = !{!740}
!743 = !DILocation(line: 197, column: 39, scope: !741, inlinedAt: !744)
!744 = !DILocation(line: 216, column: 18, scope: !678, inlinedAt: !684)
!745 = !DILocalVariable(name: "ptr", arg: 1, scope: !746, file: !393, line: 200, type: !276)
!746 = !DILexicalBlockFile(scope: !747, file: !393, discriminator: 0)
!747 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2a55a9f08c28e160E", scope: !461, file: !358, line: 2507, type: !463, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !748)
!748 = !{!745}
!749 = !DILocation(line: 200, column: 13, scope: !746, inlinedAt: !750)
!750 = !DILocation(line: 2519, column: 13, scope: !751, inlinedAt: !744)
!751 = !DILexicalBlockFile(scope: !741, file: !358, discriminator: 0)
!752 = !DILocalVariable(name: "self", arg: 1, scope: !753, file: !441, line: 34, type: !276)
!753 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !754)
!754 = !{!752}
!755 = !DILocation(line: 34, column: 26, scope: !753, inlinedAt: !756)
!756 = !DILocation(line: 200, column: 138, scope: !746, inlinedAt: !750)
!757 = !DILocation(line: 201, column: 13, scope: !741, inlinedAt: !744)
!758 = !DILocation(line: 326, column: 9, scope: !694, inlinedAt: !697)
!759 = !DILocation(line: 773, column: 42, scope: !528, inlinedAt: !534)
!760 = !DILocalVariable(name: "self", arg: 1, scope: !761, file: !441, line: 58, type: !276)
!761 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h3bc26150adde0d5eE", scope: !471, file: !441, line: 58, type: !762, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !765, retainedNodes: !764)
!762 = !DISubroutineType(types: !763)
!763 = !{!541, !276}
!764 = !{!760}
!765 = !{!303, !766}
!766 = !DITemplateTypeParameter(name: "U", type: !7)
!767 = !DILocation(line: 58, column: 26, scope: !761, inlinedAt: !768)
!768 = !DILocation(line: 774, column: 29, scope: !528, inlinedAt: !534)
!769 = !DILocation(line: 59, column: 9, scope: !761, inlinedAt: !768)
!770 = !DILocation(line: 129, column: 5, scope: !536, inlinedAt: !545)
!771 = !DILocation(line: 135, column: 36, scope: !536, inlinedAt: !545)
!772 = !DILocation(line: 135, column: 14, scope: !536, inlinedAt: !545)
!773 = !DILocalVariable(name: "ptr", arg: 1, scope: !774, file: !393, line: 197, type: !430)
!774 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17heb67b6af5af7dd2bE", scope: !293, file: !393, line: 197, type: !775, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !777, retainedNodes: !778)
!775 = !DISubroutineType(types: !776)
!776 = !{!293, !430}
!777 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17heb67b6af5af7dd2bE", scope: !293, file: !393, line: 197, type: !775, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!778 = !{!773}
!779 = !DILocation(line: 197, column: 39, scope: !774, inlinedAt: !780)
!780 = !DILocation(line: 519, column: 18, scope: !519, inlinedAt: !526)
!781 = !DILocalVariable(name: "ptr", arg: 1, scope: !782, file: !393, line: 200, type: !430)
!782 = !DILexicalBlockFile(scope: !783, file: !393, discriminator: 0)
!783 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he7cad1e056fb701aE", scope: !461, file: !358, line: 2507, type: !784, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !786)
!784 = !DISubroutineType(types: !785)
!785 = !{null, !430}
!786 = !{!781}
!787 = !DILocation(line: 200, column: 13, scope: !782, inlinedAt: !788)
!788 = !DILocation(line: 2519, column: 13, scope: !789, inlinedAt: !780)
!789 = !DILexicalBlockFile(scope: !774, file: !358, discriminator: 0)
!790 = !DILocalVariable(name: "self", arg: 1, scope: !791, file: !441, line: 34, type: !430)
!791 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h740a7a9bd035c43fE", scope: !471, file: !441, line: 34, type: !792, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !794)
!792 = !DISubroutineType(types: !793)
!793 = !{!376, !430}
!794 = !{!790}
!795 = !DILocation(line: 34, column: 26, scope: !791, inlinedAt: !796)
!796 = !DILocation(line: 200, column: 138, scope: !782, inlinedAt: !788)
!797 = !DILocation(line: 201, column: 13, scope: !774, inlinedAt: !780)
!798 = !DILocation(line: 178, column: 18, scope: !481)
!799 = !DILocation(line: 178, column: 72, scope: !481)
!800 = !DILocation(line: 181, column: 34, scope: !490)
!801 = !DILocation(line: 186, column: 6, scope: !481)
!802 = !DILocation(line: 181, column: 79, scope: !490)
!803 = !DILocation(line: 92, column: 21, scope: !553, inlinedAt: !558)
!804 = !DILocalVariable(name: "self", scope: !805, file: !336, line: 128, type: !674, align: 8)
!805 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !672, retainedNodes: !806)
!806 = !{!804}
!807 = !DILocation(line: 128, column: 23, scope: !805, inlinedAt: !808)
!808 = !DILocation(line: 98, column: 29, scope: !553, inlinedAt: !558)
!809 = !DILocalVariable(name: "self", scope: !810, file: !336, line: 139, type: !674, align: 8)
!810 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0b4e847a75eb21b7E", scope: !282, file: !336, line: 139, type: !669, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !687, retainedNodes: !811)
!811 = !{!809}
!812 = !DILocation(line: 139, column: 24, scope: !810, inlinedAt: !813)
!813 = !DILocation(line: 98, column: 44, scope: !553, inlinedAt: !558)
!814 = !DILocalVariable(name: "self", arg: 1, scope: !815, file: !348, line: 95, type: !288)
!815 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4cf7f75f9561a2d4E", scope: !288, file: !348, line: 95, type: !725, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !816)
!816 = !{!814}
!817 = !DILocation(line: 95, column: 27, scope: !815, inlinedAt: !818)
!818 = !DILocation(line: 140, column: 20, scope: !810, inlinedAt: !813)
!819 = !DILocation(line: 1543, column: 9, scope: !547, inlinedAt: !552)
!820 = !DILocation(line: 96, column: 9, scope: !815, inlinedAt: !818)
!821 = !DILocation(line: 98, column: 9, scope: !553, inlinedAt: !558)
!822 = !DILocation(line: 181, column: 31, scope: !490)
!823 = !DILocation(line: 181, column: 56, scope: !490)
!824 = !DILocalVariable(name: "layout", scope: !825, file: !271, line: 169, type: !282, align: 8)
!825 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17hd69e08959f1e9ef2E", scope: !272, file: !271, line: 169, type: !554, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !826)
!826 = !{!824}
!827 = !DILocation(line: 169, column: 28, scope: !825, inlinedAt: !828)
!828 = !DILocation(line: 181, column: 43, scope: !490)
!829 = !DILocalVariable(name: "self", scope: !830, file: !336, line: 128, type: !674, align: 8)
!830 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !672, retainedNodes: !831)
!831 = !{!829}
!832 = !DILocation(line: 128, column: 23, scope: !830, inlinedAt: !833)
!833 = !DILocation(line: 170, column: 41, scope: !825, inlinedAt: !828)
!834 = !DILocalVariable(name: "self", scope: !835, file: !336, line: 139, type: !674, align: 8)
!835 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0b4e847a75eb21b7E", scope: !282, file: !336, line: 139, type: !669, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !687, retainedNodes: !836)
!836 = !{!834}
!837 = !DILocation(line: 139, column: 24, scope: !835, inlinedAt: !838)
!838 = !DILocation(line: 170, column: 56, scope: !825, inlinedAt: !828)
!839 = !DILocalVariable(name: "self", arg: 1, scope: !840, file: !348, line: 95, type: !288)
!840 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4cf7f75f9561a2d4E", scope: !288, file: !348, line: 95, type: !725, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !841)
!841 = !{!839}
!842 = !DILocation(line: 95, column: 27, scope: !840, inlinedAt: !843)
!843 = !DILocation(line: 140, column: 20, scope: !835, inlinedAt: !838)
!844 = !DILocation(line: 96, column: 9, scope: !840, inlinedAt: !843)
!845 = !DILocation(line: 170, column: 14, scope: !825, inlinedAt: !828)
!846 = !DILocation(line: 182, column: 40, scope: !492)
!847 = !DILocalVariable(name: "ptr", arg: 1, scope: !848, file: !393, line: 222, type: !276)
!848 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h9361d5c7e4170f3aE", scope: !394, file: !393, line: 222, type: !849, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !851, retainedNodes: !852)
!849 = !DISubroutineType(types: !850)
!850 = !{!562, !276}
!851 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h9361d5c7e4170f3aE", scope: !394, file: !393, line: 222, type: !849, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!852 = !{!847}
!853 = !DILocation(line: 222, column: 22, scope: !848, inlinedAt: !628)
!854 = !DILocalVariable(name: "self", arg: 1, scope: !855, file: !441, line: 34, type: !276)
!855 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !856)
!856 = !{!854}
!857 = !DILocation(line: 34, column: 26, scope: !855, inlinedAt: !858)
!858 = !DILocation(line: 223, column: 17, scope: !848, inlinedAt: !628)
!859 = !DILocalVariable(name: "ptr", arg: 1, scope: !860, file: !441, line: 36, type: !276)
!860 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17ha014b22e70431e76E", scope: !861, file: !441, line: 36, type: !472, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !862)
!861 = !DINamespace(name: "is_null", scope: !471)
!862 = !{!859}
!863 = !DILocation(line: 36, column: 25, scope: !860, inlinedAt: !864)
!864 = !DILocation(line: 51, column: 18, scope: !855, inlinedAt: !858)
!865 = !DILocalVariable(name: "self", arg: 1, scope: !866, file: !441, line: 210, type: !276)
!866 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hcc94fd2c9ad78806E", scope: !471, file: !441, line: 210, type: !867, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !869)
!867 = !DISubroutineType(types: !868)
!868 = !{!9, !276}
!869 = !{!865}
!870 = !DILocation(line: 210, column: 17, scope: !866, inlinedAt: !871)
!871 = !DILocation(line: 37, column: 17, scope: !860, inlinedAt: !864)
!872 = !DILocalVariable(name: "self", arg: 1, scope: !873, file: !441, line: 58, type: !276)
!873 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h3bc26150adde0d5eE", scope: !471, file: !441, line: 58, type: !762, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !765, retainedNodes: !874)
!874 = !{!872}
!875 = !DILocation(line: 58, column: 26, scope: !873, inlinedAt: !876)
!876 = !DILocation(line: 214, column: 38, scope: !866, inlinedAt: !871)
!877 = !DILocalVariable(name: "ptr", arg: 1, scope: !878, file: !393, line: 197, type: !276)
!878 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !454, retainedNodes: !879)
!879 = !{!877}
!880 = !DILocation(line: 197, column: 39, scope: !878, inlinedAt: !881)
!881 = !DILocation(line: 225, column: 27, scope: !848, inlinedAt: !628)
!882 = !DILocalVariable(name: "ptr", arg: 1, scope: !883, file: !393, line: 200, type: !276)
!883 = !DILexicalBlockFile(scope: !884, file: !393, discriminator: 0)
!884 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2a55a9f08c28e160E", scope: !461, file: !358, line: 2507, type: !463, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !885)
!885 = !{!882}
!886 = !DILocation(line: 200, column: 13, scope: !883, inlinedAt: !887)
!887 = !DILocation(line: 2519, column: 13, scope: !888, inlinedAt: !881)
!888 = !DILexicalBlockFile(scope: !878, file: !358, discriminator: 0)
!889 = !DILocalVariable(name: "self", arg: 1, scope: !890, file: !441, line: 34, type: !276)
!890 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !891)
!891 = !{!889}
!892 = !DILocation(line: 34, column: 26, scope: !890, inlinedAt: !893)
!893 = !DILocation(line: 200, column: 138, scope: !883, inlinedAt: !887)
!894 = !DILocation(line: 214, column: 18, scope: !866, inlinedAt: !871)
!895 = !DILocation(line: 37, column: 13, scope: !860, inlinedAt: !864)
!896 = !DILocation(line: 223, column: 12, scope: !848, inlinedAt: !628)
!897 = !DILocation(line: 227, column: 13, scope: !848, inlinedAt: !628)
!898 = !DILocation(line: 223, column: 9, scope: !848, inlinedAt: !628)
!899 = !DILocation(line: 201, column: 13, scope: !878, inlinedAt: !881)
!900 = !DILocation(line: 225, column: 13, scope: !848, inlinedAt: !628)
!901 = !DILocation(line: 1208, column: 15, scope: !560, inlinedAt: !598)
!902 = !DILocation(line: 1208, column: 9, scope: !560, inlinedAt: !598)
!903 = !DILocation(line: 1210, column: 21, scope: !560, inlinedAt: !598)
!904 = !DILocation(line: 1210, column: 28, scope: !560, inlinedAt: !598)
!905 = !DILocation(line: 1209, column: 18, scope: !560, inlinedAt: !598)
!906 = !DILocation(line: 1209, column: 18, scope: !596, inlinedAt: !598)
!907 = !DILocation(line: 1209, column: 24, scope: !596, inlinedAt: !598)
!908 = !DILocation(line: 1209, column: 28, scope: !560, inlinedAt: !598)
!909 = !DILocation(line: 1948, column: 15, scope: !602, inlinedAt: !628)
!910 = !DILocation(line: 1948, column: 9, scope: !602, inlinedAt: !628)
!911 = !DILocation(line: 1949, column: 16, scope: !602, inlinedAt: !628)
!912 = !DILocation(line: 1949, column: 16, scope: !626, inlinedAt: !628)
!913 = !DILocation(line: 1949, column: 22, scope: !626, inlinedAt: !628)
!914 = !DILocation(line: 1949, column: 45, scope: !602, inlinedAt: !628)
!915 = !DILocation(line: 1950, column: 23, scope: !600, inlinedAt: !628)
!916 = !DILocation(line: 1950, column: 48, scope: !602, inlinedAt: !628)
!917 = !DILocation(line: 182, column: 21, scope: !494)
!918 = !DILocation(line: 182, column: 27, scope: !516)
!919 = !DILocation(line: 517, column: 39, scope: !704, inlinedAt: !708)
!920 = !DILocalVariable(name: "self", arg: 1, scope: !921, file: !393, line: 325, type: !394)
!921 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !399, retainedNodes: !922)
!922 = !{!920}
!923 = !DILocation(line: 325, column: 25, scope: !921, inlinedAt: !924)
!924 = !DILocation(line: 519, column: 75, scope: !704, inlinedAt: !708)
!925 = !DILocation(line: 326, column: 9, scope: !921, inlinedAt: !924)
!926 = !DILocation(line: 773, column: 42, scope: !710, inlinedAt: !714)
!927 = !DILocalVariable(name: "self", arg: 1, scope: !928, file: !441, line: 58, type: !276)
!928 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h3bc26150adde0d5eE", scope: !471, file: !441, line: 58, type: !762, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !765, retainedNodes: !929)
!929 = !{!927}
!930 = !DILocation(line: 58, column: 26, scope: !928, inlinedAt: !931)
!931 = !DILocation(line: 774, column: 29, scope: !710, inlinedAt: !714)
!932 = !DILocation(line: 59, column: 9, scope: !928, inlinedAt: !931)
!933 = !DILocation(line: 129, column: 5, scope: !716, inlinedAt: !720)
!934 = !DILocation(line: 135, column: 36, scope: !716, inlinedAt: !720)
!935 = !DILocation(line: 135, column: 14, scope: !716, inlinedAt: !720)
!936 = !DILocalVariable(name: "ptr", arg: 1, scope: !937, file: !393, line: 197, type: !430)
!937 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17heb67b6af5af7dd2bE", scope: !293, file: !393, line: 197, type: !775, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !777, retainedNodes: !938)
!938 = !{!936}
!939 = !DILocation(line: 197, column: 39, scope: !937, inlinedAt: !940)
!940 = !DILocation(line: 519, column: 18, scope: !704, inlinedAt: !708)
!941 = !DILocalVariable(name: "ptr", arg: 1, scope: !942, file: !393, line: 200, type: !430)
!942 = !DILexicalBlockFile(scope: !943, file: !393, discriminator: 0)
!943 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17he7cad1e056fb701aE", scope: !461, file: !358, line: 2507, type: !784, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !944)
!944 = !{!941}
!945 = !DILocation(line: 200, column: 13, scope: !942, inlinedAt: !946)
!946 = !DILocation(line: 2519, column: 13, scope: !947, inlinedAt: !940)
!947 = !DILexicalBlockFile(scope: !937, file: !358, discriminator: 0)
!948 = !DILocalVariable(name: "self", arg: 1, scope: !949, file: !441, line: 34, type: !430)
!949 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h740a7a9bd035c43fE", scope: !471, file: !441, line: 34, type: !792, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !950)
!950 = !{!948}
!951 = !DILocation(line: 34, column: 26, scope: !949, inlinedAt: !952)
!952 = !DILocation(line: 200, column: 138, scope: !942, inlinedAt: !946)
!953 = !DILocation(line: 201, column: 13, scope: !937, inlinedAt: !940)
!954 = !DILocation(line: 183, column: 17, scope: !494)
!955 = !DILocation(line: 184, column: 13, scope: !481)
!956 = !DILocation(line: 1961, column: 23, scope: !648, inlinedAt: !652)
!957 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h6865dd63d2740a6eE", scope: !959, file: !958, line: 950, type: !961, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !964)
!958 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!959 = !DINamespace(name: "{impl#6}", scope: !960)
!960 = !DINamespace(name: "boxed", scope: !273)
!961 = !DISubroutineType(types: !962)
!962 = !{!205, !963}
!963 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!964 = !{!965}
!965 = !DILocalVariable(name: "raw", arg: 1, scope: !957, file: !958, line: 950, type: !963)
!966 = !{!967}
!967 = !DITemplateTypeParameter(name: "T", type: !206)
!968 = !DILocalVariable(name: "alloc", scope: !969, file: !958, line: 1006, type: !328, align: 1)
!969 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hb5e5d6244594b19eE", scope: !970, file: !958, line: 1006, type: !971, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !973)
!970 = !DINamespace(name: "{impl#7}", scope: !960)
!971 = !DISubroutineType(types: !972)
!972 = !{!205, !963, !328}
!973 = !{!974, !968}
!974 = !DILocalVariable(name: "raw", arg: 1, scope: !969, file: !958, line: 1006, type: !963)
!975 = !{!967, !976}
!976 = !DITemplateTypeParameter(name: "A", type: !328)
!977 = !DILocation(line: 1006, column: 50, scope: !969, inlinedAt: !978)
!978 = !DILocation(line: 951, column: 18, scope: !957)
!979 = !DILocation(line: 950, column: 28, scope: !957)
!980 = !DILocation(line: 1006, column: 37, scope: !969, inlinedAt: !978)
!981 = !DILocalVariable(name: "ptr", arg: 1, scope: !982, file: !983, line: 88, type: !963)
!982 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h440f1e8e98105d63E", scope: !984, file: !983, line: 88, type: !995, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !997, retainedNodes: !998)
!983 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!984 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !985, file: !2, size: 64, align: 64, elements: !986, templateParams: !966, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!985 = !DINamespace(name: "unique", scope: !35)
!986 = !{!987, !992}
!987 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !984, file: !2, baseType: !988, size: 64, align: 64)
!988 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !294, file: !2, size: 64, align: 64, elements: !989, templateParams: !966, identifier: "3f920d05121492355591a16a79cc340")
!989 = !{!990}
!990 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !988, file: !2, baseType: !991, size: 64, align: 64)
!991 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !984, file: !2, baseType: !993, align: 8)
!993 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !994, file: !2, align: 8, elements: !23, templateParams: !966, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!994 = !DINamespace(name: "marker", scope: !36)
!995 = !DISubroutineType(types: !996)
!996 = !{!984, !963}
!997 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h440f1e8e98105d63E", scope: !984, file: !983, line: 88, type: !995, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !966)
!998 = !{!981}
!999 = !DILocation(line: 88, column: 39, scope: !982, inlinedAt: !1000)
!1000 = !DILocation(line: 1007, column: 22, scope: !969, inlinedAt: !978)
!1001 = !DILocalVariable(name: "ptr", arg: 1, scope: !1002, file: !393, line: 197, type: !963)
!1002 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hcaec6562f850094cE", scope: !988, file: !393, line: 197, type: !1003, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1005, retainedNodes: !1006)
!1003 = !DISubroutineType(types: !1004)
!1004 = !{!988, !963}
!1005 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hcaec6562f850094cE", scope: !988, file: !393, line: 197, type: !1003, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !966)
!1006 = !{!1001}
!1007 = !DILocation(line: 197, column: 39, scope: !1002, inlinedAt: !1008)
!1008 = !DILocation(line: 90, column: 36, scope: !982, inlinedAt: !1000)
!1009 = !DILocalVariable(name: "ptr", arg: 1, scope: !1010, file: !393, line: 200, type: !963)
!1010 = !DILexicalBlockFile(scope: !1011, file: !393, discriminator: 0)
!1011 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6e8f6e8b7de5dab4E", scope: !461, file: !358, line: 2507, type: !1012, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1014)
!1012 = !DISubroutineType(types: !1013)
!1013 = !{null, !963}
!1014 = !{!1009}
!1015 = !DILocation(line: 200, column: 13, scope: !1010, inlinedAt: !1016)
!1016 = !DILocation(line: 2519, column: 13, scope: !1017, inlinedAt: !1008)
!1017 = !DILexicalBlockFile(scope: !1002, file: !358, discriminator: 0)
!1018 = !DILocalVariable(name: "self", arg: 1, scope: !1019, file: !441, line: 34, type: !963)
!1019 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hb9f6c57f32f753deE", scope: !471, file: !441, line: 34, type: !1020, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1022)
!1020 = !DISubroutineType(types: !1021)
!1021 = !{!376, !963}
!1022 = !{!1018}
!1023 = !DILocation(line: 34, column: 26, scope: !1019, inlinedAt: !1024)
!1024 = !DILocation(line: 200, column: 138, scope: !1010, inlinedAt: !1016)
!1025 = !DILocation(line: 201, column: 13, scope: !1002, inlinedAt: !1008)
!1026 = !DILocation(line: 90, column: 18, scope: !982, inlinedAt: !1000)
!1027 = !DILocation(line: 1007, column: 9, scope: !969, inlinedAt: !978)
!1028 = !DILocation(line: 952, column: 6, scope: !957)
!1029 = !{i64 1}
!1030 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hf29befe0da618924E", scope: !970, file: !958, line: 1051, type: !1031, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1033)
!1031 = !DISubroutineType(types: !1032)
!1032 = !{!963, !205}
!1033 = !{!1034}
!1034 = !DILocalVariable(name: "b", arg: 1, scope: !1030, file: !958, line: 1051, type: !205)
!1035 = !DILocation(line: 1051, column: 21, scope: !1030)
!1036 = !DILocalVariable(name: "b", arg: 1, scope: !1037, file: !958, line: 1103, type: !205)
!1037 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h356d428263f03f31E", scope: !970, file: !958, line: 1103, type: !1038, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1044)
!1038 = !DISubroutineType(types: !1039)
!1039 = !{!1040, !205}
!1040 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1041, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1041 = !{!1042, !1043}
!1042 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1040, file: !2, baseType: !963, size: 64, align: 64)
!1043 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1040, file: !2, baseType: !328, align: 8, offset: 64)
!1044 = !{!1036, !1045, !1047}
!1045 = !DILocalVariable(name: "leaked", scope: !1046, file: !958, line: 1104, type: !984, align: 8)
!1046 = distinct !DILexicalBlock(scope: !1037, file: !958, line: 1104, column: 9)
!1047 = !DILocalVariable(name: "alloc", scope: !1046, file: !958, line: 1104, type: !328, align: 1)
!1048 = !DILocation(line: 1103, column: 36, scope: !1037, inlinedAt: !1049)
!1049 = !DILocation(line: 1052, column: 9, scope: !1030)
!1050 = !DILocalVariable(name: "b", arg: 1, scope: !1051, file: !958, line: 1115, type: !205)
!1051 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h0faf3fe6fa1756e8E", scope: !970, file: !958, line: 1115, type: !1052, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1058)
!1052 = !DISubroutineType(types: !1053)
!1053 = !{!1054, !205}
!1054 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1055, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1055 = !{!1056, !1057}
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1054, file: !2, baseType: !984, size: 64, align: 64)
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1054, file: !2, baseType: !328, align: 8, offset: 64)
!1058 = !{!1050, !1059}
!1059 = !DILocalVariable(name: "alloc", scope: !1060, file: !958, line: 1121, type: !328, align: 1)
!1060 = distinct !DILexicalBlock(scope: !1051, file: !958, line: 1121, column: 9)
!1061 = !DILocation(line: 1115, column: 24, scope: !1051, inlinedAt: !1062)
!1062 = !DILocation(line: 1104, column: 31, scope: !1037, inlinedAt: !1049)
!1063 = !DILocalVariable(name: "src", scope: !1064, file: !246, line: 1146, type: !1071, align: 8)
!1064 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h15cb3e6ba49bfaccE", scope: !35, file: !246, line: 1146, type: !1065, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1069, retainedNodes: !1068)
!1065 = !DISubroutineType(types: !1066)
!1066 = !{null, !1067}
!1067 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !328, size: 64, align: 64, dwarfAddressSpace: 0)
!1068 = !{!1063}
!1069 = !{!1070}
!1070 = !DITemplateTypeParameter(name: "T", type: !328)
!1071 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !328, size: 64, align: 64, dwarfAddressSpace: 0)
!1072 = !DILocation(line: 1146, column: 29, scope: !1064, inlinedAt: !1073)
!1073 = !DILocation(line: 1121, column: 30, scope: !1051, inlinedAt: !1062)
!1074 = !DILocalVariable(name: "b", arg: 1, scope: !1075, file: !958, line: 1174, type: !205)
!1075 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h1de8e816afb8eb71E", scope: !970, file: !958, line: 1174, type: !1076, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1079)
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!1078, !205}
!1078 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1079 = !{!1074}
!1080 = !DILocation(line: 1174, column: 21, scope: !1075, inlinedAt: !1081)
!1081 = !DILocation(line: 1122, column: 23, scope: !1060, inlinedAt: !1062)
!1082 = !DILocalVariable(name: "value", arg: 1, scope: !1083, file: !1084, line: 70, type: !205)
!1083 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h872365c52b95921eE", scope: !1085, file: !1084, line: 70, type: !1089, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, declaration: !1091, retainedNodes: !1092)
!1084 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1085 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1086, file: !2, size: 64, align: 64, elements: !1087, templateParams: !211, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1086 = !DINamespace(name: "manually_drop", scope: !202)
!1087 = !{!1088}
!1088 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1085, file: !2, baseType: !205, size: 64, align: 64)
!1089 = !DISubroutineType(types: !1090)
!1090 = !{!1085, !205}
!1091 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h872365c52b95921eE", scope: !1085, file: !1084, line: 70, type: !1089, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !211)
!1092 = !{!1082}
!1093 = !DILocation(line: 70, column: 22, scope: !1083, inlinedAt: !1094)
!1094 = !DILocation(line: 1178, column: 24, scope: !1075, inlinedAt: !1081)
!1095 = !DILocation(line: 1104, column: 22, scope: !1046, inlinedAt: !1049)
!1096 = !DILocation(line: 1121, column: 13, scope: !1060, inlinedAt: !1062)
!1097 = !DILocalVariable(name: "self", arg: 1, scope: !1098, file: !1084, line: 152, type: !1105)
!1098 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h22694c3a137d30dbE", scope: !1099, file: !1084, line: 152, type: !1100, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !1104)
!1099 = !DINamespace(name: "{impl#2}", scope: !1086)
!1100 = !DISubroutineType(types: !1101)
!1101 = !{!1102, !1103}
!1102 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1103 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1085, size: 64, align: 64, dwarfAddressSpace: 0)
!1104 = !{!1097}
!1105 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1085, size: 64, align: 64, dwarfAddressSpace: 0)
!1106 = !DILocation(line: 152, column: 14, scope: !1098, inlinedAt: !1094)
!1107 = !DILocalVariable(name: "self", scope: !1108, file: !983, line: 106, type: !984, align: 8)
!1108 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2f1bbfddbfddbbd2E", scope: !984, file: !983, line: 106, type: !1109, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1111, retainedNodes: !1112)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!963, !984}
!1111 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2f1bbfddbfddbbd2E", scope: !984, file: !983, line: 106, type: !1109, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !966)
!1112 = !{!1107}
!1113 = !DILocation(line: 106, column: 25, scope: !1108, inlinedAt: !1114)
!1114 = !DILocation(line: 1178, column: 52, scope: !1075, inlinedAt: !1081)
!1115 = !DILocation(line: 1104, column: 14, scope: !1046, inlinedAt: !1049)
!1116 = !DILocalVariable(name: "pointer", arg: 1, scope: !1117, file: !983, line: 194, type: !988)
!1117 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h9bd74d3ff8e16b15E", scope: !1118, file: !983, line: 194, type: !1119, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1121)
!1118 = !DINamespace(name: "{impl#11}", scope: !985)
!1119 = !DISubroutineType(types: !1120)
!1120 = !{!984, !988}
!1121 = !{!1116}
!1122 = !DILocation(line: 194, column: 13, scope: !1117, inlinedAt: !1123)
!1123 = !DILocation(line: 184, column: 9, scope: !1124, inlinedAt: !1130)
!1124 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hf51e62cdd6ade04bE", scope: !1125, file: !983, line: 183, type: !1126, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1128)
!1125 = !DINamespace(name: "{impl#10}", scope: !985)
!1126 = !DISubroutineType(types: !1127)
!1127 = !{!984, !1078}
!1128 = !{!1129}
!1129 = !DILocalVariable(name: "reference", arg: 1, scope: !1124, file: !983, line: 183, type: !963)
!1130 = !DILocation(line: 1122, column: 10, scope: !1060, inlinedAt: !1062)
!1131 = !DILocalVariable(name: "self", scope: !1132, file: !983, line: 106, type: !984, align: 8)
!1132 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2f1bbfddbfddbbd2E", scope: !984, file: !983, line: 106, type: !1109, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1111, retainedNodes: !1133)
!1133 = !{!1131}
!1134 = !DILocation(line: 106, column: 25, scope: !1132, inlinedAt: !1135)
!1135 = !DILocation(line: 1105, column: 17, scope: !1046, inlinedAt: !1049)
!1136 = !DILocalVariable(name: "self", arg: 1, scope: !1137, file: !393, line: 325, type: !988)
!1137 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h158ce223157233acE", scope: !988, file: !393, line: 325, type: !1138, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1140, retainedNodes: !1141)
!1138 = !DISubroutineType(types: !1139)
!1139 = !{!963, !988}
!1140 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h158ce223157233acE", scope: !988, file: !393, line: 325, type: !1138, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !966)
!1141 = !{!1136}
!1142 = !DILocation(line: 325, column: 25, scope: !1137, inlinedAt: !1143)
!1143 = !DILocation(line: 107, column: 22, scope: !1132, inlinedAt: !1135)
!1144 = !DILocation(line: 71, column: 9, scope: !1083, inlinedAt: !1094)
!1145 = !DILocalVariable(name: "self", arg: 1, scope: !1146, file: !393, line: 325, type: !988)
!1146 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h158ce223157233acE", scope: !988, file: !393, line: 325, type: !1138, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1140, retainedNodes: !1147)
!1147 = !{!1145}
!1148 = !DILocation(line: 325, column: 25, scope: !1146, inlinedAt: !1149)
!1149 = !DILocation(line: 107, column: 22, scope: !1108, inlinedAt: !1114)
!1150 = !DILocation(line: 326, column: 9, scope: !1146, inlinedAt: !1149)
!1151 = !DILocation(line: 183, column: 13, scope: !1124, inlinedAt: !1130)
!1152 = !DILocalVariable(name: "reference", arg: 1, scope: !1153, file: !393, line: 809, type: !963)
!1153 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17he094a34b63ed0d51E", scope: !1154, file: !393, line: 809, type: !1155, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1157)
!1154 = !DINamespace(name: "{impl#17}", scope: !294)
!1155 = !DISubroutineType(types: !1156)
!1156 = !{!988, !1078}
!1157 = !{!1152}
!1158 = !DILocation(line: 809, column: 13, scope: !1153, inlinedAt: !1159)
!1159 = !DILocation(line: 184, column: 20, scope: !1124, inlinedAt: !1130)
!1160 = !DILocation(line: 811, column: 18, scope: !1153, inlinedAt: !1159)
!1161 = !DILocation(line: 326, column: 9, scope: !1137, inlinedAt: !1143)
!1162 = !DILocation(line: 1105, column: 9, scope: !1046, inlinedAt: !1049)
!1163 = !DILocation(line: 1053, column: 6, scope: !1030)
!1164 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17ha162ddc3f0ad6c2cE", scope: !306, file: !271, line: 250, type: !1165, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1167)
!1165 = !DISubroutineType(types: !1166)
!1166 = !{null, !327, !394, !282}
!1167 = !{!1168, !1169, !1170}
!1168 = !DILocalVariable(name: "self", arg: 1, scope: !1164, file: !271, line: 250, type: !327)
!1169 = !DILocalVariable(name: "ptr", arg: 2, scope: !1164, file: !271, line: 250, type: !394)
!1170 = !DILocalVariable(name: "layout", arg: 3, scope: !1164, file: !271, line: 250, type: !282)
!1171 = !DILocation(line: 250, column: 26, scope: !1164)
!1172 = !DILocation(line: 250, column: 33, scope: !1164)
!1173 = !DILocalVariable(name: "self", arg: 1, scope: !1174, file: !393, line: 325, type: !394)
!1174 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !399, retainedNodes: !1175)
!1175 = !{!1173}
!1176 = !DILocation(line: 325, column: 25, scope: !1174, inlinedAt: !1177)
!1177 = !DILocation(line: 254, column: 34, scope: !1164)
!1178 = !DILocation(line: 250, column: 51, scope: !1164)
!1179 = !DILocalVariable(name: "self", arg: 1, scope: !1180, file: !336, line: 128, type: !674)
!1180 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !672, retainedNodes: !1181)
!1181 = !{!1179}
!1182 = !DILocation(line: 128, column: 23, scope: !1180, inlinedAt: !1183)
!1183 = !DILocation(line: 251, column: 19, scope: !1164)
!1184 = !DILocation(line: 251, column: 12, scope: !1164)
!1185 = !DILocation(line: 251, column: 9, scope: !1164)
!1186 = !DILocation(line: 326, column: 9, scope: !1174, inlinedAt: !1177)
!1187 = !DILocalVariable(name: "ptr", arg: 1, scope: !1188, file: !271, line: 116, type: !276)
!1188 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17ha9063b0474e4a797E", scope: !272, file: !271, line: 116, type: !1189, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1191)
!1189 = !DISubroutineType(types: !1190)
!1190 = !{null, !276, !282}
!1191 = !{!1187, !1192}
!1192 = !DILocalVariable(name: "layout", scope: !1188, file: !271, line: 116, type: !282, align: 8)
!1193 = !DILocation(line: 116, column: 23, scope: !1188, inlinedAt: !1194)
!1194 = !DILocation(line: 254, column: 22, scope: !1164)
!1195 = !DILocation(line: 254, column: 44, scope: !1164)
!1196 = !DILocation(line: 116, column: 37, scope: !1188, inlinedAt: !1194)
!1197 = !DILocalVariable(name: "self", scope: !1198, file: !336, line: 128, type: !674, align: 8)
!1198 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !672, retainedNodes: !1199)
!1199 = !{!1197}
!1200 = !DILocation(line: 128, column: 23, scope: !1198, inlinedAt: !1201)
!1201 = !DILocation(line: 117, column: 41, scope: !1188, inlinedAt: !1194)
!1202 = !DILocalVariable(name: "self", scope: !1203, file: !336, line: 139, type: !674, align: 8)
!1203 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h0b4e847a75eb21b7E", scope: !282, file: !336, line: 139, type: !669, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !687, retainedNodes: !1204)
!1204 = !{!1202}
!1205 = !DILocation(line: 139, column: 24, scope: !1203, inlinedAt: !1206)
!1206 = !DILocation(line: 117, column: 56, scope: !1188, inlinedAt: !1194)
!1207 = !DILocalVariable(name: "self", arg: 1, scope: !1208, file: !348, line: 95, type: !288)
!1208 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h4cf7f75f9561a2d4E", scope: !288, file: !348, line: 95, type: !725, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !727, retainedNodes: !1209)
!1209 = !{!1207}
!1210 = !DILocation(line: 95, column: 27, scope: !1208, inlinedAt: !1211)
!1211 = !DILocation(line: 140, column: 20, scope: !1203, inlinedAt: !1206)
!1212 = !DILocation(line: 96, column: 9, scope: !1208, inlinedAt: !1211)
!1213 = !DILocation(line: 117, column: 14, scope: !1188, inlinedAt: !1194)
!1214 = !DILocation(line: 256, column: 6, scope: !1164)
!1215 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hcd2871566f088a1bE", scope: !1216, file: !958, line: 1227, type: !1217, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !975, retainedNodes: !1220)
!1216 = !DINamespace(name: "{impl#8}", scope: !960)
!1217 = !DISubroutineType(types: !1218)
!1218 = !{null, !1219}
!1219 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1220 = !{!1221, !1222, !1224}
!1221 = !DILocalVariable(name: "self", arg: 1, scope: !1215, file: !958, line: 1227, type: !1219)
!1222 = !DILocalVariable(name: "ptr", scope: !1223, file: !958, line: 1230, type: !984, align: 8)
!1223 = distinct !DILexicalBlock(scope: !1215, file: !958, line: 1230, column: 9)
!1224 = !DILocalVariable(name: "layout", scope: !1225, file: !958, line: 1233, type: !282, align: 8)
!1225 = distinct !DILexicalBlock(scope: !1223, file: !958, line: 1233, column: 13)
!1226 = !DILocation(line: 1227, column: 13, scope: !1215)
!1227 = !DILocation(line: 1233, column: 17, scope: !1225)
!1228 = !DILocalVariable(name: "self", arg: 1, scope: !1229, file: !336, line: 128, type: !674)
!1229 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hb1a70186647bb7e9E", scope: !282, file: !336, line: 128, type: !669, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !672, retainedNodes: !1230)
!1230 = !{!1228}
!1231 = !DILocation(line: 128, column: 23, scope: !1229, inlinedAt: !1232)
!1232 = !DILocation(line: 1234, column: 23, scope: !1225)
!1233 = !DILocalVariable(name: "self", arg: 1, scope: !1234, file: !393, line: 325, type: !394)
!1234 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !399, retainedNodes: !1235)
!1235 = !{!1233}
!1236 = !DILocation(line: 325, column: 25, scope: !1234, inlinedAt: !1237)
!1237 = !DILocation(line: 142, column: 60, scope: !1238, inlinedAt: !1251)
!1238 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h7c4f1306429388d6E", scope: !984, file: !983, line: 139, type: !1239, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1247, declaration: !1246, retainedNodes: !1249)
!1239 = !DISubroutineType(types: !1240)
!1240 = !{!1241, !984}
!1241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !985, file: !2, size: 64, align: 64, elements: !1242, templateParams: !302, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1242 = !{!1243, !1244}
!1243 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1241, file: !2, baseType: !394, size: 64, align: 64)
!1244 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1241, file: !2, baseType: !1245, align: 8)
!1245 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !994, file: !2, align: 8, elements: !23, templateParams: !302, identifier: "74c925ef05305f202bb19a00dc87a715")
!1246 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h7c4f1306429388d6E", scope: !984, file: !983, line: 139, type: !1239, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1247)
!1247 = !{!967, !1248}
!1248 = !DITemplateTypeParameter(name: "U", type: !140)
!1249 = !{!1250}
!1250 = !DILocalVariable(name: "self", scope: !1238, file: !983, line: 139, type: !984, align: 8)
!1251 = !DILocation(line: 1235, column: 50, scope: !1225)
!1252 = !DILocalVariable(name: "unique", scope: !1253, file: !393, line: 796, type: !1241, align: 8)
!1253 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h2619db4c89669e79E", scope: !1254, file: !393, line: 796, type: !1255, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1257)
!1254 = !DINamespace(name: "{impl#16}", scope: !294)
!1255 = !DISubroutineType(types: !1256)
!1256 = !{!394, !1241}
!1257 = !{!1252}
!1258 = !DILocation(line: 796, column: 13, scope: !1253, inlinedAt: !1259)
!1259 = !DILocation(line: 1235, column: 35, scope: !1225)
!1260 = !DILocalVariable(name: "self", scope: !1261, file: !983, line: 106, type: !1241, align: 8)
!1261 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17he8f8d5fd908b0761E", scope: !1241, file: !983, line: 106, type: !1262, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !1264, retainedNodes: !1265)
!1262 = !DISubroutineType(types: !1263)
!1263 = !{!276, !1241}
!1264 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17he8f8d5fd908b0761E", scope: !1241, file: !983, line: 106, type: !1262, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!1265 = !{!1260}
!1266 = !DILocation(line: 106, column: 25, scope: !1261, inlinedAt: !1267)
!1267 = !DILocation(line: 799, column: 48, scope: !1253, inlinedAt: !1259)
!1268 = !DILocalVariable(name: "self", arg: 1, scope: !1269, file: !393, line: 325, type: !394)
!1269 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd04855378545723dE", scope: !394, file: !393, line: 325, type: !397, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !399, retainedNodes: !1270)
!1270 = !{!1268}
!1271 = !DILocation(line: 325, column: 25, scope: !1269, inlinedAt: !1272)
!1272 = !DILocation(line: 107, column: 22, scope: !1261, inlinedAt: !1267)
!1273 = !DILocation(line: 1230, column: 13, scope: !1223)
!1274 = !DILocalVariable(name: "self", scope: !1275, file: !983, line: 106, type: !984, align: 8)
!1275 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h2f1bbfddbfddbbd2E", scope: !984, file: !983, line: 106, type: !1109, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1111, retainedNodes: !1276)
!1276 = !{!1274}
!1277 = !DILocation(line: 106, column: 25, scope: !1275, inlinedAt: !1278)
!1278 = !DILocation(line: 1233, column: 52, scope: !1223)
!1279 = !DILocation(line: 139, column: 26, scope: !1238, inlinedAt: !1251)
!1280 = !DILocation(line: 1230, column: 19, scope: !1215)
!1281 = !DILocalVariable(name: "self", arg: 1, scope: !1282, file: !393, line: 325, type: !988)
!1282 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h158ce223157233acE", scope: !988, file: !393, line: 325, type: !1138, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1140, retainedNodes: !1283)
!1283 = !{!1281}
!1284 = !DILocation(line: 325, column: 25, scope: !1282, inlinedAt: !1285)
!1285 = !DILocation(line: 107, column: 22, scope: !1275, inlinedAt: !1278)
!1286 = !DILocalVariable(name: "self", arg: 1, scope: !1287, file: !393, line: 448, type: !988)
!1287 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3b05914db9ea9c9cE", scope: !988, file: !393, line: 448, type: !1288, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1247, declaration: !1290, retainedNodes: !1291)
!1288 = !DISubroutineType(types: !1289)
!1289 = !{!394, !988}
!1290 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3b05914db9ea9c9cE", scope: !988, file: !393, line: 448, type: !1288, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1247)
!1291 = !{!1286}
!1292 = !DILocation(line: 448, column: 26, scope: !1287, inlinedAt: !1293)
!1293 = !DILocation(line: 142, column: 53, scope: !1238, inlinedAt: !1251)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !393, line: 325, type: !988)
!1295 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h158ce223157233acE", scope: !988, file: !393, line: 325, type: !1138, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1140, retainedNodes: !1296)
!1296 = !{!1294}
!1297 = !DILocation(line: 325, column: 25, scope: !1295, inlinedAt: !1298)
!1298 = !DILocation(line: 450, column: 46, scope: !1287, inlinedAt: !1293)
!1299 = !DILocation(line: 1233, column: 48, scope: !1223)
!1300 = !DILocalVariable(name: "t", arg: 1, scope: !1301, file: !336, line: 197, type: !991)
!1301 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hf96ea5c09512a513E", scope: !282, file: !336, line: 197, type: !1302, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, declaration: !1304, retainedNodes: !1305)
!1302 = !DISubroutineType(types: !1303)
!1303 = !{!282, !991}
!1304 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hf96ea5c09512a513E", scope: !282, file: !336, line: 197, type: !1302, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !966)
!1305 = !{!1300, !1306, !1308}
!1306 = !DILocalVariable(name: "size", scope: !1307, file: !336, line: 199, type: !9, align: 8)
!1307 = distinct !DILexicalBlock(scope: !1301, file: !336, line: 199, column: 9)
!1308 = !DILocalVariable(name: "align", scope: !1307, file: !336, line: 199, type: !9, align: 8)
!1309 = !DILocation(line: 197, column: 50, scope: !1301, inlinedAt: !1310)
!1310 = !DILocation(line: 1233, column: 26, scope: !1223)
!1311 = !DILocalVariable(name: "val", arg: 1, scope: !1312, file: !201, line: 392, type: !991)
!1312 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hf353b688adbbc24aE", scope: !202, file: !201, line: 392, type: !1313, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1315)
!1313 = !DISubroutineType(types: !1314)
!1314 = !{!9, !991}
!1315 = !{!1311}
!1316 = !DILocation(line: 392, column: 48, scope: !1312, inlinedAt: !1317)
!1317 = !DILocation(line: 199, column: 39, scope: !1301, inlinedAt: !1310)
!1318 = !DILocalVariable(name: "val", arg: 1, scope: !1319, file: !201, line: 534, type: !991)
!1319 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h439250ae46305e11E", scope: !202, file: !201, line: 534, type: !1313, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1320)
!1320 = !{!1318}
!1321 = !DILocation(line: 534, column: 49, scope: !1319, inlinedAt: !1322)
!1322 = !DILocation(line: 199, column: 64, scope: !1301, inlinedAt: !1310)
!1323 = !DILocation(line: 394, column: 14, scope: !1312, inlinedAt: !1317)
!1324 = !DILocation(line: 536, column: 14, scope: !1319, inlinedAt: !1322)
!1325 = !DILocation(line: 199, column: 38, scope: !1301, inlinedAt: !1310)
!1326 = !DILocation(line: 199, column: 14, scope: !1307, inlinedAt: !1310)
!1327 = !DILocalVariable(name: "size", arg: 1, scope: !1328, file: !336, line: 118, type: !9)
!1328 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hfbcdfba5453c936aE", scope: !282, file: !336, line: 118, type: !337, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !339, retainedNodes: !1329)
!1329 = !{!1327, !1330}
!1330 = !DILocalVariable(name: "align", arg: 2, scope: !1328, file: !336, line: 118, type: !9)
!1331 = !DILocation(line: 118, column: 51, scope: !1328, inlinedAt: !1332)
!1332 = !DILocation(line: 201, column: 18, scope: !1307, inlinedAt: !1310)
!1333 = !DILocation(line: 199, column: 20, scope: !1307, inlinedAt: !1310)
!1334 = !DILocation(line: 118, column: 64, scope: !1328, inlinedAt: !1332)
!1335 = !DILocalVariable(name: "align", arg: 1, scope: !1336, file: !348, line: 77, type: !9)
!1336 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h56041c777b8005b0E", scope: !288, file: !348, line: 77, type: !349, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !351, retainedNodes: !1337)
!1337 = !{!1335}
!1338 = !DILocation(line: 77, column: 39, scope: !1336, inlinedAt: !1339)
!1339 = !DILocation(line: 120, column: 40, scope: !1328, inlinedAt: !1332)
!1340 = !DILocalVariable(name: "align", arg: 1, scope: !1341, file: !348, line: 80, type: !9)
!1341 = !DILexicalBlockFile(scope: !1342, file: !348, discriminator: 0)
!1342 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !359, file: !358, line: 2507, type: !361, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1343)
!1343 = !{!1340}
!1344 = !DILocation(line: 80, column: 13, scope: !1341, inlinedAt: !1345)
!1345 = !DILocation(line: 2519, column: 13, scope: !1346, inlinedAt: !1339)
!1346 = !DILexicalBlockFile(scope: !1336, file: !358, discriminator: 0)
!1347 = !DILocalVariable(name: "self", arg: 1, scope: !1348, file: !369, line: 1267, type: !9)
!1348 = !DILexicalBlockFile(scope: !1349, file: !369, discriminator: 0)
!1349 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !372, file: !371, line: 2169, type: !374, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1350)
!1350 = !{!1347}
!1351 = !DILocation(line: 1267, column: 5, scope: !1348, inlinedAt: !1352)
!1352 = !DILocation(line: 82, column: 41, scope: !1341, inlinedAt: !1345)
!1353 = !DILocalVariable(name: "self", arg: 1, scope: !1354, file: !369, line: 1267, type: !9)
!1354 = !DILexicalBlockFile(scope: !1355, file: !369, discriminator: 0)
!1355 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !372, file: !371, line: 106, type: !383, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1356)
!1356 = !{!1353}
!1357 = !DILocation(line: 1267, column: 5, scope: !1354, inlinedAt: !1358)
!1358 = !DILocation(line: 2170, column: 18, scope: !1349, inlinedAt: !1352)
!1359 = !DILocation(line: 120, column: 18, scope: !1328, inlinedAt: !1332)
!1360 = !DILocation(line: 129, column: 9, scope: !1229, inlinedAt: !1232)
!1361 = !DILocation(line: 1234, column: 16, scope: !1225)
!1362 = !DILocation(line: 1234, column: 13, scope: !1225)
!1363 = !DILocation(line: 450, column: 41, scope: !1287, inlinedAt: !1293)
!1364 = !DILocalVariable(name: "ptr", arg: 1, scope: !1365, file: !393, line: 197, type: !276)
!1365 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !454, retainedNodes: !1366)
!1366 = !{!1364}
!1367 = !DILocation(line: 197, column: 39, scope: !1365, inlinedAt: !1368)
!1368 = !DILocation(line: 450, column: 18, scope: !1287, inlinedAt: !1293)
!1369 = !DILocalVariable(name: "ptr", arg: 1, scope: !1370, file: !393, line: 200, type: !276)
!1370 = !DILexicalBlockFile(scope: !1371, file: !393, discriminator: 0)
!1371 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2a55a9f08c28e160E", scope: !461, file: !358, line: 2507, type: !463, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1372)
!1372 = !{!1369}
!1373 = !DILocation(line: 200, column: 13, scope: !1370, inlinedAt: !1374)
!1374 = !DILocation(line: 2519, column: 13, scope: !1375, inlinedAt: !1368)
!1375 = !DILexicalBlockFile(scope: !1365, file: !358, discriminator: 0)
!1376 = !DILocalVariable(name: "self", arg: 1, scope: !1377, file: !441, line: 34, type: !276)
!1377 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1378)
!1378 = !{!1376}
!1379 = !DILocation(line: 34, column: 26, scope: !1377, inlinedAt: !1380)
!1380 = !DILocation(line: 200, column: 138, scope: !1370, inlinedAt: !1374)
!1381 = !DILocation(line: 201, column: 13, scope: !1365, inlinedAt: !1368)
!1382 = !DILocation(line: 326, column: 9, scope: !1234, inlinedAt: !1237)
!1383 = !DILocalVariable(name: "ptr", arg: 1, scope: !1384, file: !983, line: 88, type: !276)
!1384 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h686569e2b930e857E", scope: !1241, file: !983, line: 88, type: !1385, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !1387, retainedNodes: !1388)
!1385 = !DISubroutineType(types: !1386)
!1386 = !{!1241, !276}
!1387 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h686569e2b930e857E", scope: !1241, file: !983, line: 88, type: !1385, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !302)
!1388 = !{!1383}
!1389 = !DILocation(line: 88, column: 39, scope: !1384, inlinedAt: !1390)
!1390 = !DILocation(line: 142, column: 18, scope: !1238, inlinedAt: !1251)
!1391 = !DILocalVariable(name: "ptr", arg: 1, scope: !1392, file: !393, line: 197, type: !276)
!1392 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !454, retainedNodes: !1393)
!1393 = !{!1391}
!1394 = !DILocation(line: 197, column: 39, scope: !1392, inlinedAt: !1395)
!1395 = !DILocation(line: 90, column: 36, scope: !1384, inlinedAt: !1390)
!1396 = !DILocalVariable(name: "ptr", arg: 1, scope: !1397, file: !393, line: 200, type: !276)
!1397 = !DILexicalBlockFile(scope: !1398, file: !393, discriminator: 0)
!1398 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2a55a9f08c28e160E", scope: !461, file: !358, line: 2507, type: !463, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1399)
!1399 = !{!1396}
!1400 = !DILocation(line: 200, column: 13, scope: !1397, inlinedAt: !1401)
!1401 = !DILocation(line: 2519, column: 13, scope: !1402, inlinedAt: !1395)
!1402 = !DILexicalBlockFile(scope: !1392, file: !358, discriminator: 0)
!1403 = !DILocalVariable(name: "self", arg: 1, scope: !1404, file: !441, line: 34, type: !276)
!1404 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1405)
!1405 = !{!1403}
!1406 = !DILocation(line: 34, column: 26, scope: !1404, inlinedAt: !1407)
!1407 = !DILocation(line: 200, column: 138, scope: !1397, inlinedAt: !1401)
!1408 = !DILocation(line: 201, column: 13, scope: !1392, inlinedAt: !1395)
!1409 = !DILocation(line: 326, column: 9, scope: !1269, inlinedAt: !1272)
!1410 = !DILocalVariable(name: "ptr", arg: 1, scope: !1411, file: !393, line: 197, type: !276)
!1411 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hce61eeed3d8f1e75E", scope: !394, file: !393, line: 197, type: !452, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, declaration: !454, retainedNodes: !1412)
!1412 = !{!1410}
!1413 = !DILocation(line: 197, column: 39, scope: !1411, inlinedAt: !1414)
!1414 = !DILocation(line: 799, column: 18, scope: !1253, inlinedAt: !1259)
!1415 = !DILocalVariable(name: "ptr", arg: 1, scope: !1416, file: !393, line: 200, type: !276)
!1416 = !DILexicalBlockFile(scope: !1417, file: !393, discriminator: 0)
!1417 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h2a55a9f08c28e160E", scope: !461, file: !358, line: 2507, type: !463, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1418)
!1418 = !{!1415}
!1419 = !DILocation(line: 200, column: 13, scope: !1416, inlinedAt: !1420)
!1420 = !DILocation(line: 2519, column: 13, scope: !1421, inlinedAt: !1414)
!1421 = !DILexicalBlockFile(scope: !1411, file: !358, discriminator: 0)
!1422 = !DILocalVariable(name: "self", arg: 1, scope: !1423, file: !441, line: 34, type: !276)
!1423 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hc4b305c80d5e0606E", scope: !471, file: !441, line: 34, type: !472, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !302, retainedNodes: !1424)
!1424 = !{!1422}
!1425 = !DILocation(line: 34, column: 26, scope: !1423, inlinedAt: !1426)
!1426 = !DILocation(line: 200, column: 138, scope: !1416, inlinedAt: !1420)
!1427 = !DILocation(line: 201, column: 13, scope: !1411, inlinedAt: !1414)
!1428 = !DILocation(line: 1235, column: 17, scope: !1225)
!1429 = !DILocation(line: 1238, column: 6, scope: !1215)
!1430 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b28_body_present_writer_after_free4main17hf63935931ab28ff7E", scope: !1432, file: !1431, line: 2, type: !21, scopeLine: 2, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1433)
!1431 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "5b2535e2897aee69b2044321b0b16228")
!1432 = !DINamespace(name: "b28_body_present_writer_after_free", scope: null)
!1433 = !{!1434}
!1434 = !DILocalVariable(name: "p", scope: !1435, file: !1431, line: 2, type: !963, align: 8)
!1435 = distinct !DILexicalBlock(scope: !1430, file: !1431, line: 2, column: 12)
!1436 = !DILocation(line: 2, column: 41, scope: !1430)
!1437 = !DILocation(line: 2, column: 32, scope: !1430)
!1438 = !DILocalVariable(name: "x", arg: 1, scope: !1439, file: !958, line: 215, type: !206)
!1439 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h2ff8277df4dd653bE", scope: !1440, file: !958, line: 215, type: !1441, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !966, retainedNodes: !1443)
!1440 = !DINamespace(name: "{impl#0}", scope: !960)
!1441 = !DISubroutineType(types: !1442)
!1442 = !{!205, !206}
!1443 = !{!1438}
!1444 = !DILocation(line: 215, column: 16, scope: !1439, inlinedAt: !1445)
!1445 = distinct !DILocation(line: 2, column: 32, scope: !1430)
!1446 = !DILocation(line: 217, column: 9, scope: !1439, inlinedAt: !1445)
!1447 = !DILocation(line: 215, column: 5, scope: !1439, inlinedAt: !1445)
!1448 = !DILocation(line: 217, column: 18, scope: !1439, inlinedAt: !1445)
!1449 = !DILocation(line: 2, column: 18, scope: !1430)
!1450 = !DILocation(line: 2, column: 16, scope: !1435)
!1451 = !DILocation(line: 2, column: 66, scope: !1435)
!1452 = !DILocation(line: 2, column: 61, scope: !1435)
!1453 = !DILocalVariable(name: "self", arg: 1, scope: !1454, file: !441, line: 58, type: !963)
!1454 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2e598bc968c62ed0E", scope: !471, file: !441, line: 58, type: !1455, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1247, retainedNodes: !1457)
!1455 = !DISubroutineType(types: !1456)
!1456 = !{!276, !963}
!1457 = !{!1453}
!1458 = !DILocation(line: 58, column: 26, scope: !1454, inlinedAt: !1459)
!1459 = distinct !DILocation(line: 2, column: 110, scope: !1435)
!1460 = !DILocation(line: 2, column: 85, scope: !1435)
!1461 = !DILocation(line: 2, column: 130, scope: !1430)
