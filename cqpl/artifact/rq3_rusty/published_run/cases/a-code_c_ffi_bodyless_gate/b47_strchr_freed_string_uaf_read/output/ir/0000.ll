; ModuleID = '/tmp/project/target/debug/deps/b47_strchr_freed_string_uaf_read-2cf8d07bd25c461f.ll'
source_filename = "2joti202hsth28ql"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 4]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hda0e1918597f873fE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5be29d742328e24aE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h2d9755daee5626f9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h2d9755daee5626f9E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17heef75b06ed92b742E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17h01eec2d2d56b6fdbE(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hd0e3c4e7dab12bd7E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h2d9755daee5626f9E"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17heef75b06ed92b742E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hb8e5ea250fd10baeE"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h2869670df2dc4e07E(ptr align 1 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !210, metadata !DIExpression()), !dbg !213
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$4$u5d$$GT$$GT$17he6c31e01c9a596faE"(ptr align 8 %_x), !dbg !214
  ret void, !dbg !215
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5be29d742328e24aE"(ptr %_1) unnamed_addr #2 !dbg !216 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !226, metadata !DIExpression()), !dbg !230
  %0 = load ptr, ptr %_1, align 8, !dbg !230, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb76e6a7761632c1aE(ptr %0), !dbg !230
  ret i32 %_0, !dbg !230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h01eec2d2d56b6fdbE(ptr %_1) unnamed_addr #2 !dbg !231 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !233, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !234, metadata !DIExpression()), !dbg !237
  call void %_1(), !dbg !237
  ret void, !dbg !237
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb76e6a7761632c1aE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !238 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !242, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !243, metadata !DIExpression()), !dbg !244
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h2d9755daee5626f9E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !244

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !244, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !244
  %4 = load i32, ptr %3, align 8, !dbg !244, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !244
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !244
  resume { ptr, i32 } %6, !dbg !244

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
  ret i32 %_0, !dbg !244
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$4$u5d$$GT$$GT$17he6c31e01c9a596faE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !245 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !252
  %_6 = load ptr, ptr %_1, align 8, !dbg !252, !noundef !23
  br label %bb3, !dbg !252

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf56cae9425986d55E"(ptr align 8 %_1), !dbg !252
  ret void, !dbg !252

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf56cae9425986d55E"(ptr align 8 %_1) #12
          to label %bb1 unwind label %terminate, !dbg !252

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #13, !dbg !252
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hda0e1918597f873fE"(ptr align 8 %_1) unnamed_addr #2 !dbg !253 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !257, metadata !DIExpression()), !dbg !260
  ret void, !dbg !260
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17h4d8d0c0957f854f0E(ptr %dummy) unnamed_addr #2 !dbg !261 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !267, metadata !DIExpression()), !dbg !270
  store ptr %dummy, ptr %0, align 8, !dbg !271
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !271, !srcloc !131
  %_0 = load ptr, ptr %0, align 8, !dbg !271, !noundef !23
  ret ptr %_0, !dbg !272
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hb8e5ea250fd10baeE"() unnamed_addr #2 !dbg !273 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !278, metadata !DIExpression()), !dbg !280
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !279, metadata !DIExpression()), !dbg !280
  ret i8 0, !dbg !281
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h0534316d45daf149E(i64 %size, i64 %align) unnamed_addr #2 !dbg !282 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !316
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !342, metadata !DIExpression()), !dbg !316
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !316
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !290, metadata !DIExpression()), !dbg !345
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !346, metadata !DIExpression()), !dbg !354
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !316
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !291, metadata !DIExpression()), !dbg !356
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !353, metadata !DIExpression()), !dbg !357
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !358, metadata !DIExpression()), !dbg !365
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !367, metadata !DIExpression()), !dbg !376
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !379, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !392, metadata !DIExpression()), !dbg !399
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !292, metadata !DIExpression()), !dbg !401
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !343, metadata !DIExpression()), !dbg !402
  call void @llvm.dbg.declare(metadata ptr %self, metadata !403, metadata !DIExpression()), !dbg !413
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !422
  store i64 %size, ptr %0, align 8, !dbg !422
  store i64 %align, ptr %layout, align 8, !dbg !422
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !423
  %2 = load i64, ptr %1, align 8, !dbg !423, !range !424, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !423
  %4 = load i64, ptr %3, align 8, !dbg !423, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h93767fb46832986dE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !423
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !423
  %6 = load ptr, ptr %_4, align 8, !dbg !425, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !425
  %8 = icmp eq i64 %7, 0, !dbg !425
  %_5 = select i1 %8, i64 1, i64 0, !dbg !425
  %9 = icmp eq i64 %_5, 0, !dbg !426
  br i1 %9, label %bb3, label %bb1, !dbg !426

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !427
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !427, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !427
  %ptr.1 = load i64, ptr %11, align 8, !dbg !427, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !427
  store ptr %ptr.0, ptr %12, align 8, !dbg !427
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !427
  store i64 %ptr.1, ptr %13, align 8, !dbg !427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !303, metadata !DIExpression()), !dbg !428
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !420, metadata !DIExpression()), !dbg !429
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !430, metadata !DIExpression()), !dbg !436
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !438, metadata !DIExpression()), !dbg !448
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !450
  store ptr %ptr.0, ptr %14, align 8, !dbg !450
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !450
  store i64 %ptr.1, ptr %15, align 8, !dbg !450
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !451, metadata !DIExpression()), !dbg !459
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !461
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !462, metadata !DIExpression()), !dbg !468
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !470, metadata !DIExpression()), !dbg !478
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !481, metadata !DIExpression()), !dbg !487
  store ptr %ptr.0, ptr %self, align 8, !dbg !489
  %_16 = load ptr, ptr %self, align 8, !dbg !490, !noundef !23
  ret ptr %_16, !dbg !491

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !492
  %17 = load i64, ptr %16, align 8, !dbg !492, !range !424, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !492
  %19 = load i64, ptr %18, align 8, !dbg !492, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #14, !dbg !492
  unreachable, !dbg !492

bb2:                                              ; No predecessors!
  unreachable, !dbg !425
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h93767fb46832986dE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !493 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !507, metadata !DIExpression()), !dbg !529
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !530
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !537, metadata !DIExpression()), !dbg !530
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !539
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !545, metadata !DIExpression()), !dbg !539
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !547
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !556, metadata !DIExpression()), !dbg !547
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !558
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !563, metadata !DIExpression()), !dbg !558
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !571, metadata !DIExpression()), !dbg !609
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !611, metadata !DIExpression()), !dbg !639
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !641, metadata !DIExpression()), !dbg !663
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !659, metadata !DIExpression()), !dbg !665
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !666, metadata !DIExpression()), !dbg !675
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !675
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !677
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !675
  store i64 %layout.0, ptr %1, align 8, !dbg !675
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !675
  store i64 %layout.1, ptr %2, align 8, !dbg !675
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !499, metadata !DIExpression()), !dbg !678
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !675
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !679, metadata !DIExpression()), !dbg !687
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !675
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !689, metadata !DIExpression()), !dbg !695
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !675
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !697, metadata !DIExpression()), !dbg !701
  %3 = zext i1 %zeroed to i8, !dbg !675
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !675
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !500, metadata !DIExpression()), !dbg !703
  call void @llvm.dbg.declare(metadata ptr %data, metadata !536, metadata !DIExpression()), !dbg !704
  call void @llvm.dbg.declare(metadata ptr %data, metadata !705, metadata !DIExpression()), !dbg !708
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !503, metadata !DIExpression()), !dbg !710
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !636, metadata !DIExpression()), !dbg !711
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !606, metadata !DIExpression()), !dbg !712
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !713
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !501, metadata !DIExpression()), !dbg !714
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !715, metadata !DIExpression()), !dbg !719
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !721, metadata !DIExpression()), !dbg !725
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !727, metadata !DIExpression()), !dbg !731
  %4 = icmp eq i64 %layout.1, 0, !dbg !733
  br i1 %4, label %bb2, label %bb1, !dbg !733

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !734
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !735, metadata !DIExpression()), !dbg !741
  store i64 %layout.0, ptr %_18, align 8, !dbg !743
  %_19 = load i64, ptr %_18, align 8, !dbg !743, !range !424, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !743
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !743
  %_22 = and i1 %_20, %_21, !dbg !743
  call void @llvm.assume(i1 %_22), !dbg !743
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !743
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !744, metadata !DIExpression()), !dbg !749
  %ptr = inttoptr i64 %_19 to ptr, !dbg !751
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !751
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !752, metadata !DIExpression()), !dbg !755
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !757, metadata !DIExpression()), !dbg !761
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !764, metadata !DIExpression()), !dbg !767
  store ptr %ptr, ptr %data, align 8, !dbg !769
  %_27 = load ptr, ptr %data, align 8, !dbg !770, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !770
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !544, metadata !DIExpression()), !dbg !771
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !772, metadata !DIExpression()), !dbg !779
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !781
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !555, metadata !DIExpression()), !dbg !782
  store ptr %_27, ptr %_30, align 8, !dbg !783
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !783
  store i64 0, ptr %5, align 8, !dbg !783
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !784
  %7 = load ptr, ptr %6, align 8, !dbg !784, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !784
  %9 = load i64, ptr %8, align 8, !dbg !784, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !784
  store ptr %7, ptr %10, align 8, !dbg !784
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !784
  store i64 %9, ptr %11, align 8, !dbg !784
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !784
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !784, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !784
  %ptr.1 = load i64, ptr %13, align 8, !dbg !784, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !784
  store ptr %ptr.0, ptr %14, align 8, !dbg !784
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !784
  store i64 %ptr.1, ptr %15, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !785, metadata !DIExpression()), !dbg !791
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !793, metadata !DIExpression()), !dbg !799
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !802, metadata !DIExpression()), !dbg !807
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !809
  store ptr %ptr.0, ptr %16, align 8, !dbg !809
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !809
  store i64 %ptr.1, ptr %17, align 8, !dbg !809
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !810
  %19 = load ptr, ptr %18, align 8, !dbg !810, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !810
  %21 = load i64, ptr %20, align 8, !dbg !810, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !810
  store ptr %19, ptr %22, align 8, !dbg !810
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !810
  store i64 %21, ptr %23, align 8, !dbg !810
  br label %bb10, !dbg !811

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !812

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !813
  %25 = load ptr, ptr %24, align 8, !dbg !813, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !813
  %27 = load i64, ptr %26, align 8, !dbg !813
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !813
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !813
  ret { ptr, i64 } %29, !dbg !813

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !569, metadata !DIExpression()), !dbg !815
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !816, metadata !DIExpression()), !dbg !819
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !821, metadata !DIExpression()), !dbg !824
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !569, metadata !DIExpression()), !dbg !815
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !816, metadata !DIExpression()), !dbg !819
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !814
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !821, metadata !DIExpression()), !dbg !824
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !826, metadata !DIExpression()), !dbg !829
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !831
  store i8 %30, ptr %0, align 1, !dbg !831
  %_40 = load i8, ptr %0, align 1, !dbg !831, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !832
  %_45 = load i64, ptr %_44, align 8, !dbg !832, !range !424, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !832
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !832
  %_48 = and i1 %_46, %_47, !dbg !832
  call void @llvm.assume(i1 %_48), !dbg !832
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #15, !dbg !833
  store ptr %31, ptr %raw_ptr, align 8, !dbg !833
  br label %bb5, !dbg !834

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !835
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !836, metadata !DIExpression()), !dbg !839
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !835
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !841, metadata !DIExpression()), !dbg !844
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !835
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !846, metadata !DIExpression()), !dbg !849
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !835
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !836, metadata !DIExpression()), !dbg !839
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !835
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !841, metadata !DIExpression()), !dbg !844
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !835
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !846, metadata !DIExpression()), !dbg !849
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !851, metadata !DIExpression()), !dbg !854
  store i64 %layout.0, ptr %_35, align 8, !dbg !856
  %_36 = load i64, ptr %_35, align 8, !dbg !856, !range !424, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !856
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !856
  %_39 = and i1 %_37, %_38, !dbg !856
  call void @llvm.assume(i1 %_39), !dbg !856
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #15, !dbg !857
  store ptr %32, ptr %raw_ptr, align 8, !dbg !857
  br label %bb5, !dbg !834

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !858, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !858
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !859, metadata !DIExpression()), !dbg !865
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !866, metadata !DIExpression()), !dbg !869
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !871, metadata !DIExpression()), !dbg !875
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !877, metadata !DIExpression()), !dbg !882
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !884, metadata !DIExpression()), !dbg !887
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !889, metadata !DIExpression()), !dbg !892
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !894, metadata !DIExpression()), !dbg !898
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !901, metadata !DIExpression()), !dbg !904
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !906
  %_50 = icmp eq i64 %_52, 0, !dbg !907
  %_49 = xor i1 %_50, true, !dbg !908
  br i1 %_49, label %bb14, label %bb15, !dbg !908

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !909
  br label %bb16, !dbg !910

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !911
  %33 = load ptr, ptr %_51, align 8, !dbg !912, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !912
  br label %bb16, !dbg !910

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !913, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !913
  %36 = icmp eq i64 %35, 0, !dbg !913
  %_56 = select i1 %36, i64 0, i64 1, !dbg !913
  %37 = icmp eq i64 %_56, 0, !dbg !914
  br i1 %37, label %bb17, label %bb18, !dbg !914

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !915
  br label %bb19, !dbg !916

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !917, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !917
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !607, metadata !DIExpression()), !dbg !918
  store ptr %v, ptr %self6, align 8, !dbg !919
  br label %bb19, !dbg !920

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !921, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !921
  %40 = icmp eq i64 %39, 0, !dbg !921
  %_58 = select i1 %40, i64 1, i64 0, !dbg !921
  %41 = icmp eq i64 %_58, 0, !dbg !922
  br i1 %41, label %bb21, label %bb20, !dbg !922

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !923, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !923
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !637, metadata !DIExpression()), !dbg !924
  store ptr %v24, ptr %_8, align 8, !dbg !925
  br label %bb6, !dbg !926

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !927
  br label %bb6, !dbg !928

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !640, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !640
  %44 = icmp eq i64 %43, 0, !dbg !640
  %_12 = select i1 %44, i64 1, i64 0, !dbg !640
  %45 = icmp eq i64 %_12, 0, !dbg !640
  br i1 %45, label %bb7, label %bb9, !dbg !640

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !640, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !640
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !505, metadata !DIExpression()), !dbg !929
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !527, metadata !DIExpression()), !dbg !930
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !718, metadata !DIExpression()), !dbg !931
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !932, metadata !DIExpression()), !dbg !935
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !937
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !724, metadata !DIExpression()), !dbg !938
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !939, metadata !DIExpression()), !dbg !942
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !944
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !730, metadata !DIExpression()), !dbg !945
  store ptr %ptr26, ptr %_65, align 8, !dbg !946
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !946
  store i64 %layout.1, ptr %46, align 8, !dbg !946
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !947
  %48 = load ptr, ptr %47, align 8, !dbg !947, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !947
  %50 = load i64, ptr %49, align 8, !dbg !947, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !947
  store ptr %48, ptr %51, align 8, !dbg !947
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !947
  store i64 %50, ptr %52, align 8, !dbg !947
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !947
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !947, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !947
  %ptr.131 = load i64, ptr %54, align 8, !dbg !947, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !947
  store ptr %ptr.030, ptr %55, align 8, !dbg !947
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !947
  store i64 %ptr.131, ptr %56, align 8, !dbg !947
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !948, metadata !DIExpression()), !dbg !951
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !953, metadata !DIExpression()), !dbg !957
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !960, metadata !DIExpression()), !dbg !963
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !965
  store ptr %ptr.030, ptr %57, align 8, !dbg !965
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !965
  store i64 %ptr.131, ptr %58, align 8, !dbg !965
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !966
  %60 = load ptr, ptr %59, align 8, !dbg !966, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !966
  %62 = load i64, ptr %61, align 8, !dbg !966, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !966
  store ptr %60, ptr %63, align 8, !dbg !966
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !966
  store i64 %62, ptr %64, align 8, !dbg !966
  br label %bb10, !dbg !967

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !968
  br label %bb10, !dbg !813

