; ModuleID = '/tmp/project/target/debug/deps/b13_memcmp_two_pointer_argmem-1ed99fd6d5df8933.ll'
source_filename = "4wam7zx3x7hxkzmo"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8940684b73bfbbe4E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5d97d7a190a53f29E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hb591cd93f4414731E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17h1a287357171ebb18E(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h186d6be166984e49E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hb591cd93f4414731E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha1604d5f467f4477E"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h1d95d21695cd0b1fE(ptr align 1 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !210, metadata !DIExpression()), !dbg !213
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %_x), !dbg !214
  ret void, !dbg !215
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5d97d7a190a53f29E"(ptr %_1) unnamed_addr #2 !dbg !216 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !226, metadata !DIExpression()), !dbg !230
  %0 = load ptr, ptr %_1, align 8, !dbg !230, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h39b5607a7064a6b4E(ptr %0), !dbg !230
  ret i32 %_0, !dbg !230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h1a287357171ebb18E(ptr %_1) unnamed_addr #2 !dbg !231 {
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
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h39b5607a7064a6b4E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !238 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !242, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !243, metadata !DIExpression()), !dbg !244
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E"(ptr align 8 %_1)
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
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !245 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !252
  %_6 = load ptr, ptr %_1, align 8, !dbg !252, !noundef !23
  br label %bb3, !dbg !252

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE"(ptr align 8 %_1), !dbg !252
  ret void, !dbg !252

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE"(ptr align 8 %_1) #13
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8940684b73bfbbe4E"(ptr align 8 %_1) unnamed_addr #2 !dbg !253 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !257, metadata !DIExpression()), !dbg !260
  ret void, !dbg !260
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core4hint9black_box17h1ce1c573f4278730E(i32 %dummy) unnamed_addr #2 !dbg !261 {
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
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha1604d5f467f4477E"() unnamed_addr #2 !dbg !271 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !276, metadata !DIExpression()), !dbg !278
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !278
  ret i8 0, !dbg !279
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h869a77c051769160E(i64 %size, i64 %align) unnamed_addr #2 !dbg !280 {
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
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha1509d3264fe9cddE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !421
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
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17ha1509d3264fe9cddE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !491 {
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
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h3465771d80251165E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !967 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !971, metadata !DIExpression()), !dbg !974
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !972, metadata !DIExpression()), !dbg !975
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !976, metadata !DIExpression()), !dbg !979
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !973, metadata !DIExpression()), !dbg !981
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !982, metadata !DIExpression()), !dbg !985
  %2 = icmp eq i64 %layout.1, 0, !dbg !987
  br i1 %2, label %bb2, label %bb1, !dbg !987

bb2:                                              ; preds = %start
  br label %bb3, !dbg !988

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !989
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !990, metadata !DIExpression()), !dbg !996
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !998
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !995, metadata !DIExpression()), !dbg !999
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !998
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1000, metadata !DIExpression()), !dbg !1003
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !998
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1005, metadata !DIExpression()), !dbg !1008
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !998
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !995, metadata !DIExpression()), !dbg !999
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !998
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1000, metadata !DIExpression()), !dbg !1003
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !998
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1005, metadata !DIExpression()), !dbg !1008
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1010, metadata !DIExpression()), !dbg !1013
  store i64 %layout.0, ptr %_8, align 8, !dbg !1015
  %_9 = load i64, ptr %_8, align 8, !dbg !1015, !range !422, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1015
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1015
  %_12 = and i1 %_10, %_11, !dbg !1015
  call void @llvm.assume(i1 %_12), !dbg !1015
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1016
  br label %bb3, !dbg !988

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1017
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE"(ptr align 8 %self) unnamed_addr #2 !dbg !1018 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1026, metadata !DIExpression()), !dbg !1046
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1042, metadata !DIExpression()), !dbg !1047
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1048, metadata !DIExpression()), !dbg !1051
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1053, metadata !DIExpression()), !dbg !1056
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1073, metadata !DIExpression()), !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1081, metadata !DIExpression()), !dbg !1087
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1089, metadata !DIExpression()), !dbg !1092
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1081, metadata !DIExpression()), !dbg !1087
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1073, metadata !DIExpression()), !dbg !1079
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1027, metadata !DIExpression()), !dbg !1094
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1095, metadata !DIExpression()), !dbg !1102
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1071, metadata !DIExpression()), !dbg !1104
  %ptr = load ptr, ptr %self, align 8, !dbg !1105, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1105
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1027, metadata !DIExpression()), !dbg !1094
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1095, metadata !DIExpression()), !dbg !1102
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1106, metadata !DIExpression()), !dbg !1112
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1071, metadata !DIExpression()), !dbg !1104
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1114, metadata !DIExpression()), !dbg !1120
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1122, metadata !DIExpression()), !dbg !1125
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1127
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1128, metadata !DIExpression()), !dbg !1137
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1139, metadata !DIExpression()), !dbg !1144
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1146, metadata !DIExpression()), !dbg !1149
  store i64 8, ptr %1, align 8, !dbg !1151
  %_10 = load i64, ptr %1, align 8, !dbg !1151, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1152
  %_11 = load i64, ptr %0, align 8, !dbg !1152, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1153
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1134, metadata !DIExpression()), !dbg !1154
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1155, metadata !DIExpression()), !dbg !1159
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1153
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1136, metadata !DIExpression()), !dbg !1161
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1158, metadata !DIExpression()), !dbg !1162
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1163, metadata !DIExpression()), !dbg !1166
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1168, metadata !DIExpression()), !dbg !1172
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1175, metadata !DIExpression()), !dbg !1179
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1185
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1187
  store i64 %_10, ptr %2, align 8, !dbg !1187
  store i64 %_11, ptr %layout, align 8, !dbg !1187
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1188
  %_5 = load i64, ptr %3, align 8, !dbg !1188, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1189
  br i1 %4, label %bb3, label %bb1, !dbg !1189

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1190

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1191
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1192, metadata !DIExpression()), !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1197, metadata !DIExpression()), !dbg !1201
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1204, metadata !DIExpression()), !dbg !1207
  store ptr %ptr, ptr %self1, align 8, !dbg !1209
  %_22 = load ptr, ptr %self1, align 8, !dbg !1210, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1210
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1211, metadata !DIExpression()), !dbg !1217
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1219, metadata !DIExpression()), !dbg !1222
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1224, metadata !DIExpression()), !dbg !1228
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1231, metadata !DIExpression()), !dbg !1234
  store ptr %_22, ptr %unique, align 8, !dbg !1236
  %_27 = load ptr, ptr %unique, align 8, !dbg !1237, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1237
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1238, metadata !DIExpression()), !dbg !1241
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1243, metadata !DIExpression()), !dbg !1247
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1250, metadata !DIExpression()), !dbg !1253
  store ptr %_27, ptr %_8, align 8, !dbg !1255
  %5 = load ptr, ptr %_8, align 8, !dbg !1256, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1256
  %7 = load i64, ptr %6, align 8, !dbg !1256, !range !422, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1256
  %9 = load i64, ptr %8, align 8, !dbg !1256, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h3465771d80251165E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1256
  br label %bb4, !dbg !1190

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1257
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN29b13_memcmp_two_pointer_argmem4main17h554353ef7bfcc74eE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1258 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i3 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i2 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i = alloca { ptr, i64 }, align 8
  %4 = alloca { ptr, i32 }, align 8
  %_20 = alloca i8, align 1
  %_19 = alloca i8, align 1
  %_4 = alloca [8 x i8], align 1
  %b = alloca ptr, align 8
  %_2 = alloca [8 x i8], align 1
  %a = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %a, metadata !1262, metadata !DIExpression()), !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %b, metadata !1264, metadata !DIExpression()), !dbg !1267
  store i8 0, ptr %_20, align 1, !dbg !1268
  store i8 0, ptr %_19, align 1, !dbg !1268
  %5 = getelementptr inbounds [8 x i8], ptr %_2, i64 0, i64 0, !dbg !1269
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 1, i64 8, i1 false), !dbg !1269
  store i8 1, ptr %_20, align 1, !dbg !1270
  %6 = load i64, ptr %_2, align 1, !dbg !1270
  store i64 %6, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i3, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i3, metadata !1271, metadata !DIExpression()), !dbg !1277
  %_4.i4 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h869a77c051769160E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6" unwind label %cleanup.i5, !dbg !1279

cleanup.i5:                                       ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !1280, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1280
  %13 = load i32, ptr %12, align 8, !dbg !1280, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !1280
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !1280
  resume { ptr, i32 } %15, !dbg !1280

"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6": ; preds = %start
  %16 = load <8 x i8>, ptr %x.i3, align 1, !dbg !1281
  store <8 x i8> %16, ptr %_4.i4, align 1, !dbg !1281
  store ptr %_4.i4, ptr %a, align 8, !dbg !1270
  %17 = getelementptr inbounds [8 x i8], ptr %_4, i64 0, i64 0, !dbg !1282
  call void @llvm.memset.p0.i64(ptr align 1 %17, i8 2, i64 8, i1 false), !dbg !1282
  %18 = load i64, ptr %_4, align 1, !dbg !1283
  store i64 %18, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1271, metadata !DIExpression()), !dbg !1284
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h869a77c051769160E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit" unwind label %cleanup.i, !dbg !1286

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6"
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %2, align 8
  %22 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %21, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8, !dbg !1287, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !1287
  %25 = load i32, ptr %24, align 8, !dbg !1287, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !1287
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !1287
  br label %cleanup.body

