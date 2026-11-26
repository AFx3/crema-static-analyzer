; ModuleID = '/tmp/project/target/debug/deps/b25_memcmp_freed_right_uaf-4ff9a141ecb8ae44.ll'
source_filename = "40g6j4hmw3utksoc"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h49cb33f9d03e2414E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5219cfdc0ab15c47E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfd26cd2478cdd16eE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfd26cd2478cdd16eE" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h27f6ef20946f4a79E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17h52e1d753af91bbfdE(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hcb353fa438e93be9E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfd26cd2478cdd16eE"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h27f6ef20946f4a79E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h84ed0b41e8237185E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h708d5290dbf04bdbE(ptr align 1 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !210, metadata !DIExpression()), !dbg !213
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h56df69f6d16f129dE"(ptr align 8 %_x), !dbg !214
  ret void, !dbg !215
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5219cfdc0ab15c47E"(ptr %_1) unnamed_addr #2 !dbg !216 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !226, metadata !DIExpression()), !dbg !230
  %0 = load ptr, ptr %_1, align 8, !dbg !230, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hed981a3e9418a417E(ptr %0), !dbg !230
  ret i32 %_0, !dbg !230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h52e1d753af91bbfdE(ptr %_1) unnamed_addr #2 !dbg !231 {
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
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hed981a3e9418a417E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !238 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !242, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !243, metadata !DIExpression()), !dbg !244
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfd26cd2478cdd16eE"(ptr align 8 %_1)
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
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h56df69f6d16f129dE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !245 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !252
  %_6 = load ptr, ptr %_1, align 8, !dbg !252, !noundef !23
  br label %bb3, !dbg !252

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h20f94cc8d71edaaaE"(ptr align 8 %_1), !dbg !252
  ret void, !dbg !252

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h20f94cc8d71edaaaE"(ptr align 8 %_1) #13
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h49cb33f9d03e2414E"(ptr align 8 %_1) unnamed_addr #2 !dbg !253 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !257, metadata !DIExpression()), !dbg !260
  ret void, !dbg !260
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core4hint9black_box17h17095c9b2ff6dc8aE(i32 %dummy) unnamed_addr #2 !dbg !261 {
start:
  %0 = alloca i32, align 4
  %dummy.dbg.spill = alloca i32, align 4
  store i32 %dummy, ptr %dummy.dbg.spill, align 4
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !265, metadata !DIExpression()), !dbg !268
  store i32 %dummy, ptr %0, align 4, !dbg !269
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !269, !srcloc !131
  %_0 = load i32, ptr %0, align 4, !dbg !269, !noundef !23
  ret i32 %_0, !dbg !270
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h84ed0b41e8237185E"() unnamed_addr #2 !dbg !271 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !276, metadata !DIExpression()), !dbg !278
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !278
  ret i8 0, !dbg !279
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17hd3158fbf4ac121f5E(i64 %size, i64 %align) unnamed_addr #2 !dbg !280 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !314
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !340, metadata !DIExpression()), !dbg !314
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !314
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !288, metadata !DIExpression()), !dbg !343
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !344, metadata !DIExpression()), !dbg !352
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !314
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !289, metadata !DIExpression()), !dbg !354
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !351, metadata !DIExpression()), !dbg !355
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !356, metadata !DIExpression()), !dbg !363
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !365, metadata !DIExpression()), !dbg !374
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !377, metadata !DIExpression()), !dbg !388
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !390, metadata !DIExpression()), !dbg !397
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !290, metadata !DIExpression()), !dbg !399
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !341, metadata !DIExpression()), !dbg !400
  call void @llvm.dbg.declare(metadata ptr %self, metadata !401, metadata !DIExpression()), !dbg !411
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !420
  store i64 %size, ptr %0, align 8, !dbg !420
  store i64 %align, ptr %layout, align 8, !dbg !420
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !421
  %2 = load i64, ptr %1, align 8, !dbg !421, !range !422, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !421
  %4 = load i64, ptr %3, align 8, !dbg !421, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h36bbf1a7834ec863E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !421
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !421
  %6 = load ptr, ptr %_4, align 8, !dbg !423, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !423
  %8 = icmp eq i64 %7, 0, !dbg !423
  %_5 = select i1 %8, i64 1, i64 0, !dbg !423
  %9 = icmp eq i64 %_5, 0, !dbg !424
  br i1 %9, label %bb3, label %bb1, !dbg !424

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !425
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !425, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !425
  %ptr.1 = load i64, ptr %11, align 8, !dbg !425, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !425
  store ptr %ptr.0, ptr %12, align 8, !dbg !425
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !425
  store i64 %ptr.1, ptr %13, align 8, !dbg !425
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !301, metadata !DIExpression()), !dbg !426
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !418, metadata !DIExpression()), !dbg !427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !428, metadata !DIExpression()), !dbg !434
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !436, metadata !DIExpression()), !dbg !446
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !448
  store ptr %ptr.0, ptr %14, align 8, !dbg !448
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !448
  store i64 %ptr.1, ptr %15, align 8, !dbg !448
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !449, metadata !DIExpression()), !dbg !457
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !459
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !460, metadata !DIExpression()), !dbg !466
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !468, metadata !DIExpression()), !dbg !476
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !479, metadata !DIExpression()), !dbg !485
  store ptr %ptr.0, ptr %self, align 8, !dbg !487
  %_16 = load ptr, ptr %self, align 8, !dbg !488, !noundef !23
  ret ptr %_16, !dbg !489

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !490
  %17 = load i64, ptr %16, align 8, !dbg !490, !range !422, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !490
  %19 = load i64, ptr %18, align 8, !dbg !490, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !490
  unreachable, !dbg !490

bb2:                                              ; No predecessors!
  unreachable, !dbg !423
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h36bbf1a7834ec863E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !491 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !505, metadata !DIExpression()), !dbg !527
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !528
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !535, metadata !DIExpression()), !dbg !528
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !537
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !543, metadata !DIExpression()), !dbg !537
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !545
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !554, metadata !DIExpression()), !dbg !545
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !556
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !561, metadata !DIExpression()), !dbg !556
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !569, metadata !DIExpression()), !dbg !607
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !609, metadata !DIExpression()), !dbg !637
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !639, metadata !DIExpression()), !dbg !661
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !657, metadata !DIExpression()), !dbg !663
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !664, metadata !DIExpression()), !dbg !673
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !673
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !496, metadata !DIExpression()), !dbg !675
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !673
  store i64 %layout.0, ptr %1, align 8, !dbg !673
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !673
  store i64 %layout.1, ptr %2, align 8, !dbg !673
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !497, metadata !DIExpression()), !dbg !676
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !673
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !677, metadata !DIExpression()), !dbg !685
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !673
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !687, metadata !DIExpression()), !dbg !693
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !673
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !695, metadata !DIExpression()), !dbg !699
  %3 = zext i1 %zeroed to i8, !dbg !673
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !673
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !498, metadata !DIExpression()), !dbg !701
  call void @llvm.dbg.declare(metadata ptr %data, metadata !534, metadata !DIExpression()), !dbg !702
  call void @llvm.dbg.declare(metadata ptr %data, metadata !703, metadata !DIExpression()), !dbg !706
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !501, metadata !DIExpression()), !dbg !708
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !634, metadata !DIExpression()), !dbg !709
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !604, metadata !DIExpression()), !dbg !710
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !711
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !499, metadata !DIExpression()), !dbg !712
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !713, metadata !DIExpression()), !dbg !717
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !719, metadata !DIExpression()), !dbg !723
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !725, metadata !DIExpression()), !dbg !729
  %4 = icmp eq i64 %layout.1, 0, !dbg !731
  br i1 %4, label %bb2, label %bb1, !dbg !731

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !732
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !733, metadata !DIExpression()), !dbg !739
  store i64 %layout.0, ptr %_18, align 8, !dbg !741
  %_19 = load i64, ptr %_18, align 8, !dbg !741, !range !422, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !741
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !741
  %_22 = and i1 %_20, %_21, !dbg !741
  call void @llvm.assume(i1 %_22), !dbg !741
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !741
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !742, metadata !DIExpression()), !dbg !747
  %ptr = inttoptr i64 %_19 to ptr, !dbg !749
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !749
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !750, metadata !DIExpression()), !dbg !753
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !755, metadata !DIExpression()), !dbg !759
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !762, metadata !DIExpression()), !dbg !765
  store ptr %ptr, ptr %data, align 8, !dbg !767
  %_27 = load ptr, ptr %data, align 8, !dbg !768, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !768
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !542, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !770, metadata !DIExpression()), !dbg !777
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !779
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !553, metadata !DIExpression()), !dbg !780
  store ptr %_27, ptr %_30, align 8, !dbg !781
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !781
  store i64 0, ptr %5, align 8, !dbg !781
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !782
  %7 = load ptr, ptr %6, align 8, !dbg !782, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !782
  %9 = load i64, ptr %8, align 8, !dbg !782, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !782
  store ptr %7, ptr %10, align 8, !dbg !782
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !782
  store i64 %9, ptr %11, align 8, !dbg !782
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !782
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !782, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !782
  %ptr.1 = load i64, ptr %13, align 8, !dbg !782, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !782
  store ptr %ptr.0, ptr %14, align 8, !dbg !782
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !782
  store i64 %ptr.1, ptr %15, align 8, !dbg !782
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !783, metadata !DIExpression()), !dbg !789
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !791, metadata !DIExpression()), !dbg !797
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !800, metadata !DIExpression()), !dbg !805
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !807
  store ptr %ptr.0, ptr %16, align 8, !dbg !807
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !807
  store i64 %ptr.1, ptr %17, align 8, !dbg !807
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !808
  %19 = load ptr, ptr %18, align 8, !dbg !808, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !808
  %21 = load i64, ptr %20, align 8, !dbg !808, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !808
  store ptr %19, ptr %22, align 8, !dbg !808
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !808
  store i64 %21, ptr %23, align 8, !dbg !808
  br label %bb10, !dbg !809

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !810

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !811
  %25 = load ptr, ptr %24, align 8, !dbg !811, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !811
  %27 = load i64, ptr %26, align 8, !dbg !811
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !811
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !811
  ret { ptr, i64 } %29, !dbg !811

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !567, metadata !DIExpression()), !dbg !813
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !814, metadata !DIExpression()), !dbg !817
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !819, metadata !DIExpression()), !dbg !822
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !567, metadata !DIExpression()), !dbg !813
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !814, metadata !DIExpression()), !dbg !817
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !812
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !819, metadata !DIExpression()), !dbg !822
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !824, metadata !DIExpression()), !dbg !827
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !829
  store i8 %30, ptr %0, align 1, !dbg !829
  %_40 = load i8, ptr %0, align 1, !dbg !829, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !830
  %_45 = load i64, ptr %_44, align 8, !dbg !830, !range !422, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !830
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !830
  %_48 = and i1 %_46, %_47, !dbg !830
  call void @llvm.assume(i1 %_48), !dbg !830
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !831
  store ptr %31, ptr %raw_ptr, align 8, !dbg !831
  br label %bb5, !dbg !832

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !833
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !834, metadata !DIExpression()), !dbg !837
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !833
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !839, metadata !DIExpression()), !dbg !842
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !833
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !844, metadata !DIExpression()), !dbg !847
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !833
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !834, metadata !DIExpression()), !dbg !837
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !833
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !839, metadata !DIExpression()), !dbg !842
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !833
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !844, metadata !DIExpression()), !dbg !847
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !849, metadata !DIExpression()), !dbg !852
  store i64 %layout.0, ptr %_35, align 8, !dbg !854
  %_36 = load i64, ptr %_35, align 8, !dbg !854, !range !422, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !854
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !854
  %_39 = and i1 %_37, %_38, !dbg !854
  call void @llvm.assume(i1 %_39), !dbg !854
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !855
  store ptr %32, ptr %raw_ptr, align 8, !dbg !855
  br label %bb5, !dbg !832

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !856, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !856
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !857, metadata !DIExpression()), !dbg !863
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !864, metadata !DIExpression()), !dbg !867
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !869, metadata !DIExpression()), !dbg !873
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !875, metadata !DIExpression()), !dbg !880
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !882, metadata !DIExpression()), !dbg !885
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !887, metadata !DIExpression()), !dbg !890
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !892, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !899, metadata !DIExpression()), !dbg !902
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !904
  %_50 = icmp eq i64 %_52, 0, !dbg !905
  %_49 = xor i1 %_50, true, !dbg !906
  br i1 %_49, label %bb14, label %bb15, !dbg !906

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !907
  br label %bb16, !dbg !908

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !909
  %33 = load ptr, ptr %_51, align 8, !dbg !910, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !910
  br label %bb16, !dbg !908

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !911, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !911
  %36 = icmp eq i64 %35, 0, !dbg !911
  %_56 = select i1 %36, i64 0, i64 1, !dbg !911
  %37 = icmp eq i64 %_56, 0, !dbg !912
  br i1 %37, label %bb17, label %bb18, !dbg !912

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !913
  br label %bb19, !dbg !914

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !915, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !915
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !605, metadata !DIExpression()), !dbg !916
  store ptr %v, ptr %self6, align 8, !dbg !917
  br label %bb19, !dbg !918

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !919, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !919
  %40 = icmp eq i64 %39, 0, !dbg !919
  %_58 = select i1 %40, i64 1, i64 0, !dbg !919
  %41 = icmp eq i64 %_58, 0, !dbg !920
  br i1 %41, label %bb21, label %bb20, !dbg !920

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !921, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !921
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !635, metadata !DIExpression()), !dbg !922
  store ptr %v24, ptr %_8, align 8, !dbg !923
  br label %bb6, !dbg !924

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !925
  br label %bb6, !dbg !926

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !638, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !638
  %44 = icmp eq i64 %43, 0, !dbg !638
  %_12 = select i1 %44, i64 1, i64 0, !dbg !638
  %45 = icmp eq i64 %_12, 0, !dbg !638
  br i1 %45, label %bb7, label %bb9, !dbg !638

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !638, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !638
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !503, metadata !DIExpression()), !dbg !927
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !525, metadata !DIExpression()), !dbg !928
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !716, metadata !DIExpression()), !dbg !929
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !930, metadata !DIExpression()), !dbg !933
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !935
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !722, metadata !DIExpression()), !dbg !936
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !937, metadata !DIExpression()), !dbg !940
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !942
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !728, metadata !DIExpression()), !dbg !943
  store ptr %ptr26, ptr %_65, align 8, !dbg !944
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !944
  store i64 %layout.1, ptr %46, align 8, !dbg !944
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !945
  %48 = load ptr, ptr %47, align 8, !dbg !945, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !945
  %50 = load i64, ptr %49, align 8, !dbg !945, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !945
  store ptr %48, ptr %51, align 8, !dbg !945
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !945
  store i64 %50, ptr %52, align 8, !dbg !945
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !945
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !945, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !945
  %ptr.131 = load i64, ptr %54, align 8, !dbg !945, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !945
  store ptr %ptr.030, ptr %55, align 8, !dbg !945
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !945
  store i64 %ptr.131, ptr %56, align 8, !dbg !945
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !946, metadata !DIExpression()), !dbg !949
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !951, metadata !DIExpression()), !dbg !955
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !958, metadata !DIExpression()), !dbg !961
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !963
  store ptr %ptr.030, ptr %57, align 8, !dbg !963
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !963
  store i64 %ptr.131, ptr %58, align 8, !dbg !963
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !964
  %60 = load ptr, ptr %59, align 8, !dbg !964, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !964
  %62 = load i64, ptr %61, align 8, !dbg !964, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !964
  store ptr %60, ptr %63, align 8, !dbg !964
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !964
  store i64 %62, ptr %64, align 8, !dbg !964
  br label %bb10, !dbg !965

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !966
  br label %bb10, !dbg !811