bb8:                                              ; No predecessors!
  unreachable, !dbg !640
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17he11f8b826930d7c8E"(ptr %raw) unnamed_addr #2 !dbg !969 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !980, metadata !DIExpression()), !dbg !989
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !989
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !977, metadata !DIExpression()), !dbg !991
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !986, metadata !DIExpression()), !dbg !992
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !993, metadata !DIExpression()), !dbg !1011
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1013, metadata !DIExpression()), !dbg !1019
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1021, metadata !DIExpression()), !dbg !1027
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1030, metadata !DIExpression()), !dbg !1035
  store ptr %raw, ptr %_3, align 8, !dbg !1037
  %0 = load ptr, ptr %_3, align 8, !dbg !1038, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1038
  %1 = load ptr, ptr %_2, align 8, !dbg !1039, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1039
  %2 = load ptr, ptr %_0, align 8, !dbg !1040, !nonnull !23, !align !1041, !noundef !23
  ret ptr %2, !dbg !1040
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1a633042ce2ba591E"(ptr align 1 %b) unnamed_addr #2 !dbg !1042 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::marker::PhantomData<[u8; 4]>", align 1
  %self.dbg.spill = alloca %"core::marker::PhantomData<[u8; 4]>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1046, metadata !DIExpression()), !dbg !1047
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1048, metadata !DIExpression()), !dbg !1060
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1062, metadata !DIExpression()), !dbg !1073
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1075, metadata !DIExpression()), !dbg !1084
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1086, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1094, metadata !DIExpression()), !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1059, metadata !DIExpression()), !dbg !1107
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1071, metadata !DIExpression()), !dbg !1108
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1109, metadata !DIExpression()), !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1119, metadata !DIExpression()), !dbg !1125
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1057, metadata !DIExpression()), !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1128, metadata !DIExpression()), !dbg !1134
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1143, metadata !DIExpression()), !dbg !1146
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1148, metadata !DIExpression()), !dbg !1154
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1057, metadata !DIExpression()), !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1143, metadata !DIExpression()), !dbg !1146
  store ptr %b, ptr %self, align 8, !dbg !1156
  %self1 = load ptr, ptr %self, align 8, !dbg !1106, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1106
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1119, metadata !DIExpression()), !dbg !1125
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1157, metadata !DIExpression()), !dbg !1160
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1162
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1141, metadata !DIExpression()), !dbg !1163
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1164, metadata !DIExpression()), !dbg !1170
  store ptr %self1, ptr %leaked, align 8, !dbg !1172
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1173, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1174
  %_0 = load ptr, ptr %_2, align 8, !dbg !1061, !noundef !23
  ret ptr %_0, !dbg !1175
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2a35fb8ae39554e6E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1176 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1180, metadata !DIExpression()), !dbg !1183
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1184
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1185, metadata !DIExpression()), !dbg !1188
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1182, metadata !DIExpression()), !dbg !1190
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1191, metadata !DIExpression()), !dbg !1194
  %2 = icmp eq i64 %layout.1, 0, !dbg !1196
  br i1 %2, label %bb2, label %bb1, !dbg !1196

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1197

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1198
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1199, metadata !DIExpression()), !dbg !1205
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1204, metadata !DIExpression()), !dbg !1208
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1209, metadata !DIExpression()), !dbg !1212
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1214, metadata !DIExpression()), !dbg !1217
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1204, metadata !DIExpression()), !dbg !1208
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1209, metadata !DIExpression()), !dbg !1212
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1214, metadata !DIExpression()), !dbg !1217
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1219, metadata !DIExpression()), !dbg !1222
  store i64 %layout.0, ptr %_8, align 8, !dbg !1224
  %_9 = load i64, ptr %_8, align 8, !dbg !1224, !range !424, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1224
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1224
  %_12 = and i1 %_10, %_11, !dbg !1224
  call void @llvm.assume(i1 %_12), !dbg !1224
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #15, !dbg !1225
  br label %bb3, !dbg !1197

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1226
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf56cae9425986d55E"(ptr align 8 %self) unnamed_addr #2 !dbg !1227 {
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
  %ptr.dbg.spill = alloca %"core::marker::PhantomData<[u8; 4]>", align 1
  %unique.dbg.spill = alloca %"core::marker::PhantomData<u8>", align 1
  %self.dbg.spill2 = alloca %"core::marker::PhantomData<u8>", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  %unique = alloca ptr, align 8
  %self1 = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %layout = alloca { i64, i64 }, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1233, metadata !DIExpression()), !dbg !1238
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1236, metadata !DIExpression()), !dbg !1239
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1240, metadata !DIExpression()), !dbg !1243
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1245, metadata !DIExpression()), !dbg !1248
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1264, metadata !DIExpression()), !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1272, metadata !DIExpression()), !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1280, metadata !DIExpression()), !dbg !1283
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1272, metadata !DIExpression()), !dbg !1278
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1264, metadata !DIExpression()), !dbg !1270
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1234, metadata !DIExpression()), !dbg !1285
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1286, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1262, metadata !DIExpression()), !dbg !1291
  %ptr = load ptr, ptr %self, align 8, !dbg !1292, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1292
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1234, metadata !DIExpression()), !dbg !1285
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1286, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1293, metadata !DIExpression()), !dbg !1296
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1262, metadata !DIExpression()), !dbg !1291
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1298, metadata !DIExpression()), !dbg !1304
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1306, metadata !DIExpression()), !dbg !1309
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1311
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1312, metadata !DIExpression()), !dbg !1321
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1323, metadata !DIExpression()), !dbg !1328
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1330, metadata !DIExpression()), !dbg !1333
  store i64 4, ptr %1, align 8, !dbg !1335
  %_10 = load i64, ptr %1, align 8, !dbg !1335, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1336
  %_11 = load i64, ptr %0, align 8, !dbg !1336, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1337
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1318, metadata !DIExpression()), !dbg !1338
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1339, metadata !DIExpression()), !dbg !1343
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1337
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1320, metadata !DIExpression()), !dbg !1345
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1342, metadata !DIExpression()), !dbg !1346
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1347, metadata !DIExpression()), !dbg !1350
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1352, metadata !DIExpression()), !dbg !1356
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1359, metadata !DIExpression()), !dbg !1363
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1365, metadata !DIExpression()), !dbg !1369
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1371
  store i64 %_10, ptr %2, align 8, !dbg !1371
  store i64 %_11, ptr %layout, align 8, !dbg !1371
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1372
  %_5 = load i64, ptr %3, align 8, !dbg !1372, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1373
  br i1 %4, label %bb3, label %bb1, !dbg !1373

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1374

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1375
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1376, metadata !DIExpression()), !dbg !1379
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1381, metadata !DIExpression()), !dbg !1385
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1388, metadata !DIExpression()), !dbg !1391
  store ptr %ptr, ptr %self1, align 8, !dbg !1393
  %_22 = load ptr, ptr %self1, align 8, !dbg !1394, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1394
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1395, metadata !DIExpression()), !dbg !1401
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1403, metadata !DIExpression()), !dbg !1406
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1408, metadata !DIExpression()), !dbg !1412
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1415, metadata !DIExpression()), !dbg !1418
  store ptr %_22, ptr %unique, align 8, !dbg !1420
  %_27 = load ptr, ptr %unique, align 8, !dbg !1421, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1422, metadata !DIExpression()), !dbg !1425
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1427, metadata !DIExpression()), !dbg !1431
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1434, metadata !DIExpression()), !dbg !1437
  store ptr %_27, ptr %_8, align 8, !dbg !1439
  %5 = load ptr, ptr %_8, align 8, !dbg !1440, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1440
  %7 = load i64, ptr %6, align 8, !dbg !1440, !range !424, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1440
  %9 = load i64, ptr %8, align 8, !dbg !1440, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2a35fb8ae39554e6E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1440
  br label %bb4, !dbg !1374

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1441
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN32b47_strchr_freed_string_uaf_read4main17h3628b4e9cd35c481E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1442 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i32, align 4
  %x.i = alloca [4 x i8], align 1
  %self.dbg.spill.i1 = alloca ptr, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %string.dbg.spill = alloca ptr, align 8
  %_3 = alloca [4 x i8], align 1
  %2 = getelementptr inbounds [4 x i8], ptr %_3, i64 0, i64 0, !dbg !1448
  store i8 65, ptr %2, align 1, !dbg !1448
  %3 = getelementptr inbounds [4 x i8], ptr %_3, i64 0, i64 1, !dbg !1448
  store i8 66, ptr %3, align 1, !dbg !1448
  %4 = getelementptr inbounds [4 x i8], ptr %_3, i64 0, i64 2, !dbg !1448
  store i8 67, ptr %4, align 1, !dbg !1448
  %5 = getelementptr inbounds [4 x i8], ptr %_3, i64 0, i64 3, !dbg !1448
  store i8 0, ptr %5, align 1, !dbg !1448
  %6 = load i32, ptr %_3, align 1, !dbg !1449
  store i32 %6, ptr %1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 4 %1, i64 4, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1450, metadata !DIExpression()), !dbg !1456
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h0534316d45daf149E(i64 4, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hae28e2d4ef9d2cdfE.exit" unwind label %cleanup.i, !dbg !1458

cleanup.i:                                        ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !1459, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1459
  %13 = load i32, ptr %12, align 8, !dbg !1459, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !1459
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !1459
  resume { ptr, i32 } %15, !dbg !1459

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hae28e2d4ef9d2cdfE.exit": ; preds = %start
  %16 = load <4 x i8>, ptr %x.i, align 1, !dbg !1460
  store <4 x i8> %16, ptr %_4.i, align 1, !dbg !1460
  %string = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1a633042ce2ba591E"(ptr align 1 %_4.i), !dbg !1461
  store ptr %string, ptr %string.dbg.spill, align 8, !dbg !1461
  call void @llvm.dbg.declare(metadata ptr %string.dbg.spill, metadata !1446, metadata !DIExpression()), !dbg !1462
  %_5 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17he11f8b826930d7c8E"(ptr %string), !dbg !1463
  call void @_ZN4core3mem4drop17h2869670df2dc4e07E(ptr align 1 %_5), !dbg !1464
  store ptr %string, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1465, metadata !DIExpression()), !dbg !1470
  store ptr %string, ptr %self.dbg.spill.i1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !1472, metadata !DIExpression()), !dbg !1479
  %_8 = call ptr @strchr(ptr %string, i32 66), !dbg !1481
  %_7 = call ptr @_ZN4core4hint9black_box17h4d8d0c0957f854f0E(ptr %_8), !dbg !1482
  ret void, !dbg !1483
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

