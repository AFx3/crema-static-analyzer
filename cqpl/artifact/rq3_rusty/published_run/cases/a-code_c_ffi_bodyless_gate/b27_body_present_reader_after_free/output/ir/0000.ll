; ModuleID = '/tmp/project/target/debug/deps/b27_body_present_reader_after_free-2a547d4446b2d0e3.ll'
source_filename = "5gb3gk5d0k01whnp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"alloc::alloc::Global" = type {}
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2d87d9f7a1b9d5c3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5f784120d3dd7bbfE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h735eff22563c4059E(ptr %f) unnamed_addr #0 !dbg !104 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !125
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !125
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !111, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !112, metadata !DIExpression()), !dbg !128
  call void @_ZN4core3ops8function6FnOnce9call_once17h1523021f10115a3fE(ptr %f), !dbg !129
  call void asm sideeffect "", "~{memory}"(), !dbg !130, !srcloc !131
  ret void, !dbg !132
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h4b002e811faed30dE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !133 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E"(ptr align 8 %_1) unnamed_addr #2 !dbg !157 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !163, metadata !DIExpression(DW_OP_deref)), !dbg !164
  %_4 = load ptr, ptr %_1, align 8, !dbg !165, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h735eff22563c4059E(ptr %_4), !dbg !166
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf67809a1e2e98a8dE"(), !dbg !166
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !185
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !166
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !187, metadata !DIExpression()), !dbg !196
  %_0 = zext i8 %self to i32, !dbg !198
  ret i32 %_0, !dbg !199
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h736fc9b755e00a0fE(ptr align 1 %0) unnamed_addr #2 !dbg !200 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !210, metadata !DIExpression()), !dbg !213
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h77b1042627c3cb39E"(ptr align 8 %_x), !dbg !214
  ret void, !dbg !215
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5f784120d3dd7bbfE"(ptr %_1) unnamed_addr #2 !dbg !216 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !225, metadata !DIExpression()), !dbg !230
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !226, metadata !DIExpression()), !dbg !230
  %0 = load ptr, ptr %_1, align 8, !dbg !230, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h0edefbd11bb89a64E(ptr %0), !dbg !230
  ret i32 %_0, !dbg !230
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h0edefbd11bb89a64E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !231 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !235, metadata !DIExpression()), !dbg !237
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !236, metadata !DIExpression()), !dbg !237
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E"(ptr align 8 %_1)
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
define internal void @_ZN4core3ops8function6FnOnce9call_once17h1523021f10115a3fE(ptr %_1) unnamed_addr #2 !dbg !238 {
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
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h77b1042627c3cb39E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !245 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !252
  %_6 = load ptr, ptr %_1, align 8, !dbg !252, !noundef !23
  br label %bb3, !dbg !252

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE"(ptr align 8 %_1), !dbg !252
  ret void, !dbg !252

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE"(ptr align 8 %_1) #13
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
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2d87d9f7a1b9d5c3E"(ptr align 8 %_1) unnamed_addr #2 !dbg !253 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !257, metadata !DIExpression()), !dbg !260
  ret void, !dbg !260
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core4hint9black_box17hf65a05b3ff6bb1e2E(i8 %dummy) unnamed_addr #2 !dbg !261 {
start:
  %0 = alloca i8, align 1
  %dummy.dbg.spill = alloca i8, align 1
  store i8 %dummy, ptr %dummy.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !265, metadata !DIExpression()), !dbg !268
  store i8 %dummy, ptr %0, align 1, !dbg !269
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !269, !srcloc !131
  %_0 = load i8, ptr %0, align 1, !dbg !269, !noundef !23
  ret i8 %_0, !dbg !270
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf67809a1e2e98a8dE"() unnamed_addr #2 !dbg !271 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !276, metadata !DIExpression()), !dbg !278
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !277, metadata !DIExpression()), !dbg !278
  ret i8 0, !dbg !279
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17hd4859217094fbae5E(i64 %size, i64 %align) unnamed_addr #2 !dbg !280 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !312
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !338, metadata !DIExpression()), !dbg !312
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !312
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !288, metadata !DIExpression()), !dbg !341
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !342, metadata !DIExpression()), !dbg !350
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !312
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !289, metadata !DIExpression()), !dbg !352
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !349, metadata !DIExpression()), !dbg !353
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !354, metadata !DIExpression()), !dbg !361
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !363, metadata !DIExpression()), !dbg !372
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !375, metadata !DIExpression()), !dbg !386
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !388, metadata !DIExpression()), !dbg !395
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !290, metadata !DIExpression()), !dbg !397
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !339, metadata !DIExpression()), !dbg !398
  call void @llvm.dbg.declare(metadata ptr %self, metadata !399, metadata !DIExpression()), !dbg !409
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !418
  store i64 %size, ptr %0, align 8, !dbg !418
  store i64 %align, ptr %layout, align 8, !dbg !418
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !419
  %2 = load i64, ptr %1, align 8, !dbg !419, !range !420, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !419
  %4 = load i64, ptr %3, align 8, !dbg !419, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hb7d8531ac425561aE(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !419
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !419
  %6 = load ptr, ptr %_4, align 8, !dbg !421, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !421
  %8 = icmp eq i64 %7, 0, !dbg !421
  %_5 = select i1 %8, i64 1, i64 0, !dbg !421
  %9 = icmp eq i64 %_5, 0, !dbg !422
  br i1 %9, label %bb3, label %bb1, !dbg !422

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !423
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !423, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !423
  %ptr.1 = load i64, ptr %11, align 8, !dbg !423, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !423
  store ptr %ptr.0, ptr %12, align 8, !dbg !423
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !423
  store i64 %ptr.1, ptr %13, align 8, !dbg !423
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !301, metadata !DIExpression()), !dbg !424
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !416, metadata !DIExpression()), !dbg !425
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !426, metadata !DIExpression()), !dbg !432
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !434, metadata !DIExpression()), !dbg !444
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !446
  store ptr %ptr.0, ptr %14, align 8, !dbg !446
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !446
  store i64 %ptr.1, ptr %15, align 8, !dbg !446
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !447, metadata !DIExpression()), !dbg !455
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !457
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !458, metadata !DIExpression()), !dbg !464
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !466, metadata !DIExpression()), !dbg !474
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !477, metadata !DIExpression()), !dbg !483
  store ptr %ptr.0, ptr %self, align 8, !dbg !485
  %_16 = load ptr, ptr %self, align 8, !dbg !486, !noundef !23
  ret ptr %_16, !dbg !487

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !488
  %17 = load i64, ptr %16, align 8, !dbg !488, !range !420, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !488
  %19 = load i64, ptr %18, align 8, !dbg !488, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !488
  unreachable, !dbg !488

bb2:                                              ; No predecessors!
  unreachable, !dbg !421
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17hb7d8531ac425561aE(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !489 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !503, metadata !DIExpression()), !dbg !525
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !526
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !533, metadata !DIExpression()), !dbg !526
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !535
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !541, metadata !DIExpression()), !dbg !535
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !543
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !552, metadata !DIExpression()), !dbg !543
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !554
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !559, metadata !DIExpression()), !dbg !554
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !567, metadata !DIExpression()), !dbg !605
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !607, metadata !DIExpression()), !dbg !635
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !637, metadata !DIExpression()), !dbg !659
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !655, metadata !DIExpression()), !dbg !661
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !662, metadata !DIExpression()), !dbg !671
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !671
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !494, metadata !DIExpression()), !dbg !673
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !671
  store i64 %layout.0, ptr %1, align 8, !dbg !671
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !671
  store i64 %layout.1, ptr %2, align 8, !dbg !671
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !495, metadata !DIExpression()), !dbg !674
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !671
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !675, metadata !DIExpression()), !dbg !683
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !671
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !685, metadata !DIExpression()), !dbg !691
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !671
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !693, metadata !DIExpression()), !dbg !697
  %3 = zext i1 %zeroed to i8, !dbg !671
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !671
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !496, metadata !DIExpression()), !dbg !699
  call void @llvm.dbg.declare(metadata ptr %data, metadata !532, metadata !DIExpression()), !dbg !700
  call void @llvm.dbg.declare(metadata ptr %data, metadata !701, metadata !DIExpression()), !dbg !704
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !499, metadata !DIExpression()), !dbg !706
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !632, metadata !DIExpression()), !dbg !707
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !602, metadata !DIExpression()), !dbg !708
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !709
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !497, metadata !DIExpression()), !dbg !710
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !711, metadata !DIExpression()), !dbg !715
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !717, metadata !DIExpression()), !dbg !721
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !723, metadata !DIExpression()), !dbg !727
  %4 = icmp eq i64 %layout.1, 0, !dbg !729
  br i1 %4, label %bb2, label %bb1, !dbg !729

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !730
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !731, metadata !DIExpression()), !dbg !737
  store i64 %layout.0, ptr %_18, align 8, !dbg !739
  %_19 = load i64, ptr %_18, align 8, !dbg !739, !range !420, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !739
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !739
  %_22 = and i1 %_20, %_21, !dbg !739
  call void @llvm.assume(i1 %_22), !dbg !739
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !739
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !740, metadata !DIExpression()), !dbg !745
  %ptr = inttoptr i64 %_19 to ptr, !dbg !747
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !747
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !748, metadata !DIExpression()), !dbg !751
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !753, metadata !DIExpression()), !dbg !757
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !760, metadata !DIExpression()), !dbg !763
  store ptr %ptr, ptr %data, align 8, !dbg !765
  %_27 = load ptr, ptr %data, align 8, !dbg !766, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !766
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !540, metadata !DIExpression()), !dbg !767
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !768, metadata !DIExpression()), !dbg !775
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !777
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !551, metadata !DIExpression()), !dbg !778
  store ptr %_27, ptr %_30, align 8, !dbg !779
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !779
  store i64 0, ptr %5, align 8, !dbg !779
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !780
  %7 = load ptr, ptr %6, align 8, !dbg !780, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !780
  %9 = load i64, ptr %8, align 8, !dbg !780, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !780
  store ptr %7, ptr %10, align 8, !dbg !780
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !780
  store i64 %9, ptr %11, align 8, !dbg !780
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !780
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !780, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !780
  %ptr.1 = load i64, ptr %13, align 8, !dbg !780, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !780
  store ptr %ptr.0, ptr %14, align 8, !dbg !780
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !780
  store i64 %ptr.1, ptr %15, align 8, !dbg !780
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !781, metadata !DIExpression()), !dbg !787
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !789, metadata !DIExpression()), !dbg !795
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !798, metadata !DIExpression()), !dbg !803
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !805
  store ptr %ptr.0, ptr %16, align 8, !dbg !805
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !805
  store i64 %ptr.1, ptr %17, align 8, !dbg !805
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !806
  %19 = load ptr, ptr %18, align 8, !dbg !806, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !806
  %21 = load i64, ptr %20, align 8, !dbg !806, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !806
  store ptr %19, ptr %22, align 8, !dbg !806
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !806
  store i64 %21, ptr %23, align 8, !dbg !806
  br label %bb10, !dbg !807

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !808

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !809
  %25 = load ptr, ptr %24, align 8, !dbg !809, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !809
  %27 = load i64, ptr %26, align 8, !dbg !809
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !809
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !809
  ret { ptr, i64 } %29, !dbg !809

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !565, metadata !DIExpression()), !dbg !811
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !812, metadata !DIExpression()), !dbg !815
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !817, metadata !DIExpression()), !dbg !820
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !565, metadata !DIExpression()), !dbg !811
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !812, metadata !DIExpression()), !dbg !815
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !810
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !817, metadata !DIExpression()), !dbg !820
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !822, metadata !DIExpression()), !dbg !825
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !827
  store i8 %30, ptr %0, align 1, !dbg !827
  %_40 = load i8, ptr %0, align 1, !dbg !827, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !828
  %_45 = load i64, ptr %_44, align 8, !dbg !828, !range !420, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !828
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !828
  %_48 = and i1 %_46, %_47, !dbg !828
  call void @llvm.assume(i1 %_48), !dbg !828
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !829
  store ptr %31, ptr %raw_ptr, align 8, !dbg !829
  br label %bb5, !dbg !830

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !831
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !832, metadata !DIExpression()), !dbg !835
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !831
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !837, metadata !DIExpression()), !dbg !840
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !831
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !842, metadata !DIExpression()), !dbg !845
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !831
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !832, metadata !DIExpression()), !dbg !835
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !831
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !837, metadata !DIExpression()), !dbg !840
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !831
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !842, metadata !DIExpression()), !dbg !845
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !847, metadata !DIExpression()), !dbg !850
  store i64 %layout.0, ptr %_35, align 8, !dbg !852
  %_36 = load i64, ptr %_35, align 8, !dbg !852, !range !420, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !852
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !852
  %_39 = and i1 %_37, %_38, !dbg !852
  call void @llvm.assume(i1 %_39), !dbg !852
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !853
  store ptr %32, ptr %raw_ptr, align 8, !dbg !853
  br label %bb5, !dbg !830

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !854, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !854
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !855, metadata !DIExpression()), !dbg !861
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !862, metadata !DIExpression()), !dbg !865
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !867, metadata !DIExpression()), !dbg !871
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !873, metadata !DIExpression()), !dbg !878
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !880, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !885, metadata !DIExpression()), !dbg !888
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !890, metadata !DIExpression()), !dbg !894
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !897, metadata !DIExpression()), !dbg !900
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !902
  %_50 = icmp eq i64 %_52, 0, !dbg !903
  %_49 = xor i1 %_50, true, !dbg !904
  br i1 %_49, label %bb14, label %bb15, !dbg !904

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !905
  br label %bb16, !dbg !906

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !907
  %33 = load ptr, ptr %_51, align 8, !dbg !908, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !908
  br label %bb16, !dbg !906

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !909, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !909
  %36 = icmp eq i64 %35, 0, !dbg !909
  %_56 = select i1 %36, i64 0, i64 1, !dbg !909
  %37 = icmp eq i64 %_56, 0, !dbg !910
  br i1 %37, label %bb17, label %bb18, !dbg !910

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !911
  br label %bb19, !dbg !912

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !913, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !913
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !603, metadata !DIExpression()), !dbg !914
  store ptr %v, ptr %self6, align 8, !dbg !915
  br label %bb19, !dbg !916

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !917, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !917
  %40 = icmp eq i64 %39, 0, !dbg !917
  %_58 = select i1 %40, i64 1, i64 0, !dbg !917
  %41 = icmp eq i64 %_58, 0, !dbg !918
  br i1 %41, label %bb21, label %bb20, !dbg !918

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !919, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !919
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !633, metadata !DIExpression()), !dbg !920
  store ptr %v24, ptr %_8, align 8, !dbg !921
  br label %bb6, !dbg !922

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !923
  br label %bb6, !dbg !924

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !636, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !636
  %44 = icmp eq i64 %43, 0, !dbg !636
  %_12 = select i1 %44, i64 1, i64 0, !dbg !636
  %45 = icmp eq i64 %_12, 0, !dbg !636
  br i1 %45, label %bb7, label %bb9, !dbg !636

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !636, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !636
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !501, metadata !DIExpression()), !dbg !925
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !523, metadata !DIExpression()), !dbg !926
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !714, metadata !DIExpression()), !dbg !927
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !928, metadata !DIExpression()), !dbg !931
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !933
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !720, metadata !DIExpression()), !dbg !934
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !935, metadata !DIExpression()), !dbg !938
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !940
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !726, metadata !DIExpression()), !dbg !941
  store ptr %ptr26, ptr %_65, align 8, !dbg !942
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !942
  store i64 %layout.1, ptr %46, align 8, !dbg !942
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !943
  %48 = load ptr, ptr %47, align 8, !dbg !943, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !943
  %50 = load i64, ptr %49, align 8, !dbg !943, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !943
  store ptr %48, ptr %51, align 8, !dbg !943
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !943
  store i64 %50, ptr %52, align 8, !dbg !943
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !943
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !943, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !943
  %ptr.131 = load i64, ptr %54, align 8, !dbg !943, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !943
  store ptr %ptr.030, ptr %55, align 8, !dbg !943
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !943
  store i64 %ptr.131, ptr %56, align 8, !dbg !943
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !944, metadata !DIExpression()), !dbg !947
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !949, metadata !DIExpression()), !dbg !953
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !956, metadata !DIExpression()), !dbg !959
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !961
  store ptr %ptr.030, ptr %57, align 8, !dbg !961
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !961
  store i64 %ptr.131, ptr %58, align 8, !dbg !961
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !962
  %60 = load ptr, ptr %59, align 8, !dbg !962, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !962
  %62 = load i64, ptr %61, align 8, !dbg !962, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !962
  store ptr %60, ptr %63, align 8, !dbg !962
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !962
  store i64 %62, ptr %64, align 8, !dbg !962
  br label %bb10, !dbg !963

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !964
  br label %bb10, !dbg !809