"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit6"
  %28 = load <8 x i8>, ptr %x.i, align 1, !dbg !1288
  store <8 x i8> %28, ptr %_4.i, align 1, !dbg !1288
  br label %bb2, !dbg !1289

bb13:                                             ; preds = %bb10, %bb11, %cleanup.body
  %29 = load i8, ptr %_20, align 1, !dbg !1290, !range !1291, !noundef !23
  %30 = trunc i8 %29 to i1, !dbg !1290
  br i1 %30, label %bb12, label %bb9, !dbg !1290

cleanup:                                          ; No predecessors!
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

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E.exit"
  store ptr %_4.i, ptr %b, align 8, !dbg !1283
  store i8 1, ptr %_19, align 1, !dbg !1292
  %_21 = load ptr, ptr %a, align 8, !dbg !1293, !noundef !23
  store ptr %_21, ptr %self.dbg.spill.i2, align 8
  %36 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i2, i32 0, i32 1
  store i64 8, ptr %36, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !1294, metadata !DIExpression()), !dbg !1306
  br label %bb3, !dbg !1308

bb11:                                             ; preds = %cleanup1
  %37 = load i8, ptr %_19, align 1, !dbg !1309, !range !1291, !noundef !23
  %38 = trunc i8 %37 to i1, !dbg !1309
  br i1 %38, label %bb10, label %bb13, !dbg !1309

cleanup1:                                         ; preds = %bb7, %bb6, %bb5, %bb4
  %39 = landingpad { ptr, i32 }
          cleanup
  %40 = extractvalue { ptr, i32 } %39, 0
  %41 = extractvalue { ptr, i32 } %39, 1
  %42 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %40, ptr %42, align 8
  %43 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %41, ptr %43, align 8
  br label %bb11

bb3:                                              ; preds = %bb2
  %_22 = load ptr, ptr %b, align 8, !dbg !1310, !noundef !23
  store ptr %_22, ptr %self.dbg.spill.i, align 8
  %44 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i, i32 0, i32 1
  store i64 8, ptr %44, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1294, metadata !DIExpression()), !dbg !1311
  br label %bb4, !dbg !1313

bb4:                                              ; preds = %bb3
  %_6 = invoke i32 @memcmp(ptr %_21, ptr %_22, i64 8)
          to label %bb5 unwind label %cleanup1, !dbg !1314

bb5:                                              ; preds = %bb4
  %_5 = invoke i32 @_ZN4core4hint9black_box17h1ce1c573f4278730E(i32 %_6)
          to label %bb6 unwind label %cleanup1, !dbg !1315

bb6:                                              ; preds = %bb5
  store i8 0, ptr %_20, align 1, !dbg !1316
  %_16 = load ptr, ptr %a, align 8, !dbg !1316, !nonnull !23, !align !1317, !noundef !23
  invoke void @_ZN4core3mem4drop17h1d95d21695cd0b1fE(ptr align 1 %_16)
          to label %bb7 unwind label %cleanup1, !dbg !1318

bb7:                                              ; preds = %bb6
  store i8 0, ptr %_19, align 1, !dbg !1319
  %_18 = load ptr, ptr %b, align 8, !dbg !1319, !nonnull !23, !align !1317, !noundef !23
  invoke void @_ZN4core3mem4drop17h1d95d21695cd0b1fE(ptr align 1 %_18)
          to label %bb8 unwind label %cleanup1, !dbg !1320

bb8:                                              ; preds = %bb7
  store i8 0, ptr %_19, align 1, !dbg !1309
  store i8 0, ptr %_20, align 1, !dbg !1290
  ret void, !dbg !1321

bb10:                                             ; preds = %bb11
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %b) #13
          to label %bb13 unwind label %terminate, !dbg !1309

terminate:                                        ; preds = %bb12, %bb10
  %45 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %46 = extractvalue { ptr, i32 } %45, 0
  %47 = extractvalue { ptr, i32 } %45, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !1322
  unreachable, !dbg !1322

bb9:                                              ; preds = %bb12, %bb13
  %48 = load ptr, ptr %4, align 8, !dbg !1322, !noundef !23
  %49 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !1322
  %50 = load i32, ptr %49, align 8, !dbg !1322, !noundef !23
  %51 = insertvalue { ptr, i32 } poison, ptr %48, 0, !dbg !1322
  %52 = insertvalue { ptr, i32 } %51, i32 %50, 1, !dbg !1322
  resume { ptr, i32 } %52, !dbg !1322