bb8:                                              ; No predecessors!
  unreachable, !dbg !638
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h1063046e1c0ee858E"(ptr %raw) unnamed_addr #2 !dbg !967 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !978, metadata !DIExpression()), !dbg !987
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !987
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !975, metadata !DIExpression()), !dbg !989
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !984, metadata !DIExpression()), !dbg !990
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !991, metadata !DIExpression()), !dbg !1009
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1011, metadata !DIExpression()), !dbg !1017
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1019, metadata !DIExpression()), !dbg !1025
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1028, metadata !DIExpression()), !dbg !1033
  store ptr %raw, ptr %_3, align 8, !dbg !1035
  %0 = load ptr, ptr %_3, align 8, !dbg !1036, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1036
  %1 = load ptr, ptr %_2, align 8, !dbg !1037, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1037
  %2 = load ptr, ptr %_0, align 8, !dbg !1038, !nonnull !23, !align !1039, !noundef !23
  ret ptr %2, !dbg !1038
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hcfffda75f2de5059E"(ptr align 1 %b) unnamed_addr #2 !dbg !1040 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1044, metadata !DIExpression()), !dbg !1045
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1046, metadata !DIExpression()), !dbg !1058
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1060, metadata !DIExpression()), !dbg !1071
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1073, metadata !DIExpression()), !dbg !1082
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1084, metadata !DIExpression()), !dbg !1090
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1092, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1057, metadata !DIExpression()), !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1069, metadata !DIExpression()), !dbg !1106
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1107, metadata !DIExpression()), !dbg !1116
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1117, metadata !DIExpression()), !dbg !1123
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1055, metadata !DIExpression()), !dbg !1125
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1126, metadata !DIExpression()), !dbg !1132
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1141, metadata !DIExpression()), !dbg !1144
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1146, metadata !DIExpression()), !dbg !1152
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1125
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1141, metadata !DIExpression()), !dbg !1144
  store ptr %b, ptr %self, align 8, !dbg !1154
  %self1 = load ptr, ptr %self, align 8, !dbg !1104, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1104
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1117, metadata !DIExpression()), !dbg !1123
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1155, metadata !DIExpression()), !dbg !1158
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1160
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1139, metadata !DIExpression()), !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1162, metadata !DIExpression()), !dbg !1168
  store ptr %self1, ptr %leaked, align 8, !dbg !1170
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1171, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1172
  %_0 = load ptr, ptr %_2, align 8, !dbg !1059, !noundef !23
  ret ptr %_0, !dbg !1173
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he49d7a4e140ff0e0E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1174 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1178, metadata !DIExpression()), !dbg !1181
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1179, metadata !DIExpression()), !dbg !1182
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1183, metadata !DIExpression()), !dbg !1186
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1180, metadata !DIExpression()), !dbg !1188
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1189, metadata !DIExpression()), !dbg !1192
  %2 = icmp eq i64 %layout.1, 0, !dbg !1194
  br i1 %2, label %bb2, label %bb1, !dbg !1194

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1195

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1196
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1197, metadata !DIExpression()), !dbg !1203
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1202, metadata !DIExpression()), !dbg !1206
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1207, metadata !DIExpression()), !dbg !1210
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1212, metadata !DIExpression()), !dbg !1215
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1202, metadata !DIExpression()), !dbg !1206
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1207, metadata !DIExpression()), !dbg !1210
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1205
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1212, metadata !DIExpression()), !dbg !1215
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1217, metadata !DIExpression()), !dbg !1220
  store i64 %layout.0, ptr %_8, align 8, !dbg !1222
  %_9 = load i64, ptr %_8, align 8, !dbg !1222, !range !422, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1222
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1222
  %_12 = and i1 %_10, %_11, !dbg !1222
  call void @llvm.assume(i1 %_12), !dbg !1222
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1223
  br label %bb3, !dbg !1195

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1224
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h20f94cc8d71edaaaE"(ptr align 8 %self) unnamed_addr #2 !dbg !1225 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1231, metadata !DIExpression()), !dbg !1236
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1234, metadata !DIExpression()), !dbg !1237
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1238, metadata !DIExpression()), !dbg !1241
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1243, metadata !DIExpression()), !dbg !1246
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1262, metadata !DIExpression()), !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1270, metadata !DIExpression()), !dbg !1276
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1278, metadata !DIExpression()), !dbg !1281
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1270, metadata !DIExpression()), !dbg !1276
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1262, metadata !DIExpression()), !dbg !1268
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1232, metadata !DIExpression()), !dbg !1283
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1284, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1260, metadata !DIExpression()), !dbg !1289
  %ptr = load ptr, ptr %self, align 8, !dbg !1290, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1290
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1232, metadata !DIExpression()), !dbg !1283
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1284, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1291, metadata !DIExpression()), !dbg !1294
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1260, metadata !DIExpression()), !dbg !1289
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1296, metadata !DIExpression()), !dbg !1302
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1304, metadata !DIExpression()), !dbg !1307
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1309
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1310, metadata !DIExpression()), !dbg !1319
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1321, metadata !DIExpression()), !dbg !1326
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1328, metadata !DIExpression()), !dbg !1331
  store i64 8, ptr %1, align 8, !dbg !1333
  %_10 = load i64, ptr %1, align 8, !dbg !1333, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1334
  %_11 = load i64, ptr %0, align 8, !dbg !1334, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1335
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1316, metadata !DIExpression()), !dbg !1336
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1337, metadata !DIExpression()), !dbg !1341
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1335
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1318, metadata !DIExpression()), !dbg !1343
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1340, metadata !DIExpression()), !dbg !1344
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1345, metadata !DIExpression()), !dbg !1348
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1350, metadata !DIExpression()), !dbg !1354
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1357, metadata !DIExpression()), !dbg !1361
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1363, metadata !DIExpression()), !dbg !1367
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1369
  store i64 %_10, ptr %2, align 8, !dbg !1369
  store i64 %_11, ptr %layout, align 8, !dbg !1369
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1370
  %_5 = load i64, ptr %3, align 8, !dbg !1370, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1371
  br i1 %4, label %bb3, label %bb1, !dbg !1371

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1372

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1373
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1374, metadata !DIExpression()), !dbg !1377
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1379, metadata !DIExpression()), !dbg !1383
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1386, metadata !DIExpression()), !dbg !1389
  store ptr %ptr, ptr %self1, align 8, !dbg !1391
  %_22 = load ptr, ptr %self1, align 8, !dbg !1392, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1392
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1393, metadata !DIExpression()), !dbg !1399
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1401, metadata !DIExpression()), !dbg !1404
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1406, metadata !DIExpression()), !dbg !1410
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1413, metadata !DIExpression()), !dbg !1416
  store ptr %_22, ptr %unique, align 8, !dbg !1418
  %_27 = load ptr, ptr %unique, align 8, !dbg !1419, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1419
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1420, metadata !DIExpression()), !dbg !1423
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1425, metadata !DIExpression()), !dbg !1429
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1432, metadata !DIExpression()), !dbg !1435
  store ptr %_27, ptr %_8, align 8, !dbg !1437
  %5 = load ptr, ptr %_8, align 8, !dbg !1438, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1438
  %7 = load i64, ptr %6, align 8, !dbg !1438, !range !422, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1438
  %9 = load i64, ptr %8, align 8, !dbg !1438, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he49d7a4e140ff0e0E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1438
  br label %bb4, !dbg !1372

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1439
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN26b25_memcmp_freed_right_uaf4main17h04d0d4ffe8004eb5E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1440 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i2 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i1 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %4 = alloca { ptr, i32 }, align 8
  %_20 = alloca i8, align 1
  %_5 = alloca [8 x i8], align 1
  %_2 = alloca [8 x i8], align 1
  %a = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %a, metadata !1444, metadata !DIExpression()), !dbg !1448
  store i8 0, ptr %_20, align 1, !dbg !1449
  %5 = getelementptr inbounds [8 x i8], ptr %_2, i64 0, i64 0, !dbg !1450
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 1, i64 8, i1 false), !dbg !1450
  store i8 1, ptr %_20, align 1, !dbg !1451
  %6 = load i64, ptr %_2, align 1, !dbg !1451
  store i64 %6, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i2, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i2, metadata !1452, metadata !DIExpression()), !dbg !1458
  %_4.i3 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hd3158fbf4ac121f5E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit5" unwind label %cleanup.i4, !dbg !1460

cleanup.i4:                                       ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !1461, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1461
  %13 = load i32, ptr %12, align 8, !dbg !1461, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !1461
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !1461
  resume { ptr, i32 } %15, !dbg !1461

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit5": ; preds = %start
  %16 = load <8 x i8>, ptr %x.i2, align 1, !dbg !1462
  store <8 x i8> %16, ptr %_4.i3, align 1, !dbg !1462
  store ptr %_4.i3, ptr %a, align 8, !dbg !1451
  %17 = getelementptr inbounds [8 x i8], ptr %_5, i64 0, i64 0, !dbg !1463
  call void @llvm.memset.p0.i64(ptr align 1 %17, i8 2, i64 8, i1 false), !dbg !1463
  %18 = load i64, ptr %_5, align 1, !dbg !1464
  store i64 %18, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1452, metadata !DIExpression()), !dbg !1465
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hd3158fbf4ac121f5E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit" unwind label %cleanup.i, !dbg !1467

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit5"
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %2, align 8
  %22 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %21, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8, !dbg !1468, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !1468
  %25 = load i32, ptr %24, align 8, !dbg !1468, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !1468
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !1468
  br label %cleanup.body

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit5"
  %28 = load <8 x i8>, ptr %x.i, align 1, !dbg !1469
  store <8 x i8> %28, ptr %_4.i, align 1, !dbg !1469
  br label %bb2, !dbg !1470

bb13:                                             ; preds = %cleanup.body
  %29 = load i8, ptr %_20, align 1, !dbg !1471, !range !1472, !noundef !23
  %30 = trunc i8 %29 to i1, !dbg !1471
  br i1 %30, label %bb12, label %bb11, !dbg !1471

cleanup:                                          ; preds = %bb9, %bb8, %bb7, %bb4, %bb3, %bb2
  %31 = landingpad { ptr, i32 }
          cleanup
  br label %cleanup.body

cleanup.body:                                     ; preds = %cleanup, %cleanup.i
  %eh.lpad-body = phi { ptr, i32 } [ %31, %cleanup ], [ %27, %cleanup.i ]
  %32 = extractvalue { ptr, i32 } %eh.lpad-body, 0
  %33 = extractvalue { ptr, i32 } %eh.lpad-body, 1
  %34 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %32, ptr %34, align 8
  %35 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %33, ptr %35, align 8
  br label %bb13

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E.exit"
  %b = invoke ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hcfffda75f2de5059E"(ptr align 1 %_4.i)
          to label %bb3 unwind label %cleanup, !dbg !1473

bb3:                                              ; preds = %bb2
  store ptr %b, ptr %b.dbg.spill, align 8, !dbg !1473
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1446, metadata !DIExpression()), !dbg !1474
  %_7 = invoke align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h1063046e1c0ee858E"(ptr %b)
          to label %bb4 unwind label %cleanup, !dbg !1475

bb4:                                              ; preds = %bb3
  invoke void @_ZN4core3mem4drop17h708d5290dbf04bdbE(ptr align 1 %_7)
          to label %bb5 unwind label %cleanup, !dbg !1476

bb5:                                              ; preds = %bb4
  %_21 = load ptr, ptr %a, align 8, !dbg !1477, !noundef !23
  store ptr %_21, ptr %self.dbg.spill.i1, align 8
  %36 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i1, i32 0, i32 1
  store i64 8, ptr %36, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !1478, metadata !DIExpression()), !dbg !1490
  br label %bb6, !dbg !1492

bb6:                                              ; preds = %bb5
  store ptr %b, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1493, metadata !DIExpression()), !dbg !1498
  br label %bb7, !dbg !1500

bb7:                                              ; preds = %bb6
  %_10 = invoke i32 @memcmp(ptr %_21, ptr %b, i64 8)
          to label %bb8 unwind label %cleanup, !dbg !1501

bb8:                                              ; preds = %bb7
  %_9 = invoke i32 @_ZN4core4hint9black_box17h17095c9b2ff6dc8aE(i32 %_10)
          to label %bb9 unwind label %cleanup, !dbg !1502

bb9:                                              ; preds = %bb8
  store i8 0, ptr %_20, align 1, !dbg !1503
  %_19 = load ptr, ptr %a, align 8, !dbg !1503, !nonnull !23, !align !1039, !noundef !23
  invoke void @_ZN4core3mem4drop17h708d5290dbf04bdbE(ptr align 1 %_19)
          to label %bb10 unwind label %cleanup, !dbg !1504

bb10:                                             ; preds = %bb9
  store i8 0, ptr %_20, align 1, !dbg !1471
  ret void, !dbg !1505

bb11:                                             ; preds = %bb12, %bb13
  %37 = load ptr, ptr %4, align 8, !dbg !1506, !noundef !23
  %38 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !1506
  %39 = load i32, ptr %38, align 8, !dbg !1506, !noundef !23
  %40 = insertvalue { ptr, i32 } poison, ptr %37, 0, !dbg !1506
  %41 = insertvalue { ptr, i32 } %40, i32 %39, 1, !dbg !1506
  resume { ptr, i32 } %41, !dbg !1506

bb12:                                             ; preds = %bb13
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h56df69f6d16f129dE"(ptr align 8 %a) #13
          to label %bb11 unwind label %terminate, !dbg !1471