bb8:                                              ; No predecessors!
  unreachable, !dbg !636
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hcd7c2e8678a4d77fE"(ptr %raw) unnamed_addr #2 !dbg !965 {
start:
  %raw.dbg.spill = alloca ptr, align 8
  %_3 = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  %_0 = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"alloc::alloc::Global", align 1
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !976, metadata !DIExpression()), !dbg !985
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !985
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !973, metadata !DIExpression()), !dbg !987
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !982, metadata !DIExpression()), !dbg !988
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !989, metadata !DIExpression()), !dbg !1007
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1009, metadata !DIExpression()), !dbg !1015
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1017, metadata !DIExpression()), !dbg !1023
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !1026, metadata !DIExpression()), !dbg !1031
  store ptr %raw, ptr %_3, align 8, !dbg !1033
  %0 = load ptr, ptr %_3, align 8, !dbg !1034, !nonnull !23, !noundef !23
  store ptr %0, ptr %_2, align 8, !dbg !1034
  %1 = load ptr, ptr %_2, align 8, !dbg !1035, !nonnull !23, !noundef !23
  store ptr %1, ptr %_0, align 8, !dbg !1035
  %2 = load ptr, ptr %_0, align 8, !dbg !1036, !nonnull !23, !align !1037, !noundef !23
  ret ptr %2, !dbg !1036
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17heaf0d49ba229448fE"(ptr align 1 %b) unnamed_addr #2 !dbg !1038 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1043
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1044, metadata !DIExpression()), !dbg !1056
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1058, metadata !DIExpression()), !dbg !1069
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !1071, metadata !DIExpression()), !dbg !1080
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1082, metadata !DIExpression()), !dbg !1088
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !1090, metadata !DIExpression()), !dbg !1101
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1055, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !1067, metadata !DIExpression()), !dbg !1104
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1105, metadata !DIExpression()), !dbg !1114
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1115, metadata !DIExpression()), !dbg !1121
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1053, metadata !DIExpression()), !dbg !1123
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1124, metadata !DIExpression()), !dbg !1130
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1139, metadata !DIExpression()), !dbg !1142
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !1144, metadata !DIExpression()), !dbg !1150
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1053, metadata !DIExpression()), !dbg !1123
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !1139, metadata !DIExpression()), !dbg !1142
  store ptr %b, ptr %self, align 8, !dbg !1152
  %self1 = load ptr, ptr %self, align 8, !dbg !1102, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !1102
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1115, metadata !DIExpression()), !dbg !1121
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1153, metadata !DIExpression()), !dbg !1156
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !1158
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1137, metadata !DIExpression()), !dbg !1159
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !1160, metadata !DIExpression()), !dbg !1166
  store ptr %self1, ptr %leaked, align 8, !dbg !1168
  %_13 = load ptr, ptr %leaked, align 8, !dbg !1169, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !1170
  %_0 = load ptr, ptr %_2, align 8, !dbg !1057, !noundef !23
  ret ptr %_0, !dbg !1171
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf8439da3efbfe55dE"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !1172 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1176, metadata !DIExpression()), !dbg !1179
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1177, metadata !DIExpression()), !dbg !1180
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1181, metadata !DIExpression()), !dbg !1184
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !1178, metadata !DIExpression()), !dbg !1186
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1187, metadata !DIExpression()), !dbg !1190
  %2 = icmp eq i64 %layout.1, 0, !dbg !1192
  br i1 %2, label %bb2, label %bb1, !dbg !1192

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1193

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1194
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1195, metadata !DIExpression()), !dbg !1201
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1200, metadata !DIExpression()), !dbg !1204
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1205, metadata !DIExpression()), !dbg !1208
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1210, metadata !DIExpression()), !dbg !1213
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1200, metadata !DIExpression()), !dbg !1204
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1205, metadata !DIExpression()), !dbg !1208
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1203
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1210, metadata !DIExpression()), !dbg !1213
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1215, metadata !DIExpression()), !dbg !1218
  store i64 %layout.0, ptr %_8, align 8, !dbg !1220
  %_9 = load i64, ptr %_8, align 8, !dbg !1220, !range !420, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1220
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1220
  %_12 = and i1 %_10, %_11, !dbg !1220
  call void @llvm.assume(i1 %_12), !dbg !1220
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1221
  br label %bb3, !dbg !1193

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1222
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE"(ptr align 8 %self) unnamed_addr #2 !dbg !1223 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1229, metadata !DIExpression()), !dbg !1234
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1232, metadata !DIExpression()), !dbg !1235
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1236, metadata !DIExpression()), !dbg !1239
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1241, metadata !DIExpression()), !dbg !1244
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1260, metadata !DIExpression()), !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1268, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1276, metadata !DIExpression()), !dbg !1279
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1268, metadata !DIExpression()), !dbg !1274
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1260, metadata !DIExpression()), !dbg !1266
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1230, metadata !DIExpression()), !dbg !1281
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1282, metadata !DIExpression()), !dbg !1285
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1258, metadata !DIExpression()), !dbg !1287
  %ptr = load ptr, ptr %self, align 8, !dbg !1288, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1288
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1230, metadata !DIExpression()), !dbg !1281
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1282, metadata !DIExpression()), !dbg !1285
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1289, metadata !DIExpression()), !dbg !1292
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1258, metadata !DIExpression()), !dbg !1287
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1294, metadata !DIExpression()), !dbg !1300
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1302, metadata !DIExpression()), !dbg !1305
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1307
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1308, metadata !DIExpression()), !dbg !1317
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1319, metadata !DIExpression()), !dbg !1324
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1326, metadata !DIExpression()), !dbg !1329
  store i64 8, ptr %1, align 8, !dbg !1331
  %_10 = load i64, ptr %1, align 8, !dbg !1331, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1332
  %_11 = load i64, ptr %0, align 8, !dbg !1332, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1333
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1314, metadata !DIExpression()), !dbg !1334
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1335, metadata !DIExpression()), !dbg !1339
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1333
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1316, metadata !DIExpression()), !dbg !1341
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1338, metadata !DIExpression()), !dbg !1342
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1343, metadata !DIExpression()), !dbg !1346
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1348, metadata !DIExpression()), !dbg !1352
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1355, metadata !DIExpression()), !dbg !1359
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1361, metadata !DIExpression()), !dbg !1365
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1367
  store i64 %_10, ptr %2, align 8, !dbg !1367
  store i64 %_11, ptr %layout, align 8, !dbg !1367
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1368
  %_5 = load i64, ptr %3, align 8, !dbg !1368, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1369
  br i1 %4, label %bb3, label %bb1, !dbg !1369

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1370

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1371
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1372, metadata !DIExpression()), !dbg !1375
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1377, metadata !DIExpression()), !dbg !1381
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1384, metadata !DIExpression()), !dbg !1387
  store ptr %ptr, ptr %self1, align 8, !dbg !1389
  %_22 = load ptr, ptr %self1, align 8, !dbg !1390, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1390
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1391, metadata !DIExpression()), !dbg !1397
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1399, metadata !DIExpression()), !dbg !1402
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1404, metadata !DIExpression()), !dbg !1408
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1411, metadata !DIExpression()), !dbg !1414
  store ptr %_22, ptr %unique, align 8, !dbg !1416
  %_27 = load ptr, ptr %unique, align 8, !dbg !1417, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1417
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1418, metadata !DIExpression()), !dbg !1421
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1423, metadata !DIExpression()), !dbg !1427
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1430, metadata !DIExpression()), !dbg !1433
  store ptr %_27, ptr %_8, align 8, !dbg !1435
  %5 = load ptr, ptr %_8, align 8, !dbg !1436, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1436
  %7 = load i64, ptr %6, align 8, !dbg !1436, !range !420, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1436
  %9 = load i64, ptr %8, align 8, !dbg !1436, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf8439da3efbfe55dE"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1436
  br label %bb4, !dbg !1370

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1437
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b27_body_present_reader_after_free4main17h976da949ababfb0fE() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1438 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i = alloca ptr, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_3 = alloca [8 x i8], align 1
  %2 = getelementptr inbounds [8 x i8], ptr %_3, i64 0, i64 0, !dbg !1444
  call void @llvm.memset.p0.i64(ptr align 1 %2, i8 9, i64 8, i1 false), !dbg !1444
  %3 = load i64, ptr %_3, align 1, !dbg !1445
  store i64 %3, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1446, metadata !DIExpression()), !dbg !1452
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17hd4859217094fbae5E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hcd7fe7901a2bca90E.exit" unwind label %cleanup.i, !dbg !1454