bb12:                                             ; preds = %bb13
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE"(ptr align 8 %a) #13
          to label %bb9 unwind label %terminate, !dbg !1290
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
  %4 = call i64 @_ZN3std2rt10lang_start17h186d6be166984e49E(ptr @_ZN29b13_memcmp_two_pointer_argmem4main17h554353ef7bfcc74eE, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/4wam7zx3x7hxkzmo", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17hb591cd93f4414731E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17hdfdeaf5d0d1da93eE", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 341956}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h186d6be166984e49E", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h45bfcb49e60903c3E", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3130f7ae3a63cfdaE", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3130f7ae3a63cfdaE", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h9871f696f5897f5eE", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h9871f696f5897f5eE", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h1d95d21695cd0b1fE", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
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
!216 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5d97d7a190a53f29E", scope: !218, file: !217, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !224)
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
!231 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h1a287357171ebb18E", scope: !218, file: !217, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !235, retainedNodes: !232)
!232 = !{!233, !234}
!233 = !DILocalVariable(arg: 1, scope: !231, file: !217, line: 250, type: !20)
!234 = !DILocalVariable(arg: 2, scope: !231, file: !217, line: 250, type: !7)
!235 = !{!236, !229}
!236 = !DITemplateTypeParameter(name: "Self", type: !20)
!237 = !DILocation(line: 250, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h39b5607a7064a6b4E", scope: !218, file: !217, line: 250, type: !239, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !241)
!239 = !DISubroutineType(types: !240)
!240 = !{!160, !14}
!241 = !{!242, !243}
!242 = !DILocalVariable(arg: 1, scope: !238, file: !217, line: 250, type: !14)
!243 = !DILocalVariable(arg: 2, scope: !238, file: !217, line: 250, type: !7)
!244 = !DILocation(line: 250, column: 5, scope: !238)
!245 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17hd990903c4e64135dE", scope: !35, file: !246, line: 497, type: !247, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !250)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!250 = !{!251}
!251 = !DILocalVariable(arg: 1, scope: !245, file: !246, line: 497, type: !249)
!252 = !DILocation(line: 497, column: 1, scope: !245)
!253 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h8940684b73bfbbe4E", scope: !35, file: !246, line: 497, type: !254, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !258, retainedNodes: !256)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !223}
!256 = !{!257}
!257 = !DILocalVariable(arg: 1, scope: !253, file: !246, line: 497, type: !223)
!258 = !{!259}
!259 = !DITemplateTypeParameter(name: "T", type: !14)
!260 = !DILocation(line: 497, column: 1, scope: !253)
!261 = distinct !DISubprogram(name: "black_box<i32>", linkageName: "_ZN4core4hint9black_box17h1ce1c573f4278730E", scope: !120, file: !119, line: 292, type: !262, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !264)
!262 = !DISubroutineType(types: !263)
!263 = !{!160, !160}
!264 = !{!265}
!265 = !DILocalVariable(name: "dummy", arg: 1, scope: !261, file: !119, line: 292, type: !160)
!266 = !{!267}
!267 = !DITemplateTypeParameter(name: "T", type: !160)
!268 = !DILocation(line: 292, column: 27, scope: !261)
!269 = !DILocation(line: 293, column: 5, scope: !261)
!270 = !DILocation(line: 294, column: 2, scope: !261)
!271 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17ha1604d5f467f4477E", scope: !272, file: !169, line: 2252, type: !273, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !275)
!272 = !DINamespace(name: "{impl#53}", scope: !171)
!273 = !DISubroutineType(types: !274)
!274 = !{!170, !7}
!275 = !{!276, !277}
!276 = !DILocalVariable(name: "self", scope: !271, file: !169, line: 2252, type: !7, align: 1)
!277 = !DILocalVariable(arg: 1, scope: !271, file: !169, line: 2252, type: !7)
!278 = !DILocation(line: 2252, column: 15, scope: !271)
!279 = !DILocation(line: 2254, column: 6, scope: !271)
!280 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h869a77c051769160E", scope: !282, file: !281, line: 328, type: !284, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !287)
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
!315 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h15f4f23d3dc1efe6E", scope: !316, file: !281, line: 240, type: !317, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !339)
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
!345 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h575a64d0e9bf3123E", scope: !292, file: !346, line: 118, type: !347, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !349, retainedNodes: !350)
!346 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!347 = !DISubroutineType(types: !348)
!348 = !{!292, !9, !9}
!349 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h575a64d0e9bf3123E", scope: !292, file: !346, line: 118, type: !347, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!350 = !{!344, !351}
!351 = !DILocalVariable(name: "align", arg: 2, scope: !345, file: !346, line: 118, type: !9)
!352 = !DILocation(line: 118, column: 51, scope: !345, inlinedAt: !353)
!353 = !DILocation(line: 329, column: 27, scope: !280)
!354 = !DILocation(line: 328, column: 40, scope: !280)
!355 = !DILocation(line: 118, column: 64, scope: !345, inlinedAt: !353)
!356 = !DILocalVariable(name: "align", arg: 1, scope: !357, file: !358, line: 77, type: !9)
!357 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h43d489de5c3a676dE", scope: !298, file: !358, line: 77, type: !359, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !361, retainedNodes: !362)
!358 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!359 = !DISubroutineType(types: !360)
!360 = !{!298, !9}
!361 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h43d489de5c3a676dE", scope: !298, file: !358, line: 77, type: !359, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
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
!402 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !410)
!403 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!404 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !304, file: !2, size: 64, align: 64, elements: !405, templateParams: !312, identifier: "90e58bc23055dca9c3925004006e86")
!405 = !{!406}
!406 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !404, file: !2, baseType: !139, size: 64, align: 64)
!407 = !DISubroutineType(types: !408)
!408 = !{!286, !404}
!409 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!410 = !{!401}
!411 = !DILocation(line: 325, column: 25, scope: !402, inlinedAt: !412)
!412 = !DILocation(line: 582, column: 32, scope: !413, inlinedAt: !419)
!413 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h61bfa56a124bedbbE", scope: !303, file: !403, line: 581, type: !414, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !416, retainedNodes: !417)
!414 = !DISubroutineType(types: !415)
!415 = !{!286, !303}
!416 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h61bfa56a124bedbbE", scope: !303, file: !403, line: 581, type: !414, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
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
!429 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hd2ba9632f2148951E", scope: !303, file: !403, line: 561, type: !430, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !432, retainedNodes: !433)
!430 = !DISubroutineType(types: !431)
!431 = !{!404, !303}
!432 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17hd2ba9632f2148951E", scope: !303, file: !403, line: 561, type: !430, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!433 = !{!428}
!434 = !DILocation(line: 561, column: 34, scope: !429, inlinedAt: !435)
!435 = !DILocation(line: 582, column: 14, scope: !413, inlinedAt: !419)
!436 = !DILocalVariable(name: "self", arg: 1, scope: !437, file: !403, line: 325, type: !303)
!437 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h671c8681099e0f97E", scope: !303, file: !403, line: 325, type: !438, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !444, retainedNodes: !445)
!438 = !DISubroutineType(types: !439)
!439 = !{!440, !303}
!440 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !441, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!441 = !{!442, !443}
!442 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !440, file: !2, baseType: !310, size: 64, align: 64)
!443 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !440, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!444 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h671c8681099e0f97E", scope: !303, file: !403, line: 325, type: !438, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!445 = !{!436}
!446 = !DILocation(line: 325, column: 25, scope: !437, inlinedAt: !447)
!447 = !DILocation(line: 563, column: 46, scope: !429, inlinedAt: !435)
!448 = !DILocation(line: 326, column: 9, scope: !437, inlinedAt: !447)
!449 = !DILocalVariable(name: "self", arg: 1, scope: !450, file: !451, line: 2015, type: !440)
!450 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17hbadca920cd4c8f64E", scope: !452, file: !451, line: 2015, type: !454, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !456)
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
!461 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !465)
!462 = !DISubroutineType(types: !463)
!463 = !{!404, !286}
!464 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!465 = !{!460}
!466 = !DILocation(line: 197, column: 39, scope: !461, inlinedAt: !467)
!467 = !DILocation(line: 563, column: 18, scope: !429, inlinedAt: !435)
!468 = !DILocalVariable(name: "ptr", arg: 1, scope: !469, file: !403, line: 200, type: !286)
!469 = !DILexicalBlockFile(scope: !470, file: !403, discriminator: 0)
!470 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !475)
!471 = !DINamespace(name: "new_unchecked", scope: !472)
!472 = !DINamespace(name: "{impl#3}", scope: !304)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !286}
!475 = !{!468}
!476 = !DILocation(line: 200, column: 13, scope: !469, inlinedAt: !477)
!477 = !DILocation(line: 2519, column: 13, scope: !478, inlinedAt: !467)
!478 = !DILexicalBlockFile(scope: !461, file: !368, discriminator: 0)
!479 = !DILocalVariable(name: "self", arg: 1, scope: !480, file: !451, line: 34, type: !286)
!480 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !484)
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
!491 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17ha1509d3264fe9cddE", scope: !338, file: !281, line: 176, type: !492, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !494, retainedNodes: !495)
!492 = !DISubroutineType(types: !493)
!493 = !{!319, !337, !292, !386}
!494 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17ha1509d3264fe9cddE", scope: !338, file: !281, line: 176, type: !492, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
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
!529 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h62cd429e66399303E", scope: !303, file: !403, line: 517, type: !530, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !532, retainedNodes: !533)
!530 = !DISubroutineType(types: !531)
!531 = !{!303, !404, !9}
!532 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h62cd429e66399303E", scope: !303, file: !403, line: 517, type: !530, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!533 = !{!534, !535}
!534 = !DILocalVariable(name: "data", arg: 1, scope: !529, file: !403, line: 517, type: !404)
!535 = !DILocalVariable(name: "len", scope: !529, file: !403, line: 517, type: !9, align: 8)
!536 = !DILocation(line: 178, column: 21, scope: !491)
!537 = !DILocation(line: 773, column: 56, scope: !538, inlinedAt: !544)
!538 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hd22024f2fc407134E", scope: !35, file: !246, line: 773, type: !539, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !541)
!539 = !DISubroutineType(types: !540)
!540 = !{!440, !286, !9}
!541 = !{!542, !543}
!542 = !DILocalVariable(name: "data", arg: 1, scope: !538, file: !246, line: 773, type: !286)
!543 = !DILocalVariable(name: "len", scope: !538, file: !246, line: 773, type: !9, align: 8)
!544 = !DILocation(line: 519, column: 38, scope: !529, inlinedAt: !536)
!545 = !DILocation(line: 130, column: 5, scope: !546, inlinedAt: !555)
!546 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h8b6792d6feeaee2dE", scope: !548, file: !547, line: 128, type: !549, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !552)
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
!557 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h9f2ea70ad291e33bE", scope: !35, file: !246, line: 1536, type: !558, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !560)
!558 = !DISubroutineType(types: !559)
!559 = !{!140, !139}
!560 = !{!561}
!561 = !DILocalVariable(name: "src", scope: !557, file: !246, line: 1536, type: !139, align: 8)
!562 = !DILocation(line: 96, column: 9, scope: !563, inlinedAt: !568)
!563 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17hb6e9afcbbbe02b44E", scope: !282, file: !281, line: 92, type: !564, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !566)
!564 = !DISubroutineType(types: !565)
!565 = !{!286, !292}
!566 = !{!567}
!567 = !DILocalVariable(name: "layout", scope: !563, file: !281, line: 92, type: !292, align: 8)
!568 = !DILocation(line: 181, column: 73, scope: !500)
!569 = !DILocalVariable(name: "err", scope: !570, file: !571, line: 1207, type: !331, align: 1)
!570 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h6729f73380d688c3E", scope: !572, file: !571, line: 1207, type: !586, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !596, declaration: !602, retainedNodes: !603)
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
!602 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17h6729f73380d688c3E", scope: !572, file: !571, line: 1207, type: !586, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !596)
!603 = !{!604, !569, !605}
!604 = !DILocalVariable(name: "self", arg: 1, scope: !570, file: !571, line: 1207, type: !572)
!605 = !DILocalVariable(name: "v", scope: !606, file: !571, line: 1209, type: !404, align: 8)
!606 = distinct !DILexicalBlock(scope: !570, file: !571, line: 1209, column: 13)
!607 = !DILocation(line: 1207, column: 27, scope: !570, inlinedAt: !608)
!608 = !DILocation(line: 182, column: 49, scope: !502)
!609 = !DILocalVariable(name: "e", scope: !610, file: !611, line: 1950, type: !331, align: 1)
!610 = distinct !DILexicalBlock(scope: !612, file: !611, line: 1950, column: 13)
!611 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!612 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17hdd364558fbfdb3a2E", scope: !613, file: !611, line: 1947, type: !614, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !596, retainedNodes: !633)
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
!640 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h5078e4e8a6ca398eE", scope: !641, file: !611, line: 1959, type: !642, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !659, retainedNodes: !656)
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
!665 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h3a4693e2c1168744E", scope: !667, file: !666, line: 725, type: !668, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !671, retainedNodes: !670)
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
!678 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !683)
!679 = !DISubroutineType(types: !680)
!680 = !{!9, !681}
!681 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !292, size: 64, align: 64, dwarfAddressSpace: 0)
!682 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!683 = !{!677}
!684 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !292, size: 64, align: 64, dwarfAddressSpace: 0)
!685 = !DILocation(line: 128, column: 23, scope: !678, inlinedAt: !686)
!686 = !DILocation(line: 177, column: 22, scope: !491)
!687 = !DILocalVariable(name: "self", arg: 1, scope: !688, file: !346, line: 214, type: !684)
!688 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6ecb30340ab71df8E", scope: !292, file: !346, line: 214, type: !689, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !691, retainedNodes: !692)
!689 = !DISubroutineType(types: !690)
!690 = !{!404, !681}
!691 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h6ecb30340ab71df8E", scope: !292, file: !346, line: 214, type: !689, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!692 = !{!687}
!693 = !DILocation(line: 214, column: 27, scope: !688, inlinedAt: !694)
!694 = !DILocation(line: 178, column: 58, scope: !491)
!695 = !DILocalVariable(name: "self", arg: 1, scope: !696, file: !346, line: 139, type: !684)
!696 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h617224cdf570556cE", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !698)
!697 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h617224cdf570556cE", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!698 = !{!695}
!699 = !DILocation(line: 139, column: 24, scope: !696, inlinedAt: !700)
!700 = !DILocation(line: 216, column: 76, scope: !688, inlinedAt: !694)
!701 = !DILocation(line: 176, column: 42, scope: !491)
!702 = !DILocation(line: 517, column: 39, scope: !529, inlinedAt: !536)
!703 = !DILocalVariable(name: "self", arg: 1, scope: !704, file: !403, line: 325, type: !404)
!704 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !705)
!705 = !{!703}
!706 = !DILocation(line: 325, column: 25, scope: !704, inlinedAt: !707)
!707 = !DILocation(line: 519, column: 75, scope: !529, inlinedAt: !536)
!708 = !DILocation(line: 181, column: 21, scope: !502)
!709 = !DILocation(line: 1947, column: 15, scope: !612, inlinedAt: !638)
!710 = !DILocation(line: 1207, column: 21, scope: !570, inlinedAt: !608)
!711 = !DILocation(line: 129, column: 9, scope: !678, inlinedAt: !686)
!712 = !DILocation(line: 180, column: 13, scope: !500)
!713 = !DILocalVariable(name: "len", arg: 2, scope: !714, file: !403, line: 517, type: !9)
!714 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h62cd429e66399303E", scope: !303, file: !403, line: 517, type: !530, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !532, retainedNodes: !715)
!715 = !{!716, !713}
!716 = !DILocalVariable(name: "data", arg: 1, scope: !714, file: !403, line: 517, type: !404)
!717 = !DILocation(line: 517, column: 57, scope: !714, inlinedAt: !718)
!718 = !DILocation(line: 183, column: 20, scope: !504)
!719 = !DILocalVariable(name: "len", arg: 2, scope: !720, file: !246, line: 773, type: !9)
!720 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17hd22024f2fc407134E", scope: !35, file: !246, line: 773, type: !539, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !721)
!721 = !{!722, !719}
!722 = !DILocalVariable(name: "data", arg: 1, scope: !720, file: !246, line: 773, type: !286)
!723 = !DILocation(line: 773, column: 56, scope: !720, inlinedAt: !724)
!724 = !DILocation(line: 519, column: 38, scope: !714, inlinedAt: !718)
!725 = !DILocalVariable(name: "metadata", arg: 2, scope: !726, file: !547, line: 130, type: !9)
!726 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h8b6792d6feeaee2dE", scope: !548, file: !547, line: 128, type: !549, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !727)
!727 = !{!728, !725}
!728 = !DILocalVariable(name: "data_address", arg: 1, scope: !726, file: !547, line: 129, type: !551)
!729 = !DILocation(line: 130, column: 5, scope: !726, inlinedAt: !730)
!730 = !DILocation(line: 774, column: 5, scope: !720, inlinedAt: !724)
!731 = !DILocation(line: 177, column: 9, scope: !491)
!732 = !DILocation(line: 140, column: 9, scope: !696, inlinedAt: !700)
!733 = !DILocalVariable(name: "self", arg: 1, scope: !734, file: !358, line: 95, type: !298)
!734 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hda23b479f4a321d1E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !738)
!735 = !DISubroutineType(types: !736)
!736 = !{!9, !298}
!737 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hda23b479f4a321d1E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!738 = !{!733}
!739 = !DILocation(line: 95, column: 27, scope: !734, inlinedAt: !740)
!740 = !DILocation(line: 140, column: 20, scope: !696, inlinedAt: !700)
!741 = !DILocation(line: 96, column: 9, scope: !734, inlinedAt: !740)
!742 = !DILocalVariable(name: "addr", arg: 1, scope: !743, file: !246, line: 600, type: !9)
!743 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17h2b42053ece14a86bE", scope: !35, file: !246, line: 600, type: !744, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !746)
!744 = !DISubroutineType(types: !745)
!745 = !{!286, !9}
!746 = !{!742}
!747 = !DILocation(line: 600, column: 29, scope: !743, inlinedAt: !748)
!748 = !DILocation(line: 216, column: 41, scope: !688, inlinedAt: !694)
!749 = !DILocation(line: 606, column: 14, scope: !743, inlinedAt: !748)
!750 = !DILocalVariable(name: "ptr", arg: 1, scope: !751, file: !403, line: 197, type: !286)
!751 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !752)
!752 = !{!750}
!753 = !DILocation(line: 197, column: 39, scope: !751, inlinedAt: !754)
!754 = !DILocation(line: 216, column: 18, scope: !688, inlinedAt: !694)
!755 = !DILocalVariable(name: "ptr", arg: 1, scope: !756, file: !403, line: 200, type: !286)
!756 = !DILexicalBlockFile(scope: !757, file: !403, discriminator: 0)
!757 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !758)
!758 = !{!755}
!759 = !DILocation(line: 200, column: 13, scope: !756, inlinedAt: !760)
!760 = !DILocation(line: 2519, column: 13, scope: !761, inlinedAt: !754)
!761 = !DILexicalBlockFile(scope: !751, file: !368, discriminator: 0)
!762 = !DILocalVariable(name: "self", arg: 1, scope: !763, file: !451, line: 34, type: !286)
!763 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !764)
!764 = !{!762}
!765 = !DILocation(line: 34, column: 26, scope: !763, inlinedAt: !766)
!766 = !DILocation(line: 200, column: 138, scope: !756, inlinedAt: !760)
!767 = !DILocation(line: 201, column: 13, scope: !751, inlinedAt: !754)
!768 = !DILocation(line: 326, column: 9, scope: !704, inlinedAt: !707)
!769 = !DILocation(line: 773, column: 42, scope: !538, inlinedAt: !544)
!770 = !DILocalVariable(name: "self", arg: 1, scope: !771, file: !451, line: 58, type: !286)
!771 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h1c6647da8e893bb1E", scope: !481, file: !451, line: 58, type: !772, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !775, retainedNodes: !774)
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
!784 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hed54e144d45fe8bfE", scope: !303, file: !403, line: 197, type: !785, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !787, retainedNodes: !788)
!785 = !DISubroutineType(types: !786)
!786 = !{!303, !440}
!787 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hed54e144d45fe8bfE", scope: !303, file: !403, line: 197, type: !785, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!788 = !{!783}
!789 = !DILocation(line: 197, column: 39, scope: !784, inlinedAt: !790)
!790 = !DILocation(line: 519, column: 18, scope: !529, inlinedAt: !536)
!791 = !DILocalVariable(name: "ptr", arg: 1, scope: !792, file: !403, line: 200, type: !440)
!792 = !DILexicalBlockFile(scope: !793, file: !403, discriminator: 0)
!793 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6da169bf9711105aE", scope: !471, file: !368, line: 2507, type: !794, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !796)
!794 = !DISubroutineType(types: !795)
!795 = !{null, !440}
!796 = !{!791}
!797 = !DILocation(line: 200, column: 13, scope: !792, inlinedAt: !798)
!798 = !DILocation(line: 2519, column: 13, scope: !799, inlinedAt: !790)
!799 = !DILexicalBlockFile(scope: !784, file: !368, discriminator: 0)
!800 = !DILocalVariable(name: "self", arg: 1, scope: !801, file: !451, line: 34, type: !440)
!801 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5d1467d63bb308f6E", scope: !481, file: !451, line: 34, type: !802, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !804)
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
!815 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !816)
!816 = !{!814}
!817 = !DILocation(line: 128, column: 23, scope: !815, inlinedAt: !818)
!818 = !DILocation(line: 98, column: 29, scope: !563, inlinedAt: !568)
!819 = !DILocalVariable(name: "self", scope: !820, file: !346, line: 139, type: !684, align: 8)
!820 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h617224cdf570556cE", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !821)
!821 = !{!819}
!822 = !DILocation(line: 139, column: 24, scope: !820, inlinedAt: !823)
!823 = !DILocation(line: 98, column: 44, scope: !563, inlinedAt: !568)
!824 = !DILocalVariable(name: "self", arg: 1, scope: !825, file: !358, line: 95, type: !298)
!825 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hda23b479f4a321d1E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !826)
!826 = !{!824}
!827 = !DILocation(line: 95, column: 27, scope: !825, inlinedAt: !828)
!828 = !DILocation(line: 140, column: 20, scope: !820, inlinedAt: !823)
!829 = !DILocation(line: 1543, column: 9, scope: !557, inlinedAt: !562)
!830 = !DILocation(line: 96, column: 9, scope: !825, inlinedAt: !828)
!831 = !DILocation(line: 98, column: 9, scope: !563, inlinedAt: !568)
!832 = !DILocation(line: 181, column: 31, scope: !500)
!833 = !DILocation(line: 181, column: 56, scope: !500)
!834 = !DILocalVariable(name: "layout", scope: !835, file: !281, line: 169, type: !292, align: 8)
!835 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h5a7379fd180b60e6E", scope: !282, file: !281, line: 169, type: !564, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !836)
!836 = !{!834}
!837 = !DILocation(line: 169, column: 28, scope: !835, inlinedAt: !838)
!838 = !DILocation(line: 181, column: 43, scope: !500)
!839 = !DILocalVariable(name: "self", scope: !840, file: !346, line: 128, type: !684, align: 8)
!840 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !841)
!841 = !{!839}
!842 = !DILocation(line: 128, column: 23, scope: !840, inlinedAt: !843)
!843 = !DILocation(line: 170, column: 41, scope: !835, inlinedAt: !838)
!844 = !DILocalVariable(name: "self", scope: !845, file: !346, line: 139, type: !684, align: 8)
!845 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h617224cdf570556cE", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !846)
!846 = !{!844}
!847 = !DILocation(line: 139, column: 24, scope: !845, inlinedAt: !848)
!848 = !DILocation(line: 170, column: 56, scope: !835, inlinedAt: !838)
!849 = !DILocalVariable(name: "self", arg: 1, scope: !850, file: !358, line: 95, type: !298)
!850 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hda23b479f4a321d1E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !851)
!851 = !{!849}
!852 = !DILocation(line: 95, column: 27, scope: !850, inlinedAt: !853)
!853 = !DILocation(line: 140, column: 20, scope: !845, inlinedAt: !848)
!854 = !DILocation(line: 96, column: 9, scope: !850, inlinedAt: !853)
!855 = !DILocation(line: 170, column: 14, scope: !835, inlinedAt: !838)
!856 = !DILocation(line: 182, column: 40, scope: !502)
!857 = !DILocalVariable(name: "ptr", arg: 1, scope: !858, file: !403, line: 222, type: !286)
!858 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h2d1c6a062a704205E", scope: !404, file: !403, line: 222, type: !859, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !861, retainedNodes: !862)
!859 = !DISubroutineType(types: !860)
!860 = !{!572, !286}
!861 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h2d1c6a062a704205E", scope: !404, file: !403, line: 222, type: !859, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!862 = !{!857}
!863 = !DILocation(line: 222, column: 22, scope: !858, inlinedAt: !638)
!864 = !DILocalVariable(name: "self", arg: 1, scope: !865, file: !451, line: 34, type: !286)
!865 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !866)
!866 = !{!864}
!867 = !DILocation(line: 34, column: 26, scope: !865, inlinedAt: !868)
!868 = !DILocation(line: 223, column: 17, scope: !858, inlinedAt: !638)
!869 = !DILocalVariable(name: "ptr", arg: 1, scope: !870, file: !451, line: 36, type: !286)
!870 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h5e1a09568cf242b4E", scope: !871, file: !451, line: 36, type: !482, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !872)
!871 = !DINamespace(name: "is_null", scope: !481)
!872 = !{!869}
!873 = !DILocation(line: 36, column: 25, scope: !870, inlinedAt: !874)
!874 = !DILocation(line: 51, column: 18, scope: !865, inlinedAt: !868)
!875 = !DILocalVariable(name: "self", arg: 1, scope: !876, file: !451, line: 210, type: !286)
!876 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hb84884480da3f1b5E", scope: !481, file: !451, line: 210, type: !877, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !879)
!877 = !DISubroutineType(types: !878)
!878 = !{!9, !286}
!879 = !{!875}
!880 = !DILocation(line: 210, column: 17, scope: !876, inlinedAt: !881)
!881 = !DILocation(line: 37, column: 17, scope: !870, inlinedAt: !874)
!882 = !DILocalVariable(name: "self", arg: 1, scope: !883, file: !451, line: 58, type: !286)
!883 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h1c6647da8e893bb1E", scope: !481, file: !451, line: 58, type: !772, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !775, retainedNodes: !884)
!884 = !{!882}
!885 = !DILocation(line: 58, column: 26, scope: !883, inlinedAt: !886)
!886 = !DILocation(line: 214, column: 38, scope: !876, inlinedAt: !881)
!887 = !DILocalVariable(name: "ptr", arg: 1, scope: !888, file: !403, line: 197, type: !286)
!888 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !889)
!889 = !{!887}
!890 = !DILocation(line: 197, column: 39, scope: !888, inlinedAt: !891)
!891 = !DILocation(line: 225, column: 27, scope: !858, inlinedAt: !638)
!892 = !DILocalVariable(name: "ptr", arg: 1, scope: !893, file: !403, line: 200, type: !286)
!893 = !DILexicalBlockFile(scope: !894, file: !403, discriminator: 0)
!894 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !895)
!895 = !{!892}
!896 = !DILocation(line: 200, column: 13, scope: !893, inlinedAt: !897)
!897 = !DILocation(line: 2519, column: 13, scope: !898, inlinedAt: !891)
!898 = !DILexicalBlockFile(scope: !888, file: !368, discriminator: 0)
!899 = !DILocalVariable(name: "self", arg: 1, scope: !900, file: !451, line: 34, type: !286)
!900 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !901)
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
!931 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !932)
!932 = !{!930}
!933 = !DILocation(line: 325, column: 25, scope: !931, inlinedAt: !934)
!934 = !DILocation(line: 519, column: 75, scope: !714, inlinedAt: !718)
!935 = !DILocation(line: 326, column: 9, scope: !931, inlinedAt: !934)
!936 = !DILocation(line: 773, column: 42, scope: !720, inlinedAt: !724)
!937 = !DILocalVariable(name: "self", arg: 1, scope: !938, file: !451, line: 58, type: !286)
!938 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h1c6647da8e893bb1E", scope: !481, file: !451, line: 58, type: !772, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !775, retainedNodes: !939)
!939 = !{!937}
!940 = !DILocation(line: 58, column: 26, scope: !938, inlinedAt: !941)
!941 = !DILocation(line: 774, column: 29, scope: !720, inlinedAt: !724)
!942 = !DILocation(line: 59, column: 9, scope: !938, inlinedAt: !941)
!943 = !DILocation(line: 129, column: 5, scope: !726, inlinedAt: !730)
!944 = !DILocation(line: 135, column: 36, scope: !726, inlinedAt: !730)
!945 = !DILocation(line: 135, column: 14, scope: !726, inlinedAt: !730)
!946 = !DILocalVariable(name: "ptr", arg: 1, scope: !947, file: !403, line: 197, type: !440)
!947 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hed54e144d45fe8bfE", scope: !303, file: !403, line: 197, type: !785, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !787, retainedNodes: !948)
!948 = !{!946}
!949 = !DILocation(line: 197, column: 39, scope: !947, inlinedAt: !950)
!950 = !DILocation(line: 519, column: 18, scope: !714, inlinedAt: !718)
!951 = !DILocalVariable(name: "ptr", arg: 1, scope: !952, file: !403, line: 200, type: !440)
!952 = !DILexicalBlockFile(scope: !953, file: !403, discriminator: 0)
!953 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h6da169bf9711105aE", scope: !471, file: !368, line: 2507, type: !794, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !954)
!954 = !{!951}
!955 = !DILocation(line: 200, column: 13, scope: !952, inlinedAt: !956)
!956 = !DILocation(line: 2519, column: 13, scope: !957, inlinedAt: !950)
!957 = !DILexicalBlockFile(scope: !947, file: !368, discriminator: 0)
!958 = !DILocalVariable(name: "self", arg: 1, scope: !959, file: !451, line: 34, type: !440)
!959 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h5d1467d63bb308f6E", scope: !481, file: !451, line: 34, type: !802, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !960)
!960 = !{!958}
!961 = !DILocation(line: 34, column: 26, scope: !959, inlinedAt: !962)
!962 = !DILocation(line: 200, column: 138, scope: !952, inlinedAt: !956)
!963 = !DILocation(line: 201, column: 13, scope: !947, inlinedAt: !950)
!964 = !DILocation(line: 183, column: 17, scope: !504)
!965 = !DILocation(line: 184, column: 13, scope: !491)
!966 = !DILocation(line: 1961, column: 23, scope: !658, inlinedAt: !662)
!967 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h3465771d80251165E", scope: !316, file: !281, line: 250, type: !968, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !970)
!968 = !DISubroutineType(types: !969)
!969 = !{null, !337, !404, !292}
!970 = !{!971, !972, !973}
!971 = !DILocalVariable(name: "self", arg: 1, scope: !967, file: !281, line: 250, type: !337)
!972 = !DILocalVariable(name: "ptr", arg: 2, scope: !967, file: !281, line: 250, type: !404)
!973 = !DILocalVariable(name: "layout", arg: 3, scope: !967, file: !281, line: 250, type: !292)
!974 = !DILocation(line: 250, column: 26, scope: !967)
!975 = !DILocation(line: 250, column: 33, scope: !967)
!976 = !DILocalVariable(name: "self", arg: 1, scope: !977, file: !403, line: 325, type: !404)
!977 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !978)
!978 = !{!976}
!979 = !DILocation(line: 325, column: 25, scope: !977, inlinedAt: !980)
!980 = !DILocation(line: 254, column: 34, scope: !967)
!981 = !DILocation(line: 250, column: 51, scope: !967)
!982 = !DILocalVariable(name: "self", arg: 1, scope: !983, file: !346, line: 128, type: !684)
!983 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !984)
!984 = !{!982}
!985 = !DILocation(line: 128, column: 23, scope: !983, inlinedAt: !986)
!986 = !DILocation(line: 251, column: 19, scope: !967)
!987 = !DILocation(line: 251, column: 12, scope: !967)
!988 = !DILocation(line: 251, column: 9, scope: !967)
!989 = !DILocation(line: 326, column: 9, scope: !977, inlinedAt: !980)
!990 = !DILocalVariable(name: "ptr", arg: 1, scope: !991, file: !281, line: 116, type: !286)
!991 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hdcfe681c2147f4aaE", scope: !282, file: !281, line: 116, type: !992, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !994)
!992 = !DISubroutineType(types: !993)
!993 = !{null, !286, !292}
!994 = !{!990, !995}
!995 = !DILocalVariable(name: "layout", scope: !991, file: !281, line: 116, type: !292, align: 8)
!996 = !DILocation(line: 116, column: 23, scope: !991, inlinedAt: !997)
!997 = !DILocation(line: 254, column: 22, scope: !967)
!998 = !DILocation(line: 254, column: 44, scope: !967)
!999 = !DILocation(line: 116, column: 37, scope: !991, inlinedAt: !997)
!1000 = !DILocalVariable(name: "self", scope: !1001, file: !346, line: 128, type: !684, align: 8)
!1001 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !1002)
!1002 = !{!1000}
!1003 = !DILocation(line: 128, column: 23, scope: !1001, inlinedAt: !1004)
!1004 = !DILocation(line: 117, column: 41, scope: !991, inlinedAt: !997)
!1005 = !DILocalVariable(name: "self", scope: !1006, file: !346, line: 139, type: !684, align: 8)
!1006 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h617224cdf570556cE", scope: !292, file: !346, line: 139, type: !679, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !697, retainedNodes: !1007)
!1007 = !{!1005}
!1008 = !DILocation(line: 139, column: 24, scope: !1006, inlinedAt: !1009)
!1009 = !DILocation(line: 117, column: 56, scope: !991, inlinedAt: !997)
!1010 = !DILocalVariable(name: "self", arg: 1, scope: !1011, file: !358, line: 95, type: !298)
!1011 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hda23b479f4a321d1E", scope: !298, file: !358, line: 95, type: !735, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !737, retainedNodes: !1012)
!1012 = !{!1010}
!1013 = !DILocation(line: 95, column: 27, scope: !1011, inlinedAt: !1014)
!1014 = !DILocation(line: 140, column: 20, scope: !1006, inlinedAt: !1009)
!1015 = !DILocation(line: 96, column: 9, scope: !1011, inlinedAt: !1014)
!1016 = !DILocation(line: 117, column: 14, scope: !991, inlinedAt: !997)
!1017 = !DILocation(line: 256, column: 6, scope: !967)
!1018 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17hba6925a51d5fda2aE", scope: !1020, file: !1019, line: 1227, type: !1022, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1044, retainedNodes: !1025)
!1019 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1020 = !DINamespace(name: "{impl#8}", scope: !1021)
!1021 = !DINamespace(name: "boxed", scope: !283)
!1022 = !DISubroutineType(types: !1023)
!1023 = !{null, !1024}
!1024 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1025 = !{!1026, !1027, !1042}
!1026 = !DILocalVariable(name: "self", arg: 1, scope: !1018, file: !1019, line: 1227, type: !1024)
!1027 = !DILocalVariable(name: "ptr", scope: !1028, file: !1019, line: 1230, type: !1029, align: 8)
!1028 = distinct !DILexicalBlock(scope: !1018, file: !1019, line: 1230, column: 9)
!1029 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !1030, file: !2, size: 64, align: 64, elements: !1031, templateParams: !1037, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!1030 = !DINamespace(name: "unique", scope: !35)
!1031 = !{!1032, !1039}
!1032 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1029, file: !2, baseType: !1033, size: 64, align: 64)
!1033 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !304, file: !2, size: 64, align: 64, elements: !1034, templateParams: !1037, identifier: "3f920d05121492355591a16a79cc340")
!1034 = !{!1035}
!1035 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1033, file: !2, baseType: !1036, size: 64, align: 64)
!1036 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1037 = !{!1038}
!1038 = !DITemplateTypeParameter(name: "T", type: !206)
!1039 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1029, file: !2, baseType: !1040, align: 8)
!1040 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1041, file: !2, align: 8, elements: !23, templateParams: !1037, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1041 = !DINamespace(name: "marker", scope: !36)
!1042 = !DILocalVariable(name: "layout", scope: !1043, file: !1019, line: 1233, type: !292, align: 8)
!1043 = distinct !DILexicalBlock(scope: !1028, file: !1019, line: 1233, column: 13)
!1044 = !{!1038, !1045}
!1045 = !DITemplateTypeParameter(name: "A", type: !338)
!1046 = !DILocation(line: 1227, column: 13, scope: !1018)
!1047 = !DILocation(line: 1233, column: 17, scope: !1043)
!1048 = !DILocalVariable(name: "self", arg: 1, scope: !1049, file: !346, line: 128, type: !684)
!1049 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h488c74d4b0b40d50E", scope: !292, file: !346, line: 128, type: !679, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !682, retainedNodes: !1050)
!1050 = !{!1048}
!1051 = !DILocation(line: 128, column: 23, scope: !1049, inlinedAt: !1052)
!1052 = !DILocation(line: 1234, column: 23, scope: !1043)
!1053 = !DILocalVariable(name: "self", arg: 1, scope: !1054, file: !403, line: 325, type: !404)
!1054 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !1055)
!1055 = !{!1053}
!1056 = !DILocation(line: 325, column: 25, scope: !1054, inlinedAt: !1057)
!1057 = !DILocation(line: 142, column: 60, scope: !1058, inlinedAt: !1072)
!1058 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17he980791c9acc54d9E", scope: !1029, file: !1059, line: 139, type: !1060, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1068, declaration: !1067, retainedNodes: !1070)
!1059 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1060 = !DISubroutineType(types: !1061)
!1061 = !{!1062, !1029}
!1062 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1030, file: !2, size: 64, align: 64, elements: !1063, templateParams: !312, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1063 = !{!1064, !1065}
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1062, file: !2, baseType: !404, size: 64, align: 64)
!1065 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1062, file: !2, baseType: !1066, align: 8)
!1066 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1041, file: !2, align: 8, elements: !23, templateParams: !312, identifier: "74c925ef05305f202bb19a00dc87a715")
!1067 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17he980791c9acc54d9E", scope: !1029, file: !1059, line: 139, type: !1060, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1068)
!1068 = !{!1038, !1069}
!1069 = !DITemplateTypeParameter(name: "U", type: !140)
!1070 = !{!1071}
!1071 = !DILocalVariable(name: "self", scope: !1058, file: !1059, line: 139, type: !1029, align: 8)
!1072 = !DILocation(line: 1235, column: 50, scope: !1043)
!1073 = !DILocalVariable(name: "unique", scope: !1074, file: !403, line: 796, type: !1062, align: 8)
!1074 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hdf4c06332b8a1e4cE", scope: !1075, file: !403, line: 796, type: !1076, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1078)
!1075 = !DINamespace(name: "{impl#16}", scope: !304)
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!404, !1062}
!1078 = !{!1073}
!1079 = !DILocation(line: 796, column: 13, scope: !1074, inlinedAt: !1080)
!1080 = !DILocation(line: 1235, column: 35, scope: !1043)
!1081 = !DILocalVariable(name: "self", scope: !1082, file: !1059, line: 106, type: !1062, align: 8)
!1082 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfa7f52c0a3af1240E", scope: !1062, file: !1059, line: 106, type: !1083, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !1085, retainedNodes: !1086)
!1083 = !DISubroutineType(types: !1084)
!1084 = !{!286, !1062}
!1085 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hfa7f52c0a3af1240E", scope: !1062, file: !1059, line: 106, type: !1083, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!1086 = !{!1081}
!1087 = !DILocation(line: 106, column: 25, scope: !1082, inlinedAt: !1088)
!1088 = !DILocation(line: 799, column: 48, scope: !1074, inlinedAt: !1080)
!1089 = !DILocalVariable(name: "self", arg: 1, scope: !1090, file: !403, line: 325, type: !404)
!1090 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h15d04204c6b92248E", scope: !404, file: !403, line: 325, type: !407, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !409, retainedNodes: !1091)
!1091 = !{!1089}
!1092 = !DILocation(line: 325, column: 25, scope: !1090, inlinedAt: !1093)
!1093 = !DILocation(line: 107, column: 22, scope: !1082, inlinedAt: !1088)
!1094 = !DILocation(line: 1230, column: 13, scope: !1028)
!1095 = !DILocalVariable(name: "self", scope: !1096, file: !1059, line: 106, type: !1029, align: 8)
!1096 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h12663ccfb295759fE", scope: !1029, file: !1059, line: 106, type: !1097, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, declaration: !1100, retainedNodes: !1101)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{!1099, !1029}
!1099 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1100 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h12663ccfb295759fE", scope: !1029, file: !1059, line: 106, type: !1097, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1037)
!1101 = !{!1095}
!1102 = !DILocation(line: 106, column: 25, scope: !1096, inlinedAt: !1103)
!1103 = !DILocation(line: 1233, column: 52, scope: !1028)
!1104 = !DILocation(line: 139, column: 26, scope: !1058, inlinedAt: !1072)
!1105 = !DILocation(line: 1230, column: 19, scope: !1018)
!1106 = !DILocalVariable(name: "self", arg: 1, scope: !1107, file: !403, line: 325, type: !1033)
!1107 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h10a5eab212e6bebdE", scope: !1033, file: !403, line: 325, type: !1108, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, declaration: !1110, retainedNodes: !1111)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!1099, !1033}
!1110 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h10a5eab212e6bebdE", scope: !1033, file: !403, line: 325, type: !1108, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1037)
!1111 = !{!1106}
!1112 = !DILocation(line: 325, column: 25, scope: !1107, inlinedAt: !1113)
!1113 = !DILocation(line: 107, column: 22, scope: !1096, inlinedAt: !1103)
!1114 = !DILocalVariable(name: "self", arg: 1, scope: !1115, file: !403, line: 448, type: !1033)
!1115 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hbd1b42f5dca9f64eE", scope: !1033, file: !403, line: 448, type: !1116, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1068, declaration: !1118, retainedNodes: !1119)
!1116 = !DISubroutineType(types: !1117)
!1117 = !{!404, !1033}
!1118 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17hbd1b42f5dca9f64eE", scope: !1033, file: !403, line: 448, type: !1116, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1068)
!1119 = !{!1114}
!1120 = !DILocation(line: 448, column: 26, scope: !1115, inlinedAt: !1121)
!1121 = !DILocation(line: 142, column: 53, scope: !1058, inlinedAt: !1072)
!1122 = !DILocalVariable(name: "self", arg: 1, scope: !1123, file: !403, line: 325, type: !1033)
!1123 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h10a5eab212e6bebdE", scope: !1033, file: !403, line: 325, type: !1108, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, declaration: !1110, retainedNodes: !1124)
!1124 = !{!1122}
!1125 = !DILocation(line: 325, column: 25, scope: !1123, inlinedAt: !1126)
!1126 = !DILocation(line: 450, column: 46, scope: !1115, inlinedAt: !1121)
!1127 = !DILocation(line: 1233, column: 48, scope: !1028)
!1128 = !DILocalVariable(name: "t", arg: 1, scope: !1129, file: !346, line: 197, type: !1036)
!1129 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17haeec3c5f459b8e8cE", scope: !292, file: !346, line: 197, type: !1130, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, declaration: !1132, retainedNodes: !1133)
!1130 = !DISubroutineType(types: !1131)
!1131 = !{!292, !1036}
!1132 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17haeec3c5f459b8e8cE", scope: !292, file: !346, line: 197, type: !1130, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1037)
!1133 = !{!1128, !1134, !1136}
!1134 = !DILocalVariable(name: "size", scope: !1135, file: !346, line: 199, type: !9, align: 8)
!1135 = distinct !DILexicalBlock(scope: !1129, file: !346, line: 199, column: 9)
!1136 = !DILocalVariable(name: "align", scope: !1135, file: !346, line: 199, type: !9, align: 8)
!1137 = !DILocation(line: 197, column: 50, scope: !1129, inlinedAt: !1138)
!1138 = !DILocation(line: 1233, column: 26, scope: !1028)
!1139 = !DILocalVariable(name: "val", arg: 1, scope: !1140, file: !201, line: 392, type: !1036)
!1140 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17hef0df4901f03abf9E", scope: !202, file: !201, line: 392, type: !1141, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, retainedNodes: !1143)
!1141 = !DISubroutineType(types: !1142)
!1142 = !{!9, !1036}
!1143 = !{!1139}
!1144 = !DILocation(line: 392, column: 48, scope: !1140, inlinedAt: !1145)
!1145 = !DILocation(line: 199, column: 39, scope: !1129, inlinedAt: !1138)
!1146 = !DILocalVariable(name: "val", arg: 1, scope: !1147, file: !201, line: 534, type: !1036)
!1147 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17he5fea910cf123ea5E", scope: !202, file: !201, line: 534, type: !1141, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, retainedNodes: !1148)
!1148 = !{!1146}
!1149 = !DILocation(line: 534, column: 49, scope: !1147, inlinedAt: !1150)
!1150 = !DILocation(line: 199, column: 64, scope: !1129, inlinedAt: !1138)
!1151 = !DILocation(line: 394, column: 14, scope: !1140, inlinedAt: !1145)
!1152 = !DILocation(line: 536, column: 14, scope: !1147, inlinedAt: !1150)
!1153 = !DILocation(line: 199, column: 38, scope: !1129, inlinedAt: !1138)
!1154 = !DILocation(line: 199, column: 14, scope: !1135, inlinedAt: !1138)
!1155 = !DILocalVariable(name: "size", arg: 1, scope: !1156, file: !346, line: 118, type: !9)
!1156 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17h575a64d0e9bf3123E", scope: !292, file: !346, line: 118, type: !347, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !349, retainedNodes: !1157)
!1157 = !{!1155, !1158}
!1158 = !DILocalVariable(name: "align", arg: 2, scope: !1156, file: !346, line: 118, type: !9)
!1159 = !DILocation(line: 118, column: 51, scope: !1156, inlinedAt: !1160)
!1160 = !DILocation(line: 201, column: 18, scope: !1135, inlinedAt: !1138)
!1161 = !DILocation(line: 199, column: 20, scope: !1135, inlinedAt: !1138)
!1162 = !DILocation(line: 118, column: 64, scope: !1156, inlinedAt: !1160)
!1163 = !DILocalVariable(name: "align", arg: 1, scope: !1164, file: !358, line: 77, type: !9)
!1164 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h43d489de5c3a676dE", scope: !298, file: !358, line: 77, type: !359, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !361, retainedNodes: !1165)
!1165 = !{!1163}
!1166 = !DILocation(line: 77, column: 39, scope: !1164, inlinedAt: !1167)
!1167 = !DILocation(line: 120, column: 40, scope: !1156, inlinedAt: !1160)
!1168 = !DILocalVariable(name: "align", arg: 1, scope: !1169, file: !358, line: 80, type: !9)
!1169 = !DILexicalBlockFile(scope: !1170, file: !358, discriminator: 0)
!1170 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !369, file: !368, line: 2507, type: !371, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1171)
!1171 = !{!1168}
!1172 = !DILocation(line: 80, column: 13, scope: !1169, inlinedAt: !1173)
!1173 = !DILocation(line: 2519, column: 13, scope: !1174, inlinedAt: !1167)
!1174 = !DILexicalBlockFile(scope: !1164, file: !368, discriminator: 0)
!1175 = !DILocalVariable(name: "self", arg: 1, scope: !1176, file: !379, line: 1267, type: !9)
!1176 = !DILexicalBlockFile(scope: !1177, file: !379, discriminator: 0)
!1177 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !382, file: !381, line: 2169, type: !384, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1178)
!1178 = !{!1175}
!1179 = !DILocation(line: 1267, column: 5, scope: !1176, inlinedAt: !1180)
!1180 = !DILocation(line: 82, column: 41, scope: !1169, inlinedAt: !1173)
!1181 = !DILocalVariable(name: "self", arg: 1, scope: !1182, file: !379, line: 1267, type: !9)
!1182 = !DILexicalBlockFile(scope: !1183, file: !379, discriminator: 0)
!1183 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !382, file: !381, line: 106, type: !393, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1184)
!1184 = !{!1181}
!1185 = !DILocation(line: 1267, column: 5, scope: !1182, inlinedAt: !1186)
!1186 = !DILocation(line: 2170, column: 18, scope: !1177, inlinedAt: !1180)
!1187 = !DILocation(line: 120, column: 18, scope: !1156, inlinedAt: !1160)
!1188 = !DILocation(line: 129, column: 9, scope: !1049, inlinedAt: !1052)
!1189 = !DILocation(line: 1234, column: 16, scope: !1043)
!1190 = !DILocation(line: 1234, column: 13, scope: !1043)
!1191 = !DILocation(line: 450, column: 41, scope: !1115, inlinedAt: !1121)
!1192 = !DILocalVariable(name: "ptr", arg: 1, scope: !1193, file: !403, line: 197, type: !286)
!1193 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !1194)
!1194 = !{!1192}
!1195 = !DILocation(line: 197, column: 39, scope: !1193, inlinedAt: !1196)
!1196 = !DILocation(line: 450, column: 18, scope: !1115, inlinedAt: !1121)
!1197 = !DILocalVariable(name: "ptr", arg: 1, scope: !1198, file: !403, line: 200, type: !286)
!1198 = !DILexicalBlockFile(scope: !1199, file: !403, discriminator: 0)
!1199 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1200)
!1200 = !{!1197}
!1201 = !DILocation(line: 200, column: 13, scope: !1198, inlinedAt: !1202)
!1202 = !DILocation(line: 2519, column: 13, scope: !1203, inlinedAt: !1196)
!1203 = !DILexicalBlockFile(scope: !1193, file: !368, discriminator: 0)
!1204 = !DILocalVariable(name: "self", arg: 1, scope: !1205, file: !451, line: 34, type: !286)
!1205 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1206)
!1206 = !{!1204}
!1207 = !DILocation(line: 34, column: 26, scope: !1205, inlinedAt: !1208)
!1208 = !DILocation(line: 200, column: 138, scope: !1198, inlinedAt: !1202)
!1209 = !DILocation(line: 201, column: 13, scope: !1193, inlinedAt: !1196)
!1210 = !DILocation(line: 326, column: 9, scope: !1054, inlinedAt: !1057)
!1211 = !DILocalVariable(name: "ptr", arg: 1, scope: !1212, file: !1059, line: 88, type: !286)
!1212 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hb1e47e7e4d8d9b1bE", scope: !1062, file: !1059, line: 88, type: !1213, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !1215, retainedNodes: !1216)
!1213 = !DISubroutineType(types: !1214)
!1214 = !{!1062, !286}
!1215 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17hb1e47e7e4d8d9b1bE", scope: !1062, file: !1059, line: 88, type: !1213, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !312)
!1216 = !{!1211}
!1217 = !DILocation(line: 88, column: 39, scope: !1212, inlinedAt: !1218)
!1218 = !DILocation(line: 142, column: 18, scope: !1058, inlinedAt: !1072)
!1219 = !DILocalVariable(name: "ptr", arg: 1, scope: !1220, file: !403, line: 197, type: !286)
!1220 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !1221)
!1221 = !{!1219}
!1222 = !DILocation(line: 197, column: 39, scope: !1220, inlinedAt: !1223)
!1223 = !DILocation(line: 90, column: 36, scope: !1212, inlinedAt: !1218)
!1224 = !DILocalVariable(name: "ptr", arg: 1, scope: !1225, file: !403, line: 200, type: !286)
!1225 = !DILexicalBlockFile(scope: !1226, file: !403, discriminator: 0)
!1226 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1227)
!1227 = !{!1224}
!1228 = !DILocation(line: 200, column: 13, scope: !1225, inlinedAt: !1229)
!1229 = !DILocation(line: 2519, column: 13, scope: !1230, inlinedAt: !1223)
!1230 = !DILexicalBlockFile(scope: !1220, file: !368, discriminator: 0)
!1231 = !DILocalVariable(name: "self", arg: 1, scope: !1232, file: !451, line: 34, type: !286)
!1232 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1233)
!1233 = !{!1231}
!1234 = !DILocation(line: 34, column: 26, scope: !1232, inlinedAt: !1235)
!1235 = !DILocation(line: 200, column: 138, scope: !1225, inlinedAt: !1229)
!1236 = !DILocation(line: 201, column: 13, scope: !1220, inlinedAt: !1223)
!1237 = !DILocation(line: 326, column: 9, scope: !1090, inlinedAt: !1093)
!1238 = !DILocalVariable(name: "ptr", arg: 1, scope: !1239, file: !403, line: 197, type: !286)
!1239 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h2cc4724deb4c2e86E", scope: !404, file: !403, line: 197, type: !462, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, declaration: !464, retainedNodes: !1240)
!1240 = !{!1238}
!1241 = !DILocation(line: 197, column: 39, scope: !1239, inlinedAt: !1242)
!1242 = !DILocation(line: 799, column: 18, scope: !1074, inlinedAt: !1080)
!1243 = !DILocalVariable(name: "ptr", arg: 1, scope: !1244, file: !403, line: 200, type: !286)
!1244 = !DILexicalBlockFile(scope: !1245, file: !403, discriminator: 0)
!1245 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17ha8ed61ca110060b5E", scope: !471, file: !368, line: 2507, type: !473, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1246)
!1246 = !{!1243}
!1247 = !DILocation(line: 200, column: 13, scope: !1244, inlinedAt: !1248)
!1248 = !DILocation(line: 2519, column: 13, scope: !1249, inlinedAt: !1242)
!1249 = !DILexicalBlockFile(scope: !1239, file: !368, discriminator: 0)
!1250 = !DILocalVariable(name: "self", arg: 1, scope: !1251, file: !451, line: 34, type: !286)
!1251 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h456ca7245d006089E", scope: !481, file: !451, line: 34, type: !482, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1252)
!1252 = !{!1250}
!1253 = !DILocation(line: 34, column: 26, scope: !1251, inlinedAt: !1254)
!1254 = !DILocation(line: 200, column: 138, scope: !1244, inlinedAt: !1248)
!1255 = !DILocation(line: 201, column: 13, scope: !1239, inlinedAt: !1242)
!1256 = !DILocation(line: 1235, column: 17, scope: !1043)
!1257 = !DILocation(line: 1238, column: 6, scope: !1018)
!1258 = distinct !DISubprogram(name: "main", linkageName: "_ZN29b13_memcmp_two_pointer_argmem4main17h554353ef7bfcc74eE", scope: !1260, file: !1259, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1261)
!1259 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "fb3fca66698b04ab819066d498fe6dad")
!1260 = !DINamespace(name: "b13_memcmp_two_pointer_argmem", scope: null)
!1261 = !{!1262, !1264}
!1262 = !DILocalVariable(name: "a", scope: !1263, file: !1259, line: 10, type: !205, align: 8)
!1263 = distinct !DILexicalBlock(scope: !1258, file: !1259, line: 10, column: 5)
!1264 = !DILocalVariable(name: "b", scope: !1265, file: !1259, line: 11, type: !205, align: 8)
!1265 = distinct !DILexicalBlock(scope: !1263, file: !1259, line: 11, column: 5)
!1266 = !DILocation(line: 10, column: 9, scope: !1263)
!1267 = !DILocation(line: 11, column: 9, scope: !1265)
!1268 = !DILocation(line: 10, column: 9, scope: !1258)
!1269 = !DILocation(line: 10, column: 22, scope: !1258)
!1270 = !DILocation(line: 10, column: 13, scope: !1258)
!1271 = !DILocalVariable(name: "x", arg: 1, scope: !1272, file: !1019, line: 215, type: !206)
!1272 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17he0a5f8c83b339163E", scope: !1273, file: !1019, line: 215, type: !1274, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1037, retainedNodes: !1276)
!1273 = !DINamespace(name: "{impl#0}", scope: !1021)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{!205, !206}
!1276 = !{!1271}
!1277 = !DILocation(line: 215, column: 16, scope: !1272, inlinedAt: !1278)
!1278 = distinct !DILocation(line: 10, column: 13, scope: !1258)
!1279 = !DILocation(line: 217, column: 9, scope: !1272, inlinedAt: !1278)
!1280 = !DILocation(line: 215, column: 5, scope: !1272, inlinedAt: !1278)
!1281 = !DILocation(line: 217, column: 18, scope: !1272, inlinedAt: !1278)
!1282 = !DILocation(line: 11, column: 22, scope: !1263)
!1283 = !DILocation(line: 11, column: 13, scope: !1263)
!1284 = !DILocation(line: 215, column: 16, scope: !1272, inlinedAt: !1285)
!1285 = distinct !DILocation(line: 11, column: 13, scope: !1263)
!1286 = !DILocation(line: 217, column: 9, scope: !1272, inlinedAt: !1285)
!1287 = !DILocation(line: 215, column: 5, scope: !1272, inlinedAt: !1285)
!1288 = !DILocation(line: 217, column: 18, scope: !1272, inlinedAt: !1285)
!1289 = !DILocation(line: 218, column: 6, scope: !1272, inlinedAt: !1285)
!1290 = !DILocation(line: 21, column: 1, scope: !1258)
!1291 = !{i8 0, i8 2}
!1292 = !DILocation(line: 11, column: 30, scope: !1263)
!1293 = !DILocation(line: 14, column: 13, scope: !1265)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !1296, line: 735, type: !1301)
!1295 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h307e6ec6384f1951E", scope: !1297, file: !1296, line: 735, type: !1299, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !312, retainedNodes: !1305)
!1296 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1297 = !DINamespace(name: "{impl#0}", scope: !1298)
!1298 = !DINamespace(name: "slice", scope: !36)
!1299 = !DISubroutineType(types: !1300)
!1300 = !{!139, !1301}
!1301 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !1302, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!1302 = !{!1303, !1304}
!1303 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1301, file: !2, baseType: !310, size: 64, align: 64)
!1304 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1301, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1305 = !{!1294}
!1306 = !DILocation(line: 735, column: 25, scope: !1295, inlinedAt: !1307)
!1307 = distinct !DILocation(line: 14, column: 13, scope: !1265)
!1308 = !DILocation(line: 737, column: 6, scope: !1295, inlinedAt: !1307)
!1309 = !DILocation(line: 21, column: 1, scope: !1263)
!1310 = !DILocation(line: 15, column: 13, scope: !1265)
!1311 = !DILocation(line: 735, column: 25, scope: !1295, inlinedAt: !1312)
!1312 = distinct !DILocation(line: 15, column: 13, scope: !1265)
!1313 = !DILocation(line: 737, column: 6, scope: !1295, inlinedAt: !1312)
!1314 = !DILocation(line: 13, column: 19, scope: !1265)
!1315 = !DILocation(line: 13, column: 9, scope: !1265)
!1316 = !DILocation(line: 19, column: 10, scope: !1265)
!1317 = !{i64 1}
!1318 = !DILocation(line: 19, column: 5, scope: !1265)
!1319 = !DILocation(line: 20, column: 10, scope: !1265)
!1320 = !DILocation(line: 20, column: 5, scope: !1265)
!1321 = !DILocation(line: 21, column: 2, scope: !1258)
!1322 = !DILocation(line: 9, column: 1, scope: !1258)