terminate:                                        ; preds = %bb12
  %42 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %43 = extractvalue { ptr, i32 } %42, 0
  %44 = extractvalue { ptr, i32 } %42, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !1506
  unreachable, !dbg !1506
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
declare i32 @memcmp(ptr, ptr, i64) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hcb353fa438e93be9E(ptr @_ZN26b25_memcmp_freed_right_uaf4main17h04d0d4ffe8004eb5E, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/40g6j4hmw3utksoc", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h27f6ef20946f4a79E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hbe31e5555ae3e2feE", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 341889}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hcb353fa438e93be9E", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfd26cd2478cdd16eE", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he6580cded7ae3962E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217he6580cded7ae3962E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h03dcdcc4c579a440E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h03dcdcc4c579a440E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h708d5290dbf04bdbE", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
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
!216 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5219cfdc0ab15c47E", scope: !218, file: !217, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !224)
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
!231 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h52e1d753af91bbfdE", scope: !218, file: !217, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !232)
!232 = !{!233, !234}
!233 = !DILocalVariable(arg: 1, scope: !231, file: !217, line: 250, type: !20)
!234 = !DILocalVariable(arg: 2, scope: !231, file: !217, line: 250, type: !7)
!235 = !{!236, !229}
!236 = !DITemplateTypeParameter(name: "Self", type: !20)
!237 = !DILocation(line: 250, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hed981a3e9418a417E", scope: !218, file: !217, line: 250, type: !239, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !241)
!239 = !DISubroutineType(types: !240)
!240 = !{!160, !14}
!241 = !{!242, !243}
!242 = !DILocalVariable(arg: 1, scope: !238, file: !217, line: 250, type: !14)
!243 = !DILocalVariable(arg: 2, scope: !238, file: !217, line: 250, type: !7)
!244 = !DILocation(line: 250, column: 5, scope: !238)
!245 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h56df69f6d16f129dE", scope: !35, file: !246, line: 497, type: !247, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !250)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!250 = !{!251}
!251 = !DILocalVariable(arg: 1, scope: !245, file: !246, line: 497, type: !249)
!252 = !DILocation(line: 497, column: 1, scope: !245)
!253 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h49cb33f9d03e2414E", scope: !35, file: !246, line: 497, type: !254, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !258, retainedNodes: !256)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !223}
!256 = !{!257}
!257 = !DILocalVariable(arg: 1, scope: !253, file: !246, line: 497, type: !223)
!258 = !{!259}
!259 = !DITemplateTypeParameter(name: "T", type: !14)
!260 = !DILocation(line: 497, column: 1, scope: !253)
!261 = distinct !DISubprogram(name: "black_box<i32>", linkageName: "_ZN4core4hint9black_box17h17095c9b2ff6dc8aE", scope: !120, file: !119, line: 292, type: !262, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !264)
!262 = !DISubroutineType(types: !263)
!263 = !{!160, !160}
!264 = !{!265}
!265 = !DILocalVariable(name: "dummy", arg: 1, scope: !261, file: !119, line: 292, type: !160)
!266 = !{!267}
!267 = !DITemplateTypeParameter(name: "T", type: !160)
!268 = !DILocation(line: 292, column: 27, scope: !261)
!269 = !DILocation(line: 293, column: 5, scope: !261)
!270 = !DILocation(line: 294, column: 2, scope: !261)
!271 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h84ed0b41e8237185E", scope: !272, file: !169, line: 2252, type: !273, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !275)
!272 = !DINamespace(name: "{impl#53}", scope: !171)
!273 = !DISubroutineType(types: !274)
!274 = !{!170, !7}
!275 = !{!276, !277}
!276 = !DILocalVariable(name: "self", scope: !271, file: !169, line: 2252, type: !7, align: 1)
!277 = !DILocalVariable(arg: 1, scope: !271, file: !169, line: 2252, type: !7)
!278 = !DILocation(line: 2252, column: 15, scope: !271)
!279 = !DILocation(line: 2254, column: 6, scope: !271)
!280 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17hd3158fbf4ac121f5E", scope: !282, file: !281, line: 328, type: !284, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !287)
!281 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!282 = !DINamespace(name: "alloc", scope: !283)
!283 = !DINamespace(name: "alloc", scope: null)
!284 = !DISubroutineType(types: !285)
!285 = !{!286, !9, !9}
!286 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!287 = !{!288, !289, !290, !301}
!288 = !DILocalVariable(name: "size", arg: 1, scope: !280, file: !281, line: 328, type: !9)
!289 = !DILocalVariable(name: "align", arg: 2, scope: !280, file: !281, line: 328, type: !9)
!290 = !DILocalVariable(name: "layout", scope: !291, file: !281, line: 329, type: !292, align: 8)
!291 = distinct !DILexicalBlock(scope: !280, file: !281, line: 329, column: 5)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !293, file: !2, size: 128, align: 64, elements: !295, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!293 = !DINamespace(name: "layout", scope: !294)
!294 = !DINamespace(name: "alloc", scope: !36)
!295 = !{!296, !297}
!296 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !292, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !292, file: !2, baseType: !298, size: 64, align: 64)
!298 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !34, file: !2, size: 64, align: 64, elements: !299, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!299 = !{!300}
!300 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !298, file: !2, baseType: !33, size: 64, align: 64)
!301 = !DILocalVariable(name: "ptr", scope: !302, file: !281, line: 331, type: !303, align: 8)
!302 = distinct !DILexicalBlock(scope: !291, file: !281, line: 331, column: 9)
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !304, file: !2, size: 128, align: 64, elements: !305, templateParams: !312, identifier: "ea95251820f559e0bdd42ec243da4f79")
!304 = !DINamespace(name: "non_null", scope: !35)
!305 = !{!306}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !303, file: !2, baseType: !307, size: 128, align: 64)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !308, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!308 = !{!309, !311}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !307, file: !2, baseType: !310, size: 64, align: 64)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !307, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!312 = !{!313}
!313 = !DITemplateTypeParameter(name: "T", type: !140)
!314 = !DILocation(line: 240, column: 17, scope: !315, inlinedAt: !342)
!315 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h4a4d2ba90c6b32b0E", scope: !316, file: !281, line: 240, type: !317, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !339)
!316 = !DINamespace(name: "{impl#1}", scope: !282)
!317 = !DISubroutineType(types: !318)
!318 = !{!319, !337, !292}
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !320, file: !2, size: 128, align: 64, elements: !321, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!320 = !DINamespace(name: "result", scope: !36)
!321 = !{!322}
!322 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !319, file: !2, size: 128, align: 64, elements: !323, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !336)
!323 = !{!324, !332}
!324 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !322, file: !2, baseType: !325, size: 128, align: 64)
!325 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !319, file: !2, size: 128, align: 64, elements: !326, templateParams: !328, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!326 = !{!327}
!327 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !325, file: !2, baseType: !303, size: 128, align: 64)
!328 = !{!329, !330}
!329 = !DITemplateTypeParameter(name: "T", type: !303)
!330 = !DITemplateTypeParameter(name: "E", type: !331)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !294, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!332 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !322, file: !2, baseType: !333, size: 128, align: 64, extraData: i128 0)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !319, file: !2, size: 128, align: 64, elements: !334, templateParams: !328, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!334 = !{!335}
!335 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !333, file: !2, baseType: !331, align: 8)
!336 = !DIDerivedType(tag: DW_TAG_member, scope: !319, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!337 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !338, size: 64, align: 64, dwarfAddressSpace: 0)
!338 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !282, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!339 = !{!340, !341}
!340 = !DILocalVariable(name: "self", scope: !315, file: !281, line: 240, type: !337, align: 8)
!341 = !DILocalVariable(name: "layout", arg: 2, scope: !315, file: !281, line: 240, type: !292)
!342 = !DILocation(line: 330, column: 18, scope: !291)
!343 = !DILocation(line: 328, column: 27, scope: !280)
!344 = !DILocalVariable(name: "size", arg: 1, scope: !345, file: !346, line: 118, type: !9)
!345 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha841da0b6340d254E", scope: !292, file: !346, line: 118, type: !347, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !349, retainedNodes: !350)
!346 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!347 = !DISubroutineType(types: !348)
!348 = !{!292, !9, !9}
!349 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha841da0b6340d254E", scope: !292, file: !346, line: 118, type: !347, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!350 = !{!344, !351}
!351 = !DILocalVariable(name: "align", arg: 2, scope: !345, file: !346, line: 118, type: !9)
!352 = !DILocation(line: 118, column: 51, scope: !345, inlinedAt: !353)
!353 = !DILocation(line: 329, column: 27, scope: !280)
!354 = !DILocation(line: 328, column: 40, scope: !280)
!355 = !DILocation(line: 118, column: 64, scope: !345, inlinedAt: !353)
!356 = !DILocalVariable(name: "align", arg: 1, scope: !357, file: !358, line: 77, type: !9)
!357 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd75d5a4c862bd81eE", scope: !298, file: !358, line: 77, type: !359, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !361, retainedNodes: !362)
!358 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!359 = !DISubroutineType(types: !360)
!360 = !{!298, !9}
!361 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd75d5a4c862bd81eE", scope: !298, file: !358, line: 77, type: !359, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!362 = !{!356}
!363 = !DILocation(line: 77, column: 39, scope: !357, inlinedAt: !364)
!364 = !DILocation(line: 120, column: 40, scope: !345, inlinedAt: !353)
!365 = !DILocalVariable(name: "align", arg: 1, scope: !366, file: !358, line: 80, type: !9)
!366 = !DILexicalBlockFile(scope: !367, file: !358, discriminator: 0)
!367 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !369, file: !368, line: 2507, type: !371, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !373)
!368 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!369 = !DINamespace(name: "new_unchecked", scope: !370)
!370 = !DINamespace(name: "{impl#0}", scope: !34)
!371 = !DISubroutineType(types: !372)
!372 = !{null, !9}
!373 = !{!365}
!374 = !DILocation(line: 80, column: 13, scope: !366, inlinedAt: !375)
!375 = !DILocation(line: 2519, column: 13, scope: !376, inlinedAt: !364)
!376 = !DILexicalBlockFile(scope: !357, file: !368, discriminator: 0)
!377 = !DILocalVariable(name: "self", arg: 1, scope: !378, file: !379, line: 1267, type: !9)
!378 = !DILexicalBlockFile(scope: !380, file: !379, discriminator: 0)
!379 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!380 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !382, file: !381, line: 2169, type: !384, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !387)
!381 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!382 = !DINamespace(name: "{impl#11}", scope: !383)
!383 = !DINamespace(name: "num", scope: !36)
!384 = !DISubroutineType(types: !385)
!385 = !{!386, !9}
!386 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!387 = !{!377}
!388 = !DILocation(line: 1267, column: 5, scope: !378, inlinedAt: !389)
!389 = !DILocation(line: 82, column: 41, scope: !366, inlinedAt: !375)
!390 = !DILocalVariable(name: "self", arg: 1, scope: !391, file: !379, line: 1267, type: !9)
!391 = !DILexicalBlockFile(scope: !392, file: !379, discriminator: 0)
!392 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !382, file: !381, line: 106, type: !393, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !396)
!393 = !DISubroutineType(types: !394)
!394 = !{!395, !9}
!395 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!396 = !{!390}
!397 = !DILocation(line: 1267, column: 5, scope: !391, inlinedAt: !398)
!398 = !DILocation(line: 2170, column: 18, scope: !380, inlinedAt: !389)
!399 = !DILocation(line: 329, column: 9, scope: !291)
!400 = !DILocation(line: 240, column: 24, scope: !315, inlinedAt: !342)
!401 = !DILocalVariable(name: "self", arg: 1, scope: !402, file: !403, line: 325, type: !404)
!402 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !410)
!403 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!404 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !304, file: !2, size: 64, align: 64, elements: !405, templateParams: !312, identifier: "90e58bc23055dca9c3925004006e86")
!405 = !{!406}
!406 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !404, file: !2, baseType: !139, size: 64, align: 64)
!407 = !DISubroutineType(types: !408)
!408 = !{!286, !404}
!409 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!410 = !{!401}
!411 = !DILocation(line: 325, column: 25, scope: !402, inlinedAt: !412)
!412 = !DILocation(line: 582, column: 32, scope: !413, inlinedAt: !419)
!413 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h3989199c426d2f03E", scope: !303, file: !403, line: 581, type: !414, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !416, retainedNodes: !417)
!414 = !DISubroutineType(types: !415)
!415 = !{!286, !303}
!416 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h3989199c426d2f03E", scope: !303, file: !403, line: 581, type: !414, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!417 = !{!418}
!418 = !DILocalVariable(name: "self", arg: 1, scope: !413, file: !403, line: 581, type: !303)
!419 = !DILocation(line: 331, column: 24, scope: !302)
!420 = !DILocation(line: 120, column: 18, scope: !345, inlinedAt: !353)
!421 = !DILocation(line: 241, column: 9, scope: !315, inlinedAt: !342)
!422 = !{i64 1, i64 -9223372036854775807}
!423 = !DILocation(line: 330, column: 11, scope: !291)
!424 = !DILocation(line: 330, column: 5, scope: !291)
!425 = !DILocation(line: 331, column: 12, scope: !291)
!426 = !DILocation(line: 331, column: 12, scope: !302)
!427 = !DILocation(line: 581, column: 29, scope: !413, inlinedAt: !419)
!428 = !DILocalVariable(name: "self", arg: 1, scope: !429, file: !403, line: 561, type: !303)
!429 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h5ee3d73cbcaaca30E", scope: !303, file: !403, line: 561, type: !430, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !432, retainedNodes: !433)
!430 = !DISubroutineType(types: !431)
!431 = !{!404, !303}
!432 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h5ee3d73cbcaaca30E", scope: !303, file: !403, line: 561, type: !430, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!433 = !{!428}
!434 = !DILocation(line: 561, column: 34, scope: !429, inlinedAt: !435)
!435 = !DILocation(line: 582, column: 14, scope: !413, inlinedAt: !419)
!436 = !DILocalVariable(name: "self", arg: 1, scope: !437, file: !403, line: 325, type: !303)
!437 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3e095345a01d85baE", scope: !303, file: !403, line: 325, type: !438, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !444, retainedNodes: !445)
!438 = !DISubroutineType(types: !439)
!439 = !{!440, !303}
!440 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !441, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!441 = !{!442, !443}
!442 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !440, file: !2, baseType: !310, size: 64, align: 64)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !440, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!444 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3e095345a01d85baE", scope: !303, file: !403, line: 325, type: !438, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!445 = !{!436}
!446 = !DILocation(line: 325, column: 25, scope: !437, inlinedAt: !447)
!447 = !DILocation(line: 563, column: 46, scope: !429, inlinedAt: !435)
!448 = !DILocation(line: 326, column: 9, scope: !437, inlinedAt: !447)
!449 = !DILocalVariable(name: "self", arg: 1, scope: !450, file: !451, line: 2015, type: !440)
!450 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h2d6d96d23fa6e2d7E", scope: !452, file: !451, line: 2015, type: !454, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !456)
!451 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!452 = !DINamespace(name: "{impl#1}", scope: !453)
!453 = !DINamespace(name: "mut_ptr", scope: !35)
!454 = !DISubroutineType(types: !455)
!455 = !{!286, !440}
!456 = !{!449}
!457 = !DILocation(line: 2015, column: 29, scope: !450, inlinedAt: !458)
!458 = !DILocation(line: 563, column: 55, scope: !429, inlinedAt: !435)
!459 = !DILocation(line: 2016, column: 9, scope: !450, inlinedAt: !458)
!460 = !DILocalVariable(name: "ptr", arg: 1, scope: !461, file: !403, line: 197, type: !286)
!461 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !465)
!462 = !DISubroutineType(types: !463)
!463 = !{!404, !286}
!464 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!465 = !{!460}
!466 = !DILocation(line: 197, column: 39, scope: !461, inlinedAt: !467)
!467 = !DILocation(line: 563, column: 18, scope: !429, inlinedAt: !435)
!468 = !DILocalVariable(name: "ptr", arg: 1, scope: !469, file: !403, line: 200, type: !286)
!469 = !DILexicalBlockFile(scope: !470, file: !403, discriminator: 0)
!470 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h56e8e0cbe2560dafE", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !475)
!471 = !DINamespace(name: "new_unchecked", scope: !472)
!472 = !DINamespace(name: "{impl#3}", scope: !304)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !286}
!475 = !{!468}
!476 = !DILocation(line: 200, column: 13, scope: !469, inlinedAt: !477)
!477 = !DILocation(line: 2519, column: 13, scope: !478, inlinedAt: !467)
!478 = !DILexicalBlockFile(scope: !461, file: !368, discriminator: 0)
!479 = !DILocalVariable(name: "self", arg: 1, scope: !480, file: !451, line: 34, type: !286)
!480 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !484)
!481 = !DINamespace(name: "{impl#0}", scope: !453)
!482 = !DISubroutineType(types: !483)
!483 = !{!386, !286}
!484 = !{!479}
!485 = !DILocation(line: 34, column: 26, scope: !480, inlinedAt: !486)
!486 = !DILocation(line: 200, column: 138, scope: !469, inlinedAt: !477)
!487 = !DILocation(line: 201, column: 13, scope: !461, inlinedAt: !467)
!488 = !DILocation(line: 326, column: 9, scope: !402, inlinedAt: !412)
!489 = !DILocation(line: 334, column: 2, scope: !280)
!490 = !DILocation(line: 332, column: 19, scope: !291)
!491 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h36bbf1a7834ec863E", scope: !338, file: !281, line: 176, type: !492, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !494, retainedNodes: !495)
!492 = !DISubroutineType(types: !493)
!493 = !{!319, !337, !292, !386}
!494 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h36bbf1a7834ec863E", scope: !338, file: !281, line: 176, type: !492, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!495 = !{!496, !497, !498, !499, !501, !503, !505, !525}
!496 = !DILocalVariable(name: "self", arg: 1, scope: !491, file: !281, line: 176, type: !337)
!497 = !DILocalVariable(name: "layout", arg: 2, scope: !491, file: !281, line: 176, type: !292)
!498 = !DILocalVariable(name: "zeroed", arg: 3, scope: !491, file: !281, line: 176, type: !386)
!499 = !DILocalVariable(name: "size", scope: !500, file: !281, line: 180, type: !9, align: 8)
!500 = distinct !DILexicalBlock(scope: !491, file: !281, line: 180, column: 13)
!501 = !DILocalVariable(name: "raw_ptr", scope: !502, file: !281, line: 181, type: !286, align: 8)
!502 = distinct !DILexicalBlock(scope: !500, file: !281, line: 181, column: 17)
!503 = !DILocalVariable(name: "ptr", scope: !504, file: !281, line: 182, type: !404, align: 8)
!504 = distinct !DILexicalBlock(scope: !502, file: !281, line: 182, column: 17)
!505 = !DILocalVariable(name: "residual", scope: !506, file: !281, line: 182, type: !507, align: 1)
!506 = distinct !DILexicalBlock(scope: !502, file: !281, line: 182, column: 66)
!507 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !320, file: !2, align: 8, elements: !508, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!508 = !{!509}
!509 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !507, file: !2, align: 8, elements: !510, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!510 = !{!511, !521}
!511 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !509, file: !2, baseType: !512, align: 8)
!512 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !507, file: !2, align: 8, elements: !513, templateParams: !519, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!513 = !{!514}
!514 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !512, file: !2, baseType: !515, align: 8)
!515 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !516, file: !2, align: 8, elements: !517, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!516 = !DINamespace(name: "convert", scope: !36)
!517 = !{!518}
!518 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !515, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!519 = !{!520, !330}
!520 = !DITemplateTypeParameter(name: "T", type: !515)
!521 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !509, file: !2, baseType: !522, align: 8)
!522 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !507, file: !2, align: 8, elements: !523, templateParams: !519, identifier: "2d78e01b790a412d9e5db3ec421de039")
!523 = !{!524}
!524 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !522, file: !2, baseType: !331, align: 8)
!525 = !DILocalVariable(name: "val", scope: !526, file: !281, line: 182, type: !404, align: 8)
!526 = distinct !DILexicalBlock(scope: !502, file: !281, line: 182, column: 27)
!527 = !DILocation(line: 182, column: 66, scope: !506)
!528 = !DILocation(line: 517, column: 57, scope: !529, inlinedAt: !536)
!529 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h0e16a3ef911323e7E", scope: !303, file: !403, line: 517, type: !530, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !532, retainedNodes: !533)
!530 = !DISubroutineType(types: !531)
!531 = !{!303, !404, !9}
!532 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h0e16a3ef911323e7E", scope: !303, file: !403, line: 517, type: !530, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!533 = !{!534, !535}
!534 = !DILocalVariable(name: "data", arg: 1, scope: !529, file: !403, line: 517, type: !404)
!535 = !DILocalVariable(name: "len", scope: !529, file: !403, line: 517, type: !9, align: 8)
!536 = !DILocation(line: 178, column: 21, scope: !491)
!537 = !DILocation(line: 773, column: 56, scope: !538, inlinedAt: !544)
!538 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hcf1eaf1d3c9dfb0aE", scope: !35, file: !246, line: 773, type: !539, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !541)
!539 = !DISubroutineType(types: !540)
!540 = !{!440, !286, !9}
!541 = !{!542, !543}
!542 = !DILocalVariable(name: "data", arg: 1, scope: !538, file: !246, line: 773, type: !286)
!543 = !DILocalVariable(name: "len", scope: !538, file: !246, line: 773, type: !9, align: 8)
!544 = !DILocation(line: 519, column: 38, scope: !529, inlinedAt: !536)
!545 = !DILocation(line: 130, column: 5, scope: !546, inlinedAt: !555)
!546 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hd0e7d66546d897c8E", scope: !548, file: !547, line: 128, type: !549, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !552)
!547 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!548 = !DINamespace(name: "metadata", scope: !35)
!549 = !DISubroutineType(types: !550)
!550 = !{!440, !551, !9}
!551 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!552 = !{!553, !554}
!553 = !DILocalVariable(name: "data_address", arg: 1, scope: !546, file: !547, line: 129, type: !551)
!554 = !DILocalVariable(name: "metadata", scope: !546, file: !547, line: 130, type: !9, align: 8)
!555 = !DILocation(line: 774, column: 5, scope: !538, inlinedAt: !544)
!556 = !DILocation(line: 1536, column: 32, scope: !557, inlinedAt: !562)
!557 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h590fdfec328aedb1E", scope: !35, file: !246, line: 1536, type: !558, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !560)
!558 = !DISubroutineType(types: !559)
!559 = !{!140, !139}
!560 = !{!561}
!561 = !DILocalVariable(name: "src", scope: !557, file: !246, line: 1536, type: !139, align: 8)
!562 = !DILocation(line: 96, column: 9, scope: !563, inlinedAt: !568)
!563 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h2c57a774e153903aE", scope: !282, file: !281, line: 92, type: !564, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !566)
!564 = !DISubroutineType(types: !565)
!565 = !{!286, !292}
!566 = !{!567}
!567 = !DILocalVariable(name: "layout", scope: !563, file: !281, line: 92, type: !292, align: 8)
!568 = !DILocation(line: 181, column: 73, scope: !500)
!569 = !DILocalVariable(name: "err", scope: !570, file: !571, line: 1207, type: !331, align: 1)
!570 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hacde88f13ac508e4E", scope: !572, file: !571, line: 1207, type: !586, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !596, declaration: !602, retainedNodes: !603)
!571 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!572 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !573, file: !2, size: 64, align: 64, elements: !574, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!573 = !DINamespace(name: "option", scope: !36)
!574 = !{!575}
!575 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !572, file: !2, size: 64, align: 64, elements: !576, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !585)
!576 = !{!577, !581}
!577 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !575, file: !2, baseType: !578, size: 64, align: 64, extraData: i128 0)
!578 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !572, file: !2, size: 64, align: 64, elements: !23, templateParams: !579, identifier: "153bcace1956b6211e8959704a624e41")
!579 = !{!580}
!580 = !DITemplateTypeParameter(name: "T", type: !404)
!581 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !575, file: !2, baseType: !582, size: 64, align: 64)
!582 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !572, file: !2, size: 64, align: 64, elements: !583, templateParams: !579, identifier: "7dd11dd161ed51293720a52a1a2243b")
!583 = !{!584}
!584 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !582, file: !2, baseType: !404, size: 64, align: 64)
!585 = !DIDerivedType(tag: DW_TAG_member, scope: !572, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!586 = !DISubroutineType(types: !587)
!587 = !{!588, !572, !331}
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !320, file: !2, size: 64, align: 64, elements: !589, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!589 = !{!590}
!590 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !588, file: !2, size: 64, align: 64, elements: !591, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !601)
!591 = !{!592, !597}
!592 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !590, file: !2, baseType: !593, size: 64, align: 64)
!593 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !588, file: !2, size: 64, align: 64, elements: !594, templateParams: !596, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!594 = !{!595}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !593, file: !2, baseType: !404, size: 64, align: 64)
!596 = !{!580, !330}
!597 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !590, file: !2, baseType: !598, size: 64, align: 64, extraData: i128 0)
!598 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !588, file: !2, size: 64, align: 64, elements: !599, templateParams: !596, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!599 = !{!600}
!600 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !598, file: !2, baseType: !331, align: 8)
!601 = !DIDerivedType(tag: DW_TAG_member, scope: !588, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!602 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hacde88f13ac508e4E", scope: !572, file: !571, line: 1207, type: !586, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !596)
!603 = !{!604, !569, !605}
!604 = !DILocalVariable(name: "self", arg: 1, scope: !570, file: !571, line: 1207, type: !572)
!605 = !DILocalVariable(name: "v", scope: !606, file: !571, line: 1209, type: !404, align: 8)
!606 = distinct !DILexicalBlock(scope: !570, file: !571, line: 1209, column: 13)
!607 = !DILocation(line: 1207, column: 27, scope: !570, inlinedAt: !608)
!608 = !DILocation(line: 182, column: 49, scope: !502)
!609 = !DILocalVariable(name: "e", scope: !610, file: !611, line: 1950, type: !331, align: 1)
!610 = distinct !DILexicalBlock(scope: !612, file: !611, line: 1950, column: 13)
!611 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!612 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17hec11b735feeb75acE", scope: !613, file: !611, line: 1947, type: !614, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !596, retainedNodes: !633)
!613 = !DINamespace(name: "{impl#26}", scope: !320)
!614 = !DISubroutineType(types: !615)
!615 = !{!616, !588}
!616 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !617, file: !2, size: 64, align: 64, elements: !618, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!617 = !DINamespace(name: "control_flow", scope: !220)
!618 = !{!619}
!619 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !616, file: !2, size: 64, align: 64, elements: !620, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !632)
!620 = !{!621, !628}
!621 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !619, file: !2, baseType: !622, size: 64, align: 64)
!622 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !616, file: !2, size: 64, align: 64, elements: !623, templateParams: !625, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!623 = !{!624}
!624 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !622, file: !2, baseType: !404, size: 64, align: 64)
!625 = !{!626, !627}
!626 = !DITemplateTypeParameter(name: "B", type: !507)
!627 = !DITemplateTypeParameter(name: "C", type: !404)
!628 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !619, file: !2, baseType: !629, size: 64, align: 64, extraData: i128 0)
!629 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !616, file: !2, size: 64, align: 64, elements: !630, templateParams: !625, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!630 = !{!631}
!631 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !629, file: !2, baseType: !507, align: 8)
!632 = !DIDerivedType(tag: DW_TAG_member, scope: !616, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!633 = !{!634, !635, !609}
!634 = !DILocalVariable(name: "self", arg: 1, scope: !612, file: !611, line: 1947, type: !588)
!635 = !DILocalVariable(name: "v", scope: !636, file: !611, line: 1949, type: !404, align: 8)
!636 = distinct !DILexicalBlock(scope: !612, file: !611, line: 1949, column: 13)
!637 = !DILocation(line: 1950, column: 17, scope: !610, inlinedAt: !638)
!638 = !DILocation(line: 182, column: 27, scope: !502)
!639 = !DILocalVariable(name: "residual", scope: !640, file: !611, line: 1959, type: !507, align: 1)
!640 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h7623a4a8f531d1afE", scope: !641, file: !611, line: 1959, type: !642, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !659, retainedNodes: !656)
!641 = !DINamespace(name: "{impl#27}", scope: !320)
!642 = !DISubroutineType(types: !643)
!643 = !{!319, !507, !644}
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !645, size: 64, align: 64, dwarfAddressSpace: 0)
!645 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !646, file: !2, size: 192, align: 64, elements: !648, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!646 = !DINamespace(name: "location", scope: !647)
!647 = !DINamespace(name: "panic", scope: !36)
!648 = !{!649, !654, !655}
!649 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !645, file: !2, baseType: !650, size: 128, align: 64)
!650 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !651, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!651 = !{!652, !653}
!652 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !650, file: !2, baseType: !310, size: 64, align: 64)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !650, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!654 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !645, file: !2, baseType: !395, size: 32, align: 32, offset: 128)
!655 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !645, file: !2, baseType: !395, size: 32, align: 32, offset: 160)
!656 = !{!639, !657}
!657 = !DILocalVariable(name: "e", scope: !658, file: !611, line: 1961, type: !331, align: 1)
!658 = distinct !DILexicalBlock(scope: !640, file: !611, line: 1961, column: 13)
!659 = !{!329, !330, !660}
!660 = !DITemplateTypeParameter(name: "F", type: !331)
!661 = !DILocation(line: 1959, column: 22, scope: !640, inlinedAt: !662)
!662 = !DILocation(line: 182, column: 27, scope: !506)
!663 = !DILocation(line: 1961, column: 17, scope: !658, inlinedAt: !662)
!664 = !DILocalVariable(name: "t", scope: !665, file: !666, line: 725, type: !331, align: 1)
!665 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h7a02754e30b95487E", scope: !667, file: !666, line: 725, type: !668, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !671, retainedNodes: !670)
!666 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!667 = !DINamespace(name: "{impl#4}", scope: !516)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !331}
!670 = !{!664}
!671 = !{!672}
!672 = !DITemplateTypeParameter(name: "T", type: !331)
!673 = !DILocation(line: 725, column: 13, scope: !665, inlinedAt: !674)
!674 = !DILocation(line: 1961, column: 27, scope: !658, inlinedAt: !662)
!675 = !DILocation(line: 176, column: 19, scope: !491)
!676 = !DILocation(line: 176, column: 26, scope: !491)
!677 = !DILocalVariable(name: "self", arg: 1, scope: !678, file: !346, line: 128, type: !684)
!678 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !683)
!679 = !DISubroutineType(types: !680)
!680 = !{!9, !681}
!681 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !292, size: 64, align: 64, dwarfAddressSpace: 0)
!682 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!683 = !{!677}
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !292, size: 64, align: 64, dwarfAddressSpace: 0)
!685 = !DILocation(line: 128, column: 23, scope: !678, inlinedAt: !686)
!686 = !DILocation(line: 177, column: 22, scope: !491)
!687 = !DILocalVariable(name: "self", arg: 1, scope: !688, file: !346, line: 214, type: !684)
!688 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h7ed6698a31c5da02E", scope: !292, file: !346, line: 214, type: !689, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !691, retainedNodes: !692)
!689 = !DISubroutineType(types: !690)
!690 = !{!404, !681}
!691 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h7ed6698a31c5da02E", scope: !292, file: !346, line: 214, type: !689, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!692 = !{!687}
!693 = !DILocation(line: 214, column: 27, scope: !688, inlinedAt: !694)
!694 = !DILocation(line: 178, column: 58, scope: !491)
!695 = !DILocalVariable(name: "self", arg: 1, scope: !696, file: !346, line: 139, type: !684)
!696 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17ha9edf73c149471b8E", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !698)
!697 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17ha9edf73c149471b8E", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!698 = !{!695}
!699 = !DILocation(line: 139, column: 24, scope: !696, inlinedAt: !700)
!700 = !DILocation(line: 216, column: 76, scope: !688, inlinedAt: !694)
!701 = !DILocation(line: 176, column: 42, scope: !491)
!702 = !DILocation(line: 517, column: 39, scope: !529, inlinedAt: !536)
!703 = !DILocalVariable(name: "self", arg: 1, scope: !704, file: !403, line: 325, type: !404)
!704 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !705)
!705 = !{!703}
!706 = !DILocation(line: 325, column: 25, scope: !704, inlinedAt: !707)
!707 = !DILocation(line: 519, column: 75, scope: !529, inlinedAt: !536)
!708 = !DILocation(line: 181, column: 21, scope: !502)
!709 = !DILocation(line: 1947, column: 15, scope: !612, inlinedAt: !638)
!710 = !DILocation(line: 1207, column: 21, scope: !570, inlinedAt: !608)
!711 = !DILocation(line: 129, column: 9, scope: !678, inlinedAt: !686)
!712 = !DILocation(line: 180, column: 13, scope: !500)
!713 = !DILocalVariable(name: "len", arg: 2, scope: !714, file: !403, line: 517, type: !9)
!714 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h0e16a3ef911323e7E", scope: !303, file: !403, line: 517, type: !530, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !532, retainedNodes: !715)
!715 = !{!716, !713}
!716 = !DILocalVariable(name: "data", arg: 1, scope: !714, file: !403, line: 517, type: !404)
!717 = !DILocation(line: 517, column: 57, scope: !714, inlinedAt: !718)
!718 = !DILocation(line: 183, column: 20, scope: !504)
!719 = !DILocalVariable(name: "len", arg: 2, scope: !720, file: !246, line: 773, type: !9)
!720 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hcf1eaf1d3c9dfb0aE", scope: !35, file: !246, line: 773, type: !539, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !721)
!721 = !{!722, !719}
!722 = !DILocalVariable(name: "data", arg: 1, scope: !720, file: !246, line: 773, type: !286)
!723 = !DILocation(line: 773, column: 56, scope: !720, inlinedAt: !724)
!724 = !DILocation(line: 519, column: 38, scope: !714, inlinedAt: !718)
!725 = !DILocalVariable(name: "metadata", arg: 2, scope: !726, file: !547, line: 130, type: !9)
!726 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17hd0e7d66546d897c8E", scope: !548, file: !547, line: 128, type: !549, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !727)
!727 = !{!728, !725}
!728 = !DILocalVariable(name: "data_address", arg: 1, scope: !726, file: !547, line: 129, type: !551)
!729 = !DILocation(line: 130, column: 5, scope: !726, inlinedAt: !730)
!730 = !DILocation(line: 774, column: 5, scope: !720, inlinedAt: !724)
!731 = !DILocation(line: 177, column: 9, scope: !491)
!732 = !DILocation(line: 140, column: 9, scope: !696, inlinedAt: !700)
!733 = !DILocalVariable(name: "self", arg: 1, scope: !734, file: !358, line: 95, type: !298)
!734 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hf92bca28e689f973E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !738)
!735 = !DISubroutineType(types: !736)
!736 = !{!9, !298}
!737 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hf92bca28e689f973E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!738 = !{!733}
!739 = !DILocation(line: 95, column: 27, scope: !734, inlinedAt: !740)
!740 = !DILocation(line: 140, column: 20, scope: !696, inlinedAt: !700)
!741 = !DILocation(line: 96, column: 9, scope: !734, inlinedAt: !740)
!742 = !DILocalVariable(name: "addr", arg: 1, scope: !743, file: !246, line: 600, type: !9)
!743 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hb3073ca6c425b27fE", scope: !35, file: !246, line: 600, type: !744, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !746)
!744 = !DISubroutineType(types: !745)
!745 = !{!286, !9}
!746 = !{!742}
!747 = !DILocation(line: 600, column: 29, scope: !743, inlinedAt: !748)
!748 = !DILocation(line: 216, column: 41, scope: !688, inlinedAt: !694)
!749 = !DILocation(line: 606, column: 14, scope: !743, inlinedAt: !748)
!750 = !DILocalVariable(name: "ptr", arg: 1, scope: !751, file: !403, line: 197, type: !286)
!751 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !752)
!752 = !{!750}
!753 = !DILocation(line: 197, column: 39, scope: !751, inlinedAt: !754)
!754 = !DILocation(line: 216, column: 18, scope: !688, inlinedAt: !694)
!755 = !DILocalVariable(name: "ptr", arg: 1, scope: !756, file: !403, line: 200, type: !286)
!756 = !DILexicalBlockFile(scope: !757, file: !403, discriminator: 0)
!757 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h56e8e0cbe2560dafE", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !758)
!758 = !{!755}
!759 = !DILocation(line: 200, column: 13, scope: !756, inlinedAt: !760)
!760 = !DILocation(line: 2519, column: 13, scope: !761, inlinedAt: !754)
!761 = !DILexicalBlockFile(scope: !751, file: !368, discriminator: 0)
!762 = !DILocalVariable(name: "self", arg: 1, scope: !763, file: !451, line: 34, type: !286)
!763 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !764)
!764 = !{!762}
!765 = !DILocation(line: 34, column: 26, scope: !763, inlinedAt: !766)
!766 = !DILocation(line: 200, column: 138, scope: !756, inlinedAt: !760)
!767 = !DILocation(line: 201, column: 13, scope: !751, inlinedAt: !754)
!768 = !DILocation(line: 326, column: 9, scope: !704, inlinedAt: !707)
!769 = !DILocation(line: 773, column: 42, scope: !538, inlinedAt: !544)
!770 = !DILocalVariable(name: "self", arg: 1, scope: !771, file: !451, line: 58, type: !286)
!771 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h78b298055938f0c5E", scope: !481, file: !451, line: 58, type: !772, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !775, retainedNodes: !774)
!772 = !DISubroutineType(types: !773)
!773 = !{!551, !286}
!774 = !{!770}
!775 = !{!313, !776}
!776 = !DITemplateTypeParameter(name: "U", type: !7)
!777 = !DILocation(line: 58, column: 26, scope: !771, inlinedAt: !778)
!778 = !DILocation(line: 774, column: 29, scope: !538, inlinedAt: !544)
!779 = !DILocation(line: 59, column: 9, scope: !771, inlinedAt: !778)
!780 = !DILocation(line: 129, column: 5, scope: !546, inlinedAt: !555)
!781 = !DILocation(line: 135, column: 36, scope: !546, inlinedAt: !555)
!782 = !DILocation(line: 135, column: 14, scope: !546, inlinedAt: !555)
!783 = !DILocalVariable(name: "ptr", arg: 1, scope: !784, file: !403, line: 197, type: !440)
!784 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hae96a7c430072faeE", scope: !303, file: !403, line: 197, type: !785, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !787, retainedNodes: !788)
!785 = !DISubroutineType(types: !786)
!786 = !{!303, !440}
!787 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hae96a7c430072faeE", scope: !303, file: !403, line: 197, type: !785, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!788 = !{!783}
!789 = !DILocation(line: 197, column: 39, scope: !784, inlinedAt: !790)
!790 = !DILocation(line: 519, column: 18, scope: !529, inlinedAt: !536)
!791 = !DILocalVariable(name: "ptr", arg: 1, scope: !792, file: !403, line: 200, type: !440)
!792 = !DILexicalBlockFile(scope: !793, file: !403, discriminator: 0)
!793 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h011e8d454c916b2aE", scope: !471, file: !368, line: 2507, type: !794, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !796)
!794 = !DISubroutineType(types: !795)
!795 = !{null, !440}
!796 = !{!791}
!797 = !DILocation(line: 200, column: 13, scope: !792, inlinedAt: !798)
!798 = !DILocation(line: 2519, column: 13, scope: !799, inlinedAt: !790)
!799 = !DILexicalBlockFile(scope: !784, file: !368, discriminator: 0)
!800 = !DILocalVariable(name: "self", arg: 1, scope: !801, file: !451, line: 34, type: !440)
!801 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17ha4e20eef1e92e653E", scope: !481, file: !451, line: 34, type: !802, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !804)
!802 = !DISubroutineType(types: !803)
!803 = !{!386, !440}
!804 = !{!800}
!805 = !DILocation(line: 34, column: 26, scope: !801, inlinedAt: !806)
!806 = !DILocation(line: 200, column: 138, scope: !792, inlinedAt: !798)
!807 = !DILocation(line: 201, column: 13, scope: !784, inlinedAt: !790)
!808 = !DILocation(line: 178, column: 18, scope: !491)
!809 = !DILocation(line: 178, column: 72, scope: !491)
!810 = !DILocation(line: 181, column: 34, scope: !500)
!811 = !DILocation(line: 186, column: 6, scope: !491)
!812 = !DILocation(line: 181, column: 79, scope: !500)
!813 = !DILocation(line: 92, column: 21, scope: !563, inlinedAt: !568)
!814 = !DILocalVariable(name: "self", scope: !815, file: !346, line: 128, type: !684, align: 8)
!815 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !816)
!816 = !{!814}
!817 = !DILocation(line: 128, column: 23, scope: !815, inlinedAt: !818)
!818 = !DILocation(line: 98, column: 29, scope: !563, inlinedAt: !568)
!819 = !DILocalVariable(name: "self", scope: !820, file: !346, line: 139, type: !684, align: 8)
!820 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17ha9edf73c149471b8E", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !821)
!821 = !{!819}
!822 = !DILocation(line: 139, column: 24, scope: !820, inlinedAt: !823)
!823 = !DILocation(line: 98, column: 44, scope: !563, inlinedAt: !568)
!824 = !DILocalVariable(name: "self", arg: 1, scope: !825, file: !358, line: 95, type: !298)
!825 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hf92bca28e689f973E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !826)
!826 = !{!824}
!827 = !DILocation(line: 95, column: 27, scope: !825, inlinedAt: !828)
!828 = !DILocation(line: 140, column: 20, scope: !820, inlinedAt: !823)
!829 = !DILocation(line: 1543, column: 9, scope: !557, inlinedAt: !562)
!830 = !DILocation(line: 96, column: 9, scope: !825, inlinedAt: !828)
!831 = !DILocation(line: 98, column: 9, scope: !563, inlinedAt: !568)
!832 = !DILocation(line: 181, column: 31, scope: !500)
!833 = !DILocation(line: 181, column: 56, scope: !500)
!834 = !DILocalVariable(name: "layout", scope: !835, file: !281, line: 169, type: !292, align: 8)
!835 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h149b566243a092b0E", scope: !282, file: !281, line: 169, type: !564, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !836)
!836 = !{!834}
!837 = !DILocation(line: 169, column: 28, scope: !835, inlinedAt: !838)
!838 = !DILocation(line: 181, column: 43, scope: !500)
!839 = !DILocalVariable(name: "self", scope: !840, file: !346, line: 128, type: !684, align: 8)
!840 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !841)
!841 = !{!839}
!842 = !DILocation(line: 128, column: 23, scope: !840, inlinedAt: !843)
!843 = !DILocation(line: 170, column: 41, scope: !835, inlinedAt: !838)
!844 = !DILocalVariable(name: "self", scope: !845, file: !346, line: 139, type: !684, align: 8)
!845 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17ha9edf73c149471b8E", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !846)
!846 = !{!844}
!847 = !DILocation(line: 139, column: 24, scope: !845, inlinedAt: !848)
!848 = !DILocation(line: 170, column: 56, scope: !835, inlinedAt: !838)
!849 = !DILocalVariable(name: "self", arg: 1, scope: !850, file: !358, line: 95, type: !298)
!850 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hf92bca28e689f973E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !851)
!851 = !{!849}
!852 = !DILocation(line: 95, column: 27, scope: !850, inlinedAt: !853)
!853 = !DILocation(line: 140, column: 20, scope: !845, inlinedAt: !848)
!854 = !DILocation(line: 96, column: 9, scope: !850, inlinedAt: !853)
!855 = !DILocation(line: 170, column: 14, scope: !835, inlinedAt: !838)
!856 = !DILocation(line: 182, column: 40, scope: !502)
!857 = !DILocalVariable(name: "ptr", arg: 1, scope: !858, file: !403, line: 222, type: !286)
!858 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hebf9fbedcc1b8bd9E", scope: !404, file: !403, line: 222, type: !859, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !861, retainedNodes: !862)
!859 = !DISubroutineType(types: !860)
!860 = !{!572, !286}
!861 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hebf9fbedcc1b8bd9E", scope: !404, file: !403, line: 222, type: !859, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!862 = !{!857}
!863 = !DILocation(line: 222, column: 22, scope: !858, inlinedAt: !638)
!864 = !DILocalVariable(name: "self", arg: 1, scope: !865, file: !451, line: 34, type: !286)
!865 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !866)
!866 = !{!864}
!867 = !DILocation(line: 34, column: 26, scope: !865, inlinedAt: !868)
!868 = !DILocation(line: 223, column: 17, scope: !858, inlinedAt: !638)
!869 = !DILocalVariable(name: "ptr", arg: 1, scope: !870, file: !451, line: 36, type: !286)
!870 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hddaf9b00c0cb47caE", scope: !871, file: !451, line: 36, type: !482, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !872)
!871 = !DINamespace(name: "is_null", scope: !481)
!872 = !{!869}
!873 = !DILocation(line: 36, column: 25, scope: !870, inlinedAt: !874)
!874 = !DILocation(line: 51, column: 18, scope: !865, inlinedAt: !868)
!875 = !DILocalVariable(name: "self", arg: 1, scope: !876, file: !451, line: 210, type: !286)
!876 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h5643ba025e0f150dE", scope: !481, file: !451, line: 210, type: !877, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !879)
!877 = !DISubroutineType(types: !878)
!878 = !{!9, !286}
!879 = !{!875}
!880 = !DILocation(line: 210, column: 17, scope: !876, inlinedAt: !881)
!881 = !DILocation(line: 37, column: 17, scope: !870, inlinedAt: !874)
!882 = !DILocalVariable(name: "self", arg: 1, scope: !883, file: !451, line: 58, type: !286)
!883 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h78b298055938f0c5E", scope: !481, file: !451, line: 58, type: !772, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !775, retainedNodes: !884)
!884 = !{!882}
!885 = !DILocation(line: 58, column: 26, scope: !883, inlinedAt: !886)
!886 = !DILocation(line: 214, column: 38, scope: !876, inlinedAt: !881)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !403, line: 197, type: !286)
!888 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !889)
!889 = !{!887}
!890 = !DILocation(line: 197, column: 39, scope: !888, inlinedAt: !891)
!891 = !DILocation(line: 225, column: 27, scope: !858, inlinedAt: !638)
!892 = !DILocalVariable(name: "ptr", arg: 1, scope: !893, file: !403, line: 200, type: !286)
!893 = !DILexicalBlockFile(scope: !894, file: !403, discriminator: 0)
!894 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h56e8e0cbe2560dafE", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !895)
!895 = !{!892}
!896 = !DILocation(line: 200, column: 13, scope: !893, inlinedAt: !897)
!897 = !DILocation(line: 2519, column: 13, scope: !898, inlinedAt: !891)
!898 = !DILexicalBlockFile(scope: !888, file: !368, discriminator: 0)
!899 = !DILocalVariable(name: "self", arg: 1, scope: !900, file: !451, line: 34, type: !286)
!900 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !901)
!901 = !{!899}
!902 = !DILocation(line: 34, column: 26, scope: !900, inlinedAt: !903)
!903 = !DILocation(line: 200, column: 138, scope: !893, inlinedAt: !897)
!904 = !DILocation(line: 214, column: 18, scope: !876, inlinedAt: !881)
!905 = !DILocation(line: 37, column: 13, scope: !870, inlinedAt: !874)
!906 = !DILocation(line: 223, column: 12, scope: !858, inlinedAt: !638)
!907 = !DILocation(line: 227, column: 13, scope: !858, inlinedAt: !638)
!908 = !DILocation(line: 223, column: 9, scope: !858, inlinedAt: !638)
!909 = !DILocation(line: 201, column: 13, scope: !888, inlinedAt: !891)
!910 = !DILocation(line: 225, column: 13, scope: !858, inlinedAt: !638)
!911 = !DILocation(line: 1208, column: 15, scope: !570, inlinedAt: !608)
!912 = !DILocation(line: 1208, column: 9, scope: !570, inlinedAt: !608)
!913 = !DILocation(line: 1210, column: 21, scope: !570, inlinedAt: !608)
!914 = !DILocation(line: 1210, column: 28, scope: !570, inlinedAt: !608)
!915 = !DILocation(line: 1209, column: 18, scope: !570, inlinedAt: !608)
!916 = !DILocation(line: 1209, column: 18, scope: !606, inlinedAt: !608)
!917 = !DILocation(line: 1209, column: 24, scope: !606, inlinedAt: !608)
!918 = !DILocation(line: 1209, column: 28, scope: !570, inlinedAt: !608)
!919 = !DILocation(line: 1948, column: 15, scope: !612, inlinedAt: !638)
!920 = !DILocation(line: 1948, column: 9, scope: !612, inlinedAt: !638)
!921 = !DILocation(line: 1949, column: 16, scope: !612, inlinedAt: !638)
!922 = !DILocation(line: 1949, column: 16, scope: !636, inlinedAt: !638)
!923 = !DILocation(line: 1949, column: 22, scope: !636, inlinedAt: !638)
!924 = !DILocation(line: 1949, column: 45, scope: !612, inlinedAt: !638)
!925 = !DILocation(line: 1950, column: 23, scope: !610, inlinedAt: !638)
!926 = !DILocation(line: 1950, column: 48, scope: !612, inlinedAt: !638)
!927 = !DILocation(line: 182, column: 21, scope: !504)
!928 = !DILocation(line: 182, column: 27, scope: !526)
!929 = !DILocation(line: 517, column: 39, scope: !714, inlinedAt: !718)
!930 = !DILocalVariable(name: "self", arg: 1, scope: !931, file: !403, line: 325, type: !404)
!931 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !932)
!932 = !{!930}
!933 = !DILocation(line: 325, column: 25, scope: !931, inlinedAt: !934)
!934 = !DILocation(line: 519, column: 75, scope: !714, inlinedAt: !718)
!935 = !DILocation(line: 326, column: 9, scope: !931, inlinedAt: !934)
!936 = !DILocation(line: 773, column: 42, scope: !720, inlinedAt: !724)
!937 = !DILocalVariable(name: "self", arg: 1, scope: !938, file: !451, line: 58, type: !286)
!938 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h78b298055938f0c5E", scope: !481, file: !451, line: 58, type: !772, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !775, retainedNodes: !939)
!939 = !{!937}
!940 = !DILocation(line: 58, column: 26, scope: !938, inlinedAt: !941)
!941 = !DILocation(line: 774, column: 29, scope: !720, inlinedAt: !724)
!942 = !DILocation(line: 59, column: 9, scope: !938, inlinedAt: !941)
!943 = !DILocation(line: 129, column: 5, scope: !726, inlinedAt: !730)
!944 = !DILocation(line: 135, column: 36, scope: !726, inlinedAt: !730)
!945 = !DILocation(line: 135, column: 14, scope: !726, inlinedAt: !730)
!946 = !DILocalVariable(name: "ptr", arg: 1, scope: !947, file: !403, line: 197, type: !440)
!947 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hae96a7c430072faeE", scope: !303, file: !403, line: 197, type: !785, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !787, retainedNodes: !948)
!948 = !{!946}
!949 = !DILocation(line: 197, column: 39, scope: !947, inlinedAt: !950)
!950 = !DILocation(line: 519, column: 18, scope: !714, inlinedAt: !718)
!951 = !DILocalVariable(name: "ptr", arg: 1, scope: !952, file: !403, line: 200, type: !440)
!952 = !DILexicalBlockFile(scope: !953, file: !403, discriminator: 0)
!953 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h011e8d454c916b2aE", scope: !471, file: !368, line: 2507, type: !794, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !954)
!954 = !{!951}
!955 = !DILocation(line: 200, column: 13, scope: !952, inlinedAt: !956)
!956 = !DILocation(line: 2519, column: 13, scope: !957, inlinedAt: !950)
!957 = !DILexicalBlockFile(scope: !947, file: !368, discriminator: 0)
!958 = !DILocalVariable(name: "self", arg: 1, scope: !959, file: !451, line: 34, type: !440)
!959 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17ha4e20eef1e92e653E", scope: !481, file: !451, line: 34, type: !802, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !960)
!960 = !{!958}
!961 = !DILocation(line: 34, column: 26, scope: !959, inlinedAt: !962)
!962 = !DILocation(line: 200, column: 138, scope: !952, inlinedAt: !956)
!963 = !DILocation(line: 201, column: 13, scope: !947, inlinedAt: !950)
!964 = !DILocation(line: 183, column: 17, scope: !504)
!965 = !DILocation(line: 184, column: 13, scope: !491)
!966 = !DILocation(line: 1961, column: 23, scope: !658, inlinedAt: !662)
!967 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17h1063046e1c0ee858E", scope: !969, file: !968, line: 950, type: !971, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !974)
!968 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!969 = !DINamespace(name: "{impl#6}", scope: !970)
!970 = !DINamespace(name: "boxed", scope: !283)
!971 = !DISubroutineType(types: !972)
!972 = !{!205, !973}
!973 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!974 = !{!975}
!975 = !DILocalVariable(name: "raw", arg: 1, scope: !967, file: !968, line: 950, type: !973)
!976 = !{!977}
!977 = !DITemplateTypeParameter(name: "T", type: !206)
!978 = !DILocalVariable(name: "alloc", scope: !979, file: !968, line: 1006, type: !338, align: 1)
!979 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h1310f3c2b2614ad7E", scope: !980, file: !968, line: 1006, type: !981, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !985, retainedNodes: !983)
!980 = !DINamespace(name: "{impl#7}", scope: !970)
!981 = !DISubroutineType(types: !982)
!982 = !{!205, !973, !338}
!983 = !{!984, !978}
!984 = !DILocalVariable(name: "raw", arg: 1, scope: !979, file: !968, line: 1006, type: !973)
!985 = !{!977, !986}
!986 = !DITemplateTypeParameter(name: "A", type: !338)
!987 = !DILocation(line: 1006, column: 50, scope: !979, inlinedAt: !988)
!988 = !DILocation(line: 951, column: 18, scope: !967)
!989 = !DILocation(line: 950, column: 28, scope: !967)
!990 = !DILocation(line: 1006, column: 37, scope: !979, inlinedAt: !988)
!991 = !DILocalVariable(name: "ptr", arg: 1, scope: !992, file: !993, line: 88, type: !973)
!992 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h5bb71eef57e98089E", scope: !994, file: !993, line: 88, type: !1005, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1007, retainedNodes: !1008)
!993 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!994 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !995, file: !2, size: 64, align: 64, elements: !996, templateParams: !976, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!995 = !DINamespace(name: "unique", scope: !35)
!996 = !{!997, !1002}
!997 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !994, file: !2, baseType: !998, size: 64, align: 64)
!998 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !304, file: !2, size: 64, align: 64, elements: !999, templateParams: !976, identifier: "3f920d05121492355591a16a79cc340")
!999 = !{!1000}
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !998, file: !2, baseType: !1001, size: 64, align: 64)
!1001 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1002 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !994, file: !2, baseType: !1003, align: 8)
!1003 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1004, file: !2, align: 8, elements: !23, templateParams: !976, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1004 = !DINamespace(name: "marker", scope: !36)
!1005 = !DISubroutineType(types: !1006)
!1006 = !{!994, !973}
!1007 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h5bb71eef57e98089E", scope: !994, file: !993, line: 88, type: !1005, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !976)
!1008 = !{!991}
!1009 = !DILocation(line: 88, column: 39, scope: !992, inlinedAt: !1010)
!1010 = !DILocation(line: 1007, column: 22, scope: !979, inlinedAt: !988)
!1011 = !DILocalVariable(name: "ptr", arg: 1, scope: !1012, file: !403, line: 197, type: !973)
!1012 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hbee69384e61d3b0eE", scope: !998, file: !403, line: 197, type: !1013, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1015, retainedNodes: !1016)
!1013 = !DISubroutineType(types: !1014)
!1014 = !{!998, !973}
!1015 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hbee69384e61d3b0eE", scope: !998, file: !403, line: 197, type: !1013, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !976)
!1016 = !{!1011}
!1017 = !DILocation(line: 197, column: 39, scope: !1012, inlinedAt: !1018)
!1018 = !DILocation(line: 90, column: 36, scope: !992, inlinedAt: !1010)
!1019 = !DILocalVariable(name: "ptr", arg: 1, scope: !1020, file: !403, line: 200, type: !973)
!1020 = !DILexicalBlockFile(scope: !1021, file: !403, discriminator: 0)
!1021 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h3486eb2868689d9dE", scope: !471, file: !368, line: 2507, type: !1022, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1024)
!1022 = !DISubroutineType(types: !1023)
!1023 = !{null, !973}
!1024 = !{!1019}
!1025 = !DILocation(line: 200, column: 13, scope: !1020, inlinedAt: !1026)
!1026 = !DILocation(line: 2519, column: 13, scope: !1027, inlinedAt: !1018)
!1027 = !DILexicalBlockFile(scope: !1012, file: !368, discriminator: 0)
!1028 = !DILocalVariable(name: "self", arg: 1, scope: !1029, file: !451, line: 34, type: !973)
!1029 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h8792cd85acb2bae9E", scope: !481, file: !451, line: 34, type: !1030, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1032)
!1030 = !DISubroutineType(types: !1031)
!1031 = !{!386, !973}
!1032 = !{!1028}
!1033 = !DILocation(line: 34, column: 26, scope: !1029, inlinedAt: !1034)
!1034 = !DILocation(line: 200, column: 138, scope: !1020, inlinedAt: !1026)
!1035 = !DILocation(line: 201, column: 13, scope: !1012, inlinedAt: !1018)
!1036 = !DILocation(line: 90, column: 18, scope: !992, inlinedAt: !1010)
!1037 = !DILocation(line: 1007, column: 9, scope: !979, inlinedAt: !988)
!1038 = !DILocation(line: 952, column: 6, scope: !967)
!1039 = !{i64 1}
!1040 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hcfffda75f2de5059E", scope: !980, file: !968, line: 1051, type: !1041, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !985, retainedNodes: !1043)
!1041 = !DISubroutineType(types: !1042)
!1042 = !{!973, !205}
!1043 = !{!1044}
!1044 = !DILocalVariable(name: "b", arg: 1, scope: !1040, file: !968, line: 1051, type: !205)
!1045 = !DILocation(line: 1051, column: 21, scope: !1040)
!1046 = !DILocalVariable(name: "b", arg: 1, scope: !1047, file: !968, line: 1103, type: !205)
!1047 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17hd4d1446ac156a02fE", scope: !980, file: !968, line: 1103, type: !1048, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !985, retainedNodes: !1054)
!1048 = !DISubroutineType(types: !1049)
!1049 = !{!1050, !205}
!1050 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1051, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1051 = !{!1052, !1053}
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1050, file: !2, baseType: !973, size: 64, align: 64)
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1050, file: !2, baseType: !338, align: 8, offset: 64)
!1054 = !{!1046, !1055, !1057}
!1055 = !DILocalVariable(name: "leaked", scope: !1056, file: !968, line: 1104, type: !994, align: 8)
!1056 = distinct !DILexicalBlock(scope: !1047, file: !968, line: 1104, column: 9)
!1057 = !DILocalVariable(name: "alloc", scope: !1056, file: !968, line: 1104, type: !338, align: 1)
!1058 = !DILocation(line: 1103, column: 36, scope: !1047, inlinedAt: !1059)
!1059 = !DILocation(line: 1052, column: 9, scope: !1040)
!1060 = !DILocalVariable(name: "b", arg: 1, scope: !1061, file: !968, line: 1115, type: !205)
!1061 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h6b7bec18a5fa7069E", scope: !980, file: !968, line: 1115, type: !1062, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !985, retainedNodes: !1068)
!1062 = !DISubroutineType(types: !1063)
!1063 = !{!1064, !205}
!1064 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1065, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1065 = !{!1066, !1067}
!1066 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1064, file: !2, baseType: !994, size: 64, align: 64)
!1067 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1064, file: !2, baseType: !338, align: 8, offset: 64)
!1068 = !{!1060, !1069}
!1069 = !DILocalVariable(name: "alloc", scope: !1070, file: !968, line: 1121, type: !338, align: 1)
!1070 = distinct !DILexicalBlock(scope: !1061, file: !968, line: 1121, column: 9)
!1071 = !DILocation(line: 1115, column: 24, scope: !1061, inlinedAt: !1072)
!1072 = !DILocation(line: 1104, column: 31, scope: !1047, inlinedAt: !1059)
!1073 = !DILocalVariable(name: "src", scope: !1074, file: !246, line: 1146, type: !1081, align: 8)
!1074 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h8254a8d53f9b9302E", scope: !35, file: !246, line: 1146, type: !1075, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1079, retainedNodes: !1078)
!1075 = !DISubroutineType(types: !1076)
!1076 = !{null, !1077}
!1077 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !338, size: 64, align: 64, dwarfAddressSpace: 0)
!1078 = !{!1073}
!1079 = !{!1080}
!1080 = !DITemplateTypeParameter(name: "T", type: !338)
!1081 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !338, size: 64, align: 64, dwarfAddressSpace: 0)
!1082 = !DILocation(line: 1146, column: 29, scope: !1074, inlinedAt: !1083)
!1083 = !DILocation(line: 1121, column: 30, scope: !1061, inlinedAt: !1072)
!1084 = !DILocalVariable(name: "b", arg: 1, scope: !1085, file: !968, line: 1174, type: !205)
!1085 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h039a3ea306ea65f3E", scope: !980, file: !968, line: 1174, type: !1086, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !985, retainedNodes: !1089)
!1086 = !DISubroutineType(types: !1087)
!1087 = !{!1088, !205}
!1088 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1089 = !{!1084}
!1090 = !DILocation(line: 1174, column: 21, scope: !1085, inlinedAt: !1091)
!1091 = !DILocation(line: 1122, column: 23, scope: !1070, inlinedAt: !1072)
!1092 = !DILocalVariable(name: "value", arg: 1, scope: !1093, file: !1094, line: 70, type: !205)
!1093 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb357bbadd1dcd6a4E", scope: !1095, file: !1094, line: 70, type: !1099, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, declaration: !1101, retainedNodes: !1102)
!1094 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1095 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1096, file: !2, size: 64, align: 64, elements: !1097, templateParams: !211, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1096 = !DINamespace(name: "manually_drop", scope: !202)
!1097 = !{!1098}
!1098 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1095, file: !2, baseType: !205, size: 64, align: 64)
!1099 = !DISubroutineType(types: !1100)
!1100 = !{!1095, !205}
!1101 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hb357bbadd1dcd6a4E", scope: !1095, file: !1094, line: 70, type: !1099, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !211)
!1102 = !{!1092}
!1103 = !DILocation(line: 70, column: 22, scope: !1093, inlinedAt: !1104)
!1104 = !DILocation(line: 1178, column: 24, scope: !1085, inlinedAt: !1091)
!1105 = !DILocation(line: 1104, column: 22, scope: !1056, inlinedAt: !1059)
!1106 = !DILocation(line: 1121, column: 13, scope: !1070, inlinedAt: !1072)
!1107 = !DILocalVariable(name: "self", arg: 1, scope: !1108, file: !1094, line: 152, type: !1115)
!1108 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h18e4bef9c6edae05E", scope: !1109, file: !1094, line: 152, type: !1110, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !1114)
!1109 = !DINamespace(name: "{impl#2}", scope: !1096)
!1110 = !DISubroutineType(types: !1111)
!1111 = !{!1112, !1113}
!1112 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1113 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1095, size: 64, align: 64, dwarfAddressSpace: 0)
!1114 = !{!1107}
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1095, size: 64, align: 64, dwarfAddressSpace: 0)
!1116 = !DILocation(line: 152, column: 14, scope: !1108, inlinedAt: !1104)
!1117 = !DILocalVariable(name: "self", scope: !1118, file: !993, line: 106, type: !994, align: 8)
!1118 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hed7e63ccad10fefaE", scope: !994, file: !993, line: 106, type: !1119, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1121, retainedNodes: !1122)
!1119 = !DISubroutineType(types: !1120)
!1120 = !{!973, !994}
!1121 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hed7e63ccad10fefaE", scope: !994, file: !993, line: 106, type: !1119, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !976)
!1122 = !{!1117}
!1123 = !DILocation(line: 106, column: 25, scope: !1118, inlinedAt: !1124)
!1124 = !DILocation(line: 1178, column: 52, scope: !1085, inlinedAt: !1091)
!1125 = !DILocation(line: 1104, column: 14, scope: !1056, inlinedAt: !1059)
!1126 = !DILocalVariable(name: "pointer", arg: 1, scope: !1127, file: !993, line: 194, type: !998)
!1127 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h3e9a5f8807d40decE", scope: !1128, file: !993, line: 194, type: !1129, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1131)
!1128 = !DINamespace(name: "{impl#11}", scope: !995)
!1129 = !DISubroutineType(types: !1130)
!1130 = !{!994, !998}
!1131 = !{!1126}
!1132 = !DILocation(line: 194, column: 13, scope: !1127, inlinedAt: !1133)
!1133 = !DILocation(line: 184, column: 9, scope: !1134, inlinedAt: !1140)
!1134 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h7acaefa8a2442bc0E", scope: !1135, file: !993, line: 183, type: !1136, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1138)
!1135 = !DINamespace(name: "{impl#10}", scope: !995)
!1136 = !DISubroutineType(types: !1137)
!1137 = !{!994, !1088}
!1138 = !{!1139}
!1139 = !DILocalVariable(name: "reference", arg: 1, scope: !1134, file: !993, line: 183, type: !973)
!1140 = !DILocation(line: 1122, column: 10, scope: !1070, inlinedAt: !1072)
!1141 = !DILocalVariable(name: "self", scope: !1142, file: !993, line: 106, type: !994, align: 8)
!1142 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hed7e63ccad10fefaE", scope: !994, file: !993, line: 106, type: !1119, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1121, retainedNodes: !1143)
!1143 = !{!1141}
!1144 = !DILocation(line: 106, column: 25, scope: !1142, inlinedAt: !1145)
!1145 = !DILocation(line: 1105, column: 17, scope: !1056, inlinedAt: !1059)
!1146 = !DILocalVariable(name: "self", arg: 1, scope: !1147, file: !403, line: 325, type: !998)
!1147 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4e8f9d2249edcffeE", scope: !998, file: !403, line: 325, type: !1148, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1150, retainedNodes: !1151)
!1148 = !DISubroutineType(types: !1149)
!1149 = !{!973, !998}
!1150 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4e8f9d2249edcffeE", scope: !998, file: !403, line: 325, type: !1148, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !976)
!1151 = !{!1146}
!1152 = !DILocation(line: 325, column: 25, scope: !1147, inlinedAt: !1153)
!1153 = !DILocation(line: 107, column: 22, scope: !1142, inlinedAt: !1145)
!1154 = !DILocation(line: 71, column: 9, scope: !1093, inlinedAt: !1104)
!1155 = !DILocalVariable(name: "self", arg: 1, scope: !1156, file: !403, line: 325, type: !998)
!1156 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4e8f9d2249edcffeE", scope: !998, file: !403, line: 325, type: !1148, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1150, retainedNodes: !1157)
!1157 = !{!1155}
!1158 = !DILocation(line: 325, column: 25, scope: !1156, inlinedAt: !1159)
!1159 = !DILocation(line: 107, column: 22, scope: !1118, inlinedAt: !1124)
!1160 = !DILocation(line: 326, column: 9, scope: !1156, inlinedAt: !1159)
!1161 = !DILocation(line: 183, column: 13, scope: !1134, inlinedAt: !1140)
!1162 = !DILocalVariable(name: "reference", arg: 1, scope: !1163, file: !403, line: 809, type: !973)
!1163 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h0b3de3f7dfa31bc9E", scope: !1164, file: !403, line: 809, type: !1165, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1167)
!1164 = !DINamespace(name: "{impl#17}", scope: !304)
!1165 = !DISubroutineType(types: !1166)
!1166 = !{!998, !1088}
!1167 = !{!1162}
!1168 = !DILocation(line: 809, column: 13, scope: !1163, inlinedAt: !1169)
!1169 = !DILocation(line: 184, column: 20, scope: !1134, inlinedAt: !1140)
!1170 = !DILocation(line: 811, column: 18, scope: !1163, inlinedAt: !1169)
!1171 = !DILocation(line: 326, column: 9, scope: !1147, inlinedAt: !1153)
!1172 = !DILocation(line: 1105, column: 9, scope: !1056, inlinedAt: !1059)
!1173 = !DILocation(line: 1053, column: 6, scope: !1040)
!1174 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17he49d7a4e140ff0e0E", scope: !316, file: !281, line: 250, type: !1175, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1177)
!1175 = !DISubroutineType(types: !1176)
!1176 = !{null, !337, !404, !292}
!1177 = !{!1178, !1179, !1180}
!1178 = !DILocalVariable(name: "self", arg: 1, scope: !1174, file: !281, line: 250, type: !337)
!1179 = !DILocalVariable(name: "ptr", arg: 2, scope: !1174, file: !281, line: 250, type: !404)
!1180 = !DILocalVariable(name: "layout", arg: 3, scope: !1174, file: !281, line: 250, type: !292)
!1181 = !DILocation(line: 250, column: 26, scope: !1174)
!1182 = !DILocation(line: 250, column: 33, scope: !1174)
!1183 = !DILocalVariable(name: "self", arg: 1, scope: !1184, file: !403, line: 325, type: !404)
!1184 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !1185)
!1185 = !{!1183}
!1186 = !DILocation(line: 325, column: 25, scope: !1184, inlinedAt: !1187)
!1187 = !DILocation(line: 254, column: 34, scope: !1174)
!1188 = !DILocation(line: 250, column: 51, scope: !1174)
!1189 = !DILocalVariable(name: "self", arg: 1, scope: !1190, file: !346, line: 128, type: !684)
!1190 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !1191)
!1191 = !{!1189}
!1192 = !DILocation(line: 128, column: 23, scope: !1190, inlinedAt: !1193)
!1193 = !DILocation(line: 251, column: 19, scope: !1174)
!1194 = !DILocation(line: 251, column: 12, scope: !1174)
!1195 = !DILocation(line: 251, column: 9, scope: !1174)
!1196 = !DILocation(line: 326, column: 9, scope: !1184, inlinedAt: !1187)
!1197 = !DILocalVariable(name: "ptr", arg: 1, scope: !1198, file: !281, line: 116, type: !286)
!1198 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h120c70fef8f8de6dE", scope: !282, file: !281, line: 116, type: !1199, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1201)
!1199 = !DISubroutineType(types: !1200)
!1200 = !{null, !286, !292}
!1201 = !{!1197, !1202}
!1202 = !DILocalVariable(name: "layout", scope: !1198, file: !281, line: 116, type: !292, align: 8)
!1203 = !DILocation(line: 116, column: 23, scope: !1198, inlinedAt: !1204)
!1204 = !DILocation(line: 254, column: 22, scope: !1174)
!1205 = !DILocation(line: 254, column: 44, scope: !1174)
!1206 = !DILocation(line: 116, column: 37, scope: !1198, inlinedAt: !1204)
!1207 = !DILocalVariable(name: "self", scope: !1208, file: !346, line: 128, type: !684, align: 8)
!1208 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !1209)
!1209 = !{!1207}
!1210 = !DILocation(line: 128, column: 23, scope: !1208, inlinedAt: !1211)
!1211 = !DILocation(line: 117, column: 41, scope: !1198, inlinedAt: !1204)
!1212 = !DILocalVariable(name: "self", scope: !1213, file: !346, line: 139, type: !684, align: 8)
!1213 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17ha9edf73c149471b8E", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !1214)
!1214 = !{!1212}
!1215 = !DILocation(line: 139, column: 24, scope: !1213, inlinedAt: !1216)
!1216 = !DILocation(line: 117, column: 56, scope: !1198, inlinedAt: !1204)
!1217 = !DILocalVariable(name: "self", arg: 1, scope: !1218, file: !358, line: 95, type: !298)
!1218 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hf92bca28e689f973E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !1219)
!1219 = !{!1217}
!1220 = !DILocation(line: 95, column: 27, scope: !1218, inlinedAt: !1221)
!1221 = !DILocation(line: 140, column: 20, scope: !1213, inlinedAt: !1216)
!1222 = !DILocation(line: 96, column: 9, scope: !1218, inlinedAt: !1221)
!1223 = !DILocation(line: 117, column: 14, scope: !1198, inlinedAt: !1204)
!1224 = !DILocation(line: 256, column: 6, scope: !1174)
!1225 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h20f94cc8d71edaaaE", scope: !1226, file: !968, line: 1227, type: !1227, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !985, retainedNodes: !1230)
!1226 = !DINamespace(name: "{impl#8}", scope: !970)
!1227 = !DISubroutineType(types: !1228)
!1228 = !{null, !1229}
!1229 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1230 = !{!1231, !1232, !1234}
!1231 = !DILocalVariable(name: "self", arg: 1, scope: !1225, file: !968, line: 1227, type: !1229)
!1232 = !DILocalVariable(name: "ptr", scope: !1233, file: !968, line: 1230, type: !994, align: 8)
!1233 = distinct !DILexicalBlock(scope: !1225, file: !968, line: 1230, column: 9)
!1234 = !DILocalVariable(name: "layout", scope: !1235, file: !968, line: 1233, type: !292, align: 8)
!1235 = distinct !DILexicalBlock(scope: !1233, file: !968, line: 1233, column: 13)
!1236 = !DILocation(line: 1227, column: 13, scope: !1225)
!1237 = !DILocation(line: 1233, column: 17, scope: !1235)
!1238 = !DILocalVariable(name: "self", arg: 1, scope: !1239, file: !346, line: 128, type: !684)
!1239 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h16fc7962ad48d6eeE", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !1240)
!1240 = !{!1238}
!1241 = !DILocation(line: 128, column: 23, scope: !1239, inlinedAt: !1242)
!1242 = !DILocation(line: 1234, column: 23, scope: !1235)
!1243 = !DILocalVariable(name: "self", arg: 1, scope: !1244, file: !403, line: 325, type: !404)
!1244 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !1245)
!1245 = !{!1243}
!1246 = !DILocation(line: 325, column: 25, scope: !1244, inlinedAt: !1247)
!1247 = !DILocation(line: 142, column: 60, scope: !1248, inlinedAt: !1261)
!1248 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h52c944fe3be3f317E", scope: !994, file: !993, line: 139, type: !1249, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1257, declaration: !1256, retainedNodes: !1259)
!1249 = !DISubroutineType(types: !1250)
!1250 = !{!1251, !994}
!1251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !995, file: !2, size: 64, align: 64, elements: !1252, templateParams: !312, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1252 = !{!1253, !1254}
!1253 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1251, file: !2, baseType: !404, size: 64, align: 64)
!1254 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1251, file: !2, baseType: !1255, align: 8)
!1255 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1004, file: !2, align: 8, elements: !23, templateParams: !312, identifier: "74c925ef05305f202bb19a00dc87a715")
!1256 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h52c944fe3be3f317E", scope: !994, file: !993, line: 139, type: !1249, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1257)
!1257 = !{!977, !1258}
!1258 = !DITemplateTypeParameter(name: "U", type: !140)
!1259 = !{!1260}
!1260 = !DILocalVariable(name: "self", scope: !1248, file: !993, line: 139, type: !994, align: 8)
!1261 = !DILocation(line: 1235, column: 50, scope: !1235)
!1262 = !DILocalVariable(name: "unique", scope: !1263, file: !403, line: 796, type: !1251, align: 8)
!1263 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h15ac4632c03844d4E", scope: !1264, file: !403, line: 796, type: !1265, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1267)
!1264 = !DINamespace(name: "{impl#16}", scope: !304)
!1265 = !DISubroutineType(types: !1266)
!1266 = !{!404, !1251}
!1267 = !{!1262}
!1268 = !DILocation(line: 796, column: 13, scope: !1263, inlinedAt: !1269)
!1269 = !DILocation(line: 1235, column: 35, scope: !1235)
!1270 = !DILocalVariable(name: "self", scope: !1271, file: !993, line: 106, type: !1251, align: 8)
!1271 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h30d28c874dc699e2E", scope: !1251, file: !993, line: 106, type: !1272, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !1274, retainedNodes: !1275)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{!286, !1251}
!1274 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h30d28c874dc699e2E", scope: !1251, file: !993, line: 106, type: !1272, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!1275 = !{!1270}
!1276 = !DILocation(line: 106, column: 25, scope: !1271, inlinedAt: !1277)
!1277 = !DILocation(line: 799, column: 48, scope: !1263, inlinedAt: !1269)
!1278 = !DILocalVariable(name: "self", arg: 1, scope: !1279, file: !403, line: 325, type: !404)
!1279 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5d7d12036a47ab22E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !1280)
!1280 = !{!1278}
!1281 = !DILocation(line: 325, column: 25, scope: !1279, inlinedAt: !1282)
!1282 = !DILocation(line: 107, column: 22, scope: !1271, inlinedAt: !1277)
!1283 = !DILocation(line: 1230, column: 13, scope: !1233)
!1284 = !DILocalVariable(name: "self", scope: !1285, file: !993, line: 106, type: !994, align: 8)
!1285 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hed7e63ccad10fefaE", scope: !994, file: !993, line: 106, type: !1119, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1121, retainedNodes: !1286)
!1286 = !{!1284}
!1287 = !DILocation(line: 106, column: 25, scope: !1285, inlinedAt: !1288)
!1288 = !DILocation(line: 1233, column: 52, scope: !1233)
!1289 = !DILocation(line: 139, column: 26, scope: !1248, inlinedAt: !1261)
!1290 = !DILocation(line: 1230, column: 19, scope: !1225)
!1291 = !DILocalVariable(name: "self", arg: 1, scope: !1292, file: !403, line: 325, type: !998)
!1292 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4e8f9d2249edcffeE", scope: !998, file: !403, line: 325, type: !1148, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1150, retainedNodes: !1293)
!1293 = !{!1291}
!1294 = !DILocation(line: 325, column: 25, scope: !1292, inlinedAt: !1295)
!1295 = !DILocation(line: 107, column: 22, scope: !1285, inlinedAt: !1288)
!1296 = !DILocalVariable(name: "self", arg: 1, scope: !1297, file: !403, line: 448, type: !998)
!1297 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h73ca2406ac6423b1E", scope: !998, file: !403, line: 448, type: !1298, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1257, declaration: !1300, retainedNodes: !1301)
!1298 = !DISubroutineType(types: !1299)
!1299 = !{!404, !998}
!1300 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h73ca2406ac6423b1E", scope: !998, file: !403, line: 448, type: !1298, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1257)
!1301 = !{!1296}
!1302 = !DILocation(line: 448, column: 26, scope: !1297, inlinedAt: !1303)
!1303 = !DILocation(line: 142, column: 53, scope: !1248, inlinedAt: !1261)
!1304 = !DILocalVariable(name: "self", arg: 1, scope: !1305, file: !403, line: 325, type: !998)
!1305 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h4e8f9d2249edcffeE", scope: !998, file: !403, line: 325, type: !1148, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1150, retainedNodes: !1306)
!1306 = !{!1304}
!1307 = !DILocation(line: 325, column: 25, scope: !1305, inlinedAt: !1308)
!1308 = !DILocation(line: 450, column: 46, scope: !1297, inlinedAt: !1303)
!1309 = !DILocation(line: 1233, column: 48, scope: !1233)
!1310 = !DILocalVariable(name: "t", arg: 1, scope: !1311, file: !346, line: 197, type: !1001)
!1311 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h81f4a0e671aba058E", scope: !292, file: !346, line: 197, type: !1312, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, declaration: !1314, retainedNodes: !1315)
!1312 = !DISubroutineType(types: !1313)
!1313 = !{!292, !1001}
!1314 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h81f4a0e671aba058E", scope: !292, file: !346, line: 197, type: !1312, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !976)
!1315 = !{!1310, !1316, !1318}
!1316 = !DILocalVariable(name: "size", scope: !1317, file: !346, line: 199, type: !9, align: 8)
!1317 = distinct !DILexicalBlock(scope: !1311, file: !346, line: 199, column: 9)
!1318 = !DILocalVariable(name: "align", scope: !1317, file: !346, line: 199, type: !9, align: 8)
!1319 = !DILocation(line: 197, column: 50, scope: !1311, inlinedAt: !1320)
!1320 = !DILocation(line: 1233, column: 26, scope: !1233)
!1321 = !DILocalVariable(name: "val", arg: 1, scope: !1322, file: !201, line: 392, type: !1001)
!1322 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h02cc5ae1e785813bE", scope: !202, file: !201, line: 392, type: !1323, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1325)
!1323 = !DISubroutineType(types: !1324)
!1324 = !{!9, !1001}
!1325 = !{!1321}
!1326 = !DILocation(line: 392, column: 48, scope: !1322, inlinedAt: !1327)
!1327 = !DILocation(line: 199, column: 39, scope: !1311, inlinedAt: !1320)
!1328 = !DILocalVariable(name: "val", arg: 1, scope: !1329, file: !201, line: 534, type: !1001)
!1329 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17hd8bca9d3578372d3E", scope: !202, file: !201, line: 534, type: !1323, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1330)
!1330 = !{!1328}
!1331 = !DILocation(line: 534, column: 49, scope: !1329, inlinedAt: !1332)
!1332 = !DILocation(line: 199, column: 64, scope: !1311, inlinedAt: !1320)
!1333 = !DILocation(line: 394, column: 14, scope: !1322, inlinedAt: !1327)
!1334 = !DILocation(line: 536, column: 14, scope: !1329, inlinedAt: !1332)
!1335 = !DILocation(line: 199, column: 38, scope: !1311, inlinedAt: !1320)
!1336 = !DILocation(line: 199, column: 14, scope: !1317, inlinedAt: !1320)
!1337 = !DILocalVariable(name: "size", arg: 1, scope: !1338, file: !346, line: 118, type: !9)
!1338 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17ha841da0b6340d254E", scope: !292, file: !346, line: 118, type: !347, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !349, retainedNodes: !1339)
!1339 = !{!1337, !1340}
!1340 = !DILocalVariable(name: "align", arg: 2, scope: !1338, file: !346, line: 118, type: !9)
!1341 = !DILocation(line: 118, column: 51, scope: !1338, inlinedAt: !1342)
!1342 = !DILocation(line: 201, column: 18, scope: !1317, inlinedAt: !1320)
!1343 = !DILocation(line: 199, column: 20, scope: !1317, inlinedAt: !1320)
!1344 = !DILocation(line: 118, column: 64, scope: !1338, inlinedAt: !1342)
!1345 = !DILocalVariable(name: "align", arg: 1, scope: !1346, file: !358, line: 77, type: !9)
!1346 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17hd75d5a4c862bd81eE", scope: !298, file: !358, line: 77, type: !359, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !361, retainedNodes: !1347)
!1347 = !{!1345}
!1348 = !DILocation(line: 77, column: 39, scope: !1346, inlinedAt: !1349)
!1349 = !DILocation(line: 120, column: 40, scope: !1338, inlinedAt: !1342)
!1350 = !DILocalVariable(name: "align", arg: 1, scope: !1351, file: !358, line: 80, type: !9)
!1351 = !DILexicalBlockFile(scope: !1352, file: !358, discriminator: 0)
!1352 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !369, file: !368, line: 2507, type: !371, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1353)
!1353 = !{!1350}
!1354 = !DILocation(line: 80, column: 13, scope: !1351, inlinedAt: !1355)
!1355 = !DILocation(line: 2519, column: 13, scope: !1356, inlinedAt: !1349)
!1356 = !DILexicalBlockFile(scope: !1346, file: !368, discriminator: 0)
!1357 = !DILocalVariable(name: "self", arg: 1, scope: !1358, file: !379, line: 1267, type: !9)
!1358 = !DILexicalBlockFile(scope: !1359, file: !379, discriminator: 0)
!1359 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !382, file: !381, line: 2169, type: !384, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1360)
!1360 = !{!1357}
!1361 = !DILocation(line: 1267, column: 5, scope: !1358, inlinedAt: !1362)
!1362 = !DILocation(line: 82, column: 41, scope: !1351, inlinedAt: !1355)
!1363 = !DILocalVariable(name: "self", arg: 1, scope: !1364, file: !379, line: 1267, type: !9)
!1364 = !DILexicalBlockFile(scope: !1365, file: !379, discriminator: 0)
!1365 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !382, file: !381, line: 106, type: !393, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1366)
!1366 = !{!1363}
!1367 = !DILocation(line: 1267, column: 5, scope: !1364, inlinedAt: !1368)
!1368 = !DILocation(line: 2170, column: 18, scope: !1359, inlinedAt: !1362)
!1369 = !DILocation(line: 120, column: 18, scope: !1338, inlinedAt: !1342)
!1370 = !DILocation(line: 129, column: 9, scope: !1239, inlinedAt: !1242)
!1371 = !DILocation(line: 1234, column: 16, scope: !1235)
!1372 = !DILocation(line: 1234, column: 13, scope: !1235)
!1373 = !DILocation(line: 450, column: 41, scope: !1297, inlinedAt: !1303)
!1374 = !DILocalVariable(name: "ptr", arg: 1, scope: !1375, file: !403, line: 197, type: !286)
!1375 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !1376)
!1376 = !{!1374}
!1377 = !DILocation(line: 197, column: 39, scope: !1375, inlinedAt: !1378)
!1378 = !DILocation(line: 450, column: 18, scope: !1297, inlinedAt: !1303)
!1379 = !DILocalVariable(name: "ptr", arg: 1, scope: !1380, file: !403, line: 200, type: !286)
!1380 = !DILexicalBlockFile(scope: !1381, file: !403, discriminator: 0)
!1381 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h56e8e0cbe2560dafE", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1382)
!1382 = !{!1379}
!1383 = !DILocation(line: 200, column: 13, scope: !1380, inlinedAt: !1384)
!1384 = !DILocation(line: 2519, column: 13, scope: !1385, inlinedAt: !1378)
!1385 = !DILexicalBlockFile(scope: !1375, file: !368, discriminator: 0)
!1386 = !DILocalVariable(name: "self", arg: 1, scope: !1387, file: !451, line: 34, type: !286)
!1387 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1388)
!1388 = !{!1386}
!1389 = !DILocation(line: 34, column: 26, scope: !1387, inlinedAt: !1390)
!1390 = !DILocation(line: 200, column: 138, scope: !1380, inlinedAt: !1384)
!1391 = !DILocation(line: 201, column: 13, scope: !1375, inlinedAt: !1378)
!1392 = !DILocation(line: 326, column: 9, scope: !1244, inlinedAt: !1247)
!1393 = !DILocalVariable(name: "ptr", arg: 1, scope: !1394, file: !993, line: 88, type: !286)
!1394 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h182b8985c287a4a2E", scope: !1251, file: !993, line: 88, type: !1395, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !1397, retainedNodes: !1398)
!1395 = !DISubroutineType(types: !1396)
!1396 = !{!1251, !286}
!1397 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h182b8985c287a4a2E", scope: !1251, file: !993, line: 88, type: !1395, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!1398 = !{!1393}
!1399 = !DILocation(line: 88, column: 39, scope: !1394, inlinedAt: !1400)
!1400 = !DILocation(line: 142, column: 18, scope: !1248, inlinedAt: !1261)
!1401 = !DILocalVariable(name: "ptr", arg: 1, scope: !1402, file: !403, line: 197, type: !286)
!1402 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !1403)
!1403 = !{!1401}
!1404 = !DILocation(line: 197, column: 39, scope: !1402, inlinedAt: !1405)
!1405 = !DILocation(line: 90, column: 36, scope: !1394, inlinedAt: !1400)
!1406 = !DILocalVariable(name: "ptr", arg: 1, scope: !1407, file: !403, line: 200, type: !286)
!1407 = !DILexicalBlockFile(scope: !1408, file: !403, discriminator: 0)
!1408 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h56e8e0cbe2560dafE", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1409)
!1409 = !{!1406}
!1410 = !DILocation(line: 200, column: 13, scope: !1407, inlinedAt: !1411)
!1411 = !DILocation(line: 2519, column: 13, scope: !1412, inlinedAt: !1405)
!1412 = !DILexicalBlockFile(scope: !1402, file: !368, discriminator: 0)
!1413 = !DILocalVariable(name: "self", arg: 1, scope: !1414, file: !451, line: 34, type: !286)
!1414 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1415)
!1415 = !{!1413}
!1416 = !DILocation(line: 34, column: 26, scope: !1414, inlinedAt: !1417)
!1417 = !DILocation(line: 200, column: 138, scope: !1407, inlinedAt: !1411)
!1418 = !DILocation(line: 201, column: 13, scope: !1402, inlinedAt: !1405)
!1419 = !DILocation(line: 326, column: 9, scope: !1279, inlinedAt: !1282)
!1420 = !DILocalVariable(name: "ptr", arg: 1, scope: !1421, file: !403, line: 197, type: !286)
!1421 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h1109833ae65f939aE", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !1422)
!1422 = !{!1420}
!1423 = !DILocation(line: 197, column: 39, scope: !1421, inlinedAt: !1424)
!1424 = !DILocation(line: 799, column: 18, scope: !1263, inlinedAt: !1269)
!1425 = !DILocalVariable(name: "ptr", arg: 1, scope: !1426, file: !403, line: 200, type: !286)
!1426 = !DILexicalBlockFile(scope: !1427, file: !403, discriminator: 0)
!1427 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h56e8e0cbe2560dafE", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1428)
!1428 = !{!1425}
!1429 = !DILocation(line: 200, column: 13, scope: !1426, inlinedAt: !1430)
!1430 = !DILocation(line: 2519, column: 13, scope: !1431, inlinedAt: !1424)
!1431 = !DILexicalBlockFile(scope: !1421, file: !368, discriminator: 0)
!1432 = !DILocalVariable(name: "self", arg: 1, scope: !1433, file: !451, line: 34, type: !286)
!1433 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he2d6b87a36a9fdb2E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1434)
!1434 = !{!1432}
!1435 = !DILocation(line: 34, column: 26, scope: !1433, inlinedAt: !1436)
!1436 = !DILocation(line: 200, column: 138, scope: !1426, inlinedAt: !1430)
!1437 = !DILocation(line: 201, column: 13, scope: !1421, inlinedAt: !1424)
!1438 = !DILocation(line: 1235, column: 17, scope: !1235)
!1439 = !DILocation(line: 1238, column: 6, scope: !1225)
!1440 = distinct !DISubprogram(name: "main", linkageName: "_ZN26b25_memcmp_freed_right_uaf4main17h04d0d4ffe8004eb5E", scope: !1442, file: !1441, line: 4, type: !21, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1443)
!1441 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "3029ba766ebe3464184c66094a54b38e")
!1442 = !DINamespace(name: "b25_memcmp_freed_right_uaf", scope: null)
!1443 = !{!1444, !1446}
!1444 = !DILocalVariable(name: "a", scope: !1445, file: !1441, line: 4, type: !205, align: 8)
!1445 = distinct !DILexicalBlock(scope: !1440, file: !1441, line: 4, column: 12)
!1446 = !DILocalVariable(name: "b", scope: !1447, file: !1441, line: 4, type: !973, align: 8)
!1447 = distinct !DILexicalBlock(scope: !1445, file: !1441, line: 4, column: 37)
!1448 = !DILocation(line: 4, column: 16, scope: !1445)
!1449 = !DILocation(line: 4, column: 16, scope: !1440)
!1450 = !DILocation(line: 4, column: 27, scope: !1440)
!1451 = !DILocation(line: 4, column: 18, scope: !1440)
!1452 = !DILocalVariable(name: "x", arg: 1, scope: !1453, file: !968, line: 215, type: !206)
!1453 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h116dfc077c5d1ee6E", scope: !1454, file: !968, line: 215, type: !1455, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !976, retainedNodes: !1457)
!1454 = !DINamespace(name: "{impl#0}", scope: !970)
!1455 = !DISubroutineType(types: !1456)
!1456 = !{!205, !206}
!1457 = !{!1452}
!1458 = !DILocation(line: 215, column: 16, scope: !1453, inlinedAt: !1459)
!1459 = distinct !DILocation(line: 4, column: 18, scope: !1440)
!1460 = !DILocation(line: 217, column: 9, scope: !1453, inlinedAt: !1459)
!1461 = !DILocation(line: 215, column: 5, scope: !1453, inlinedAt: !1459)
!1462 = !DILocation(line: 217, column: 18, scope: !1453, inlinedAt: !1459)
!1463 = !DILocation(line: 4, column: 66, scope: !1445)
!1464 = !DILocation(line: 4, column: 57, scope: !1445)
!1465 = !DILocation(line: 215, column: 16, scope: !1453, inlinedAt: !1466)
!1466 = distinct !DILocation(line: 4, column: 57, scope: !1445)
!1467 = !DILocation(line: 217, column: 9, scope: !1453, inlinedAt: !1466)
!1468 = !DILocation(line: 215, column: 5, scope: !1453, inlinedAt: !1466)
!1469 = !DILocation(line: 217, column: 18, scope: !1453, inlinedAt: !1466)
!1470 = !DILocation(line: 218, column: 6, scope: !1453, inlinedAt: !1466)
!1471 = !DILocation(line: 4, column: 203, scope: !1440)
!1472 = !{i8 0, i8 2}
!1473 = !DILocation(line: 4, column: 43, scope: !1445)
!1474 = !DILocation(line: 4, column: 41, scope: !1447)
!1475 = !DILocation(line: 4, column: 91, scope: !1447)
!1476 = !DILocation(line: 4, column: 86, scope: !1447)
!1477 = !DILocation(line: 4, column: 127, scope: !1447)
!1478 = !DILocalVariable(name: "self", arg: 1, scope: !1479, file: !1480, line: 735, type: !1485)
!1479 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h53f053c2f12946d2E", scope: !1481, file: !1480, line: 735, type: !1483, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1489)
!1480 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1481 = !DINamespace(name: "{impl#0}", scope: !1482)
!1482 = !DINamespace(name: "slice", scope: !36)
!1483 = !DISubroutineType(types: !1484)
!1484 = !{!139, !1485}
!1485 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !1486, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!1486 = !{!1487, !1488}
!1487 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1485, file: !2, baseType: !310, size: 64, align: 64)
!1488 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1485, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1489 = !{!1478}
!1490 = !DILocation(line: 735, column: 25, scope: !1479, inlinedAt: !1491)
!1491 = distinct !DILocation(line: 4, column: 127, scope: !1447)
!1492 = !DILocation(line: 737, column: 6, scope: !1479, inlinedAt: !1491)
!1493 = !DILocalVariable(name: "self", arg: 1, scope: !1494, file: !451, line: 58, type: !973)
!1494 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h390ae7ee08f950d1E", scope: !481, file: !451, line: 58, type: !1495, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1257, retainedNodes: !1497)
!1495 = !DISubroutineType(types: !1496)
!1496 = !{!286, !973}
!1497 = !{!1493}
!1498 = !DILocation(line: 58, column: 26, scope: !1494, inlinedAt: !1499)
!1499 = distinct !DILocation(line: 4, column: 155, scope: !1447)
!1500 = !DILocation(line: 60, column: 6, scope: !1494, inlinedAt: !1499)
!1501 = !DILocation(line: 4, column: 120, scope: !1447)
!1502 = !DILocation(line: 4, column: 110, scope: !1447)
!1503 = !DILocation(line: 4, column: 199, scope: !1447)
!1504 = !DILocation(line: 4, column: 194, scope: !1447)
!1505 = !DILocation(line: 4, column: 204, scope: !1440)
!1506 = !DILocation(line: 4, column: 1, scope: !1440)