cleanup.i:                                        ; preds = %start
  %4 = landingpad { ptr, i32 }
          cleanup
  %5 = extractvalue { ptr, i32 } %4, 0
  %6 = extractvalue { ptr, i32 } %4, 1
  store ptr %5, ptr %0, align 8
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %6, ptr %7, align 8
  %8 = load ptr, ptr %0, align 8, !dbg !1455, !noundef !23
  %9 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1455
  %10 = load i32, ptr %9, align 8, !dbg !1455, !noundef !23
  %11 = insertvalue { ptr, i32 } poison, ptr %8, 0, !dbg !1455
  %12 = insertvalue { ptr, i32 } %11, i32 %10, 1, !dbg !1455
  resume { ptr, i32 } %12, !dbg !1455

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hcd7fe7901a2bca90E.exit": ; preds = %start
  %13 = load <8 x i8>, ptr %x.i, align 1, !dbg !1456
  store <8 x i8> %13, ptr %_4.i, align 1, !dbg !1456
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17heaf0d49ba229448fE"(ptr align 1 %_4.i), !dbg !1457
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !1457
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !1442, metadata !DIExpression()), !dbg !1458
  %_5 = call align 1 ptr @"_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hcd7c2e8678a4d77fE"(ptr %p), !dbg !1459
  call void @_ZN4core3mem4drop17h736fc9b755e00a0fE(ptr align 1 %_5), !dbg !1460
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1461, metadata !DIExpression()), !dbg !1466
  %_8 = call zeroext i8 @body_present_read_first(ptr %p), !dbg !1468
  %_7 = call i8 @_ZN4core4hint9black_box17hf65a05b3ff6bb1e2E(i8 %_8), !dbg !1469
  ret void, !dbg !1470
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
declare zeroext i8 @body_present_read_first(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h4b002e811faed30dE(ptr @_ZN34b27_body_present_reader_after_free4main17h976da949ababfb0fE, i64 %3, ptr %1, i8 0)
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
!31 = !DIFile(filename: "src/main.rs/@/5gb3gk5d0k01whnp", directory: "/tmp/project")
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
!104 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h735eff22563c4059E", scope: !106, file: !105, line: 131, type: !108, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !114, retainedNodes: !110)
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
!118 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h76f4c1889e9b79d6E", scope: !120, file: !119, line: 292, type: !121, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !123)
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
!131 = !{i32 306791}
!132 = !DILocation(line: 141, column: 2, scope: !104)
!133 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h4b002e811faed30dE", scope: !16, file: !134, line: 159, type: !135, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !141)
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
!157 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h521cf245dbfa69c7E", scope: !15, file: !134, line: 166, type: !158, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !124, retainedNodes: !162)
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
!168 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h83074ea684e94882E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !183, retainedNodes: !184)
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
!183 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h83074ea684e94882E", scope: !170, file: !169, line: 1888, type: !181, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!184 = !{!167}
!185 = !DILocation(line: 1888, column: 19, scope: !168, inlinedAt: !186)
!186 = !DILocation(line: 166, column: 92, scope: !157)
!187 = !DILocalVariable(name: "self", scope: !188, file: !189, line: 593, type: !195, align: 8)
!188 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h1d415744a62c1f94E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !193, retainedNodes: !194)
!189 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!190 = !DISubroutineType(types: !191)
!191 = !{!160, !192}
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h1d415744a62c1f94E", scope: !174, file: !189, line: 593, type: !190, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!194 = !{!187}
!195 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !174, size: 64, align: 64, dwarfAddressSpace: 0)
!196 = !DILocation(line: 593, column: 19, scope: !188, inlinedAt: !197)
!197 = !DILocation(line: 1889, column: 16, scope: !168, inlinedAt: !186)
!198 = !DILocation(line: 594, column: 9, scope: !188, inlinedAt: !197)
!199 = !DILocation(line: 166, column: 100, scope: !157)
!200 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h736fc9b755e00a0fE", scope: !202, file: !201, line: 987, type: !203, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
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
!216 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h5f784120d3dd7bbfE", scope: !218, file: !217, line: 250, type: !221, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !224)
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
!231 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h0edefbd11bb89a64E", scope: !218, file: !217, line: 250, type: !232, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !227, retainedNodes: !234)
!232 = !DISubroutineType(types: !233)
!233 = !{!160, !14}
!234 = !{!235, !236}
!235 = !DILocalVariable(arg: 1, scope: !231, file: !217, line: 250, type: !14)
!236 = !DILocalVariable(arg: 2, scope: !231, file: !217, line: 250, type: !7)
!237 = !DILocation(line: 250, column: 5, scope: !231)
!238 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h1523021f10115a3fE", scope: !218, file: !217, line: 250, type: !108, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !242, retainedNodes: !239)
!239 = !{!240, !241}
!240 = !DILocalVariable(arg: 1, scope: !238, file: !217, line: 250, type: !20)
!241 = !DILocalVariable(arg: 2, scope: !238, file: !217, line: 250, type: !7)
!242 = !{!243, !229}
!243 = !DITemplateTypeParameter(name: "Self", type: !20)
!244 = !DILocation(line: 250, column: 5, scope: !238)
!245 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17h77b1042627c3cb39E", scope: !35, file: !246, line: 497, type: !247, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !250)
!246 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!247 = !DISubroutineType(types: !248)
!248 = !{null, !249}
!249 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!250 = !{!251}
!251 = !DILocalVariable(arg: 1, scope: !245, file: !246, line: 497, type: !249)
!252 = !DILocation(line: 497, column: 1, scope: !245)
!253 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2d87d9f7a1b9d5c3E", scope: !35, file: !246, line: 497, type: !254, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !258, retainedNodes: !256)
!254 = !DISubroutineType(types: !255)
!255 = !{null, !223}
!256 = !{!257}
!257 = !DILocalVariable(arg: 1, scope: !253, file: !246, line: 497, type: !223)
!258 = !{!259}
!259 = !DITemplateTypeParameter(name: "T", type: !14)
!260 = !DILocation(line: 497, column: 1, scope: !253)
!261 = distinct !DISubprogram(name: "black_box<u8>", linkageName: "_ZN4core4hint9black_box17hf65a05b3ff6bb1e2E", scope: !120, file: !119, line: 292, type: !262, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !264)
!262 = !DISubroutineType(types: !263)
!263 = !{!140, !140}
!264 = !{!265}
!265 = !DILocalVariable(name: "dummy", arg: 1, scope: !261, file: !119, line: 292, type: !140)
!266 = !{!267}
!267 = !DITemplateTypeParameter(name: "T", type: !140)
!268 = !DILocation(line: 292, column: 27, scope: !261)
!269 = !DILocation(line: 293, column: 5, scope: !261)
!270 = !DILocation(line: 294, column: 2, scope: !261)
!271 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hf67809a1e2e98a8dE", scope: !272, file: !169, line: 2252, type: !273, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !275)
!272 = !DINamespace(name: "{impl#53}", scope: !171)
!273 = !DISubroutineType(types: !274)
!274 = !{!170, !7}
!275 = !{!276, !277}
!276 = !DILocalVariable(name: "self", scope: !271, file: !169, line: 2252, type: !7, align: 1)
!277 = !DILocalVariable(arg: 1, scope: !271, file: !169, line: 2252, type: !7)
!278 = !DILocation(line: 2252, column: 15, scope: !271)
!279 = !DILocation(line: 2254, column: 6, scope: !271)
!280 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17hd4859217094fbae5E", scope: !282, file: !281, line: 328, type: !284, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !287)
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
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !304, file: !2, size: 128, align: 64, elements: !305, templateParams: !266, identifier: "ea95251820f559e0bdd42ec243da4f79")
!304 = !DINamespace(name: "non_null", scope: !35)
!305 = !{!306}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !303, file: !2, baseType: !307, size: 128, align: 64)
!307 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !308, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!308 = !{!309, !311}
!309 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !307, file: !2, baseType: !310, size: 64, align: 64)
!310 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !140, size: 64, align: 64, dwarfAddressSpace: 0)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !307, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!312 = !DILocation(line: 240, column: 17, scope: !313, inlinedAt: !340)
!313 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h741f91645cefe354E", scope: !314, file: !281, line: 240, type: !315, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !337)
!314 = !DINamespace(name: "{impl#1}", scope: !282)
!315 = !DISubroutineType(types: !316)
!316 = !{!317, !335, !292}
!317 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !318, file: !2, size: 128, align: 64, elements: !319, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!318 = !DINamespace(name: "result", scope: !36)
!319 = !{!320}
!320 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !317, file: !2, size: 128, align: 64, elements: !321, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !334)
!321 = !{!322, !330}
!322 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !320, file: !2, baseType: !323, size: 128, align: 64)
!323 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !317, file: !2, size: 128, align: 64, elements: !324, templateParams: !326, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!324 = !{!325}
!325 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !323, file: !2, baseType: !303, size: 128, align: 64)
!326 = !{!327, !328}
!327 = !DITemplateTypeParameter(name: "T", type: !303)
!328 = !DITemplateTypeParameter(name: "E", type: !329)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !294, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!330 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !320, file: !2, baseType: !331, size: 128, align: 64, extraData: i128 0)
!331 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !317, file: !2, size: 128, align: 64, elements: !332, templateParams: !326, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!332 = !{!333}
!333 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !331, file: !2, baseType: !329, align: 8)
!334 = !DIDerivedType(tag: DW_TAG_member, scope: !317, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!335 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !336, size: 64, align: 64, dwarfAddressSpace: 0)
!336 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !282, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!337 = !{!338, !339}
!338 = !DILocalVariable(name: "self", scope: !313, file: !281, line: 240, type: !335, align: 8)
!339 = !DILocalVariable(name: "layout", arg: 2, scope: !313, file: !281, line: 240, type: !292)
!340 = !DILocation(line: 330, column: 18, scope: !291)
!341 = !DILocation(line: 328, column: 27, scope: !280)
!342 = !DILocalVariable(name: "size", arg: 1, scope: !343, file: !344, line: 118, type: !9)
!343 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hca74dbb61316510dE", scope: !292, file: !344, line: 118, type: !345, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !347, retainedNodes: !348)
!344 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!345 = !DISubroutineType(types: !346)
!346 = !{!292, !9, !9}
!347 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hca74dbb61316510dE", scope: !292, file: !344, line: 118, type: !345, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!348 = !{!342, !349}
!349 = !DILocalVariable(name: "align", arg: 2, scope: !343, file: !344, line: 118, type: !9)
!350 = !DILocation(line: 118, column: 51, scope: !343, inlinedAt: !351)
!351 = !DILocation(line: 329, column: 27, scope: !280)
!352 = !DILocation(line: 328, column: 40, scope: !280)
!353 = !DILocation(line: 118, column: 64, scope: !343, inlinedAt: !351)
!354 = !DILocalVariable(name: "align", arg: 1, scope: !355, file: !356, line: 77, type: !9)
!355 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17608c92c11d1d46E", scope: !298, file: !356, line: 77, type: !357, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !359, retainedNodes: !360)
!356 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!357 = !DISubroutineType(types: !358)
!358 = !{!298, !9}
!359 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17608c92c11d1d46E", scope: !298, file: !356, line: 77, type: !357, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!360 = !{!354}
!361 = !DILocation(line: 77, column: 39, scope: !355, inlinedAt: !362)
!362 = !DILocation(line: 120, column: 40, scope: !343, inlinedAt: !351)
!363 = !DILocalVariable(name: "align", arg: 1, scope: !364, file: !356, line: 80, type: !9)
!364 = !DILexicalBlockFile(scope: !365, file: !356, discriminator: 0)
!365 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !367, file: !366, line: 2507, type: !369, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !371)
!366 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!367 = !DINamespace(name: "new_unchecked", scope: !368)
!368 = !DINamespace(name: "{impl#0}", scope: !34)
!369 = !DISubroutineType(types: !370)
!370 = !{null, !9}
!371 = !{!363}
!372 = !DILocation(line: 80, column: 13, scope: !364, inlinedAt: !373)
!373 = !DILocation(line: 2519, column: 13, scope: !374, inlinedAt: !362)
!374 = !DILexicalBlockFile(scope: !355, file: !366, discriminator: 0)
!375 = !DILocalVariable(name: "self", arg: 1, scope: !376, file: !377, line: 1267, type: !9)
!376 = !DILexicalBlockFile(scope: !378, file: !377, discriminator: 0)
!377 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!378 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !380, file: !379, line: 2169, type: !382, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !385)
!379 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!380 = !DINamespace(name: "{impl#11}", scope: !381)
!381 = !DINamespace(name: "num", scope: !36)
!382 = !DISubroutineType(types: !383)
!383 = !{!384, !9}
!384 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!385 = !{!375}
!386 = !DILocation(line: 1267, column: 5, scope: !376, inlinedAt: !387)
!387 = !DILocation(line: 82, column: 41, scope: !364, inlinedAt: !373)
!388 = !DILocalVariable(name: "self", arg: 1, scope: !389, file: !377, line: 1267, type: !9)
!389 = !DILexicalBlockFile(scope: !390, file: !377, discriminator: 0)
!390 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !380, file: !379, line: 106, type: !391, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !394)
!391 = !DISubroutineType(types: !392)
!392 = !{!393, !9}
!393 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!394 = !{!388}
!395 = !DILocation(line: 1267, column: 5, scope: !389, inlinedAt: !396)
!396 = !DILocation(line: 2170, column: 18, scope: !378, inlinedAt: !387)
!397 = !DILocation(line: 329, column: 9, scope: !291)
!398 = !DILocation(line: 240, column: 24, scope: !313, inlinedAt: !340)
!399 = !DILocalVariable(name: "self", arg: 1, scope: !400, file: !401, line: 325, type: !402)
!400 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !407, retainedNodes: !408)
!401 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!402 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !304, file: !2, size: 64, align: 64, elements: !403, templateParams: !266, identifier: "90e58bc23055dca9c3925004006e86")
!403 = !{!404}
!404 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !402, file: !2, baseType: !139, size: 64, align: 64)
!405 = !DISubroutineType(types: !406)
!406 = !{!286, !402}
!407 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!408 = !{!399}
!409 = !DILocation(line: 325, column: 25, scope: !400, inlinedAt: !410)
!410 = !DILocation(line: 582, column: 32, scope: !411, inlinedAt: !417)
!411 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h5c3cd9026f1379deE", scope: !303, file: !401, line: 581, type: !412, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !414, retainedNodes: !415)
!412 = !DISubroutineType(types: !413)
!413 = !{!286, !303}
!414 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h5c3cd9026f1379deE", scope: !303, file: !401, line: 581, type: !412, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!415 = !{!416}
!416 = !DILocalVariable(name: "self", arg: 1, scope: !411, file: !401, line: 581, type: !303)
!417 = !DILocation(line: 331, column: 24, scope: !302)
!418 = !DILocation(line: 120, column: 18, scope: !343, inlinedAt: !351)
!419 = !DILocation(line: 241, column: 9, scope: !313, inlinedAt: !340)
!420 = !{i64 1, i64 -9223372036854775807}
!421 = !DILocation(line: 330, column: 11, scope: !291)
!422 = !DILocation(line: 330, column: 5, scope: !291)
!423 = !DILocation(line: 331, column: 12, scope: !291)
!424 = !DILocation(line: 331, column: 12, scope: !302)
!425 = !DILocation(line: 581, column: 29, scope: !411, inlinedAt: !417)
!426 = !DILocalVariable(name: "self", arg: 1, scope: !427, file: !401, line: 561, type: !303)
!427 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h2a4ef157e566d56aE", scope: !303, file: !401, line: 561, type: !428, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !430, retainedNodes: !431)
!428 = !DISubroutineType(types: !429)
!429 = !{!402, !303}
!430 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h2a4ef157e566d56aE", scope: !303, file: !401, line: 561, type: !428, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!431 = !{!426}
!432 = !DILocation(line: 561, column: 34, scope: !427, inlinedAt: !433)
!433 = !DILocation(line: 582, column: 14, scope: !411, inlinedAt: !417)
!434 = !DILocalVariable(name: "self", arg: 1, scope: !435, file: !401, line: 325, type: !303)
!435 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbb5b05949a312661E", scope: !303, file: !401, line: 325, type: !436, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !442, retainedNodes: !443)
!436 = !DISubroutineType(types: !437)
!437 = !{!438, !303}
!438 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !439, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!439 = !{!440, !441}
!440 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !438, file: !2, baseType: !310, size: 64, align: 64)
!441 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !438, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!442 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hbb5b05949a312661E", scope: !303, file: !401, line: 325, type: !436, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!443 = !{!434}
!444 = !DILocation(line: 325, column: 25, scope: !435, inlinedAt: !445)
!445 = !DILocation(line: 563, column: 46, scope: !427, inlinedAt: !433)
!446 = !DILocation(line: 326, column: 9, scope: !435, inlinedAt: !445)
!447 = !DILocalVariable(name: "self", arg: 1, scope: !448, file: !449, line: 2015, type: !438)
!448 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h0c928154e23afc8cE", scope: !450, file: !449, line: 2015, type: !452, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !454)
!449 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!450 = !DINamespace(name: "{impl#1}", scope: !451)
!451 = !DINamespace(name: "mut_ptr", scope: !35)
!452 = !DISubroutineType(types: !453)
!453 = !{!286, !438}
!454 = !{!447}
!455 = !DILocation(line: 2015, column: 29, scope: !448, inlinedAt: !456)
!456 = !DILocation(line: 563, column: 55, scope: !427, inlinedAt: !433)
!457 = !DILocation(line: 2016, column: 9, scope: !448, inlinedAt: !456)
!458 = !DILocalVariable(name: "ptr", arg: 1, scope: !459, file: !401, line: 197, type: !286)
!459 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !462, retainedNodes: !463)
!460 = !DISubroutineType(types: !461)
!461 = !{!402, !286}
!462 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!463 = !{!458}
!464 = !DILocation(line: 197, column: 39, scope: !459, inlinedAt: !465)
!465 = !DILocation(line: 563, column: 18, scope: !427, inlinedAt: !433)
!466 = !DILocalVariable(name: "ptr", arg: 1, scope: !467, file: !401, line: 200, type: !286)
!467 = !DILexicalBlockFile(scope: !468, file: !401, discriminator: 0)
!468 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !469, file: !366, line: 2507, type: !471, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !473)
!469 = !DINamespace(name: "new_unchecked", scope: !470)
!470 = !DINamespace(name: "{impl#3}", scope: !304)
!471 = !DISubroutineType(types: !472)
!472 = !{null, !286}
!473 = !{!466}
!474 = !DILocation(line: 200, column: 13, scope: !467, inlinedAt: !475)
!475 = !DILocation(line: 2519, column: 13, scope: !476, inlinedAt: !465)
!476 = !DILexicalBlockFile(scope: !459, file: !366, discriminator: 0)
!477 = !DILocalVariable(name: "self", arg: 1, scope: !478, file: !449, line: 34, type: !286)
!478 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !482)
!479 = !DINamespace(name: "{impl#0}", scope: !451)
!480 = !DISubroutineType(types: !481)
!481 = !{!384, !286}
!482 = !{!477}
!483 = !DILocation(line: 34, column: 26, scope: !478, inlinedAt: !484)
!484 = !DILocation(line: 200, column: 138, scope: !467, inlinedAt: !475)
!485 = !DILocation(line: 201, column: 13, scope: !459, inlinedAt: !465)
!486 = !DILocation(line: 326, column: 9, scope: !400, inlinedAt: !410)
!487 = !DILocation(line: 334, column: 2, scope: !280)
!488 = !DILocation(line: 332, column: 19, scope: !291)
!489 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hb7d8531ac425561aE", scope: !336, file: !281, line: 176, type: !490, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !492, retainedNodes: !493)
!490 = !DISubroutineType(types: !491)
!491 = !{!317, !335, !292, !384}
!492 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17hb7d8531ac425561aE", scope: !336, file: !281, line: 176, type: !490, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!493 = !{!494, !495, !496, !497, !499, !501, !503, !523}
!494 = !DILocalVariable(name: "self", arg: 1, scope: !489, file: !281, line: 176, type: !335)
!495 = !DILocalVariable(name: "layout", arg: 2, scope: !489, file: !281, line: 176, type: !292)
!496 = !DILocalVariable(name: "zeroed", arg: 3, scope: !489, file: !281, line: 176, type: !384)
!497 = !DILocalVariable(name: "size", scope: !498, file: !281, line: 180, type: !9, align: 8)
!498 = distinct !DILexicalBlock(scope: !489, file: !281, line: 180, column: 13)
!499 = !DILocalVariable(name: "raw_ptr", scope: !500, file: !281, line: 181, type: !286, align: 8)
!500 = distinct !DILexicalBlock(scope: !498, file: !281, line: 181, column: 17)
!501 = !DILocalVariable(name: "ptr", scope: !502, file: !281, line: 182, type: !402, align: 8)
!502 = distinct !DILexicalBlock(scope: !500, file: !281, line: 182, column: 17)
!503 = !DILocalVariable(name: "residual", scope: !504, file: !281, line: 182, type: !505, align: 1)
!504 = distinct !DILexicalBlock(scope: !500, file: !281, line: 182, column: 66)
!505 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !318, file: !2, align: 8, elements: !506, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!506 = !{!507}
!507 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !505, file: !2, align: 8, elements: !508, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!508 = !{!509, !519}
!509 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !507, file: !2, baseType: !510, align: 8)
!510 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !505, file: !2, align: 8, elements: !511, templateParams: !517, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!511 = !{!512}
!512 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !510, file: !2, baseType: !513, align: 8)
!513 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !514, file: !2, align: 8, elements: !515, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!514 = !DINamespace(name: "convert", scope: !36)
!515 = !{!516}
!516 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !513, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!517 = !{!518, !328}
!518 = !DITemplateTypeParameter(name: "T", type: !513)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !507, file: !2, baseType: !520, align: 8)
!520 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !505, file: !2, align: 8, elements: !521, templateParams: !517, identifier: "2d78e01b790a412d9e5db3ec421de039")
!521 = !{!522}
!522 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !520, file: !2, baseType: !329, align: 8)
!523 = !DILocalVariable(name: "val", scope: !524, file: !281, line: 182, type: !402, align: 8)
!524 = distinct !DILexicalBlock(scope: !500, file: !281, line: 182, column: 27)
!525 = !DILocation(line: 182, column: 66, scope: !504)
!526 = !DILocation(line: 517, column: 57, scope: !527, inlinedAt: !534)
!527 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9f90bdc407df5446E", scope: !303, file: !401, line: 517, type: !528, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !530, retainedNodes: !531)
!528 = !DISubroutineType(types: !529)
!529 = !{!303, !402, !9}
!530 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9f90bdc407df5446E", scope: !303, file: !401, line: 517, type: !528, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!531 = !{!532, !533}
!532 = !DILocalVariable(name: "data", arg: 1, scope: !527, file: !401, line: 517, type: !402)
!533 = !DILocalVariable(name: "len", scope: !527, file: !401, line: 517, type: !9, align: 8)
!534 = !DILocation(line: 178, column: 21, scope: !489)
!535 = !DILocation(line: 773, column: 56, scope: !536, inlinedAt: !542)
!536 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h67e3d74a9dce3f74E", scope: !35, file: !246, line: 773, type: !537, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !539)
!537 = !DISubroutineType(types: !538)
!538 = !{!438, !286, !9}
!539 = !{!540, !541}
!540 = !DILocalVariable(name: "data", arg: 1, scope: !536, file: !246, line: 773, type: !286)
!541 = !DILocalVariable(name: "len", scope: !536, file: !246, line: 773, type: !9, align: 8)
!542 = !DILocation(line: 519, column: 38, scope: !527, inlinedAt: !534)
!543 = !DILocation(line: 130, column: 5, scope: !544, inlinedAt: !553)
!544 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h7f0e5f346d8871ccE", scope: !546, file: !545, line: 128, type: !547, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !550)
!545 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!546 = !DINamespace(name: "metadata", scope: !35)
!547 = !DISubroutineType(types: !548)
!548 = !{!438, !549, !9}
!549 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!550 = !{!551, !552}
!551 = !DILocalVariable(name: "data_address", arg: 1, scope: !544, file: !545, line: 129, type: !549)
!552 = !DILocalVariable(name: "metadata", scope: !544, file: !545, line: 130, type: !9, align: 8)
!553 = !DILocation(line: 774, column: 5, scope: !536, inlinedAt: !542)
!554 = !DILocation(line: 1536, column: 32, scope: !555, inlinedAt: !560)
!555 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17h7ce128effaabb9fbE", scope: !35, file: !246, line: 1536, type: !556, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !558)
!556 = !DISubroutineType(types: !557)
!557 = !{!140, !139}
!558 = !{!559}
!559 = !DILocalVariable(name: "src", scope: !555, file: !246, line: 1536, type: !139, align: 8)
!560 = !DILocation(line: 96, column: 9, scope: !561, inlinedAt: !566)
!561 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17he27ec1da8ca0f2deE", scope: !282, file: !281, line: 92, type: !562, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !564)
!562 = !DISubroutineType(types: !563)
!563 = !{!286, !292}
!564 = !{!565}
!565 = !DILocalVariable(name: "layout", scope: !561, file: !281, line: 92, type: !292, align: 8)
!566 = !DILocation(line: 181, column: 73, scope: !498)
!567 = !DILocalVariable(name: "err", scope: !568, file: !569, line: 1207, type: !329, align: 1)
!568 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hbd8a8f1e21f17594E", scope: !570, file: !569, line: 1207, type: !584, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !594, declaration: !600, retainedNodes: !601)
!569 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!570 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !571, file: !2, size: 64, align: 64, elements: !572, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!571 = !DINamespace(name: "option", scope: !36)
!572 = !{!573}
!573 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !570, file: !2, size: 64, align: 64, elements: !574, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !583)
!574 = !{!575, !579}
!575 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !573, file: !2, baseType: !576, size: 64, align: 64, extraData: i128 0)
!576 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !570, file: !2, size: 64, align: 64, elements: !23, templateParams: !577, identifier: "153bcace1956b6211e8959704a624e41")
!577 = !{!578}
!578 = !DITemplateTypeParameter(name: "T", type: !402)
!579 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !573, file: !2, baseType: !580, size: 64, align: 64)
!580 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !570, file: !2, size: 64, align: 64, elements: !581, templateParams: !577, identifier: "7dd11dd161ed51293720a52a1a2243b")
!581 = !{!582}
!582 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !580, file: !2, baseType: !402, size: 64, align: 64)
!583 = !DIDerivedType(tag: DW_TAG_member, scope: !570, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!584 = !DISubroutineType(types: !585)
!585 = !{!586, !570, !329}
!586 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !318, file: !2, size: 64, align: 64, elements: !587, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!587 = !{!588}
!588 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !586, file: !2, size: 64, align: 64, elements: !589, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !599)
!589 = !{!590, !595}
!590 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !588, file: !2, baseType: !591, size: 64, align: 64)
!591 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !586, file: !2, size: 64, align: 64, elements: !592, templateParams: !594, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!592 = !{!593}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !591, file: !2, baseType: !402, size: 64, align: 64)
!594 = !{!578, !328}
!595 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !588, file: !2, baseType: !596, size: 64, align: 64, extraData: i128 0)
!596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !586, file: !2, size: 64, align: 64, elements: !597, templateParams: !594, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!597 = !{!598}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !596, file: !2, baseType: !329, align: 8)
!599 = !DIDerivedType(tag: DW_TAG_member, scope: !586, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!600 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hbd8a8f1e21f17594E", scope: !570, file: !569, line: 1207, type: !584, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !594)
!601 = !{!602, !567, !603}
!602 = !DILocalVariable(name: "self", arg: 1, scope: !568, file: !569, line: 1207, type: !570)
!603 = !DILocalVariable(name: "v", scope: !604, file: !569, line: 1209, type: !402, align: 8)
!604 = distinct !DILexicalBlock(scope: !568, file: !569, line: 1209, column: 13)
!605 = !DILocation(line: 1207, column: 27, scope: !568, inlinedAt: !606)
!606 = !DILocation(line: 182, column: 49, scope: !500)
!607 = !DILocalVariable(name: "e", scope: !608, file: !609, line: 1950, type: !329, align: 1)
!608 = distinct !DILexicalBlock(scope: !610, file: !609, line: 1950, column: 13)
!609 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!610 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h1626b987fa13d74eE", scope: !611, file: !609, line: 1947, type: !612, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !594, retainedNodes: !631)
!611 = !DINamespace(name: "{impl#26}", scope: !318)
!612 = !DISubroutineType(types: !613)
!613 = !{!614, !586}
!614 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !615, file: !2, size: 64, align: 64, elements: !616, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!615 = !DINamespace(name: "control_flow", scope: !220)
!616 = !{!617}
!617 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !614, file: !2, size: 64, align: 64, elements: !618, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !630)
!618 = !{!619, !626}
!619 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !617, file: !2, baseType: !620, size: 64, align: 64)
!620 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !614, file: !2, size: 64, align: 64, elements: !621, templateParams: !623, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!621 = !{!622}
!622 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !620, file: !2, baseType: !402, size: 64, align: 64)
!623 = !{!624, !625}
!624 = !DITemplateTypeParameter(name: "B", type: !505)
!625 = !DITemplateTypeParameter(name: "C", type: !402)
!626 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !617, file: !2, baseType: !627, size: 64, align: 64, extraData: i128 0)
!627 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !614, file: !2, size: 64, align: 64, elements: !628, templateParams: !623, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!628 = !{!629}
!629 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !627, file: !2, baseType: !505, align: 8)
!630 = !DIDerivedType(tag: DW_TAG_member, scope: !614, file: !2, baseType: !37, size: 64, align: 64, flags: DIFlagArtificial)
!631 = !{!632, !633, !607}
!632 = !DILocalVariable(name: "self", arg: 1, scope: !610, file: !609, line: 1947, type: !586)
!633 = !DILocalVariable(name: "v", scope: !634, file: !609, line: 1949, type: !402, align: 8)
!634 = distinct !DILexicalBlock(scope: !610, file: !609, line: 1949, column: 13)
!635 = !DILocation(line: 1950, column: 17, scope: !608, inlinedAt: !636)
!636 = !DILocation(line: 182, column: 27, scope: !500)
!637 = !DILocalVariable(name: "residual", scope: !638, file: !609, line: 1959, type: !505, align: 1)
!638 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17h819dbdcc4383a8f6E", scope: !639, file: !609, line: 1959, type: !640, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !657, retainedNodes: !654)
!639 = !DINamespace(name: "{impl#27}", scope: !318)
!640 = !DISubroutineType(types: !641)
!641 = !{!317, !505, !642}
!642 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !643, size: 64, align: 64, dwarfAddressSpace: 0)
!643 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !644, file: !2, size: 192, align: 64, elements: !646, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!644 = !DINamespace(name: "location", scope: !645)
!645 = !DINamespace(name: "panic", scope: !36)
!646 = !{!647, !652, !653}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !643, file: !2, baseType: !648, size: 128, align: 64)
!648 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !649, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!649 = !{!650, !651}
!650 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !648, file: !2, baseType: !310, size: 64, align: 64)
!651 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !648, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!652 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !643, file: !2, baseType: !393, size: 32, align: 32, offset: 128)
!653 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !643, file: !2, baseType: !393, size: 32, align: 32, offset: 160)
!654 = !{!637, !655}
!655 = !DILocalVariable(name: "e", scope: !656, file: !609, line: 1961, type: !329, align: 1)
!656 = distinct !DILexicalBlock(scope: !638, file: !609, line: 1961, column: 13)
!657 = !{!327, !328, !658}
!658 = !DITemplateTypeParameter(name: "F", type: !329)
!659 = !DILocation(line: 1959, column: 22, scope: !638, inlinedAt: !660)
!660 = !DILocation(line: 182, column: 27, scope: !504)
!661 = !DILocation(line: 1961, column: 17, scope: !656, inlinedAt: !660)
!662 = !DILocalVariable(name: "t", scope: !663, file: !664, line: 725, type: !329, align: 1)
!663 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17h4615a37599fcb48fE", scope: !665, file: !664, line: 725, type: !666, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !669, retainedNodes: !668)
!664 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!665 = !DINamespace(name: "{impl#4}", scope: !514)
!666 = !DISubroutineType(types: !667)
!667 = !{null, !329}
!668 = !{!662}
!669 = !{!670}
!670 = !DITemplateTypeParameter(name: "T", type: !329)
!671 = !DILocation(line: 725, column: 13, scope: !663, inlinedAt: !672)
!672 = !DILocation(line: 1961, column: 27, scope: !656, inlinedAt: !660)
!673 = !DILocation(line: 176, column: 19, scope: !489)
!674 = !DILocation(line: 176, column: 26, scope: !489)
!675 = !DILocalVariable(name: "self", arg: 1, scope: !676, file: !344, line: 128, type: !682)
!676 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !680, retainedNodes: !681)
!677 = !DISubroutineType(types: !678)
!678 = !{!9, !679}
!679 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !292, size: 64, align: 64, dwarfAddressSpace: 0)
!680 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!681 = !{!675}
!682 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !292, size: 64, align: 64, dwarfAddressSpace: 0)
!683 = !DILocation(line: 128, column: 23, scope: !676, inlinedAt: !684)
!684 = !DILocation(line: 177, column: 22, scope: !489)
!685 = !DILocalVariable(name: "self", arg: 1, scope: !686, file: !344, line: 214, type: !682)
!686 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17he15282ca89326dc4E", scope: !292, file: !344, line: 214, type: !687, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !689, retainedNodes: !690)
!687 = !DISubroutineType(types: !688)
!688 = !{!402, !679}
!689 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17he15282ca89326dc4E", scope: !292, file: !344, line: 214, type: !687, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!690 = !{!685}
!691 = !DILocation(line: 214, column: 27, scope: !686, inlinedAt: !692)
!692 = !DILocation(line: 178, column: 58, scope: !489)
!693 = !DILocalVariable(name: "self", arg: 1, scope: !694, file: !344, line: 139, type: !682)
!694 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h752c7fafb99090dcE", scope: !292, file: !344, line: 139, type: !677, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !695, retainedNodes: !696)
!695 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h752c7fafb99090dcE", scope: !292, file: !344, line: 139, type: !677, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!696 = !{!693}
!697 = !DILocation(line: 139, column: 24, scope: !694, inlinedAt: !698)
!698 = !DILocation(line: 216, column: 76, scope: !686, inlinedAt: !692)
!699 = !DILocation(line: 176, column: 42, scope: !489)
!700 = !DILocation(line: 517, column: 39, scope: !527, inlinedAt: !534)
!701 = !DILocalVariable(name: "self", arg: 1, scope: !702, file: !401, line: 325, type: !402)
!702 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !407, retainedNodes: !703)
!703 = !{!701}
!704 = !DILocation(line: 325, column: 25, scope: !702, inlinedAt: !705)
!705 = !DILocation(line: 519, column: 75, scope: !527, inlinedAt: !534)
!706 = !DILocation(line: 181, column: 21, scope: !500)
!707 = !DILocation(line: 1947, column: 15, scope: !610, inlinedAt: !636)
!708 = !DILocation(line: 1207, column: 21, scope: !568, inlinedAt: !606)
!709 = !DILocation(line: 129, column: 9, scope: !676, inlinedAt: !684)
!710 = !DILocation(line: 180, column: 13, scope: !498)
!711 = !DILocalVariable(name: "len", arg: 2, scope: !712, file: !401, line: 517, type: !9)
!712 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h9f90bdc407df5446E", scope: !303, file: !401, line: 517, type: !528, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !530, retainedNodes: !713)
!713 = !{!714, !711}
!714 = !DILocalVariable(name: "data", arg: 1, scope: !712, file: !401, line: 517, type: !402)
!715 = !DILocation(line: 517, column: 57, scope: !712, inlinedAt: !716)
!716 = !DILocation(line: 183, column: 20, scope: !502)
!717 = !DILocalVariable(name: "len", arg: 2, scope: !718, file: !246, line: 773, type: !9)
!718 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h67e3d74a9dce3f74E", scope: !35, file: !246, line: 773, type: !537, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !719)
!719 = !{!720, !717}
!720 = !DILocalVariable(name: "data", arg: 1, scope: !718, file: !246, line: 773, type: !286)
!721 = !DILocation(line: 773, column: 56, scope: !718, inlinedAt: !722)
!722 = !DILocation(line: 519, column: 38, scope: !712, inlinedAt: !716)
!723 = !DILocalVariable(name: "metadata", arg: 2, scope: !724, file: !545, line: 130, type: !9)
!724 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h7f0e5f346d8871ccE", scope: !546, file: !545, line: 128, type: !547, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !725)
!725 = !{!726, !723}
!726 = !DILocalVariable(name: "data_address", arg: 1, scope: !724, file: !545, line: 129, type: !549)
!727 = !DILocation(line: 130, column: 5, scope: !724, inlinedAt: !728)
!728 = !DILocation(line: 774, column: 5, scope: !718, inlinedAt: !722)
!729 = !DILocation(line: 177, column: 9, scope: !489)
!730 = !DILocation(line: 140, column: 9, scope: !694, inlinedAt: !698)
!731 = !DILocalVariable(name: "self", arg: 1, scope: !732, file: !356, line: 95, type: !298)
!732 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h48ace596da65fdefE", scope: !298, file: !356, line: 95, type: !733, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !736)
!733 = !DISubroutineType(types: !734)
!734 = !{!9, !298}
!735 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h48ace596da65fdefE", scope: !298, file: !356, line: 95, type: !733, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!736 = !{!731}
!737 = !DILocation(line: 95, column: 27, scope: !732, inlinedAt: !738)
!738 = !DILocation(line: 140, column: 20, scope: !694, inlinedAt: !698)
!739 = !DILocation(line: 96, column: 9, scope: !732, inlinedAt: !738)
!740 = !DILocalVariable(name: "addr", arg: 1, scope: !741, file: !246, line: 600, type: !9)
!741 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hc5b0dbfc69d3d238E", scope: !35, file: !246, line: 600, type: !742, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !744)
!742 = !DISubroutineType(types: !743)
!743 = !{!286, !9}
!744 = !{!740}
!745 = !DILocation(line: 600, column: 29, scope: !741, inlinedAt: !746)
!746 = !DILocation(line: 216, column: 41, scope: !686, inlinedAt: !692)
!747 = !DILocation(line: 606, column: 14, scope: !741, inlinedAt: !746)
!748 = !DILocalVariable(name: "ptr", arg: 1, scope: !749, file: !401, line: 197, type: !286)
!749 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !462, retainedNodes: !750)
!750 = !{!748}
!751 = !DILocation(line: 197, column: 39, scope: !749, inlinedAt: !752)
!752 = !DILocation(line: 216, column: 18, scope: !686, inlinedAt: !692)
!753 = !DILocalVariable(name: "ptr", arg: 1, scope: !754, file: !401, line: 200, type: !286)
!754 = !DILexicalBlockFile(scope: !755, file: !401, discriminator: 0)
!755 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !469, file: !366, line: 2507, type: !471, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !756)
!756 = !{!753}
!757 = !DILocation(line: 200, column: 13, scope: !754, inlinedAt: !758)
!758 = !DILocation(line: 2519, column: 13, scope: !759, inlinedAt: !752)
!759 = !DILexicalBlockFile(scope: !749, file: !366, discriminator: 0)
!760 = !DILocalVariable(name: "self", arg: 1, scope: !761, file: !449, line: 34, type: !286)
!761 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !762)
!762 = !{!760}
!763 = !DILocation(line: 34, column: 26, scope: !761, inlinedAt: !764)
!764 = !DILocation(line: 200, column: 138, scope: !754, inlinedAt: !758)
!765 = !DILocation(line: 201, column: 13, scope: !749, inlinedAt: !752)
!766 = !DILocation(line: 326, column: 9, scope: !702, inlinedAt: !705)
!767 = !DILocation(line: 773, column: 42, scope: !536, inlinedAt: !542)
!768 = !DILocalVariable(name: "self", arg: 1, scope: !769, file: !449, line: 58, type: !286)
!769 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7f29cbcca61008a8E", scope: !479, file: !449, line: 58, type: !770, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !773, retainedNodes: !772)
!770 = !DISubroutineType(types: !771)
!771 = !{!549, !286}
!772 = !{!768}
!773 = !{!267, !774}
!774 = !DITemplateTypeParameter(name: "U", type: !7)
!775 = !DILocation(line: 58, column: 26, scope: !769, inlinedAt: !776)
!776 = !DILocation(line: 774, column: 29, scope: !536, inlinedAt: !542)
!777 = !DILocation(line: 59, column: 9, scope: !769, inlinedAt: !776)
!778 = !DILocation(line: 129, column: 5, scope: !544, inlinedAt: !553)
!779 = !DILocation(line: 135, column: 36, scope: !544, inlinedAt: !553)
!780 = !DILocation(line: 135, column: 14, scope: !544, inlinedAt: !553)
!781 = !DILocalVariable(name: "ptr", arg: 1, scope: !782, file: !401, line: 197, type: !438)
!782 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h708c57c023adcff4E", scope: !303, file: !401, line: 197, type: !783, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !785, retainedNodes: !786)
!783 = !DISubroutineType(types: !784)
!784 = !{!303, !438}
!785 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h708c57c023adcff4E", scope: !303, file: !401, line: 197, type: !783, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!786 = !{!781}
!787 = !DILocation(line: 197, column: 39, scope: !782, inlinedAt: !788)
!788 = !DILocation(line: 519, column: 18, scope: !527, inlinedAt: !534)
!789 = !DILocalVariable(name: "ptr", arg: 1, scope: !790, file: !401, line: 200, type: !438)
!790 = !DILexicalBlockFile(scope: !791, file: !401, discriminator: 0)
!791 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hd2b770a8ab3c6915E", scope: !469, file: !366, line: 2507, type: !792, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !794)
!792 = !DISubroutineType(types: !793)
!793 = !{null, !438}
!794 = !{!789}
!795 = !DILocation(line: 200, column: 13, scope: !790, inlinedAt: !796)
!796 = !DILocation(line: 2519, column: 13, scope: !797, inlinedAt: !788)
!797 = !DILexicalBlockFile(scope: !782, file: !366, discriminator: 0)
!798 = !DILocalVariable(name: "self", arg: 1, scope: !799, file: !449, line: 34, type: !438)
!799 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd986f379957d1223E", scope: !479, file: !449, line: 34, type: !800, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !802)
!800 = !DISubroutineType(types: !801)
!801 = !{!384, !438}
!802 = !{!798}
!803 = !DILocation(line: 34, column: 26, scope: !799, inlinedAt: !804)
!804 = !DILocation(line: 200, column: 138, scope: !790, inlinedAt: !796)
!805 = !DILocation(line: 201, column: 13, scope: !782, inlinedAt: !788)
!806 = !DILocation(line: 178, column: 18, scope: !489)
!807 = !DILocation(line: 178, column: 72, scope: !489)
!808 = !DILocation(line: 181, column: 34, scope: !498)
!809 = !DILocation(line: 186, column: 6, scope: !489)
!810 = !DILocation(line: 181, column: 79, scope: !498)
!811 = !DILocation(line: 92, column: 21, scope: !561, inlinedAt: !566)
!812 = !DILocalVariable(name: "self", scope: !813, file: !344, line: 128, type: !682, align: 8)
!813 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !680, retainedNodes: !814)
!814 = !{!812}
!815 = !DILocation(line: 128, column: 23, scope: !813, inlinedAt: !816)
!816 = !DILocation(line: 98, column: 29, scope: !561, inlinedAt: !566)
!817 = !DILocalVariable(name: "self", scope: !818, file: !344, line: 139, type: !682, align: 8)
!818 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h752c7fafb99090dcE", scope: !292, file: !344, line: 139, type: !677, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !695, retainedNodes: !819)
!819 = !{!817}
!820 = !DILocation(line: 139, column: 24, scope: !818, inlinedAt: !821)
!821 = !DILocation(line: 98, column: 44, scope: !561, inlinedAt: !566)
!822 = !DILocalVariable(name: "self", arg: 1, scope: !823, file: !356, line: 95, type: !298)
!823 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h48ace596da65fdefE", scope: !298, file: !356, line: 95, type: !733, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !824)
!824 = !{!822}
!825 = !DILocation(line: 95, column: 27, scope: !823, inlinedAt: !826)
!826 = !DILocation(line: 140, column: 20, scope: !818, inlinedAt: !821)
!827 = !DILocation(line: 1543, column: 9, scope: !555, inlinedAt: !560)
!828 = !DILocation(line: 96, column: 9, scope: !823, inlinedAt: !826)
!829 = !DILocation(line: 98, column: 9, scope: !561, inlinedAt: !566)
!830 = !DILocation(line: 181, column: 31, scope: !498)
!831 = !DILocation(line: 181, column: 56, scope: !498)
!832 = !DILocalVariable(name: "layout", scope: !833, file: !281, line: 169, type: !292, align: 8)
!833 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17he65f0954aae2eb29E", scope: !282, file: !281, line: 169, type: !562, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !834)
!834 = !{!832}
!835 = !DILocation(line: 169, column: 28, scope: !833, inlinedAt: !836)
!836 = !DILocation(line: 181, column: 43, scope: !498)
!837 = !DILocalVariable(name: "self", scope: !838, file: !344, line: 128, type: !682, align: 8)
!838 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !680, retainedNodes: !839)
!839 = !{!837}
!840 = !DILocation(line: 128, column: 23, scope: !838, inlinedAt: !841)
!841 = !DILocation(line: 170, column: 41, scope: !833, inlinedAt: !836)
!842 = !DILocalVariable(name: "self", scope: !843, file: !344, line: 139, type: !682, align: 8)
!843 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h752c7fafb99090dcE", scope: !292, file: !344, line: 139, type: !677, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !695, retainedNodes: !844)
!844 = !{!842}
!845 = !DILocation(line: 139, column: 24, scope: !843, inlinedAt: !846)
!846 = !DILocation(line: 170, column: 56, scope: !833, inlinedAt: !836)
!847 = !DILocalVariable(name: "self", arg: 1, scope: !848, file: !356, line: 95, type: !298)
!848 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h48ace596da65fdefE", scope: !298, file: !356, line: 95, type: !733, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !849)
!849 = !{!847}
!850 = !DILocation(line: 95, column: 27, scope: !848, inlinedAt: !851)
!851 = !DILocation(line: 140, column: 20, scope: !843, inlinedAt: !846)
!852 = !DILocation(line: 96, column: 9, scope: !848, inlinedAt: !851)
!853 = !DILocation(line: 170, column: 14, scope: !833, inlinedAt: !836)
!854 = !DILocation(line: 182, column: 40, scope: !500)
!855 = !DILocalVariable(name: "ptr", arg: 1, scope: !856, file: !401, line: 222, type: !286)
!856 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hc0d0958ce3600037E", scope: !402, file: !401, line: 222, type: !857, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !859, retainedNodes: !860)
!857 = !DISubroutineType(types: !858)
!858 = !{!570, !286}
!859 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17hc0d0958ce3600037E", scope: !402, file: !401, line: 222, type: !857, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!860 = !{!855}
!861 = !DILocation(line: 222, column: 22, scope: !856, inlinedAt: !636)
!862 = !DILocalVariable(name: "self", arg: 1, scope: !863, file: !449, line: 34, type: !286)
!863 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !864)
!864 = !{!862}
!865 = !DILocation(line: 34, column: 26, scope: !863, inlinedAt: !866)
!866 = !DILocation(line: 223, column: 17, scope: !856, inlinedAt: !636)
!867 = !DILocalVariable(name: "ptr", arg: 1, scope: !868, file: !449, line: 36, type: !286)
!868 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h7a931d0b471c0898E", scope: !869, file: !449, line: 36, type: !480, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !870)
!869 = !DINamespace(name: "is_null", scope: !479)
!870 = !{!867}
!871 = !DILocation(line: 36, column: 25, scope: !868, inlinedAt: !872)
!872 = !DILocation(line: 51, column: 18, scope: !863, inlinedAt: !866)
!873 = !DILocalVariable(name: "self", arg: 1, scope: !874, file: !449, line: 210, type: !286)
!874 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hfa8e381adfbd3da2E", scope: !479, file: !449, line: 210, type: !875, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !877)
!875 = !DISubroutineType(types: !876)
!876 = !{!9, !286}
!877 = !{!873}
!878 = !DILocation(line: 210, column: 17, scope: !874, inlinedAt: !879)
!879 = !DILocation(line: 37, column: 17, scope: !868, inlinedAt: !872)
!880 = !DILocalVariable(name: "self", arg: 1, scope: !881, file: !449, line: 58, type: !286)
!881 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7f29cbcca61008a8E", scope: !479, file: !449, line: 58, type: !770, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !773, retainedNodes: !882)
!882 = !{!880}
!883 = !DILocation(line: 58, column: 26, scope: !881, inlinedAt: !884)
!884 = !DILocation(line: 214, column: 38, scope: !874, inlinedAt: !879)
!885 = !DILocalVariable(name: "ptr", arg: 1, scope: !886, file: !401, line: 197, type: !286)
!886 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !462, retainedNodes: !887)
!887 = !{!885}
!888 = !DILocation(line: 197, column: 39, scope: !886, inlinedAt: !889)
!889 = !DILocation(line: 225, column: 27, scope: !856, inlinedAt: !636)
!890 = !DILocalVariable(name: "ptr", arg: 1, scope: !891, file: !401, line: 200, type: !286)
!891 = !DILexicalBlockFile(scope: !892, file: !401, discriminator: 0)
!892 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !469, file: !366, line: 2507, type: !471, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !893)
!893 = !{!890}
!894 = !DILocation(line: 200, column: 13, scope: !891, inlinedAt: !895)
!895 = !DILocation(line: 2519, column: 13, scope: !896, inlinedAt: !889)
!896 = !DILexicalBlockFile(scope: !886, file: !366, discriminator: 0)
!897 = !DILocalVariable(name: "self", arg: 1, scope: !898, file: !449, line: 34, type: !286)
!898 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !899)
!899 = !{!897}
!900 = !DILocation(line: 34, column: 26, scope: !898, inlinedAt: !901)
!901 = !DILocation(line: 200, column: 138, scope: !891, inlinedAt: !895)
!902 = !DILocation(line: 214, column: 18, scope: !874, inlinedAt: !879)
!903 = !DILocation(line: 37, column: 13, scope: !868, inlinedAt: !872)
!904 = !DILocation(line: 223, column: 12, scope: !856, inlinedAt: !636)
!905 = !DILocation(line: 227, column: 13, scope: !856, inlinedAt: !636)
!906 = !DILocation(line: 223, column: 9, scope: !856, inlinedAt: !636)
!907 = !DILocation(line: 201, column: 13, scope: !886, inlinedAt: !889)
!908 = !DILocation(line: 225, column: 13, scope: !856, inlinedAt: !636)
!909 = !DILocation(line: 1208, column: 15, scope: !568, inlinedAt: !606)
!910 = !DILocation(line: 1208, column: 9, scope: !568, inlinedAt: !606)
!911 = !DILocation(line: 1210, column: 21, scope: !568, inlinedAt: !606)
!912 = !DILocation(line: 1210, column: 28, scope: !568, inlinedAt: !606)
!913 = !DILocation(line: 1209, column: 18, scope: !568, inlinedAt: !606)
!914 = !DILocation(line: 1209, column: 18, scope: !604, inlinedAt: !606)
!915 = !DILocation(line: 1209, column: 24, scope: !604, inlinedAt: !606)
!916 = !DILocation(line: 1209, column: 28, scope: !568, inlinedAt: !606)
!917 = !DILocation(line: 1948, column: 15, scope: !610, inlinedAt: !636)
!918 = !DILocation(line: 1948, column: 9, scope: !610, inlinedAt: !636)
!919 = !DILocation(line: 1949, column: 16, scope: !610, inlinedAt: !636)
!920 = !DILocation(line: 1949, column: 16, scope: !634, inlinedAt: !636)
!921 = !DILocation(line: 1949, column: 22, scope: !634, inlinedAt: !636)
!922 = !DILocation(line: 1949, column: 45, scope: !610, inlinedAt: !636)
!923 = !DILocation(line: 1950, column: 23, scope: !608, inlinedAt: !636)
!924 = !DILocation(line: 1950, column: 48, scope: !610, inlinedAt: !636)
!925 = !DILocation(line: 182, column: 21, scope: !502)
!926 = !DILocation(line: 182, column: 27, scope: !524)
!927 = !DILocation(line: 517, column: 39, scope: !712, inlinedAt: !716)
!928 = !DILocalVariable(name: "self", arg: 1, scope: !929, file: !401, line: 325, type: !402)
!929 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !407, retainedNodes: !930)
!930 = !{!928}
!931 = !DILocation(line: 325, column: 25, scope: !929, inlinedAt: !932)
!932 = !DILocation(line: 519, column: 75, scope: !712, inlinedAt: !716)
!933 = !DILocation(line: 326, column: 9, scope: !929, inlinedAt: !932)
!934 = !DILocation(line: 773, column: 42, scope: !718, inlinedAt: !722)
!935 = !DILocalVariable(name: "self", arg: 1, scope: !936, file: !449, line: 58, type: !286)
!936 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7f29cbcca61008a8E", scope: !479, file: !449, line: 58, type: !770, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !773, retainedNodes: !937)
!937 = !{!935}
!938 = !DILocation(line: 58, column: 26, scope: !936, inlinedAt: !939)
!939 = !DILocation(line: 774, column: 29, scope: !718, inlinedAt: !722)
!940 = !DILocation(line: 59, column: 9, scope: !936, inlinedAt: !939)
!941 = !DILocation(line: 129, column: 5, scope: !724, inlinedAt: !728)
!942 = !DILocation(line: 135, column: 36, scope: !724, inlinedAt: !728)
!943 = !DILocation(line: 135, column: 14, scope: !724, inlinedAt: !728)
!944 = !DILocalVariable(name: "ptr", arg: 1, scope: !945, file: !401, line: 197, type: !438)
!945 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h708c57c023adcff4E", scope: !303, file: !401, line: 197, type: !783, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !785, retainedNodes: !946)
!946 = !{!944}
!947 = !DILocation(line: 197, column: 39, scope: !945, inlinedAt: !948)
!948 = !DILocation(line: 519, column: 18, scope: !712, inlinedAt: !716)
!949 = !DILocalVariable(name: "ptr", arg: 1, scope: !950, file: !401, line: 200, type: !438)
!950 = !DILexicalBlockFile(scope: !951, file: !401, discriminator: 0)
!951 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hd2b770a8ab3c6915E", scope: !469, file: !366, line: 2507, type: !792, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !952)
!952 = !{!949}
!953 = !DILocation(line: 200, column: 13, scope: !950, inlinedAt: !954)
!954 = !DILocation(line: 2519, column: 13, scope: !955, inlinedAt: !948)
!955 = !DILexicalBlockFile(scope: !945, file: !366, discriminator: 0)
!956 = !DILocalVariable(name: "self", arg: 1, scope: !957, file: !449, line: 34, type: !438)
!957 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hd986f379957d1223E", scope: !479, file: !449, line: 34, type: !800, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !958)
!958 = !{!956}
!959 = !DILocation(line: 34, column: 26, scope: !957, inlinedAt: !960)
!960 = !DILocation(line: 200, column: 138, scope: !950, inlinedAt: !954)
!961 = !DILocation(line: 201, column: 13, scope: !945, inlinedAt: !948)
!962 = !DILocation(line: 183, column: 17, scope: !502)
!963 = !DILocation(line: 184, column: 13, scope: !489)
!964 = !DILocation(line: 1961, column: 23, scope: !656, inlinedAt: !660)
!965 = distinct !DISubprogram(name: "from_raw<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$8from_raw17hcd7c2e8678a4d77fE", scope: !967, file: !966, line: 950, type: !969, scopeLine: 950, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !972)
!966 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!967 = !DINamespace(name: "{impl#6}", scope: !968)
!968 = !DINamespace(name: "boxed", scope: !283)
!969 = !DISubroutineType(types: !970)
!970 = !{!205, !971}
!971 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!972 = !{!973}
!973 = !DILocalVariable(name: "raw", arg: 1, scope: !965, file: !966, line: 950, type: !971)
!974 = !{!975}
!975 = !DITemplateTypeParameter(name: "T", type: !206)
!976 = !DILocalVariable(name: "alloc", scope: !977, file: !966, line: 1006, type: !336, align: 1)
!977 = distinct !DISubprogram(name: "from_raw_in<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11from_raw_in17h96d74c466d0a54efE", scope: !978, file: !966, line: 1006, type: !979, scopeLine: 1006, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !983, retainedNodes: !981)
!978 = !DINamespace(name: "{impl#7}", scope: !968)
!979 = !DISubroutineType(types: !980)
!980 = !{!205, !971, !336}
!981 = !{!982, !976}
!982 = !DILocalVariable(name: "raw", arg: 1, scope: !977, file: !966, line: 1006, type: !971)
!983 = !{!975, !984}
!984 = !DITemplateTypeParameter(name: "A", type: !336)
!985 = !DILocation(line: 1006, column: 50, scope: !977, inlinedAt: !986)
!986 = !DILocation(line: 951, column: 18, scope: !965)
!987 = !DILocation(line: 950, column: 28, scope: !965)
!988 = !DILocation(line: 1006, column: 37, scope: !977, inlinedAt: !986)
!989 = !DILocalVariable(name: "ptr", arg: 1, scope: !990, file: !991, line: 88, type: !971)
!990 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h643a334c09a5092bE", scope: !992, file: !991, line: 88, type: !1003, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1005, retainedNodes: !1006)
!991 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!992 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !993, file: !2, size: 64, align: 64, elements: !994, templateParams: !974, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!993 = !DINamespace(name: "unique", scope: !35)
!994 = !{!995, !1000}
!995 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !992, file: !2, baseType: !996, size: 64, align: 64)
!996 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !304, file: !2, size: 64, align: 64, elements: !997, templateParams: !974, identifier: "3f920d05121492355591a16a79cc340")
!997 = !{!998}
!998 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !996, file: !2, baseType: !999, size: 64, align: 64)
!999 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1000 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !992, file: !2, baseType: !1001, align: 8)
!1001 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1002, file: !2, align: 8, elements: !23, templateParams: !974, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1002 = !DINamespace(name: "marker", scope: !36)
!1003 = !DISubroutineType(types: !1004)
!1004 = !{!992, !971}
!1005 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h643a334c09a5092bE", scope: !992, file: !991, line: 88, type: !1003, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !974)
!1006 = !{!989}
!1007 = !DILocation(line: 88, column: 39, scope: !990, inlinedAt: !1008)
!1008 = !DILocation(line: 1007, column: 22, scope: !977, inlinedAt: !986)
!1009 = !DILocalVariable(name: "ptr", arg: 1, scope: !1010, file: !401, line: 197, type: !971)
!1010 = distinct !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8fb61367dc7d3637E", scope: !996, file: !401, line: 197, type: !1011, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1013, retainedNodes: !1014)
!1011 = !DISubroutineType(types: !1012)
!1012 = !{!996, !971}
!1013 = !DISubprogram(name: "new_unchecked<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h8fb61367dc7d3637E", scope: !996, file: !401, line: 197, type: !1011, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !974)
!1014 = !{!1009}
!1015 = !DILocation(line: 197, column: 39, scope: !1010, inlinedAt: !1016)
!1016 = !DILocation(line: 90, column: 36, scope: !990, inlinedAt: !1008)
!1017 = !DILocalVariable(name: "ptr", arg: 1, scope: !1018, file: !401, line: 200, type: !971)
!1018 = !DILexicalBlockFile(scope: !1019, file: !401, discriminator: 0)
!1019 = distinct !DISubprogram(name: "runtime<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h91c70b2d807dcc00E", scope: !469, file: !366, line: 2507, type: !1020, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1022)
!1020 = !DISubroutineType(types: !1021)
!1021 = !{null, !971}
!1022 = !{!1017}
!1023 = !DILocation(line: 200, column: 13, scope: !1018, inlinedAt: !1024)
!1024 = !DILocation(line: 2519, column: 13, scope: !1025, inlinedAt: !1016)
!1025 = !DILexicalBlockFile(scope: !1010, file: !366, discriminator: 0)
!1026 = !DILocalVariable(name: "self", arg: 1, scope: !1027, file: !449, line: 34, type: !971)
!1027 = distinct !DISubprogram(name: "is_null<[u8; 8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h190c714470815ff3E", scope: !479, file: !449, line: 34, type: !1028, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1030)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{!384, !971}
!1030 = !{!1026}
!1031 = !DILocation(line: 34, column: 26, scope: !1027, inlinedAt: !1032)
!1032 = !DILocation(line: 200, column: 138, scope: !1018, inlinedAt: !1024)
!1033 = !DILocation(line: 201, column: 13, scope: !1010, inlinedAt: !1016)
!1034 = !DILocation(line: 90, column: 18, scope: !990, inlinedAt: !1008)
!1035 = !DILocation(line: 1007, column: 9, scope: !977, inlinedAt: !986)
!1036 = !DILocation(line: 952, column: 6, scope: !965)
!1037 = !{i64 1}
!1038 = distinct !DISubprogram(name: "into_raw<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17heaf0d49ba229448fE", scope: !978, file: !966, line: 1051, type: !1039, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !983, retainedNodes: !1041)
!1039 = !DISubroutineType(types: !1040)
!1040 = !{!971, !205}
!1041 = !{!1042}
!1042 = !DILocalVariable(name: "b", arg: 1, scope: !1038, file: !966, line: 1051, type: !205)
!1043 = !DILocation(line: 1051, column: 21, scope: !1038)
!1044 = !DILocalVariable(name: "b", arg: 1, scope: !1045, file: !966, line: 1103, type: !205)
!1045 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h45ee3394fd1c243aE", scope: !978, file: !966, line: 1103, type: !1046, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !983, retainedNodes: !1052)
!1046 = !DISubroutineType(types: !1047)
!1047 = !{!1048, !205}
!1048 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 8], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1049, templateParams: !23, identifier: "8261421c82ce2ad47773787c50fec89")
!1049 = !{!1050, !1051}
!1050 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1048, file: !2, baseType: !971, size: 64, align: 64)
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1048, file: !2, baseType: !336, align: 8, offset: 64)
!1052 = !{!1044, !1053, !1055}
!1053 = !DILocalVariable(name: "leaked", scope: !1054, file: !966, line: 1104, type: !992, align: 8)
!1054 = distinct !DILexicalBlock(scope: !1045, file: !966, line: 1104, column: 9)
!1055 = !DILocalVariable(name: "alloc", scope: !1054, file: !966, line: 1104, type: !336, align: 1)
!1056 = !DILocation(line: 1103, column: 36, scope: !1045, inlinedAt: !1057)
!1057 = !DILocation(line: 1052, column: 9, scope: !1038)
!1058 = !DILocalVariable(name: "b", arg: 1, scope: !1059, file: !966, line: 1115, type: !205)
!1059 = distinct !DISubprogram(name: "into_unique<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17hb90b61805e553516E", scope: !978, file: !966, line: 1115, type: !1060, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !983, retainedNodes: !1066)
!1060 = !DISubroutineType(types: !1061)
!1061 = !{!1062, !205}
!1062 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 8]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !1063, templateParams: !23, identifier: "46594eee029b2bbaca745fac456633f4")
!1063 = !{!1064, !1065}
!1064 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !1062, file: !2, baseType: !992, size: 64, align: 64)
!1065 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !1062, file: !2, baseType: !336, align: 8, offset: 64)
!1066 = !{!1058, !1067}
!1067 = !DILocalVariable(name: "alloc", scope: !1068, file: !966, line: 1121, type: !336, align: 1)
!1068 = distinct !DILexicalBlock(scope: !1059, file: !966, line: 1121, column: 9)
!1069 = !DILocation(line: 1115, column: 24, scope: !1059, inlinedAt: !1070)
!1070 = !DILocation(line: 1104, column: 31, scope: !1045, inlinedAt: !1057)
!1071 = !DILocalVariable(name: "src", scope: !1072, file: !246, line: 1146, type: !1079, align: 8)
!1072 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h14a37b756a19e7e7E", scope: !35, file: !246, line: 1146, type: !1073, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1077, retainedNodes: !1076)
!1073 = !DISubroutineType(types: !1074)
!1074 = !{null, !1075}
!1075 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !336, size: 64, align: 64, dwarfAddressSpace: 0)
!1076 = !{!1071}
!1077 = !{!1078}
!1078 = !DITemplateTypeParameter(name: "T", type: !336)
!1079 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !336, size: 64, align: 64, dwarfAddressSpace: 0)
!1080 = !DILocation(line: 1146, column: 29, scope: !1072, inlinedAt: !1081)
!1081 = !DILocation(line: 1121, column: 30, scope: !1059, inlinedAt: !1070)
!1082 = !DILocalVariable(name: "b", arg: 1, scope: !1083, file: !966, line: 1174, type: !205)
!1083 = distinct !DISubprogram(name: "leak<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h350edca0e72e4b70E", scope: !978, file: !966, line: 1174, type: !1084, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !983, retainedNodes: !1087)
!1084 = !DISubroutineType(types: !1085)
!1085 = !{!1086, !205}
!1086 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 8]", baseType: !206, size: 64, align: 64, dwarfAddressSpace: 0)
!1087 = !{!1082}
!1088 = !DILocation(line: 1174, column: 21, scope: !1083, inlinedAt: !1089)
!1089 = !DILocation(line: 1122, column: 23, scope: !1068, inlinedAt: !1070)
!1090 = !DILocalVariable(name: "value", arg: 1, scope: !1091, file: !1092, line: 70, type: !205)
!1091 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h49916144b78bfffeE", scope: !1093, file: !1092, line: 70, type: !1097, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, declaration: !1099, retainedNodes: !1100)
!1092 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!1093 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", scope: !1094, file: !2, size: 64, align: 64, elements: !1095, templateParams: !211, identifier: "2075b9cdf4705a4fcfe3f07d2718950f")
!1094 = !DINamespace(name: "manually_drop", scope: !202)
!1095 = !{!1096}
!1096 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !1093, file: !2, baseType: !205, size: 64, align: 64)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{!1093, !205}
!1099 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17h49916144b78bfffeE", scope: !1093, file: !1092, line: 70, type: !1097, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !211)
!1100 = !{!1090}
!1101 = !DILocation(line: 70, column: 22, scope: !1091, inlinedAt: !1102)
!1102 = !DILocation(line: 1178, column: 24, scope: !1083, inlinedAt: !1089)
!1103 = !DILocation(line: 1104, column: 22, scope: !1054, inlinedAt: !1057)
!1104 = !DILocation(line: 1121, column: 13, scope: !1068, inlinedAt: !1070)
!1105 = !DILocalVariable(name: "self", arg: 1, scope: !1106, file: !1092, line: 152, type: !1113)
!1106 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hefbeefb1ba60b827E", scope: !1107, file: !1092, line: 152, type: !1108, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !1112)
!1107 = !DINamespace(name: "{impl#2}", scope: !1094)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!1110, !1111}
!1110 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1111 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1093, size: 64, align: 64, dwarfAddressSpace: 0)
!1112 = !{!1105}
!1113 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", baseType: !1093, size: 64, align: 64, dwarfAddressSpace: 0)
!1114 = !DILocation(line: 152, column: 14, scope: !1106, inlinedAt: !1102)
!1115 = !DILocalVariable(name: "self", scope: !1116, file: !991, line: 106, type: !992, align: 8)
!1116 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !992, file: !991, line: 106, type: !1117, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1119, retainedNodes: !1120)
!1117 = !DISubroutineType(types: !1118)
!1118 = !{!971, !992}
!1119 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !992, file: !991, line: 106, type: !1117, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !974)
!1120 = !{!1115}
!1121 = !DILocation(line: 106, column: 25, scope: !1116, inlinedAt: !1122)
!1122 = !DILocation(line: 1178, column: 52, scope: !1083, inlinedAt: !1089)
!1123 = !DILocation(line: 1104, column: 14, scope: !1054, inlinedAt: !1057)
!1124 = !DILocalVariable(name: "pointer", arg: 1, scope: !1125, file: !991, line: 194, type: !996)
!1125 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h7339c96dfcb97112E", scope: !1126, file: !991, line: 194, type: !1127, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1129)
!1126 = !DINamespace(name: "{impl#11}", scope: !993)
!1127 = !DISubroutineType(types: !1128)
!1128 = !{!992, !996}
!1129 = !{!1124}
!1130 = !DILocation(line: 194, column: 13, scope: !1125, inlinedAt: !1131)
!1131 = !DILocation(line: 184, column: 9, scope: !1132, inlinedAt: !1138)
!1132 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h492e04c9de75c76aE", scope: !1133, file: !991, line: 183, type: !1134, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1136)
!1133 = !DINamespace(name: "{impl#10}", scope: !993)
!1134 = !DISubroutineType(types: !1135)
!1135 = !{!992, !1086}
!1136 = !{!1137}
!1137 = !DILocalVariable(name: "reference", arg: 1, scope: !1132, file: !991, line: 183, type: !971)
!1138 = !DILocation(line: 1122, column: 10, scope: !1068, inlinedAt: !1070)
!1139 = !DILocalVariable(name: "self", scope: !1140, file: !991, line: 106, type: !992, align: 8)
!1140 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !992, file: !991, line: 106, type: !1117, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1119, retainedNodes: !1141)
!1141 = !{!1139}
!1142 = !DILocation(line: 106, column: 25, scope: !1140, inlinedAt: !1143)
!1143 = !DILocation(line: 1105, column: 17, scope: !1054, inlinedAt: !1057)
!1144 = !DILocalVariable(name: "self", arg: 1, scope: !1145, file: !401, line: 325, type: !996)
!1145 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !996, file: !401, line: 325, type: !1146, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1148, retainedNodes: !1149)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!971, !996}
!1148 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !996, file: !401, line: 325, type: !1146, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !974)
!1149 = !{!1144}
!1150 = !DILocation(line: 325, column: 25, scope: !1145, inlinedAt: !1151)
!1151 = !DILocation(line: 107, column: 22, scope: !1140, inlinedAt: !1143)
!1152 = !DILocation(line: 71, column: 9, scope: !1091, inlinedAt: !1102)
!1153 = !DILocalVariable(name: "self", arg: 1, scope: !1154, file: !401, line: 325, type: !996)
!1154 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !996, file: !401, line: 325, type: !1146, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1148, retainedNodes: !1155)
!1155 = !{!1153}
!1156 = !DILocation(line: 325, column: 25, scope: !1154, inlinedAt: !1157)
!1157 = !DILocation(line: 107, column: 22, scope: !1116, inlinedAt: !1122)
!1158 = !DILocation(line: 326, column: 9, scope: !1154, inlinedAt: !1157)
!1159 = !DILocation(line: 183, column: 13, scope: !1132, inlinedAt: !1138)
!1160 = !DILocalVariable(name: "reference", arg: 1, scope: !1161, file: !401, line: 809, type: !971)
!1161 = distinct !DISubprogram(name: "from<[u8; 8]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hfde2ea2670434532E", scope: !1162, file: !401, line: 809, type: !1163, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1165)
!1162 = !DINamespace(name: "{impl#17}", scope: !304)
!1163 = !DISubroutineType(types: !1164)
!1164 = !{!996, !1086}
!1165 = !{!1160}
!1166 = !DILocation(line: 809, column: 13, scope: !1161, inlinedAt: !1167)
!1167 = !DILocation(line: 184, column: 20, scope: !1132, inlinedAt: !1138)
!1168 = !DILocation(line: 811, column: 18, scope: !1161, inlinedAt: !1167)
!1169 = !DILocation(line: 326, column: 9, scope: !1145, inlinedAt: !1151)
!1170 = !DILocation(line: 1105, column: 9, scope: !1054, inlinedAt: !1057)
!1171 = !DILocation(line: 1053, column: 6, scope: !1038)
!1172 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17hf8439da3efbfe55dE", scope: !314, file: !281, line: 250, type: !1173, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1175)
!1173 = !DISubroutineType(types: !1174)
!1174 = !{null, !335, !402, !292}
!1175 = !{!1176, !1177, !1178}
!1176 = !DILocalVariable(name: "self", arg: 1, scope: !1172, file: !281, line: 250, type: !335)
!1177 = !DILocalVariable(name: "ptr", arg: 2, scope: !1172, file: !281, line: 250, type: !402)
!1178 = !DILocalVariable(name: "layout", arg: 3, scope: !1172, file: !281, line: 250, type: !292)
!1179 = !DILocation(line: 250, column: 26, scope: !1172)
!1180 = !DILocation(line: 250, column: 33, scope: !1172)
!1181 = !DILocalVariable(name: "self", arg: 1, scope: !1182, file: !401, line: 325, type: !402)
!1182 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !407, retainedNodes: !1183)
!1183 = !{!1181}
!1184 = !DILocation(line: 325, column: 25, scope: !1182, inlinedAt: !1185)
!1185 = !DILocation(line: 254, column: 34, scope: !1172)
!1186 = !DILocation(line: 250, column: 51, scope: !1172)
!1187 = !DILocalVariable(name: "self", arg: 1, scope: !1188, file: !344, line: 128, type: !682)
!1188 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !680, retainedNodes: !1189)
!1189 = !{!1187}
!1190 = !DILocation(line: 128, column: 23, scope: !1188, inlinedAt: !1191)
!1191 = !DILocation(line: 251, column: 19, scope: !1172)
!1192 = !DILocation(line: 251, column: 12, scope: !1172)
!1193 = !DILocation(line: 251, column: 9, scope: !1172)
!1194 = !DILocation(line: 326, column: 9, scope: !1182, inlinedAt: !1185)
!1195 = !DILocalVariable(name: "ptr", arg: 1, scope: !1196, file: !281, line: 116, type: !286)
!1196 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17hb8bd84c93544db09E", scope: !282, file: !281, line: 116, type: !1197, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1199)
!1197 = !DISubroutineType(types: !1198)
!1198 = !{null, !286, !292}
!1199 = !{!1195, !1200}
!1200 = !DILocalVariable(name: "layout", scope: !1196, file: !281, line: 116, type: !292, align: 8)
!1201 = !DILocation(line: 116, column: 23, scope: !1196, inlinedAt: !1202)
!1202 = !DILocation(line: 254, column: 22, scope: !1172)
!1203 = !DILocation(line: 254, column: 44, scope: !1172)
!1204 = !DILocation(line: 116, column: 37, scope: !1196, inlinedAt: !1202)
!1205 = !DILocalVariable(name: "self", scope: !1206, file: !344, line: 128, type: !682, align: 8)
!1206 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !680, retainedNodes: !1207)
!1207 = !{!1205}
!1208 = !DILocation(line: 128, column: 23, scope: !1206, inlinedAt: !1209)
!1209 = !DILocation(line: 117, column: 41, scope: !1196, inlinedAt: !1202)
!1210 = !DILocalVariable(name: "self", scope: !1211, file: !344, line: 139, type: !682, align: 8)
!1211 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h752c7fafb99090dcE", scope: !292, file: !344, line: 139, type: !677, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !695, retainedNodes: !1212)
!1212 = !{!1210}
!1213 = !DILocation(line: 139, column: 24, scope: !1211, inlinedAt: !1214)
!1214 = !DILocation(line: 117, column: 56, scope: !1196, inlinedAt: !1202)
!1215 = !DILocalVariable(name: "self", arg: 1, scope: !1216, file: !356, line: 95, type: !298)
!1216 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17h48ace596da65fdefE", scope: !298, file: !356, line: 95, type: !733, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !735, retainedNodes: !1217)
!1217 = !{!1215}
!1218 = !DILocation(line: 95, column: 27, scope: !1216, inlinedAt: !1219)
!1219 = !DILocation(line: 140, column: 20, scope: !1211, inlinedAt: !1214)
!1220 = !DILocation(line: 96, column: 9, scope: !1216, inlinedAt: !1219)
!1221 = !DILocation(line: 117, column: 14, scope: !1196, inlinedAt: !1202)
!1222 = !DILocation(line: 256, column: 6, scope: !1172)
!1223 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h96a3cce903407b2eE", scope: !1224, file: !966, line: 1227, type: !1225, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !983, retainedNodes: !1228)
!1224 = !DINamespace(name: "{impl#8}", scope: !968)
!1225 = !DISubroutineType(types: !1226)
!1226 = !{null, !1227}
!1227 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !205, size: 64, align: 64, dwarfAddressSpace: 0)
!1228 = !{!1229, !1230, !1232}
!1229 = !DILocalVariable(name: "self", arg: 1, scope: !1223, file: !966, line: 1227, type: !1227)
!1230 = !DILocalVariable(name: "ptr", scope: !1231, file: !966, line: 1230, type: !992, align: 8)
!1231 = distinct !DILexicalBlock(scope: !1223, file: !966, line: 1230, column: 9)
!1232 = !DILocalVariable(name: "layout", scope: !1233, file: !966, line: 1233, type: !292, align: 8)
!1233 = distinct !DILexicalBlock(scope: !1231, file: !966, line: 1233, column: 13)
!1234 = !DILocation(line: 1227, column: 13, scope: !1223)
!1235 = !DILocation(line: 1233, column: 17, scope: !1233)
!1236 = !DILocalVariable(name: "self", arg: 1, scope: !1237, file: !344, line: 128, type: !682)
!1237 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h1c0e89a233842408E", scope: !292, file: !344, line: 128, type: !677, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !680, retainedNodes: !1238)
!1238 = !{!1236}
!1239 = !DILocation(line: 128, column: 23, scope: !1237, inlinedAt: !1240)
!1240 = !DILocation(line: 1234, column: 23, scope: !1233)
!1241 = !DILocalVariable(name: "self", arg: 1, scope: !1242, file: !401, line: 325, type: !402)
!1242 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !407, retainedNodes: !1243)
!1243 = !{!1241}
!1244 = !DILocation(line: 325, column: 25, scope: !1242, inlinedAt: !1245)
!1245 = !DILocation(line: 142, column: 60, scope: !1246, inlinedAt: !1259)
!1246 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb4b73110184ddfb5E", scope: !992, file: !991, line: 139, type: !1247, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1255, declaration: !1254, retainedNodes: !1257)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{!1249, !992}
!1249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !993, file: !2, size: 64, align: 64, elements: !1250, templateParams: !266, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1250 = !{!1251, !1252}
!1251 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1249, file: !2, baseType: !402, size: 64, align: 64)
!1252 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1249, file: !2, baseType: !1253, align: 8)
!1253 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1002, file: !2, align: 8, elements: !23, templateParams: !266, identifier: "74c925ef05305f202bb19a00dc87a715")
!1254 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17hb4b73110184ddfb5E", scope: !992, file: !991, line: 139, type: !1247, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1255)
!1255 = !{!975, !1256}
!1256 = !DITemplateTypeParameter(name: "U", type: !140)
!1257 = !{!1258}
!1258 = !DILocalVariable(name: "self", scope: !1246, file: !991, line: 139, type: !992, align: 8)
!1259 = !DILocation(line: 1235, column: 50, scope: !1233)
!1260 = !DILocalVariable(name: "unique", scope: !1261, file: !401, line: 796, type: !1249, align: 8)
!1261 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17hbc4bf69014ae7612E", scope: !1262, file: !401, line: 796, type: !1263, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1265)
!1262 = !DINamespace(name: "{impl#16}", scope: !304)
!1263 = !DISubroutineType(types: !1264)
!1264 = !{!402, !1249}
!1265 = !{!1260}
!1266 = !DILocation(line: 796, column: 13, scope: !1261, inlinedAt: !1267)
!1267 = !DILocation(line: 1235, column: 35, scope: !1233)
!1268 = !DILocalVariable(name: "self", scope: !1269, file: !991, line: 106, type: !1249, align: 8)
!1269 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17he2918dd5c69fe726E", scope: !1249, file: !991, line: 106, type: !1270, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !1272, retainedNodes: !1273)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{!286, !1249}
!1272 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17he2918dd5c69fe726E", scope: !1249, file: !991, line: 106, type: !1270, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!1273 = !{!1268}
!1274 = !DILocation(line: 106, column: 25, scope: !1269, inlinedAt: !1275)
!1275 = !DILocation(line: 799, column: 48, scope: !1261, inlinedAt: !1267)
!1276 = !DILocalVariable(name: "self", arg: 1, scope: !1277, file: !401, line: 325, type: !402)
!1277 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hd1e2e4608051194bE", scope: !402, file: !401, line: 325, type: !405, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !407, retainedNodes: !1278)
!1278 = !{!1276}
!1279 = !DILocation(line: 325, column: 25, scope: !1277, inlinedAt: !1280)
!1280 = !DILocation(line: 107, column: 22, scope: !1269, inlinedAt: !1275)
!1281 = !DILocation(line: 1230, column: 13, scope: !1231)
!1282 = !DILocalVariable(name: "self", scope: !1283, file: !991, line: 106, type: !992, align: 8)
!1283 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h59b19402c2f60d4fE", scope: !992, file: !991, line: 106, type: !1117, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1119, retainedNodes: !1284)
!1284 = !{!1282}
!1285 = !DILocation(line: 106, column: 25, scope: !1283, inlinedAt: !1286)
!1286 = !DILocation(line: 1233, column: 52, scope: !1231)
!1287 = !DILocation(line: 139, column: 26, scope: !1246, inlinedAt: !1259)
!1288 = !DILocation(line: 1230, column: 19, scope: !1223)
!1289 = !DILocalVariable(name: "self", arg: 1, scope: !1290, file: !401, line: 325, type: !996)
!1290 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !996, file: !401, line: 325, type: !1146, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1148, retainedNodes: !1291)
!1291 = !{!1289}
!1292 = !DILocation(line: 325, column: 25, scope: !1290, inlinedAt: !1293)
!1293 = !DILocation(line: 107, column: 22, scope: !1283, inlinedAt: !1286)
!1294 = !DILocalVariable(name: "self", arg: 1, scope: !1295, file: !401, line: 448, type: !996)
!1295 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h51588ae506d711d1E", scope: !996, file: !401, line: 448, type: !1296, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1255, declaration: !1298, retainedNodes: !1299)
!1296 = !DISubroutineType(types: !1297)
!1297 = !{!402, !996}
!1298 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h51588ae506d711d1E", scope: !996, file: !401, line: 448, type: !1296, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1255)
!1299 = !{!1294}
!1300 = !DILocation(line: 448, column: 26, scope: !1295, inlinedAt: !1301)
!1301 = !DILocation(line: 142, column: 53, scope: !1246, inlinedAt: !1259)
!1302 = !DILocalVariable(name: "self", arg: 1, scope: !1303, file: !401, line: 325, type: !996)
!1303 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h20e33444664d5a4bE", scope: !996, file: !401, line: 325, type: !1146, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1148, retainedNodes: !1304)
!1304 = !{!1302}
!1305 = !DILocation(line: 325, column: 25, scope: !1303, inlinedAt: !1306)
!1306 = !DILocation(line: 450, column: 46, scope: !1295, inlinedAt: !1301)
!1307 = !DILocation(line: 1233, column: 48, scope: !1231)
!1308 = !DILocalVariable(name: "t", arg: 1, scope: !1309, file: !344, line: 197, type: !999)
!1309 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f6c56252679ffd5E", scope: !292, file: !344, line: 197, type: !1310, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, declaration: !1312, retainedNodes: !1313)
!1310 = !DISubroutineType(types: !1311)
!1311 = !{!292, !999}
!1312 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17h0f6c56252679ffd5E", scope: !292, file: !344, line: 197, type: !1310, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !974)
!1313 = !{!1308, !1314, !1316}
!1314 = !DILocalVariable(name: "size", scope: !1315, file: !344, line: 199, type: !9, align: 8)
!1315 = distinct !DILexicalBlock(scope: !1309, file: !344, line: 199, column: 9)
!1316 = !DILocalVariable(name: "align", scope: !1315, file: !344, line: 199, type: !9, align: 8)
!1317 = !DILocation(line: 197, column: 50, scope: !1309, inlinedAt: !1318)
!1318 = !DILocation(line: 1233, column: 26, scope: !1231)
!1319 = !DILocalVariable(name: "val", arg: 1, scope: !1320, file: !201, line: 392, type: !999)
!1320 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h696291ee6fa30ca4E", scope: !202, file: !201, line: 392, type: !1321, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1323)
!1321 = !DISubroutineType(types: !1322)
!1322 = !{!9, !999}
!1323 = !{!1319}
!1324 = !DILocation(line: 392, column: 48, scope: !1320, inlinedAt: !1325)
!1325 = !DILocation(line: 199, column: 39, scope: !1309, inlinedAt: !1318)
!1326 = !DILocalVariable(name: "val", arg: 1, scope: !1327, file: !201, line: 534, type: !999)
!1327 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h066d242f21d3c7b3E", scope: !202, file: !201, line: 534, type: !1321, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1328)
!1328 = !{!1326}
!1329 = !DILocation(line: 534, column: 49, scope: !1327, inlinedAt: !1330)
!1330 = !DILocation(line: 199, column: 64, scope: !1309, inlinedAt: !1318)
!1331 = !DILocation(line: 394, column: 14, scope: !1320, inlinedAt: !1325)
!1332 = !DILocation(line: 536, column: 14, scope: !1327, inlinedAt: !1330)
!1333 = !DILocation(line: 199, column: 38, scope: !1309, inlinedAt: !1318)
!1334 = !DILocation(line: 199, column: 14, scope: !1315, inlinedAt: !1318)
!1335 = !DILocalVariable(name: "size", arg: 1, scope: !1336, file: !344, line: 118, type: !9)
!1336 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hca74dbb61316510dE", scope: !292, file: !344, line: 118, type: !345, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !347, retainedNodes: !1337)
!1337 = !{!1335, !1338}
!1338 = !DILocalVariable(name: "align", arg: 2, scope: !1336, file: !344, line: 118, type: !9)
!1339 = !DILocation(line: 118, column: 51, scope: !1336, inlinedAt: !1340)
!1340 = !DILocation(line: 201, column: 18, scope: !1315, inlinedAt: !1318)
!1341 = !DILocation(line: 199, column: 20, scope: !1315, inlinedAt: !1318)
!1342 = !DILocation(line: 118, column: 64, scope: !1336, inlinedAt: !1340)
!1343 = !DILocalVariable(name: "align", arg: 1, scope: !1344, file: !356, line: 77, type: !9)
!1344 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h17608c92c11d1d46E", scope: !298, file: !356, line: 77, type: !357, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !359, retainedNodes: !1345)
!1345 = !{!1343}
!1346 = !DILocation(line: 77, column: 39, scope: !1344, inlinedAt: !1347)
!1347 = !DILocation(line: 120, column: 40, scope: !1336, inlinedAt: !1340)
!1348 = !DILocalVariable(name: "align", arg: 1, scope: !1349, file: !356, line: 80, type: !9)
!1349 = !DILexicalBlockFile(scope: !1350, file: !356, discriminator: 0)
!1350 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !367, file: !366, line: 2507, type: !369, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1351)
!1351 = !{!1348}
!1352 = !DILocation(line: 80, column: 13, scope: !1349, inlinedAt: !1353)
!1353 = !DILocation(line: 2519, column: 13, scope: !1354, inlinedAt: !1347)
!1354 = !DILexicalBlockFile(scope: !1344, file: !366, discriminator: 0)
!1355 = !DILocalVariable(name: "self", arg: 1, scope: !1356, file: !377, line: 1267, type: !9)
!1356 = !DILexicalBlockFile(scope: !1357, file: !377, discriminator: 0)
!1357 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !380, file: !379, line: 2169, type: !382, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1358)
!1358 = !{!1355}
!1359 = !DILocation(line: 1267, column: 5, scope: !1356, inlinedAt: !1360)
!1360 = !DILocation(line: 82, column: 41, scope: !1349, inlinedAt: !1353)
!1361 = !DILocalVariable(name: "self", arg: 1, scope: !1362, file: !377, line: 1267, type: !9)
!1362 = !DILexicalBlockFile(scope: !1363, file: !377, discriminator: 0)
!1363 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !380, file: !379, line: 106, type: !391, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1364)
!1364 = !{!1361}
!1365 = !DILocation(line: 1267, column: 5, scope: !1362, inlinedAt: !1366)
!1366 = !DILocation(line: 2170, column: 18, scope: !1357, inlinedAt: !1360)
!1367 = !DILocation(line: 120, column: 18, scope: !1336, inlinedAt: !1340)
!1368 = !DILocation(line: 129, column: 9, scope: !1237, inlinedAt: !1240)
!1369 = !DILocation(line: 1234, column: 16, scope: !1233)
!1370 = !DILocation(line: 1234, column: 13, scope: !1233)
!1371 = !DILocation(line: 450, column: 41, scope: !1295, inlinedAt: !1301)
!1372 = !DILocalVariable(name: "ptr", arg: 1, scope: !1373, file: !401, line: 197, type: !286)
!1373 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !462, retainedNodes: !1374)
!1374 = !{!1372}
!1375 = !DILocation(line: 197, column: 39, scope: !1373, inlinedAt: !1376)
!1376 = !DILocation(line: 450, column: 18, scope: !1295, inlinedAt: !1301)
!1377 = !DILocalVariable(name: "ptr", arg: 1, scope: !1378, file: !401, line: 200, type: !286)
!1378 = !DILexicalBlockFile(scope: !1379, file: !401, discriminator: 0)
!1379 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !469, file: !366, line: 2507, type: !471, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1380)
!1380 = !{!1377}
!1381 = !DILocation(line: 200, column: 13, scope: !1378, inlinedAt: !1382)
!1382 = !DILocation(line: 2519, column: 13, scope: !1383, inlinedAt: !1376)
!1383 = !DILexicalBlockFile(scope: !1373, file: !366, discriminator: 0)
!1384 = !DILocalVariable(name: "self", arg: 1, scope: !1385, file: !449, line: 34, type: !286)
!1385 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1386)
!1386 = !{!1384}
!1387 = !DILocation(line: 34, column: 26, scope: !1385, inlinedAt: !1388)
!1388 = !DILocation(line: 200, column: 138, scope: !1378, inlinedAt: !1382)
!1389 = !DILocation(line: 201, column: 13, scope: !1373, inlinedAt: !1376)
!1390 = !DILocation(line: 326, column: 9, scope: !1242, inlinedAt: !1245)
!1391 = !DILocalVariable(name: "ptr", arg: 1, scope: !1392, file: !991, line: 88, type: !286)
!1392 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h84e1ee786c385548E", scope: !1249, file: !991, line: 88, type: !1393, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !1395, retainedNodes: !1396)
!1393 = !DISubroutineType(types: !1394)
!1394 = !{!1249, !286}
!1395 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h84e1ee786c385548E", scope: !1249, file: !991, line: 88, type: !1393, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !266)
!1396 = !{!1391}
!1397 = !DILocation(line: 88, column: 39, scope: !1392, inlinedAt: !1398)
!1398 = !DILocation(line: 142, column: 18, scope: !1246, inlinedAt: !1259)
!1399 = !DILocalVariable(name: "ptr", arg: 1, scope: !1400, file: !401, line: 197, type: !286)
!1400 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !462, retainedNodes: !1401)
!1401 = !{!1399}
!1402 = !DILocation(line: 197, column: 39, scope: !1400, inlinedAt: !1403)
!1403 = !DILocation(line: 90, column: 36, scope: !1392, inlinedAt: !1398)
!1404 = !DILocalVariable(name: "ptr", arg: 1, scope: !1405, file: !401, line: 200, type: !286)
!1405 = !DILexicalBlockFile(scope: !1406, file: !401, discriminator: 0)
!1406 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !469, file: !366, line: 2507, type: !471, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1407)
!1407 = !{!1404}
!1408 = !DILocation(line: 200, column: 13, scope: !1405, inlinedAt: !1409)
!1409 = !DILocation(line: 2519, column: 13, scope: !1410, inlinedAt: !1403)
!1410 = !DILexicalBlockFile(scope: !1400, file: !366, discriminator: 0)
!1411 = !DILocalVariable(name: "self", arg: 1, scope: !1412, file: !449, line: 34, type: !286)
!1412 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1413)
!1413 = !{!1411}
!1414 = !DILocation(line: 34, column: 26, scope: !1412, inlinedAt: !1415)
!1415 = !DILocation(line: 200, column: 138, scope: !1405, inlinedAt: !1409)
!1416 = !DILocation(line: 201, column: 13, scope: !1400, inlinedAt: !1403)
!1417 = !DILocation(line: 326, column: 9, scope: !1277, inlinedAt: !1280)
!1418 = !DILocalVariable(name: "ptr", arg: 1, scope: !1419, file: !401, line: 197, type: !286)
!1419 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17hdc647f58ea5566f1E", scope: !402, file: !401, line: 197, type: !460, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, declaration: !462, retainedNodes: !1420)
!1420 = !{!1418}
!1421 = !DILocation(line: 197, column: 39, scope: !1419, inlinedAt: !1422)
!1422 = !DILocation(line: 799, column: 18, scope: !1261, inlinedAt: !1267)
!1423 = !DILocalVariable(name: "ptr", arg: 1, scope: !1424, file: !401, line: 200, type: !286)
!1424 = !DILexicalBlockFile(scope: !1425, file: !401, discriminator: 0)
!1425 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h29d1fab7d7fd821cE", scope: !469, file: !366, line: 2507, type: !471, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1426)
!1426 = !{!1423}
!1427 = !DILocation(line: 200, column: 13, scope: !1424, inlinedAt: !1428)
!1428 = !DILocation(line: 2519, column: 13, scope: !1429, inlinedAt: !1422)
!1429 = !DILexicalBlockFile(scope: !1419, file: !366, discriminator: 0)
!1430 = !DILocalVariable(name: "self", arg: 1, scope: !1431, file: !449, line: 34, type: !286)
!1431 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h3cacadf0d02c6233E", scope: !479, file: !449, line: 34, type: !480, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !266, retainedNodes: !1432)
!1432 = !{!1430}
!1433 = !DILocation(line: 34, column: 26, scope: !1431, inlinedAt: !1434)
!1434 = !DILocation(line: 200, column: 138, scope: !1424, inlinedAt: !1428)
!1435 = !DILocation(line: 201, column: 13, scope: !1419, inlinedAt: !1422)
!1436 = !DILocation(line: 1235, column: 17, scope: !1233)
!1437 = !DILocation(line: 1238, column: 6, scope: !1223)
!1438 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b27_body_present_reader_after_free4main17h976da949ababfb0fE", scope: !1440, file: !1439, line: 4, type: !21, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1441)
!1439 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "b90bccb0c9484b968bed40747b3dadff")
!1440 = !DINamespace(name: "b27_body_present_reader_after_free", scope: null)
!1441 = !{!1442}
!1442 = !DILocalVariable(name: "p", scope: !1443, file: !1439, line: 4, type: !971, align: 8)
!1443 = distinct !DILexicalBlock(scope: !1438, file: !1439, line: 4, column: 12)
!1444 = !DILocation(line: 4, column: 41, scope: !1438)
!1445 = !DILocation(line: 4, column: 32, scope: !1438)
!1446 = !DILocalVariable(name: "x", arg: 1, scope: !1447, file: !966, line: 215, type: !206)
!1447 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hcd7fe7901a2bca90E", scope: !1448, file: !966, line: 215, type: !1449, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !974, retainedNodes: !1451)
!1448 = !DINamespace(name: "{impl#0}", scope: !968)
!1449 = !DISubroutineType(types: !1450)
!1450 = !{!205, !206}
!1451 = !{!1446}
!1452 = !DILocation(line: 215, column: 16, scope: !1447, inlinedAt: !1453)
!1453 = distinct !DILocation(line: 4, column: 32, scope: !1438)
!1454 = !DILocation(line: 217, column: 9, scope: !1447, inlinedAt: !1453)
!1455 = !DILocation(line: 215, column: 5, scope: !1447, inlinedAt: !1453)
!1456 = !DILocation(line: 217, column: 18, scope: !1447, inlinedAt: !1453)
!1457 = !DILocation(line: 4, column: 18, scope: !1438)
!1458 = !DILocation(line: 4, column: 16, scope: !1443)
!1459 = !DILocation(line: 4, column: 66, scope: !1443)
!1460 = !DILocation(line: 4, column: 61, scope: !1443)
!1461 = !DILocalVariable(name: "self", arg: 1, scope: !1462, file: !449, line: 58, type: !971)
!1462 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7ffe856cb96a4af7E", scope: !479, file: !449, line: 58, type: !1463, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1255, retainedNodes: !1465)
!1463 = !DISubroutineType(types: !1464)
!1464 = !{!286, !971}
!1465 = !{!1461}
!1466 = !DILocation(line: 58, column: 26, scope: !1462, inlinedAt: !1467)
!1467 = distinct !DILocation(line: 4, column: 119, scope: !1443)
!1468 = !DILocation(line: 4, column: 95, scope: !1443)
!1469 = !DILocation(line: 4, column: 85, scope: !1443)
!1470 = !DILocation(line: 4, column: 140, scope: !1438)