; Function Attrs: nonlazybind uwtable
declare ptr @strchr(ptr, i32) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #11 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hd0e3c4e7dab12bd7E(ptr @_ZN32b47_strchr_freed_string_uaf_read4main17h3628b4e9cd35c481E, i64 %3, ptr %1, i8 0)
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
attributes #11 = { nonlazybind "target-cpu"="x86-64" }
attributes #12 = { noinline }
attributes #13 = { noinline noreturn nounwind }
attributes #14 = { noreturn }
attributes #15 = { nounwind }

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
!31 = !DIFile(filename: "src/main.rs/@/2joti202hsth28ql", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17heef75b06ed92b742E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hccdf8df9ed5d5f43E", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 311451}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hd0e3c4e7dab12bd7E", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h2d9755daee5626f9E", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h9aefc0080c31d9b2E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h9aefc0080c31d9b2E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h2358f1a42e9d1ab3E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h2358f1a42e9d1ab3E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h2869670df2dc4e07E", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
!201 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!202 = !DINamespace(name: "mem", scope: !36)
!203 = !DISubroutineType(types: !204)
!204 = !{null, !205}
!205 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 4], alloc::alloc::Global>", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !140, size: 32, align: 8, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 4, lowerBound: 0)
!209 = !{!210}
!210 = !DILocalVariable(name: "_x", arg: 1, scope: !200, file: !201, line: 987, type: !205)
!211 = !{!212}
!212 = !DITemplateTypeParameter(name: "T", type: !205)
!213 = !DILocation(line: 987, column: 16, scope: !200)
!214 = !DILocation(line: 987, column: 24, scope: !200)
!215 = !DILocation(line: 987, column: 25, scope: !200)
!216 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5be29d742328e24aE", scope: !218, file: !217, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !224)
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
!231 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h01eec2d2d56b6fdbE", scope: !218, file: !217, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !232)
!232 = !{!233, !234}
!233 = !DILocalVariable(arg: 1, scope: !231, file: !217, line: 250, type: !20)
!234 = !DILocalVariable(arg: 2, scope: !231, file: !217, line: 250, type: !7)
!235 = !{!236, !229}
!236 = !DITemplateTypeParameter(name: "Self", type: !20)
!237 = !DILocation(line: 250, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb76e6a7761632c1aE", scope: !218, file: !217, line: 250, type: !239, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !241)
!239 = !DISubroutineType(types: !240)
!240 = !{!160, !14}
!241 = !{!242, !243}
!242 = !DILocalVariable(arg: 1, scope: !238, file: !217, line: 250, type: !14)
!243 = !DILocalVariable(arg: 2, scope: !238, file: !217, line: 250, type: !7)
!244 = !DILocation(line: 250, column: 5, scope: !238)
!245 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$4$u5d$$GT$$GT$17he6c31e01c9a596faE", scope: !35, file: !246, line: 497, type: !247, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !250)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 4], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!250 = !{!251}
!251 = !DILocalVariable(arg: 1, scope: !245, file: !246, line: 497, type: !249)
!252 = !DILocation(line: 497, column: 1, scope: !245)
!253 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hda0e1918597f873fE", scope: !35, file: !246, line: 497, type: !254, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !258, retainedNodes: !256)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !223}
!256 = !{!257}
!257 = !DILocalVariable(arg: 1, scope: !253, file: !246, line: 497, type: !223)
!258 = !{!259}
!259 = !DITemplateTypeParameter(name: "T", type: !14)
!260 = !DILocation(line: 497, column: 1, scope: !253)
!261 = distinct !DISubprogram(name: "black_box<*mut i8>", linkageName: "_ZN4core4hint9black_box17h4d8d0c0957f854f0E", scope: !120, file: !119, line: 292, type: !262, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !268, retainedNodes: !266)
!262 = !DISubroutineType(types: !263)
!263 = !{!264, !264}
!264 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !265, size: 64, align: 64, dwarfAddressSpace: 0)
!265 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!266 = !{!267}
!267 = !DILocalVariable(name: "dummy", arg: 1, scope: !261, file: !119, line: 292, type: !264)
!268 = !{!269}
!269 = !DITemplateTypeParameter(name: "T", type: !264)
!270 = !DILocation(line: 292, column: 27, scope: !261)
!271 = !DILocation(line: 293, column: 5, scope: !261)
!272 = !DILocation(line: 294, column: 2, scope: !261)
!273 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hb8e5ea250fd10baeE", scope: !274, file: !169, line: 2252, type: !275, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !277)
!274 = !DINamespace(name: "{impl#53}", scope: !171)
!275 = !DISubroutineType(types: !276)
!276 = !{!170, !7}
!277 = !{!278, !279}
!278 = !DILocalVariable(name: "self", scope: !273, file: !169, line: 2252, type: !7, align: 1)
!279 = !DILocalVariable(arg: 1, scope: !273, file: !169, line: 2252, type: !7)
!280 = !DILocation(line: 2252, column: 15, scope: !273)
!281 = !DILocation(line: 2254, column: 6, scope: !273)
!282 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h0534316d45daf149E", scope: !284, file: !283, line: 328, type: !286, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !289)
!283 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!284 = !DINamespace(name: "alloc", scope: !285)
!285 = !DINamespace(name: "alloc", scope: null)
!286 = !DISubroutineType(types: !287)
!287 = !{!288, !9, !9}
!288 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!289 = !{!290, !291, !292, !303}
!290 = !DILocalVariable(name: "size", arg: 1, scope: !282, file: !283, line: 328, type: !9)
!291 = !DILocalVariable(name: "align", arg: 2, scope: !282, file: !283, line: 328, type: !9)
!292 = !DILocalVariable(name: "layout", scope: !293, file: !283, line: 329, type: !294, align: 8)
!293 = distinct !DILexicalBlock(scope: !282, file: !283, line: 329, column: 5)
!294 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !295, file: !2, size: 128, align: 64, elements: !297, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!295 = !DINamespace(name: "layout", scope: !296)
!296 = !DINamespace(name: "alloc", scope: !36)
!297 = !{!298, !299}
!298 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !294, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !294, file: !2, baseType: !300, size: 64, align: 64)
!300 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !301, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!301 = !{!302}
!302 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !300, file: !2, baseType: !33, size: 64, align: 64)
!303 = !DILocalVariable(name: "ptr", scope: !304, file: !283, line: 331, type: !305, align: 8)
!304 = distinct !DILexicalBlock(scope: !293, file: !283, line: 331, column: 9)
!305 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !306, file: !2, size: 128, align: 64, elements: !307, templateParams: !314, identifier: "ea95251820f559e0bdd42ec243da4f79")
!306 = !DINamespace(name: "non_null", scope: !35)
!307 = !{!308}
!308 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !305, file: !2, baseType: !309, size: 128, align: 64)
!309 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !310, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!310 = !{!311, !313}
!311 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !309, file: !2, baseType: !312, size: 64, align: 64)
!312 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !309, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!314 = !{!315}
!315 = !DITemplateTypeParameter(name: "T", type: !140)
!316 = !DILocation(line: 240, column: 17, scope: !317, inlinedAt: !344)
!317 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17hdc3d65b339fcd7a3E", scope: !318, file: !283, line: 240, type: !319, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !341)
!318 = !DINamespace(name: "{impl#1}", scope: !284)
!319 = !DISubroutineType(types: !320)
!320 = !{!321, !339, !294}
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !322, file: !2, size: 128, align: 64, elements: !323, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!322 = !DINamespace(name: "result", scope: !36)
!323 = !{!324}
!324 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !321, file: !2, size: 128, align: 64, elements: !325, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !338)
!325 = !{!326, !334}
!326 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !324, file: !2, baseType: !327, size: 128, align: 64)
!327 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !321, file: !2, size: 128, align: 64, elements: !328, templateParams: !330, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!328 = !{!329}
!329 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !327, file: !2, baseType: !305, size: 128, align: 64)
!330 = !{!331, !332}
!331 = !DITemplateTypeParameter(name: "T", type: !305)
!332 = !DITemplateTypeParameter(name: "E", type: !333)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !296, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!334 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !324, file: !2, baseType: !335, size: 128, align: 64, extraData: i128 0)
!335 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !321, file: !2, size: 128, align: 64, elements: !336, templateParams: !330, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!336 = !{!337}
!337 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !335, file: !2, baseType: !333, align: 8)
!338 = !DIDerivedType(tag: DW_TAG_member, scope: !321, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!339 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !340, size: 64, align: 64, dwarfAddressSpace: 0)
!340 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !284, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!341 = !{!342, !343}
!342 = !DILocalVariable(name: "self", scope: !317, file: !283, line: 240, type: !339, align: 8)
!343 = !DILocalVariable(name: "layout", arg: 2, scope: !317, file: !283, line: 240, type: !294)
!344 = !DILocation(line: 330, column: 18, scope: !293)
!345 = !DILocation(line: 328, column: 27, scope: !282)
!346 = !DILocalVariable(name: "size", arg: 1, scope: !347, file: !348, line: 118, type: !9)
!347 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4432a9b8830e8f74E", scope: !294, file: !348, line: 118, type: !349, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !351, retainedNodes: !352)
!348 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!349 = !DISubroutineType(types: !350)
!350 = !{!294, !9, !9}
!351 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4432a9b8830e8f74E", scope: !294, file: !348, line: 118, type: !349, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!352 = !{!346, !353}
!353 = !DILocalVariable(name: "align", arg: 2, scope: !347, file: !348, line: 118, type: !9)
!354 = !DILocation(line: 118, column: 51, scope: !347, inlinedAt: !355)
!355 = !DILocation(line: 329, column: 27, scope: !282)
!356 = !DILocation(line: 328, column: 40, scope: !282)
!357 = !DILocation(line: 118, column: 64, scope: !347, inlinedAt: !355)
!358 = !DILocalVariable(name: "align", arg: 1, scope: !359, file: !360, line: 77, type: !9)
!359 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h8bfe0dca1872aa29E", scope: !300, file: !360, line: 77, type: !361, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !363, retainedNodes: !364)
!360 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!361 = !DISubroutineType(types: !362)
!362 = !{!300, !9}
!363 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h8bfe0dca1872aa29E", scope: !300, file: !360, line: 77, type: !361, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!364 = !{!358}
!365 = !DILocation(line: 77, column: 39, scope: !359, inlinedAt: !366)
!366 = !DILocation(line: 120, column: 40, scope: !347, inlinedAt: !355)
!367 = !DILocalVariable(name: "align", arg: 1, scope: !368, file: !360, line: 80, type: !9)
!368 = !DILexicalBlockFile(scope: !369, file: !360, discriminator: 0)
!369 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !371, file: !370, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !375)
!370 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!371 = !DINamespace(name: "new_unchecked", scope: !372)
!372 = !DINamespace(name: "{impl#0}", scope: !34)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !9}
!375 = !{!367}
!376 = !DILocation(line: 80, column: 13, scope: !368, inlinedAt: !377)
!377 = !DILocation(line: 2519, column: 13, scope: !378, inlinedAt: !366)
!378 = !DILexicalBlockFile(scope: !359, file: !370, discriminator: 0)
!379 = !DILocalVariable(name: "self", arg: 1, scope: !380, file: !381, line: 1267, type: !9)
!380 = !DILexicalBlockFile(scope: !382, file: !381, discriminator: 0)
!381 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!382 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !384, file: !383, line: 2169, type: !386, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !389)
!383 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!384 = !DINamespace(name: "{impl#11}", scope: !385)
!385 = !DINamespace(name: "num", scope: !36)
!386 = !DISubroutineType(types: !387)
!387 = !{!388, !9}
!388 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!389 = !{!379}
!390 = !DILocation(line: 1267, column: 5, scope: !380, inlinedAt: !391)
!391 = !DILocation(line: 82, column: 41, scope: !368, inlinedAt: !377)
!392 = !DILocalVariable(name: "self", arg: 1, scope: !393, file: !381, line: 1267, type: !9)
!393 = !DILexicalBlockFile(scope: !394, file: !381, discriminator: 0)
!394 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !384, file: !383, line: 106, type: !395, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !398)
!395 = !DISubroutineType(types: !396)
!396 = !{!397, !9}
!397 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!398 = !{!392}
!399 = !DILocation(line: 1267, column: 5, scope: !393, inlinedAt: !400)
!400 = !DILocation(line: 2170, column: 18, scope: !382, inlinedAt: !391)
!401 = !DILocation(line: 329, column: 9, scope: !293)
!402 = !DILocation(line: 240, column: 24, scope: !317, inlinedAt: !344)
!403 = !DILocalVariable(name: "self", arg: 1, scope: !404, file: !405, line: 325, type: !406)
!404 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !411, retainedNodes: !412)
!405 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!406 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !306, file: !2, size: 64, align: 64, elements: !407, templateParams: !314, identifier: "90e58bc23055dca9c3925004006e86")
!407 = !{!408}
!408 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !406, file: !2, baseType: !139, size: 64, align: 64)
!409 = !DISubroutineType(types: !410)
!410 = !{!288, !406}
!411 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!412 = !{!403}
!413 = !DILocation(line: 325, column: 25, scope: !404, inlinedAt: !414)
!414 = !DILocation(line: 582, column: 32, scope: !415, inlinedAt: !421)
!415 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h6534b6a5d5abb3f7E", scope: !305, file: !405, line: 581, type: !416, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !418, retainedNodes: !419)
!416 = !DISubroutineType(types: !417)
!417 = !{!288, !305}
!418 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h6534b6a5d5abb3f7E", scope: !305, file: !405, line: 581, type: !416, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!419 = !{!420}
!420 = !DILocalVariable(name: "self", arg: 1, scope: !415, file: !405, line: 581, type: !305)
!421 = !DILocation(line: 331, column: 24, scope: !304)
!422 = !DILocation(line: 120, column: 18, scope: !347, inlinedAt: !355)
!423 = !DILocation(line: 241, column: 9, scope: !317, inlinedAt: !344)
!424 = !{i64 1, i64 -9223372036854775807}
!425 = !DILocation(line: 330, column: 11, scope: !293)
!426 = !DILocation(line: 330, column: 5, scope: !293)
!427 = !DILocation(line: 331, column: 12, scope: !293)
!428 = !DILocation(line: 331, column: 12, scope: !304)
!429 = !DILocation(line: 581, column: 29, scope: !415, inlinedAt: !421)
!430 = !DILocalVariable(name: "self", arg: 1, scope: !431, file: !405, line: 561, type: !305)
!431 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h1c229a4a68ee320fE", scope: !305, file: !405, line: 561, type: !432, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !434, retainedNodes: !435)
!432 = !DISubroutineType(types: !433)
!433 = !{!406, !305}
!434 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h1c229a4a68ee320fE", scope: !305, file: !405, line: 561, type: !432, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!435 = !{!430}
!436 = !DILocation(line: 561, column: 34, scope: !431, inlinedAt: !437)
!437 = !DILocation(line: 582, column: 14, scope: !415, inlinedAt: !421)
!438 = !DILocalVariable(name: "self", arg: 1, scope: !439, file: !405, line: 325, type: !305)
!439 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h402a20d9f78a1ef7E", scope: !305, file: !405, line: 325, type: !440, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !446, retainedNodes: !447)
!440 = !DISubroutineType(types: !441)
!441 = !{!442, !305}
!442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !443, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!443 = !{!444, !445}
!444 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !442, file: !2, baseType: !312, size: 64, align: 64)
!445 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !442, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!446 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h402a20d9f78a1ef7E", scope: !305, file: !405, line: 325, type: !440, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!447 = !{!438}
!448 = !DILocation(line: 325, column: 25, scope: !439, inlinedAt: !449)
!449 = !DILocation(line: 563, column: 46, scope: !431, inlinedAt: !437)
!450 = !DILocation(line: 326, column: 9, scope: !439, inlinedAt: !449)
!451 = !DILocalVariable(name: "self", arg: 1, scope: !452, file: !453, line: 2015, type: !442)
!452 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hfce050522701ee1fE", scope: !454, file: !453, line: 2015, type: !456, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !458)
!453 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!454 = !DINamespace(name: "{impl#1}", scope: !455)
!455 = !DINamespace(name: "mut_ptr", scope: !35)
!456 = !DISubroutineType(types: !457)
!457 = !{!288, !442}
!458 = !{!451}
!459 = !DILocation(line: 2015, column: 29, scope: !452, inlinedAt: !460)
!460 = !DILocation(line: 563, column: 55, scope: !431, inlinedAt: !437)
!461 = !DILocation(line: 2016, column: 9, scope: !452, inlinedAt: !460)
!462 = !DILocalVariable(name: "ptr", arg: 1, scope: !463, file: !405, line: 197, type: !288)
!463 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !466, retainedNodes: !467)
!464 = !DISubroutineType(types: !465)
!465 = !{!406, !288}
!466 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!467 = !{!462}
!468 = !DILocation(line: 197, column: 39, scope: !463, inlinedAt: !469)
!469 = !DILocation(line: 563, column: 18, scope: !431, inlinedAt: !437)
!470 = !DILocalVariable(name: "ptr", arg: 1, scope: !471, file: !405, line: 200, type: !288)
!471 = !DILexicalBlockFile(scope: !472, file: !405, discriminator: 0)
!472 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6abf1f22f1d2c291E", scope: !473, file: !370, line: 2507, type: !475, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !477)
!473 = !DINamespace(name: "new_unchecked", scope: !474)
!474 = !DINamespace(name: "{impl#3}", scope: !306)
!475 = !DISubroutineType(types: !476)
!476 = !{null, !288}
!477 = !{!470}
!478 = !DILocation(line: 200, column: 13, scope: !471, inlinedAt: !479)
!479 = !DILocation(line: 2519, column: 13, scope: !480, inlinedAt: !469)
!480 = !DILexicalBlockFile(scope: !463, file: !370, discriminator: 0)
!481 = !DILocalVariable(name: "self", arg: 1, scope: !482, file: !453, line: 34, type: !288)
!482 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !486)
!483 = !DINamespace(name: "{impl#0}", scope: !455)
!484 = !DISubroutineType(types: !485)
!485 = !{!388, !288}
!486 = !{!481}
!487 = !DILocation(line: 34, column: 26, scope: !482, inlinedAt: !488)
!488 = !DILocation(line: 200, column: 138, scope: !471, inlinedAt: !479)
!489 = !DILocation(line: 201, column: 13, scope: !463, inlinedAt: !469)
!490 = !DILocation(line: 326, column: 9, scope: !404, inlinedAt: !414)
!491 = !DILocation(line: 334, column: 2, scope: !282)
!492 = !DILocation(line: 332, column: 19, scope: !293)
!493 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h93767fb46832986dE", scope: !340, file: !283, line: 176, type: !494, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !496, retainedNodes: !497)
!494 = !DISubroutineType(types: !495)
!495 = !{!321, !339, !294, !388}
!496 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h93767fb46832986dE", scope: !340, file: !283, line: 176, type: !494, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!497 = !{!498, !499, !500, !501, !503, !505, !507, !527}
!498 = !DILocalVariable(name: "self", arg: 1, scope: !493, file: !283, line: 176, type: !339)
!499 = !DILocalVariable(name: "layout", arg: 2, scope: !493, file: !283, line: 176, type: !294)
!500 = !DILocalVariable(name: "zeroed", arg: 3, scope: !493, file: !283, line: 176, type: !388)
!501 = !DILocalVariable(name: "size", scope: !502, file: !283, line: 180, type: !9, align: 8)
!502 = distinct !DILexicalBlock(scope: !493, file: !283, line: 180, column: 13)
!503 = !DILocalVariable(name: "raw_ptr", scope: !504, file: !283, line: 181, type: !288, align: 8)
!504 = distinct !DILexicalBlock(scope: !502, file: !283, line: 181, column: 17)
!505 = !DILocalVariable(name: "ptr", scope: !506, file: !283, line: 182, type: !406, align: 8)
!506 = distinct !DILexicalBlock(scope: !504, file: !283, line: 182, column: 17)
!507 = !DILocalVariable(name: "residual", scope: !508, file: !283, line: 182, type: !509, align: 1)
!508 = distinct !DILexicalBlock(scope: !504, file: !283, line: 182, column: 66)
!509 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !322, file: !2, align: 8, elements: !510, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!510 = !{!511}
!511 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !509, file: !2, align: 8, elements: !512, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!512 = !{!513, !523}
!513 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !511, file: !2, baseType: !514, align: 8)
!514 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !509, file: !2, align: 8, elements: !515, templateParams: !521, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!515 = !{!516}
!516 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !514, file: !2, baseType: !517, align: 8)
!517 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !518, file: !2, align: 8, elements: !519, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!518 = !DINamespace(name: "convert", scope: !36)
!519 = !{!520}
!520 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !517, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!521 = !{!522, !332}
!522 = !DITemplateTypeParameter(name: "T", type: !517)
!523 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !511, file: !2, baseType: !524, align: 8)
!524 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !509, file: !2, align: 8, elements: !525, templateParams: !521, identifier: "2d78e01b790a412d9e5db3ec421de039")
!525 = !{!526}
!526 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !524, file: !2, baseType: !333, align: 8)
!527 = !DILocalVariable(name: "val", scope: !528, file: !283, line: 182, type: !406, align: 8)
!528 = distinct !DILexicalBlock(scope: !504, file: !283, line: 182, column: 27)
!529 = !DILocation(line: 182, column: 66, scope: !508)
!530 = !DILocation(line: 517, column: 57, scope: !531, inlinedAt: !538)
!531 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17hba348fdc9d64a994E", scope: !305, file: !405, line: 517, type: !532, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !534, retainedNodes: !535)
!532 = !DISubroutineType(types: !533)
!533 = !{!305, !406, !9}
!534 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17hba348fdc9d64a994E", scope: !305, file: !405, line: 517, type: !532, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!535 = !{!536, !537}
!536 = !DILocalVariable(name: "data", arg: 1, scope: !531, file: !405, line: 517, type: !406)
!537 = !DILocalVariable(name: "len", scope: !531, file: !405, line: 517, type: !9, align: 8)
!538 = !DILocation(line: 178, column: 21, scope: !493)
!539 = !DILocation(line: 773, column: 56, scope: !540, inlinedAt: !546)
!540 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hde8366b3633c2b2dE", scope: !35, file: !246, line: 773, type: !541, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !543)
!541 = !DISubroutineType(types: !542)
!542 = !{!442, !288, !9}
!543 = !{!544, !545}
!544 = !DILocalVariable(name: "data", arg: 1, scope: !540, file: !246, line: 773, type: !288)
!545 = !DILocalVariable(name: "len", scope: !540, file: !246, line: 773, type: !9, align: 8)
!546 = !DILocation(line: 519, column: 38, scope: !531, inlinedAt: !538)
!547 = !DILocation(line: 130, column: 5, scope: !548, inlinedAt: !557)
!548 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17ha79cda3263993596E", scope: !550, file: !549, line: 128, type: !551, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !554)
!549 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!550 = !DINamespace(name: "metadata", scope: !35)
!551 = !DISubroutineType(types: !552)
!552 = !{!442, !553, !9}
!553 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!554 = !{!555, !556}
!555 = !DILocalVariable(name: "data_address", arg: 1, scope: !548, file: !549, line: 129, type: !553)
!556 = !DILocalVariable(name: "metadata", scope: !548, file: !549, line: 130, type: !9, align: 8)
!557 = !DILocation(line: 774, column: 5, scope: !540, inlinedAt: !546)
!558 = !DILocation(line: 1536, column: 32, scope: !559, inlinedAt: !564)
!559 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h0268900be937bf4eE", scope: !35, file: !246, line: 1536, type: !560, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !562)
!560 = !DISubroutineType(types: !561)
!561 = !{!140, !139}
!562 = !{!563}
!563 = !DILocalVariable(name: "src", scope: !559, file: !246, line: 1536, type: !139, align: 8)
!564 = !DILocation(line: 96, column: 9, scope: !565, inlinedAt: !570)
!565 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17heacd10cee7c47792E", scope: !284, file: !283, line: 92, type: !566, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !568)
!566 = !DISubroutineType(types: !567)
!567 = !{!288, !294}
!568 = !{!569}
!569 = !DILocalVariable(name: "layout", scope: !565, file: !283, line: 92, type: !294, align: 8)
!570 = !DILocation(line: 181, column: 73, scope: !502)
!571 = !DILocalVariable(name: "err", scope: !572, file: !573, line: 1207, type: !333, align: 1)
!572 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h97de2f516e7e7f8dE", scope: !574, file: !573, line: 1207, type: !588, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !598, declaration: !604, retainedNodes: !605)
!573 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!574 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !575, file: !2, size: 64, align: 64, elements: !576, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!575 = !DINamespace(name: "option", scope: !36)
!576 = !{!577}
!577 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !574, file: !2, size: 64, align: 64, elements: !578, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !587)
!578 = !{!579, !583}
!579 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !577, file: !2, baseType: !580, size: 64, align: 64, extraData: i128 0)
!580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !574, file: !2, size: 64, align: 64, elements: !23, templateParams: !581, identifier: "153bcace1956b6211e8959704a624e41")
!581 = !{!582}
!582 = !DITemplateTypeParameter(name: "T", type: !406)
!583 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !577, file: !2, baseType: !584, size: 64, align: 64)
!584 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !574, file: !2, size: 64, align: 64, elements: !585, templateParams: !581, identifier: "7dd11dd161ed51293720a52a1a2243b")
!585 = !{!586}
!586 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !584, file: !2, baseType: !406, size: 64, align: 64)
!587 = !DIDerivedType(tag: DW_TAG_member, scope: !574, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!588 = !DISubroutineType(types: !589)
!589 = !{!590, !574, !333}
!590 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !322, file: !2, size: 64, align: 64, elements: !591, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!591 = !{!592}
!592 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !590, file: !2, size: 64, align: 64, elements: !593, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !603)
!593 = !{!594, !599}
!594 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !592, file: !2, baseType: !595, size: 64, align: 64)
!595 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !590, file: !2, size: 64, align: 64, elements: !596, templateParams: !598, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!596 = !{!597}
!597 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !595, file: !2, baseType: !406, size: 64, align: 64)
!598 = !{!582, !332}
!599 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !592, file: !2, baseType: !600, size: 64, align: 64, extraData: i128 0)
!600 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !590, file: !2, size: 64, align: 64, elements: !601, templateParams: !598, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!601 = !{!602}
!602 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !600, file: !2, baseType: !333, align: 8)
!603 = !DIDerivedType(tag: DW_TAG_member, scope: !590, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!604 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h97de2f516e7e7f8dE", scope: !574, file: !573, line: 1207, type: !588, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !598)
!605 = !{!606, !571, !607}
!606 = !DILocalVariable(name: "self", arg: 1, scope: !572, file: !573, line: 1207, type: !574)
!607 = !DILocalVariable(name: "v", scope: !608, file: !573, line: 1209, type: !406, align: 8)
!608 = distinct !DILexicalBlock(scope: !572, file: !573, line: 1209, column: 13)
!609 = !DILocation(line: 1207, column: 27, scope: !572, inlinedAt: !610)
!610 = !DILocation(line: 182, column: 49, scope: !504)
!611 = !DILocalVariable(name: "e", scope: !612, file: !613, line: 1950, type: !333, align: 1)
!612 = distinct !DILexicalBlock(scope: !614, file: !613, line: 1950, column: 13)
!613 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!614 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17had109985eb7aeb4aE", scope: !615, file: !613, line: 1947, type: !616, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !598, retainedNodes: !635)
!615 = !DINamespace(name: "{impl#26}", scope: !322)
!616 = !DISubroutineType(types: !617)
!617 = !{!618, !590}
!618 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !619, file: !2, size: 64, align: 64, elements: !620, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!619 = !DINamespace(name: "control_flow", scope: !220)
!620 = !{!621}
!621 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !618, file: !2, size: 64, align: 64, elements: !622, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !634)
!622 = !{!623, !630}
!623 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !621, file: !2, baseType: !624, size: 64, align: 64)
!624 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !618, file: !2, size: 64, align: 64, elements: !625, templateParams: !627, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!625 = !{!626}
!626 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !624, file: !2, baseType: !406, size: 64, align: 64)
!627 = !{!628, !629}
!628 = !DITemplateTypeParameter(name: "B", type: !509)
!629 = !DITemplateTypeParameter(name: "C", type: !406)
!630 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !621, file: !2, baseType: !631, size: 64, align: 64, extraData: i128 0)
!631 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !618, file: !2, size: 64, align: 64, elements: !632, templateParams: !627, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!632 = !{!633}
!633 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !631, file: !2, baseType: !509, align: 8)
!634 = !DIDerivedType(tag: DW_TAG_member, scope: !618, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!635 = !{!636, !637, !611}
!636 = !DILocalVariable(name: "self", arg: 1, scope: !614, file: !613, line: 1947, type: !590)
!637 = !DILocalVariable(name: "v", scope: !638, file: !613, line: 1949, type: !406, align: 8)
!638 = distinct !DILexicalBlock(scope: !614, file: !613, line: 1949, column: 13)
!639 = !DILocation(line: 1950, column: 17, scope: !612, inlinedAt: !640)
!640 = !DILocation(line: 182, column: 27, scope: !504)
!641 = !DILocalVariable(name: "residual", scope: !642, file: !613, line: 1959, type: !509, align: 1)
!642 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17ha6012c99e291ce35E", scope: !643, file: !613, line: 1959, type: !644, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !661, retainedNodes: !658)
!643 = !DINamespace(name: "{impl#27}", scope: !322)
!644 = !DISubroutineType(types: !645)
!645 = !{!321, !509, !646}
!646 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !647, size: 64, align: 64, dwarfAddressSpace: 0)
!647 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !648, file: !2, size: 192, align: 64, elements: !650, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!648 = !DINamespace(name: "location", scope: !649)
!649 = !DINamespace(name: "panic", scope: !36)
!650 = !{!651, !656, !657}
!651 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !647, file: !2, baseType: !652, size: 128, align: 64)
!652 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !653, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!653 = !{!654, !655}
!654 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !652, file: !2, baseType: !312, size: 64, align: 64)
!655 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !652, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!656 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !647, file: !2, baseType: !397, size: 32, align: 32, offset: 128)
!657 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !647, file: !2, baseType: !397, size: 32, align: 32, offset: 160)
!658 = !{!641, !659}
!659 = !DILocalVariable(name: "e", scope: !660, file: !613, line: 1961, type: !333, align: 1)
!660 = distinct !DILexicalBlock(scope: !642, file: !613, line: 1961, column: 13)
!661 = !{!331, !332, !662}
!662 = !DITemplateTypeParameter(name: "F", type: !333)
!663 = !DILocation(line: 1959, column: 22, scope: !642, inlinedAt: !664)
!664 = !DILocation(line: 182, column: 27, scope: !508)
!665 = !DILocation(line: 1961, column: 17, scope: !660, inlinedAt: !664)
!666 = !DILocalVariable(name: "t", scope: !667, file: !668, line: 725, type: !333, align: 1)
!667 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17hf7e33083f3288d5cE", scope: !669, file: !668, line: 725, type: !670, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !673, retainedNodes: !672)
!668 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!669 = !DINamespace(name: "{impl#4}", scope: !518)
!670 = !DISubroutineType(types: !671)
!671 = !{null, !333}
!672 = !{!666}
!673 = !{!674}
!674 = !DITemplateTypeParameter(name: "T", type: !333)
!675 = !DILocation(line: 725, column: 13, scope: !667, inlinedAt: !676)
!676 = !DILocation(line: 1961, column: 27, scope: !660, inlinedAt: !664)
!677 = !DILocation(line: 176, column: 19, scope: !493)
!678 = !DILocation(line: 176, column: 26, scope: !493)
!679 = !DILocalVariable(name: "self", arg: 1, scope: !680, file: !348, line: 128, type: !686)
!680 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !685)
!681 = !DISubroutineType(types: !682)
!682 = !{!9, !683}
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !294, size: 64, align: 64, dwarfAddressSpace: 0)
!684 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!685 = !{!679}
!686 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !294, size: 64, align: 64, dwarfAddressSpace: 0)
!687 = !DILocation(line: 128, column: 23, scope: !680, inlinedAt: !688)
!688 = !DILocation(line: 177, column: 22, scope: !493)
!689 = !DILocalVariable(name: "self", arg: 1, scope: !690, file: !348, line: 214, type: !686)
!690 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h5c5cb17c271af878E", scope: !294, file: !348, line: 214, type: !691, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !693, retainedNodes: !694)
!691 = !DISubroutineType(types: !692)
!692 = !{!406, !683}
!693 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h5c5cb17c271af878E", scope: !294, file: !348, line: 214, type: !691, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!694 = !{!689}
!695 = !DILocation(line: 214, column: 27, scope: !690, inlinedAt: !696)
!696 = !DILocation(line: 178, column: 58, scope: !493)
!697 = !DILocalVariable(name: "self", arg: 1, scope: !698, file: !348, line: 139, type: !686)
!698 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h20f3b654c3903accE", scope: !294, file: !348, line: 139, type: !681, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !699, retainedNodes: !700)
!699 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h20f3b654c3903accE", scope: !294, file: !348, line: 139, type: !681, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!700 = !{!697}
!701 = !DILocation(line: 139, column: 24, scope: !698, inlinedAt: !702)
!702 = !DILocation(line: 216, column: 76, scope: !690, inlinedAt: !696)
!703 = !DILocation(line: 176, column: 42, scope: !493)
!704 = !DILocation(line: 517, column: 39, scope: !531, inlinedAt: !538)
!705 = !DILocalVariable(name: "self", arg: 1, scope: !706, file: !405, line: 325, type: !406)
!706 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !411, retainedNodes: !707)
!707 = !{!705}
!708 = !DILocation(line: 325, column: 25, scope: !706, inlinedAt: !709)
!709 = !DILocation(line: 519, column: 75, scope: !531, inlinedAt: !538)
!710 = !DILocation(line: 181, column: 21, scope: !504)
!711 = !DILocation(line: 1947, column: 15, scope: !614, inlinedAt: !640)
!712 = !DILocation(line: 1207, column: 21, scope: !572, inlinedAt: !610)
!713 = !DILocation(line: 129, column: 9, scope: !680, inlinedAt: !688)
!714 = !DILocation(line: 180, column: 13, scope: !502)
!715 = !DILocalVariable(name: "len", arg: 2, scope: !716, file: !405, line: 517, type: !9)
!716 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17hba348fdc9d64a994E", scope: !305, file: !405, line: 517, type: !532, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !534, retainedNodes: !717)
!717 = !{!718, !715}
!718 = !DILocalVariable(name: "data", arg: 1, scope: !716, file: !405, line: 517, type: !406)
!719 = !DILocation(line: 517, column: 57, scope: !716, inlinedAt: !720)
!720 = !DILocation(line: 183, column: 20, scope: !506)
!721 = !DILocalVariable(name: "len", arg: 2, scope: !722, file: !246, line: 773, type: !9)
!722 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hde8366b3633c2b2dE", scope: !35, file: !246, line: 773, type: !541, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !723)
!723 = !{!724, !721}
!724 = !DILocalVariable(name: "data", arg: 1, scope: !722, file: !246, line: 773, type: !288)
!725 = !DILocation(line: 773, column: 56, scope: !722, inlinedAt: !726)
!726 = !DILocation(line: 519, column: 38, scope: !716, inlinedAt: !720)
!727 = !DILocalVariable(name: "metadata", arg: 2, scope: !728, file: !549, line: 130, type: !9)
!728 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17ha79cda3263993596E", scope: !550, file: !549, line: 128, type: !551, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !729)
!729 = !{!730, !727}
!730 = !DILocalVariable(name: "data_address", arg: 1, scope: !728, file: !549, line: 129, type: !553)
!731 = !DILocation(line: 130, column: 5, scope: !728, inlinedAt: !732)
!732 = !DILocation(line: 774, column: 5, scope: !722, inlinedAt: !726)
!733 = !DILocation(line: 177, column: 9, scope: !493)
!734 = !DILocation(line: 140, column: 9, scope: !698, inlinedAt: !702)
!735 = !DILocalVariable(name: "self", arg: 1, scope: !736, file: !360, line: 95, type: !300)
!736 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h88ad6518aadde1f4E", scope: !300, file: !360, line: 95, type: !737, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !739, retainedNodes: !740)
!737 = !DISubroutineType(types: !738)
!738 = !{!9, !300}
!739 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h88ad6518aadde1f4E", scope: !300, file: !360, line: 95, type: !737, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!740 = !{!735}
!741 = !DILocation(line: 95, column: 27, scope: !736, inlinedAt: !742)
!742 = !DILocation(line: 140, column: 20, scope: !698, inlinedAt: !702)
!743 = !DILocation(line: 96, column: 9, scope: !736, inlinedAt: !742)
!744 = !DILocalVariable(name: "addr", arg: 1, scope: !745, file: !246, line: 600, type: !9)
!745 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h53699a6f491dc804E", scope: !35, file: !246, line: 600, type: !746, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !748)
!746 = !DISubroutineType(types: !747)
!747 = !{!288, !9}
!748 = !{!744}
!749 = !DILocation(line: 600, column: 29, scope: !745, inlinedAt: !750)
!750 = !DILocation(line: 216, column: 41, scope: !690, inlinedAt: !696)
!751 = !DILocation(line: 606, column: 14, scope: !745, inlinedAt: !750)
!752 = !DILocalVariable(name: "ptr", arg: 1, scope: !753, file: !405, line: 197, type: !288)
!753 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !466, retainedNodes: !754)
!754 = !{!752}
!755 = !DILocation(line: 197, column: 39, scope: !753, inlinedAt: !756)
!756 = !DILocation(line: 216, column: 18, scope: !690, inlinedAt: !696)
!757 = !DILocalVariable(name: "ptr", arg: 1, scope: !758, file: !405, line: 200, type: !288)
!758 = !DILexicalBlockFile(scope: !759, file: !405, discriminator: 0)
!759 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6abf1f22f1d2c291E", scope: !473, file: !370, line: 2507, type: !475, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !760)
!760 = !{!757}
!761 = !DILocation(line: 200, column: 13, scope: !758, inlinedAt: !762)
!762 = !DILocation(line: 2519, column: 13, scope: !763, inlinedAt: !756)
!763 = !DILexicalBlockFile(scope: !753, file: !370, discriminator: 0)
!764 = !DILocalVariable(name: "self", arg: 1, scope: !765, file: !453, line: 34, type: !288)
!765 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !766)
!766 = !{!764}
!767 = !DILocation(line: 34, column: 26, scope: !765, inlinedAt: !768)
!768 = !DILocation(line: 200, column: 138, scope: !758, inlinedAt: !762)
!769 = !DILocation(line: 201, column: 13, scope: !753, inlinedAt: !756)
!770 = !DILocation(line: 326, column: 9, scope: !706, inlinedAt: !709)
!771 = !DILocation(line: 773, column: 42, scope: !540, inlinedAt: !546)
!772 = !DILocalVariable(name: "self", arg: 1, scope: !773, file: !453, line: 58, type: !288)
!773 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hb37b3e63d14e8e69E", scope: !483, file: !453, line: 58, type: !774, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !777, retainedNodes: !776)
!774 = !DISubroutineType(types: !775)
!775 = !{!553, !288}
!776 = !{!772}
!777 = !{!315, !778}
!778 = !DITemplateTypeParameter(name: "U", type: !7)
!779 = !DILocation(line: 58, column: 26, scope: !773, inlinedAt: !780)
!780 = !DILocation(line: 774, column: 29, scope: !540, inlinedAt: !546)
!781 = !DILocation(line: 59, column: 9, scope: !773, inlinedAt: !780)
!782 = !DILocation(line: 129, column: 5, scope: !548, inlinedAt: !557)
!783 = !DILocation(line: 135, column: 36, scope: !548, inlinedAt: !557)
!784 = !DILocation(line: 135, column: 14, scope: !548, inlinedAt: !557)
!785 = !DILocalVariable(name: "ptr", arg: 1, scope: !786, file: !405, line: 197, type: !442)
!786 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h76e9610e47ccee1dE", scope: !305, file: !405, line: 197, type: !787, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !789, retainedNodes: !790)
!787 = !DISubroutineType(types: !788)
!788 = !{!305, !442}
!789 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h76e9610e47ccee1dE", scope: !305, file: !405, line: 197, type: !787, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!790 = !{!785}
!791 = !DILocation(line: 197, column: 39, scope: !786, inlinedAt: !792)
!792 = !DILocation(line: 519, column: 18, scope: !531, inlinedAt: !538)
!793 = !DILocalVariable(name: "ptr", arg: 1, scope: !794, file: !405, line: 200, type: !442)
!794 = !DILexicalBlockFile(scope: !795, file: !405, discriminator: 0)
!795 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h33318f4f06f08e8eE", scope: !473, file: !370, line: 2507, type: !796, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !798)
!796 = !DISubroutineType(types: !797)
!797 = !{null, !442}
!798 = !{!793}
!799 = !DILocation(line: 200, column: 13, scope: !794, inlinedAt: !800)
!800 = !DILocation(line: 2519, column: 13, scope: !801, inlinedAt: !792)
!801 = !DILexicalBlockFile(scope: !786, file: !370, discriminator: 0)
!802 = !DILocalVariable(name: "self", arg: 1, scope: !803, file: !453, line: 34, type: !442)
!803 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h63f21dbb6d4d9204E", scope: !483, file: !453, line: 34, type: !804, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !806)
!804 = !DISubroutineType(types: !805)
!805 = !{!388, !442}
!806 = !{!802}
!807 = !DILocation(line: 34, column: 26, scope: !803, inlinedAt: !808)
!808 = !DILocation(line: 200, column: 138, scope: !794, inlinedAt: !800)
!809 = !DILocation(line: 201, column: 13, scope: !786, inlinedAt: !792)
!810 = !DILocation(line: 178, column: 18, scope: !493)
!811 = !DILocation(line: 178, column: 72, scope: !493)
!812 = !DILocation(line: 181, column: 34, scope: !502)
!813 = !DILocation(line: 186, column: 6, scope: !493)
!814 = !DILocation(line: 181, column: 79, scope: !502)
!815 = !DILocation(line: 92, column: 21, scope: !565, inlinedAt: !570)
!816 = !DILocalVariable(name: "self", scope: !817, file: !348, line: 128, type: !686, align: 8)
!817 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !818)
!818 = !{!816}
!819 = !DILocation(line: 128, column: 23, scope: !817, inlinedAt: !820)
!820 = !DILocation(line: 98, column: 29, scope: !565, inlinedAt: !570)
!821 = !DILocalVariable(name: "self", scope: !822, file: !348, line: 139, type: !686, align: 8)
!822 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h20f3b654c3903accE", scope: !294, file: !348, line: 139, type: !681, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !699, retainedNodes: !823)
!823 = !{!821}
!824 = !DILocation(line: 139, column: 24, scope: !822, inlinedAt: !825)
!825 = !DILocation(line: 98, column: 44, scope: !565, inlinedAt: !570)
!826 = !DILocalVariable(name: "self", arg: 1, scope: !827, file: !360, line: 95, type: !300)
!827 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h88ad6518aadde1f4E", scope: !300, file: !360, line: 95, type: !737, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !739, retainedNodes: !828)
!828 = !{!826}
!829 = !DILocation(line: 95, column: 27, scope: !827, inlinedAt: !830)
!830 = !DILocation(line: 140, column: 20, scope: !822, inlinedAt: !825)
!831 = !DILocation(line: 1543, column: 9, scope: !559, inlinedAt: !564)
!832 = !DILocation(line: 96, column: 9, scope: !827, inlinedAt: !830)
!833 = !DILocation(line: 98, column: 9, scope: !565, inlinedAt: !570)
!834 = !DILocation(line: 181, column: 31, scope: !502)
!835 = !DILocation(line: 181, column: 56, scope: !502)
!836 = !DILocalVariable(name: "layout", scope: !837, file: !283, line: 169, type: !294, align: 8)
!837 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h3fa1a8c2ded12017E", scope: !284, file: !283, line: 169, type: !566, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !838)
!838 = !{!836}
!839 = !DILocation(line: 169, column: 28, scope: !837, inlinedAt: !840)
!840 = !DILocation(line: 181, column: 43, scope: !502)
!841 = !DILocalVariable(name: "self", scope: !842, file: !348, line: 128, type: !686, align: 8)
!842 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !843)
!843 = !{!841}
!844 = !DILocation(line: 128, column: 23, scope: !842, inlinedAt: !845)
!845 = !DILocation(line: 170, column: 41, scope: !837, inlinedAt: !840)
!846 = !DILocalVariable(name: "self", scope: !847, file: !348, line: 139, type: !686, align: 8)
!847 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h20f3b654c3903accE", scope: !294, file: !348, line: 139, type: !681, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !699, retainedNodes: !848)
!848 = !{!846}
!849 = !DILocation(line: 139, column: 24, scope: !847, inlinedAt: !850)
!850 = !DILocation(line: 170, column: 56, scope: !837, inlinedAt: !840)
!851 = !DILocalVariable(name: "self", arg: 1, scope: !852, file: !360, line: 95, type: !300)
!852 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h88ad6518aadde1f4E", scope: !300, file: !360, line: 95, type: !737, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !739, retainedNodes: !853)
!853 = !{!851}
!854 = !DILocation(line: 95, column: 27, scope: !852, inlinedAt: !855)
!855 = !DILocation(line: 140, column: 20, scope: !847, inlinedAt: !850)
!856 = !DILocation(line: 96, column: 9, scope: !852, inlinedAt: !855)
!857 = !DILocation(line: 170, column: 14, scope: !837, inlinedAt: !840)
!858 = !DILocation(line: 182, column: 40, scope: !504)
!859 = !DILocalVariable(name: "ptr", arg: 1, scope: !860, file: !405, line: 222, type: !288)
!860 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h68ad0aca851fa289E", scope: !406, file: !405, line: 222, type: !861, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !863, retainedNodes: !864)
!861 = !DISubroutineType(types: !862)
!862 = !{!574, !288}
!863 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h68ad0aca851fa289E", scope: !406, file: !405, line: 222, type: !861, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!864 = !{!859}
!865 = !DILocation(line: 222, column: 22, scope: !860, inlinedAt: !640)
!866 = !DILocalVariable(name: "self", arg: 1, scope: !867, file: !453, line: 34, type: !288)
!867 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !868)
!868 = !{!866}
!869 = !DILocation(line: 34, column: 26, scope: !867, inlinedAt: !870)
!870 = !DILocation(line: 223, column: 17, scope: !860, inlinedAt: !640)
!871 = !DILocalVariable(name: "ptr", arg: 1, scope: !872, file: !453, line: 36, type: !288)
!872 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hc249de94d7ea520aE", scope: !873, file: !453, line: 36, type: !484, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !874)
!873 = !DINamespace(name: "is_null", scope: !483)
!874 = !{!871}
!875 = !DILocation(line: 36, column: 25, scope: !872, inlinedAt: !876)
!876 = !DILocation(line: 51, column: 18, scope: !867, inlinedAt: !870)
!877 = !DILocalVariable(name: "self", arg: 1, scope: !878, file: !453, line: 210, type: !288)
!878 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17ha5e3c8fda28680efE", scope: !483, file: !453, line: 210, type: !879, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !881)
!879 = !DISubroutineType(types: !880)
!880 = !{!9, !288}
!881 = !{!877}
!882 = !DILocation(line: 210, column: 17, scope: !878, inlinedAt: !883)
!883 = !DILocation(line: 37, column: 17, scope: !872, inlinedAt: !876)
!884 = !DILocalVariable(name: "self", arg: 1, scope: !885, file: !453, line: 58, type: !288)
!885 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hb37b3e63d14e8e69E", scope: !483, file: !453, line: 58, type: !774, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !777, retainedNodes: !886)
!886 = !{!884}
!887 = !DILocation(line: 58, column: 26, scope: !885, inlinedAt: !888)
!888 = !DILocation(line: 214, column: 38, scope: !878, inlinedAt: !883)
!889 = !DILocalVariable(name: "ptr", arg: 1, scope: !890, file: !405, line: 197, type: !288)
!890 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !466, retainedNodes: !891)
!891 = !{!889}
!892 = !DILocation(line: 197, column: 39, scope: !890, inlinedAt: !893)
!893 = !DILocation(line: 225, column: 27, scope: !860, inlinedAt: !640)
!894 = !DILocalVariable(name: "ptr", arg: 1, scope: !895, file: !405, line: 200, type: !288)
!895 = !DILexicalBlockFile(scope: !896, file: !405, discriminator: 0)
!896 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6abf1f22f1d2c291E", scope: !473, file: !370, line: 2507, type: !475, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !897)
!897 = !{!894}
!898 = !DILocation(line: 200, column: 13, scope: !895, inlinedAt: !899)
!899 = !DILocation(line: 2519, column: 13, scope: !900, inlinedAt: !893)
!900 = !DILexicalBlockFile(scope: !890, file: !370, discriminator: 0)
!901 = !DILocalVariable(name: "self", arg: 1, scope: !902, file: !453, line: 34, type: !288)
!902 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !903)
!903 = !{!901}
!904 = !DILocation(line: 34, column: 26, scope: !902, inlinedAt: !905)
!905 = !DILocation(line: 200, column: 138, scope: !895, inlinedAt: !899)
!906 = !DILocation(line: 214, column: 18, scope: !878, inlinedAt: !883)
!907 = !DILocation(line: 37, column: 13, scope: !872, inlinedAt: !876)
!908 = !DILocation(line: 223, column: 12, scope: !860, inlinedAt: !640)
!909 = !DILocation(line: 227, column: 13, scope: !860, inlinedAt: !640)
!910 = !DILocation(line: 223, column: 9, scope: !860, inlinedAt: !640)
!911 = !DILocation(line: 201, column: 13, scope: !890, inlinedAt: !893)
!912 = !DILocation(line: 225, column: 13, scope: !860, inlinedAt: !640)
!913 = !DILocation(line: 1208, column: 15, scope: !572, inlinedAt: !610)
!914 = !DILocation(line: 1208, column: 9, scope: !572, inlinedAt: !610)
!915 = !DILocation(line: 1210, column: 21, scope: !572, inlinedAt: !610)
!916 = !DILocation(line: 1210, column: 28, scope: !572, inlinedAt: !610)
!917 = !DILocation(line: 1209, column: 18, scope: !572, inlinedAt: !610)
!918 = !DILocation(line: 1209, column: 18, scope: !608, inlinedAt: !610)
!919 = !DILocation(line: 1209, column: 24, scope: !608, inlinedAt: !610)
!920 = !DILocation(line: 1209, column: 28, scope: !572, inlinedAt: !610)
!921 = !DILocation(line: 1948, column: 15, scope: !614, inlinedAt: !640)
!922 = !DILocation(line: 1948, column: 9, scope: !614, inlinedAt: !640)
!923 = !DILocation(line: 1949, column: 16, scope: !614, inlinedAt: !640)
!924 = !DILocation(line: 1949, column: 16, scope: !638, inlinedAt: !640)
!925 = !DILocation(line: 1949, column: 22, scope: !638, inlinedAt: !640)
!926 = !DILocation(line: 1949, column: 45, scope: !614, inlinedAt: !640)
!927 = !DILocation(line: 1950, column: 23, scope: !612, inlinedAt: !640)
!928 = !DILocation(line: 1950, column: 48, scope: !614, inlinedAt: !640)
!929 = !DILocation(line: 182, column: 21, scope: !506)
!930 = !DILocation(line: 182, column: 27, scope: !528)
!931 = !DILocation(line: 517, column: 39, scope: !716, inlinedAt: !720)
!932 = !DILocalVariable(name: "self", arg: 1, scope: !933, file: !405, line: 325, type: !406)
!933 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !411, retainedNodes: !934)
!934 = !{!932}
!935 = !DILocation(line: 325, column: 25, scope: !933, inlinedAt: !936)
!936 = !DILocation(line: 519, column: 75, scope: !716, inlinedAt: !720)
!937 = !DILocation(line: 326, column: 9, scope: !933, inlinedAt: !936)
!938 = !DILocation(line: 773, column: 42, scope: !722, inlinedAt: !726)
!939 = !DILocalVariable(name: "self", arg: 1, scope: !940, file: !453, line: 58, type: !288)
!940 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hb37b3e63d14e8e69E", scope: !483, file: !453, line: 58, type: !774, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !777, retainedNodes: !941)
!941 = !{!939}
!942 = !DILocation(line: 58, column: 26, scope: !940, inlinedAt: !943)
!943 = !DILocation(line: 774, column: 29, scope: !722, inlinedAt: !726)
!944 = !DILocation(line: 59, column: 9, scope: !940, inlinedAt: !943)
!945 = !DILocation(line: 129, column: 5, scope: !728, inlinedAt: !732)
!946 = !DILocation(line: 135, column: 36, scope: !728, inlinedAt: !732)
!947 = !DILocation(line: 135, column: 14, scope: !728, inlinedAt: !732)
!948 = !DILocalVariable(name: "ptr", arg: 1, scope: !949, file: !405, line: 197, type: !442)
!949 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h76e9610e47ccee1dE", scope: !305, file: !405, line: 197, type: !787, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !789, retainedNodes: !950)
!950 = !{!948}
!951 = !DILocation(line: 197, column: 39, scope: !949, inlinedAt: !952)
!952 = !DILocation(line: 519, column: 18, scope: !716, inlinedAt: !720)
!953 = !DILocalVariable(name: "ptr", arg: 1, scope: !954, file: !405, line: 200, type: !442)
!954 = !DILexicalBlockFile(scope: !955, file: !405, discriminator: 0)
!955 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h33318f4f06f08e8eE", scope: !473, file: !370, line: 2507, type: !796, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !956)
!956 = !{!953}
!957 = !DILocation(line: 200, column: 13, scope: !954, inlinedAt: !958)
!958 = !DILocation(line: 2519, column: 13, scope: !959, inlinedAt: !952)
!959 = !DILexicalBlockFile(scope: !949, file: !370, discriminator: 0)
!960 = !DILocalVariable(name: "self", arg: 1, scope: !961, file: !453, line: 34, type: !442)
!961 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h63f21dbb6d4d9204E", scope: !483, file: !453, line: 34, type: !804, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !962)
!962 = !{!960}
!963 = !DILocation(line: 34, column: 26, scope: !961, inlinedAt: !964)
!964 = !DILocation(line: 200, column: 138, scope: !954, inlinedAt: !958)
!965 = !DILocation(line: 201, column: 13, scope: !949, inlinedAt: !952)
!966 = !DILocation(line: 183, column: 17, scope: !506)
!967 = !DILocation(line: 184, column: 13, scope: !493)
!968 = !DILocation(line: 1961, column: 23, scope: !660, inlinedAt: !664)
!969 = distinct !DISubprogram(name: "from_raw<[u8; 4]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17he11f8b826930d7c8E", scope: !971, file: !970, line: 950, type: !973, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !976)
!970 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!971 = !DINamespace(name: "{impl#6}", scope: !972)
!972 = !DINamespace(name: "boxed", scope: !285)
!973 = !DISubroutineType(types: !974)
!974 = !{!205, !975}
!975 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 4]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!976 = !{!977}
!977 = !DILocalVariable(name: "raw", arg: 1, scope: !969, file: !970, line: 950, type: !975)
!978 = !{!979}
!979 = !DITemplateTypeParameter(name: "T", type: !206)
!980 = !DILocalVariable(name: "alloc", scope: !981, file: !970, line: 1006, type: !340, align: 1)
!981 = distinct !DISubprogram(name: "from_raw_in<[u8; 4], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17hd09ab222cbcb6a03E", scope: !982, file: !970, line: 1006, type: !983, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !987, retainedNodes: !985)
!982 = !DINamespace(name: "{impl#7}", scope: !972)
!983 = !DISubroutineType(types: !984)
!984 = !{!205, !975, !340}
!985 = !{!986, !980}
!986 = !DILocalVariable(name: "raw", arg: 1, scope: !981, file: !970, line: 1006, type: !975)
!987 = !{!979, !988}
!988 = !DITemplateTypeParameter(name: "A", type: !340)
!989 = !DILocation(line: 1006, column: 50, scope: !981, inlinedAt: !990)
!990 = !DILocation(line: 951, column: 18, scope: !969)
!991 = !DILocation(line: 950, column: 28, scope: !969)
!992 = !DILocation(line: 1006, column: 37, scope: !981, inlinedAt: !990)
!993 = !DILocalVariable(name: "ptr", arg: 1, scope: !994, file: !995, line: 88, type: !975)
!994 = distinct !DISubprogram(name: "new_unchecked<[u8; 4]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h56bd8136d5985c62E", scope: !996, file: !995, line: 88, type: !1007, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1009, retainedNodes: !1010)
!995 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!996 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 4]>", scope: !997, file: !2, size: 64, align: 64, elements: !998, templateParams: !978, identifier: "65b07f8c45bb574c81bbf46f7f762c59")
!997 = !DINamespace(name: "unique", scope: !35)
!998 = !{!999, !1004}
!999 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !996, file: !2, baseType: !1000, size: 64, align: 64)
!1000 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 4]>", scope: !306, file: !2, size: 64, align: 64, elements: !1001, templateParams: !978, identifier: "f2e41a30f36972b0a415699786f24643")
!1001 = !{!1002}
!1002 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1000, file: !2, baseType: !1003, size: 64, align: 64)
!1003 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 4]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1004 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !996, file: !2, baseType: !1005, align: 8)
!1005 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 4]>", scope: !1006, file: !2, align: 8, elements: !23, templateParams: !978, identifier: "e8a970b9ad0d027bc0be748f119ea8df")
!1006 = !DINamespace(name: "marker", scope: !36)
!1007 = !DISubroutineType(types: !1008)
!1008 = !{!996, !975}
!1009 = !DISubprogram(name: "new_unchecked<[u8; 4]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h56bd8136d5985c62E", scope: !996, file: !995, line: 88, type: !1007, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !978)
!1010 = !{!993}
!1011 = !DILocation(line: 88, column: 39, scope: !994, inlinedAt: !1012)
!1012 = !DILocation(line: 1007, column: 22, scope: !981, inlinedAt: !990)
!1013 = !DILocalVariable(name: "ptr", arg: 1, scope: !1014, file: !405, line: 197, type: !975)
!1014 = distinct !DISubprogram(name: "new_unchecked<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h9d43a1dc7bf409c9E", scope: !1000, file: !405, line: 197, type: !1015, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1017, retainedNodes: !1018)
!1015 = !DISubroutineType(types: !1016)
!1016 = !{!1000, !975}
!1017 = !DISubprogram(name: "new_unchecked<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h9d43a1dc7bf409c9E", scope: !1000, file: !405, line: 197, type: !1015, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !978)
!1018 = !{!1013}
!1019 = !DILocation(line: 197, column: 39, scope: !1014, inlinedAt: !1020)
!1020 = !DILocation(line: 90, column: 36, scope: !994, inlinedAt: !1012)
!1021 = !DILocalVariable(name: "ptr", arg: 1, scope: !1022, file: !405, line: 200, type: !975)
!1022 = !DILexicalBlockFile(scope: !1023, file: !405, discriminator: 0)
!1023 = distinct !DISubprogram(name: "runtime<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hc8a09bc67f1cde64E", scope: !473, file: !370, line: 2507, type: !1024, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1026)
!1024 = !DISubroutineType(types: !1025)
!1025 = !{null, !975}
!1026 = !{!1021}
!1027 = !DILocation(line: 200, column: 13, scope: !1022, inlinedAt: !1028)
!1028 = !DILocation(line: 2519, column: 13, scope: !1029, inlinedAt: !1020)
!1029 = !DILexicalBlockFile(scope: !1014, file: !370, discriminator: 0)
!1030 = !DILocalVariable(name: "self", arg: 1, scope: !1031, file: !453, line: 34, type: !975)
!1031 = distinct !DISubprogram(name: "is_null<[u8; 4]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h41caf89cbb86a747E", scope: !483, file: !453, line: 34, type: !1032, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1034)
!1032 = !DISubroutineType(types: !1033)
!1033 = !{!388, !975}
!1034 = !{!1030}
!1035 = !DILocation(line: 34, column: 26, scope: !1031, inlinedAt: !1036)
!1036 = !DILocation(line: 200, column: 138, scope: !1022, inlinedAt: !1028)
!1037 = !DILocation(line: 201, column: 13, scope: !1014, inlinedAt: !1020)
!1038 = !DILocation(line: 90, column: 18, scope: !994, inlinedAt: !1012)
!1039 = !DILocation(line: 1007, column: 9, scope: !981, inlinedAt: !990)
!1040 = !DILocation(line: 952, column: 6, scope: !969)
!1041 = !{i64 1}
!1042 = distinct !DISubprogram(name: "into_raw<[u8; 4], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h1a633042ce2ba591E", scope: !982, file: !970, line: 1051, type: !1043, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !987, retainedNodes: !1045)
!1043 = !DISubroutineType(types: !1044)
!1044 = !{!975, !205}
!1045 = !{!1046}
!1046 = !DILocalVariable(name: "b", arg: 1, scope: !1042, file: !970, line: 1051, type: !205)
!1047 = !DILocation(line: 1051, column: 21, scope: !1042)
!1048 = !DILocalVariable(name: "b", arg: 1, scope: !1049, file: !970, line: 1103, type: !205)
!1049 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 4], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h94d26d6ae9fec103E", scope: !982, file: !970, line: 1103, type: !1050, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !987, retainedNodes: !1056)
!1050 = !DISubroutineType(types: !1051)
!1051 = !{!1052, !205}
!1052 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 4], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1053, templateParams: !23, identifier: "2e6655cee8fa703661c5b1060b658df2")
!1053 = !{!1054, !1055}
!1054 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1052, file: !2, baseType: !975, size: 64, align: 64)
!1055 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1052, file: !2, baseType: !340, align: 8, offset: 64)
!1056 = !{!1048, !1057, !1059}
!1057 = !DILocalVariable(name: "leaked", scope: !1058, file: !970, line: 1104, type: !996, align: 8)
!1058 = distinct !DILexicalBlock(scope: !1049, file: !970, line: 1104, column: 9)
!1059 = !DILocalVariable(name: "alloc", scope: !1058, file: !970, line: 1104, type: !340, align: 1)
!1060 = !DILocation(line: 1103, column: 36, scope: !1049, inlinedAt: !1061)
!1061 = !DILocation(line: 1052, column: 9, scope: !1042)
!1062 = !DILocalVariable(name: "b", arg: 1, scope: !1063, file: !970, line: 1115, type: !205)
!1063 = distinct !DISubprogram(name: "into_unique<[u8; 4], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h2b06cb3e2b155e54E", scope: !982, file: !970, line: 1115, type: !1064, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !987, retainedNodes: !1070)
!1064 = !DISubroutineType(types: !1065)
!1065 = !{!1066, !205}
!1066 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 4]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1067, templateParams: !23, identifier: "b131019d29eba526e010a51e89d2b741")
!1067 = !{!1068, !1069}
!1068 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1066, file: !2, baseType: !996, size: 64, align: 64)
!1069 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1066, file: !2, baseType: !340, align: 8, offset: 64)
!1070 = !{!1062, !1071}
!1071 = !DILocalVariable(name: "alloc", scope: !1072, file: !970, line: 1121, type: !340, align: 1)
!1072 = distinct !DILexicalBlock(scope: !1063, file: !970, line: 1121, column: 9)
!1073 = !DILocation(line: 1115, column: 24, scope: !1063, inlinedAt: !1074)
!1074 = !DILocation(line: 1104, column: 31, scope: !1049, inlinedAt: !1061)
!1075 = !DILocalVariable(name: "src", scope: !1076, file: !246, line: 1146, type: !1083, align: 8)
!1076 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17he92035a6d8ae2fafE", scope: !35, file: !246, line: 1146, type: !1077, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1081, retainedNodes: !1080)
!1077 = !DISubroutineType(types: !1078)
!1078 = !{null, !1079}
!1079 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !340, size: 64, align: 64, dwarfAddressSpace: 0)
!1080 = !{!1075}
!1081 = !{!1082}
!1082 = !DITemplateTypeParameter(name: "T", type: !340)
!1083 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !340, size: 64, align: 64, dwarfAddressSpace: 0)
!1084 = !DILocation(line: 1146, column: 29, scope: !1076, inlinedAt: !1085)
!1085 = !DILocation(line: 1121, column: 30, scope: !1063, inlinedAt: !1074)
!1086 = !DILocalVariable(name: "b", arg: 1, scope: !1087, file: !970, line: 1174, type: !205)
!1087 = distinct !DISubprogram(name: "leak<[u8; 4], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17ha3edabd20e5a9f63E", scope: !982, file: !970, line: 1174, type: !1088, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !987, retainedNodes: !1091)
!1088 = !DISubroutineType(types: !1089)
!1089 = !{!1090, !205}
!1090 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 4]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1091 = !{!1086}
!1092 = !DILocation(line: 1174, column: 21, scope: !1087, inlinedAt: !1093)
!1093 = !DILocation(line: 1122, column: 23, scope: !1072, inlinedAt: !1074)
!1094 = !DILocalVariable(name: "value", arg: 1, scope: !1095, file: !1096, line: 70, type: !205)
!1095 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3ba32992680c295bE", scope: !1097, file: !1096, line: 70, type: !1101, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, declaration: !1103, retainedNodes: !1104)
!1096 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1097 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", scope: !1098, file: !2, size: 64, align: 64, elements: !1099, templateParams: !211, identifier: "92587e103982dc3d9485865bf3cd135")
!1098 = !DINamespace(name: "manually_drop", scope: !202)
!1099 = !{!1100}
!1100 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1097, file: !2, baseType: !205, size: 64, align: 64)
!1101 = !DISubroutineType(types: !1102)
!1102 = !{!1097, !205}
!1103 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h3ba32992680c295bE", scope: !1097, file: !1096, line: 70, type: !1101, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !211)
!1104 = !{!1094}
!1105 = !DILocation(line: 70, column: 22, scope: !1095, inlinedAt: !1106)
!1106 = !DILocation(line: 1178, column: 24, scope: !1087, inlinedAt: !1093)
!1107 = !DILocation(line: 1104, column: 22, scope: !1058, inlinedAt: !1061)
!1108 = !DILocation(line: 1121, column: 13, scope: !1072, inlinedAt: !1074)
!1109 = !DILocalVariable(name: "self", arg: 1, scope: !1110, file: !1096, line: 152, type: !1117)
!1110 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h6625dee930b06a11E", scope: !1111, file: !1096, line: 152, type: !1112, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !1116)
!1111 = !DINamespace(name: "{impl#2}", scope: !1098)
!1112 = !DISubroutineType(types: !1113)
!1113 = !{!1114, !1115}
!1114 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 4], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", baseType: !1097, size: 64, align: 64, dwarfAddressSpace: 0)
!1116 = !{!1109}
!1117 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 4], alloc::alloc::Global>>", baseType: !1097, size: 64, align: 64, dwarfAddressSpace: 0)
!1118 = !DILocation(line: 152, column: 14, scope: !1110, inlinedAt: !1106)
!1119 = !DILocalVariable(name: "self", scope: !1120, file: !995, line: 106, type: !996, align: 8)
!1120 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd55e1fa93df8f921E", scope: !996, file: !995, line: 106, type: !1121, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1123, retainedNodes: !1124)
!1121 = !DISubroutineType(types: !1122)
!1122 = !{!975, !996}
!1123 = !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd55e1fa93df8f921E", scope: !996, file: !995, line: 106, type: !1121, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !978)
!1124 = !{!1119}
!1125 = !DILocation(line: 106, column: 25, scope: !1120, inlinedAt: !1126)
!1126 = !DILocation(line: 1178, column: 52, scope: !1087, inlinedAt: !1093)
!1127 = !DILocation(line: 1104, column: 14, scope: !1058, inlinedAt: !1061)
!1128 = !DILocalVariable(name: "pointer", arg: 1, scope: !1129, file: !995, line: 194, type: !1000)
!1129 = distinct !DISubprogram(name: "from<[u8; 4]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17hc0bf46357a00b1b8E", scope: !1130, file: !995, line: 194, type: !1131, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1133)
!1130 = !DINamespace(name: "{impl#11}", scope: !997)
!1131 = !DISubroutineType(types: !1132)
!1132 = !{!996, !1000}
!1133 = !{!1128}
!1134 = !DILocation(line: 194, column: 13, scope: !1129, inlinedAt: !1135)
!1135 = !DILocation(line: 184, column: 9, scope: !1136, inlinedAt: !1142)
!1136 = distinct !DISubprogram(name: "from<[u8; 4]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h0a361eadac5b5b42E", scope: !1137, file: !995, line: 183, type: !1138, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1140)
!1137 = !DINamespace(name: "{impl#10}", scope: !997)
!1138 = !DISubroutineType(types: !1139)
!1139 = !{!996, !1090}
!1140 = !{!1141}
!1141 = !DILocalVariable(name: "reference", arg: 1, scope: !1136, file: !995, line: 183, type: !975)
!1142 = !DILocation(line: 1122, column: 10, scope: !1072, inlinedAt: !1074)
!1143 = !DILocalVariable(name: "self", scope: !1144, file: !995, line: 106, type: !996, align: 8)
!1144 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd55e1fa93df8f921E", scope: !996, file: !995, line: 106, type: !1121, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1123, retainedNodes: !1145)
!1145 = !{!1143}
!1146 = !DILocation(line: 106, column: 25, scope: !1144, inlinedAt: !1147)
!1147 = !DILocation(line: 1105, column: 17, scope: !1058, inlinedAt: !1061)
!1148 = !DILocalVariable(name: "self", arg: 1, scope: !1149, file: !405, line: 325, type: !1000)
!1149 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hae5c73f70b5acd97E", scope: !1000, file: !405, line: 325, type: !1150, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1152, retainedNodes: !1153)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!975, !1000}
!1152 = !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hae5c73f70b5acd97E", scope: !1000, file: !405, line: 325, type: !1150, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !978)
!1153 = !{!1148}
!1154 = !DILocation(line: 325, column: 25, scope: !1149, inlinedAt: !1155)
!1155 = !DILocation(line: 107, column: 22, scope: !1144, inlinedAt: !1147)
!1156 = !DILocation(line: 71, column: 9, scope: !1095, inlinedAt: !1106)
!1157 = !DILocalVariable(name: "self", arg: 1, scope: !1158, file: !405, line: 325, type: !1000)
!1158 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hae5c73f70b5acd97E", scope: !1000, file: !405, line: 325, type: !1150, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1152, retainedNodes: !1159)
!1159 = !{!1157}
!1160 = !DILocation(line: 325, column: 25, scope: !1158, inlinedAt: !1161)
!1161 = !DILocation(line: 107, column: 22, scope: !1120, inlinedAt: !1126)
!1162 = !DILocation(line: 326, column: 9, scope: !1158, inlinedAt: !1161)
!1163 = !DILocation(line: 183, column: 13, scope: !1136, inlinedAt: !1142)
!1164 = !DILocalVariable(name: "reference", arg: 1, scope: !1165, file: !405, line: 809, type: !975)
!1165 = distinct !DISubprogram(name: "from<[u8; 4]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h4ea1dd9e38dd2620E", scope: !1166, file: !405, line: 809, type: !1167, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1169)
!1166 = !DINamespace(name: "{impl#17}", scope: !306)
!1167 = !DISubroutineType(types: !1168)
!1168 = !{!1000, !1090}
!1169 = !{!1164}
!1170 = !DILocation(line: 809, column: 13, scope: !1165, inlinedAt: !1171)
!1171 = !DILocation(line: 184, column: 20, scope: !1136, inlinedAt: !1142)
!1172 = !DILocation(line: 811, column: 18, scope: !1165, inlinedAt: !1171)
!1173 = !DILocation(line: 326, column: 9, scope: !1149, inlinedAt: !1155)
!1174 = !DILocation(line: 1105, column: 9, scope: !1058, inlinedAt: !1061)
!1175 = !DILocation(line: 1053, column: 6, scope: !1042)
!1176 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h2a35fb8ae39554e6E", scope: !318, file: !283, line: 250, type: !1177, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1179)
!1177 = !DISubroutineType(types: !1178)
!1178 = !{null, !339, !406, !294}
!1179 = !{!1180, !1181, !1182}
!1180 = !DILocalVariable(name: "self", arg: 1, scope: !1176, file: !283, line: 250, type: !339)
!1181 = !DILocalVariable(name: "ptr", arg: 2, scope: !1176, file: !283, line: 250, type: !406)
!1182 = !DILocalVariable(name: "layout", arg: 3, scope: !1176, file: !283, line: 250, type: !294)
!1183 = !DILocation(line: 250, column: 26, scope: !1176)
!1184 = !DILocation(line: 250, column: 33, scope: !1176)
!1185 = !DILocalVariable(name: "self", arg: 1, scope: !1186, file: !405, line: 325, type: !406)
!1186 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !411, retainedNodes: !1187)
!1187 = !{!1185}
!1188 = !DILocation(line: 325, column: 25, scope: !1186, inlinedAt: !1189)
!1189 = !DILocation(line: 254, column: 34, scope: !1176)
!1190 = !DILocation(line: 250, column: 51, scope: !1176)
!1191 = !DILocalVariable(name: "self", arg: 1, scope: !1192, file: !348, line: 128, type: !686)
!1192 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !1193)
!1193 = !{!1191}
!1194 = !DILocation(line: 128, column: 23, scope: !1192, inlinedAt: !1195)
!1195 = !DILocation(line: 251, column: 19, scope: !1176)
!1196 = !DILocation(line: 251, column: 12, scope: !1176)
!1197 = !DILocation(line: 251, column: 9, scope: !1176)
!1198 = !DILocation(line: 326, column: 9, scope: !1186, inlinedAt: !1189)
!1199 = !DILocalVariable(name: "ptr", arg: 1, scope: !1200, file: !283, line: 116, type: !288)
!1200 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h7c8275af6c0918afE", scope: !284, file: !283, line: 116, type: !1201, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1203)
!1201 = !DISubroutineType(types: !1202)
!1202 = !{null, !288, !294}
!1203 = !{!1199, !1204}
!1204 = !DILocalVariable(name: "layout", scope: !1200, file: !283, line: 116, type: !294, align: 8)
!1205 = !DILocation(line: 116, column: 23, scope: !1200, inlinedAt: !1206)
!1206 = !DILocation(line: 254, column: 22, scope: !1176)
!1207 = !DILocation(line: 254, column: 44, scope: !1176)
!1208 = !DILocation(line: 116, column: 37, scope: !1200, inlinedAt: !1206)
!1209 = !DILocalVariable(name: "self", scope: !1210, file: !348, line: 128, type: !686, align: 8)
!1210 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !1211)
!1211 = !{!1209}
!1212 = !DILocation(line: 128, column: 23, scope: !1210, inlinedAt: !1213)
!1213 = !DILocation(line: 117, column: 41, scope: !1200, inlinedAt: !1206)
!1214 = !DILocalVariable(name: "self", scope: !1215, file: !348, line: 139, type: !686, align: 8)
!1215 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h20f3b654c3903accE", scope: !294, file: !348, line: 139, type: !681, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !699, retainedNodes: !1216)
!1216 = !{!1214}
!1217 = !DILocation(line: 139, column: 24, scope: !1215, inlinedAt: !1218)
!1218 = !DILocation(line: 117, column: 56, scope: !1200, inlinedAt: !1206)
!1219 = !DILocalVariable(name: "self", arg: 1, scope: !1220, file: !360, line: 95, type: !300)
!1220 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h88ad6518aadde1f4E", scope: !300, file: !360, line: 95, type: !737, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !739, retainedNodes: !1221)
!1221 = !{!1219}
!1222 = !DILocation(line: 95, column: 27, scope: !1220, inlinedAt: !1223)
!1223 = !DILocation(line: 140, column: 20, scope: !1215, inlinedAt: !1218)
!1224 = !DILocation(line: 96, column: 9, scope: !1220, inlinedAt: !1223)
!1225 = !DILocation(line: 117, column: 14, scope: !1200, inlinedAt: !1206)
!1226 = !DILocation(line: 256, column: 6, scope: !1176)
!1227 = distinct !DISubprogram(name: "drop<[u8; 4], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hf56cae9425986d55E", scope: !1228, file: !970, line: 1227, type: !1229, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !987, retainedNodes: !1232)
!1228 = !DINamespace(name: "{impl#8}", scope: !972)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{null, !1231}
!1231 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 4], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1232 = !{!1233, !1234, !1236}
!1233 = !DILocalVariable(name: "self", arg: 1, scope: !1227, file: !970, line: 1227, type: !1231)
!1234 = !DILocalVariable(name: "ptr", scope: !1235, file: !970, line: 1230, type: !996, align: 8)
!1235 = distinct !DILexicalBlock(scope: !1227, file: !970, line: 1230, column: 9)
!1236 = !DILocalVariable(name: "layout", scope: !1237, file: !970, line: 1233, type: !294, align: 8)
!1237 = distinct !DILexicalBlock(scope: !1235, file: !970, line: 1233, column: 13)
!1238 = !DILocation(line: 1227, column: 13, scope: !1227)
!1239 = !DILocation(line: 1233, column: 17, scope: !1237)
!1240 = !DILocalVariable(name: "self", arg: 1, scope: !1241, file: !348, line: 128, type: !686)
!1241 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h3a6530b19d148592E", scope: !294, file: !348, line: 128, type: !681, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !684, retainedNodes: !1242)
!1242 = !{!1240}
!1243 = !DILocation(line: 128, column: 23, scope: !1241, inlinedAt: !1244)
!1244 = !DILocation(line: 1234, column: 23, scope: !1237)
!1245 = !DILocalVariable(name: "self", arg: 1, scope: !1246, file: !405, line: 325, type: !406)
!1246 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !411, retainedNodes: !1247)
!1247 = !{!1245}
!1248 = !DILocation(line: 325, column: 25, scope: !1246, inlinedAt: !1249)
!1249 = !DILocation(line: 142, column: 60, scope: !1250, inlinedAt: !1263)
!1250 = distinct !DISubprogram(name: "cast<[u8; 4], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h1d98643178fd422dE", scope: !996, file: !995, line: 139, type: !1251, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1259, declaration: !1258, retainedNodes: !1261)
!1251 = !DISubroutineType(types: !1252)
!1252 = !{!1253, !996}
!1253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !997, file: !2, size: 64, align: 64, elements: !1254, templateParams: !314, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1254 = !{!1255, !1256}
!1255 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1253, file: !2, baseType: !406, size: 64, align: 64)
!1256 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1253, file: !2, baseType: !1257, align: 8)
!1257 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1006, file: !2, align: 8, elements: !23, templateParams: !314, identifier: "74c925ef05305f202bb19a00dc87a715")
!1258 = !DISubprogram(name: "cast<[u8; 4], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h1d98643178fd422dE", scope: !996, file: !995, line: 139, type: !1251, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1259)
!1259 = !{!979, !1260}
!1260 = !DITemplateTypeParameter(name: "U", type: !140)
!1261 = !{!1262}
!1262 = !DILocalVariable(name: "self", scope: !1250, file: !995, line: 139, type: !996, align: 8)
!1263 = !DILocation(line: 1235, column: 50, scope: !1237)
!1264 = !DILocalVariable(name: "unique", scope: !1265, file: !405, line: 796, type: !1253, align: 8)
!1265 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hec875478558b7599E", scope: !1266, file: !405, line: 796, type: !1267, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1269)
!1266 = !DINamespace(name: "{impl#16}", scope: !306)
!1267 = !DISubroutineType(types: !1268)
!1268 = !{!406, !1253}
!1269 = !{!1264}
!1270 = !DILocation(line: 796, column: 13, scope: !1265, inlinedAt: !1271)
!1271 = !DILocation(line: 1235, column: 35, scope: !1237)
!1272 = !DILocalVariable(name: "self", scope: !1273, file: !995, line: 106, type: !1253, align: 8)
!1273 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf89063d426f29a42E", scope: !1253, file: !995, line: 106, type: !1274, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !1276, retainedNodes: !1277)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{!288, !1253}
!1276 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hf89063d426f29a42E", scope: !1253, file: !995, line: 106, type: !1274, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!1277 = !{!1272}
!1278 = !DILocation(line: 106, column: 25, scope: !1273, inlinedAt: !1279)
!1279 = !DILocation(line: 799, column: 48, scope: !1265, inlinedAt: !1271)
!1280 = !DILocalVariable(name: "self", arg: 1, scope: !1281, file: !405, line: 325, type: !406)
!1281 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc8fe5c54153ab83cE", scope: !406, file: !405, line: 325, type: !409, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !411, retainedNodes: !1282)
!1282 = !{!1280}
!1283 = !DILocation(line: 325, column: 25, scope: !1281, inlinedAt: !1284)
!1284 = !DILocation(line: 107, column: 22, scope: !1273, inlinedAt: !1279)
!1285 = !DILocation(line: 1230, column: 13, scope: !1235)
!1286 = !DILocalVariable(name: "self", scope: !1287, file: !995, line: 106, type: !996, align: 8)
!1287 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hd55e1fa93df8f921E", scope: !996, file: !995, line: 106, type: !1121, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1123, retainedNodes: !1288)
!1288 = !{!1286}
!1289 = !DILocation(line: 106, column: 25, scope: !1287, inlinedAt: !1290)
!1290 = !DILocation(line: 1233, column: 52, scope: !1235)
!1291 = !DILocation(line: 139, column: 26, scope: !1250, inlinedAt: !1263)
!1292 = !DILocation(line: 1230, column: 19, scope: !1227)
!1293 = !DILocalVariable(name: "self", arg: 1, scope: !1294, file: !405, line: 325, type: !1000)
!1294 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hae5c73f70b5acd97E", scope: !1000, file: !405, line: 325, type: !1150, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1152, retainedNodes: !1295)
!1295 = !{!1293}
!1296 = !DILocation(line: 325, column: 25, scope: !1294, inlinedAt: !1297)
!1297 = !DILocation(line: 107, column: 22, scope: !1287, inlinedAt: !1290)
!1298 = !DILocalVariable(name: "self", arg: 1, scope: !1299, file: !405, line: 448, type: !1000)
!1299 = distinct !DISubprogram(name: "cast<[u8; 4], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3ca276656644142eE", scope: !1000, file: !405, line: 448, type: !1300, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1259, declaration: !1302, retainedNodes: !1303)
!1300 = !DISubroutineType(types: !1301)
!1301 = !{!406, !1000}
!1302 = !DISubprogram(name: "cast<[u8; 4], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h3ca276656644142eE", scope: !1000, file: !405, line: 448, type: !1300, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1259)
!1303 = !{!1298}
!1304 = !DILocation(line: 448, column: 26, scope: !1299, inlinedAt: !1305)
!1305 = !DILocation(line: 142, column: 53, scope: !1250, inlinedAt: !1263)
!1306 = !DILocalVariable(name: "self", arg: 1, scope: !1307, file: !405, line: 325, type: !1000)
!1307 = distinct !DISubprogram(name: "as_ptr<[u8; 4]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hae5c73f70b5acd97E", scope: !1000, file: !405, line: 325, type: !1150, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1152, retainedNodes: !1308)
!1308 = !{!1306}
!1309 = !DILocation(line: 325, column: 25, scope: !1307, inlinedAt: !1310)
!1310 = !DILocation(line: 450, column: 46, scope: !1299, inlinedAt: !1305)
!1311 = !DILocation(line: 1233, column: 48, scope: !1235)
!1312 = !DILocalVariable(name: "t", arg: 1, scope: !1313, file: !348, line: 197, type: !1003)
!1313 = distinct !DISubprogram(name: "for_value_raw<[u8; 4]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hc8a7f2920e17b428E", scope: !294, file: !348, line: 197, type: !1314, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, declaration: !1316, retainedNodes: !1317)
!1314 = !DISubroutineType(types: !1315)
!1315 = !{!294, !1003}
!1316 = !DISubprogram(name: "for_value_raw<[u8; 4]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hc8a7f2920e17b428E", scope: !294, file: !348, line: 197, type: !1314, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !978)
!1317 = !{!1312, !1318, !1320}
!1318 = !DILocalVariable(name: "size", scope: !1319, file: !348, line: 199, type: !9, align: 8)
!1319 = distinct !DILexicalBlock(scope: !1313, file: !348, line: 199, column: 9)
!1320 = !DILocalVariable(name: "align", scope: !1319, file: !348, line: 199, type: !9, align: 8)
!1321 = !DILocation(line: 197, column: 50, scope: !1313, inlinedAt: !1322)
!1322 = !DILocation(line: 1233, column: 26, scope: !1235)
!1323 = !DILocalVariable(name: "val", arg: 1, scope: !1324, file: !201, line: 392, type: !1003)
!1324 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 4]>", linkageName: "_ZN4core3mem15size_of_val_raw17h969d82fb23c21e00E", scope: !202, file: !201, line: 392, type: !1325, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1327)
!1325 = !DISubroutineType(types: !1326)
!1326 = !{!9, !1003}
!1327 = !{!1323}
!1328 = !DILocation(line: 392, column: 48, scope: !1324, inlinedAt: !1329)
!1329 = !DILocation(line: 199, column: 39, scope: !1313, inlinedAt: !1322)
!1330 = !DILocalVariable(name: "val", arg: 1, scope: !1331, file: !201, line: 534, type: !1003)
!1331 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 4]>", linkageName: "_ZN4core3mem16align_of_val_raw17ha08272628bea50b0E", scope: !202, file: !201, line: 534, type: !1325, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1332)
!1332 = !{!1330}
!1333 = !DILocation(line: 534, column: 49, scope: !1331, inlinedAt: !1334)
!1334 = !DILocation(line: 199, column: 64, scope: !1313, inlinedAt: !1322)
!1335 = !DILocation(line: 394, column: 14, scope: !1324, inlinedAt: !1329)
!1336 = !DILocation(line: 536, column: 14, scope: !1331, inlinedAt: !1334)
!1337 = !DILocation(line: 199, column: 38, scope: !1313, inlinedAt: !1322)
!1338 = !DILocation(line: 199, column: 14, scope: !1319, inlinedAt: !1322)
!1339 = !DILocalVariable(name: "size", arg: 1, scope: !1340, file: !348, line: 118, type: !9)
!1340 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h4432a9b8830e8f74E", scope: !294, file: !348, line: 118, type: !349, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !351, retainedNodes: !1341)
!1341 = !{!1339, !1342}
!1342 = !DILocalVariable(name: "align", arg: 2, scope: !1340, file: !348, line: 118, type: !9)
!1343 = !DILocation(line: 118, column: 51, scope: !1340, inlinedAt: !1344)
!1344 = !DILocation(line: 201, column: 18, scope: !1319, inlinedAt: !1322)
!1345 = !DILocation(line: 199, column: 20, scope: !1319, inlinedAt: !1322)
!1346 = !DILocation(line: 118, column: 64, scope: !1340, inlinedAt: !1344)
!1347 = !DILocalVariable(name: "align", arg: 1, scope: !1348, file: !360, line: 77, type: !9)
!1348 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h8bfe0dca1872aa29E", scope: !300, file: !360, line: 77, type: !361, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !363, retainedNodes: !1349)
!1349 = !{!1347}
!1350 = !DILocation(line: 77, column: 39, scope: !1348, inlinedAt: !1351)
!1351 = !DILocation(line: 120, column: 40, scope: !1340, inlinedAt: !1344)
!1352 = !DILocalVariable(name: "align", arg: 1, scope: !1353, file: !360, line: 80, type: !9)
!1353 = !DILexicalBlockFile(scope: !1354, file: !360, discriminator: 0)
!1354 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !371, file: !370, line: 2507, type: !373, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1355)
!1355 = !{!1352}
!1356 = !DILocation(line: 80, column: 13, scope: !1353, inlinedAt: !1357)
!1357 = !DILocation(line: 2519, column: 13, scope: !1358, inlinedAt: !1351)
!1358 = !DILexicalBlockFile(scope: !1348, file: !370, discriminator: 0)
!1359 = !DILocalVariable(name: "self", arg: 1, scope: !1360, file: !381, line: 1267, type: !9)
!1360 = !DILexicalBlockFile(scope: !1361, file: !381, discriminator: 0)
!1361 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !384, file: !383, line: 2169, type: !386, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1362)
!1362 = !{!1359}
!1363 = !DILocation(line: 1267, column: 5, scope: !1360, inlinedAt: !1364)
!1364 = !DILocation(line: 82, column: 41, scope: !1353, inlinedAt: !1357)
!1365 = !DILocalVariable(name: "self", arg: 1, scope: !1366, file: !381, line: 1267, type: !9)
!1366 = !DILexicalBlockFile(scope: !1367, file: !381, discriminator: 0)
!1367 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !384, file: !383, line: 106, type: !395, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1368)
!1368 = !{!1365}
!1369 = !DILocation(line: 1267, column: 5, scope: !1366, inlinedAt: !1370)
!1370 = !DILocation(line: 2170, column: 18, scope: !1361, inlinedAt: !1364)
!1371 = !DILocation(line: 120, column: 18, scope: !1340, inlinedAt: !1344)
!1372 = !DILocation(line: 129, column: 9, scope: !1241, inlinedAt: !1244)
!1373 = !DILocation(line: 1234, column: 16, scope: !1237)
!1374 = !DILocation(line: 1234, column: 13, scope: !1237)
!1375 = !DILocation(line: 450, column: 41, scope: !1299, inlinedAt: !1305)
!1376 = !DILocalVariable(name: "ptr", arg: 1, scope: !1377, file: !405, line: 197, type: !288)
!1377 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !466, retainedNodes: !1378)
!1378 = !{!1376}
!1379 = !DILocation(line: 197, column: 39, scope: !1377, inlinedAt: !1380)
!1380 = !DILocation(line: 450, column: 18, scope: !1299, inlinedAt: !1305)
!1381 = !DILocalVariable(name: "ptr", arg: 1, scope: !1382, file: !405, line: 200, type: !288)
!1382 = !DILexicalBlockFile(scope: !1383, file: !405, discriminator: 0)
!1383 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6abf1f22f1d2c291E", scope: !473, file: !370, line: 2507, type: !475, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1384)
!1384 = !{!1381}
!1385 = !DILocation(line: 200, column: 13, scope: !1382, inlinedAt: !1386)
!1386 = !DILocation(line: 2519, column: 13, scope: !1387, inlinedAt: !1380)
!1387 = !DILexicalBlockFile(scope: !1377, file: !370, discriminator: 0)
!1388 = !DILocalVariable(name: "self", arg: 1, scope: !1389, file: !453, line: 34, type: !288)
!1389 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1390)
!1390 = !{!1388}
!1391 = !DILocation(line: 34, column: 26, scope: !1389, inlinedAt: !1392)
!1392 = !DILocation(line: 200, column: 138, scope: !1382, inlinedAt: !1386)
!1393 = !DILocation(line: 201, column: 13, scope: !1377, inlinedAt: !1380)
!1394 = !DILocation(line: 326, column: 9, scope: !1246, inlinedAt: !1249)
!1395 = !DILocalVariable(name: "ptr", arg: 1, scope: !1396, file: !995, line: 88, type: !288)
!1396 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h3294368f0ca21fd6E", scope: !1253, file: !995, line: 88, type: !1397, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !1399, retainedNodes: !1400)
!1397 = !DISubroutineType(types: !1398)
!1398 = !{!1253, !288}
!1399 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h3294368f0ca21fd6E", scope: !1253, file: !995, line: 88, type: !1397, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !314)
!1400 = !{!1395}
!1401 = !DILocation(line: 88, column: 39, scope: !1396, inlinedAt: !1402)
!1402 = !DILocation(line: 142, column: 18, scope: !1250, inlinedAt: !1263)
!1403 = !DILocalVariable(name: "ptr", arg: 1, scope: !1404, file: !405, line: 197, type: !288)
!1404 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !466, retainedNodes: !1405)
!1405 = !{!1403}
!1406 = !DILocation(line: 197, column: 39, scope: !1404, inlinedAt: !1407)
!1407 = !DILocation(line: 90, column: 36, scope: !1396, inlinedAt: !1402)
!1408 = !DILocalVariable(name: "ptr", arg: 1, scope: !1409, file: !405, line: 200, type: !288)
!1409 = !DILexicalBlockFile(scope: !1410, file: !405, discriminator: 0)
!1410 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6abf1f22f1d2c291E", scope: !473, file: !370, line: 2507, type: !475, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1411)
!1411 = !{!1408}
!1412 = !DILocation(line: 200, column: 13, scope: !1409, inlinedAt: !1413)
!1413 = !DILocation(line: 2519, column: 13, scope: !1414, inlinedAt: !1407)
!1414 = !DILexicalBlockFile(scope: !1404, file: !370, discriminator: 0)
!1415 = !DILocalVariable(name: "self", arg: 1, scope: !1416, file: !453, line: 34, type: !288)
!1416 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1417)
!1417 = !{!1415}
!1418 = !DILocation(line: 34, column: 26, scope: !1416, inlinedAt: !1419)
!1419 = !DILocation(line: 200, column: 138, scope: !1409, inlinedAt: !1413)
!1420 = !DILocation(line: 201, column: 13, scope: !1404, inlinedAt: !1407)
!1421 = !DILocation(line: 326, column: 9, scope: !1281, inlinedAt: !1284)
!1422 = !DILocalVariable(name: "ptr", arg: 1, scope: !1423, file: !405, line: 197, type: !288)
!1423 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h724637fad5deb183E", scope: !406, file: !405, line: 197, type: !464, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, declaration: !466, retainedNodes: !1424)
!1424 = !{!1422}
!1425 = !DILocation(line: 197, column: 39, scope: !1423, inlinedAt: !1426)
!1426 = !DILocation(line: 799, column: 18, scope: !1265, inlinedAt: !1271)
!1427 = !DILocalVariable(name: "ptr", arg: 1, scope: !1428, file: !405, line: 200, type: !288)
!1428 = !DILexicalBlockFile(scope: !1429, file: !405, discriminator: 0)
!1429 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6abf1f22f1d2c291E", scope: !473, file: !370, line: 2507, type: !475, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1430)
!1430 = !{!1427}
!1431 = !DILocation(line: 200, column: 13, scope: !1428, inlinedAt: !1432)
!1432 = !DILocation(line: 2519, column: 13, scope: !1433, inlinedAt: !1426)
!1433 = !DILexicalBlockFile(scope: !1423, file: !370, discriminator: 0)
!1434 = !DILocalVariable(name: "self", arg: 1, scope: !1435, file: !453, line: 34, type: !288)
!1435 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h35c5122808aa55eeE", scope: !483, file: !453, line: 34, type: !484, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !314, retainedNodes: !1436)
!1436 = !{!1434}
!1437 = !DILocation(line: 34, column: 26, scope: !1435, inlinedAt: !1438)
!1438 = !DILocation(line: 200, column: 138, scope: !1428, inlinedAt: !1432)
!1439 = !DILocation(line: 201, column: 13, scope: !1423, inlinedAt: !1426)
!1440 = !DILocation(line: 1235, column: 17, scope: !1237)
!1441 = !DILocation(line: 1238, column: 6, scope: !1227)
!1442 = distinct !DISubprogram(name: "main", linkageName: "_ZN32b47_strchr_freed_string_uaf_read4main17h3628b4e9cd35c481E", scope: !1444, file: !1443, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1445)
!1443 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "30978038b009f4ffaa6fac77124ef86d")
!1444 = !DINamespace(name: "b47_strchr_freed_string_uaf_read", scope: null)
!1445 = !{!1446}
!1446 = !DILocalVariable(name: "string", scope: !1447, file: !1443, line: 10, type: !975, align: 8)
!1447 = distinct !DILexicalBlock(scope: !1442, file: !1443, line: 10, column: 5)
!1448 = !DILocation(line: 10, column: 41, scope: !1442)
!1449 = !DILocation(line: 10, column: 32, scope: !1442)
!1450 = !DILocalVariable(name: "x", arg: 1, scope: !1451, file: !970, line: 215, type: !206)
!1451 = distinct !DISubprogram(name: "new<[u8; 4]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hae28e2d4ef9d2cdfE", scope: !1452, file: !970, line: 215, type: !1453, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !978, retainedNodes: !1455)
!1452 = !DINamespace(name: "{impl#0}", scope: !972)
!1453 = !DISubroutineType(types: !1454)
!1454 = !{!205, !206}
!1455 = !{!1450}
!1456 = !DILocation(line: 215, column: 16, scope: !1451, inlinedAt: !1457)
!1457 = distinct !DILocation(line: 10, column: 32, scope: !1442)
!1458 = !DILocation(line: 217, column: 9, scope: !1451, inlinedAt: !1457)
!1459 = !DILocation(line: 215, column: 5, scope: !1451, inlinedAt: !1457)
!1460 = !DILocation(line: 217, column: 18, scope: !1451, inlinedAt: !1457)
!1461 = !DILocation(line: 10, column: 18, scope: !1442)
!1462 = !DILocation(line: 10, column: 9, scope: !1447)
!1463 = !DILocation(line: 12, column: 14, scope: !1447)
!1464 = !DILocation(line: 12, column: 9, scope: !1447)
!1465 = !DILocalVariable(name: "self", arg: 1, scope: !1466, file: !453, line: 58, type: !975)
!1466 = distinct !DISubprogram(name: "cast<[u8; 4], u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h6747276e792d655dE", scope: !483, file: !453, line: 58, type: !1467, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1259, retainedNodes: !1469)
!1467 = !DISubroutineType(types: !1468)
!1468 = !{!288, !975}
!1469 = !{!1465}
!1470 = !DILocation(line: 58, column: 26, scope: !1466, inlinedAt: !1471)
!1471 = distinct !DILocation(line: 13, column: 26, scope: !1447)
!1472 = !DILocalVariable(name: "self", arg: 1, scope: !1473, file: !453, line: 58, type: !288)
!1473 = distinct !DISubprogram(name: "cast<u8, i8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hb69f91b0eff72e66E", scope: !483, file: !453, line: 58, type: !1474, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1477, retainedNodes: !1476)
!1474 = !DISubroutineType(types: !1475)
!1475 = !{!264, !288}
!1476 = !{!1472}
!1477 = !{!315, !1478}
!1478 = !DITemplateTypeParameter(name: "U", type: !265)
!1479 = !DILocation(line: 58, column: 26, scope: !1473, inlinedAt: !1480)
!1480 = distinct !DILocation(line: 13, column: 26, scope: !1447)
!1481 = !DILocation(line: 13, column: 19, scope: !1447)
!1482 = !DILocation(line: 13, column: 9, scope: !1447)
!1483 = !DILocation(line: 15, column: 2, scope: !1442)
