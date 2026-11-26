; ModuleID = '/tmp/project/target/debug/deps/b51_memmove_dynamic_extent_may_effect-e4fc214ec3747e6c.ll'
source_filename = "4l8j0o1xlydso8zj"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrRepr<[u8]>" = type { [2 x i64] }
%"core::alloc::AllocError" = type {}
%"core::result::Result<core::convert::Infallible, core::alloc::AllocError>::Err" = type { %"core::alloc::AllocError" }
%"core::marker::PhantomData<[u8; 8]>" = type {}
%"core::marker::PhantomData<u8>" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h80a4bd775f920b62E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd99f91202d87912bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h4780855de2fb96c8E(ptr %f) unnamed_addr #0 !dbg !110 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !131
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !131
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !133
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !118, metadata !DIExpression()), !dbg !134
  call void @_ZN4core3ops8function6FnOnce9call_once17h52ca8edcb928fa7dE(ptr %f), !dbg !135
  call void asm sideeffect "", "~{memory}"(), !dbg !136, !srcloc !137
  ret void, !dbg !138
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17ha037724cd3e2af56E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !139 {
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
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E"(ptr align 8 %_1) unnamed_addr #2 !dbg !162 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !168, metadata !DIExpression(DW_OP_deref)), !dbg !169
  %_4 = load ptr, ptr %_1, align 8, !dbg !170, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h4780855de2fb96c8E(ptr %_4), !dbg !171
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hc484734e3850c233E"(), !dbg !171
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !172, metadata !DIExpression()), !dbg !190
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !171
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !201
  %_0 = zext i8 %self to i32, !dbg !203
  ret i32 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3mem4drop17h0728033d90d51e3eE(ptr align 1 %0) unnamed_addr #2 !dbg !205 {
start:
  %_x = alloca ptr, align 8
  store ptr %0, ptr %_x, align 8
  call void @llvm.dbg.declare(metadata ptr %_x, metadata !215, metadata !DIExpression()), !dbg !218
  call void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %_x), !dbg !219
  ret void, !dbg !220
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd99f91202d87912bE"(ptr %_1) unnamed_addr #2 !dbg !221 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !230, metadata !DIExpression()), !dbg !235
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !231, metadata !DIExpression()), !dbg !235
  %0 = load ptr, ptr %_1, align 8, !dbg !235, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17h3736aa30cf89aeefE(ptr %0), !dbg !235
  ret i32 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17h3736aa30cf89aeefE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !236 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !240, metadata !DIExpression()), !dbg !242
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !241, metadata !DIExpression()), !dbg !242
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !242

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !242, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !242
  %4 = load i32, ptr %3, align 8, !dbg !242, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !242
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !242
  resume { ptr, i32 } %6, !dbg !242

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
  ret i32 %_0, !dbg !242
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h52ca8edcb928fa7dE(ptr %_1) unnamed_addr #2 !dbg !243 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !245, metadata !DIExpression()), !dbg !249
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !246, metadata !DIExpression()), !dbg !249
  call void %_1(), !dbg !249
  ret void, !dbg !249
}

; Function Attrs: nonlazybind uwtable
define internal void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %_1) unnamed_addr #1 personality ptr @rust_eh_personality !dbg !250 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !256, metadata !DIExpression()), !dbg !257
  %_6 = load ptr, ptr %_1, align 8, !dbg !257, !noundef !23
  br label %bb3, !dbg !257

bb3:                                              ; preds = %start
  call void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE"(ptr align 8 %_1), !dbg !257
  ret void, !dbg !257

bb4:                                              ; No predecessors!
  invoke void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE"(ptr align 8 %_1) #13
          to label %bb1 unwind label %terminate, !dbg !257

terminate:                                        ; preds = %bb4
  %1 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !257
  unreachable, !dbg !257

bb1:                                              ; preds = %bb4
  %4 = load ptr, ptr %0, align 8, !dbg !257, !noundef !23
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !257
  %6 = load i32, ptr %5, align 8, !dbg !257, !noundef !23
  %7 = insertvalue { ptr, i32 } poison, ptr %4, 0, !dbg !257
  %8 = insertvalue { ptr, i32 } %7, i32 %6, 1, !dbg !257
  resume { ptr, i32 } %8, !dbg !257
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h80a4bd775f920b62E"(ptr align 8 %_1) unnamed_addr #2 !dbg !258 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !262, metadata !DIExpression()), !dbg !265
  ret void, !dbg !265
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i64 @_ZN4core4hint9black_box17hf661583ea5dd2429E(i64 %dummy) unnamed_addr #2 !dbg !266 {
start:
  %0 = alloca i64, align 8
  %dummy.dbg.spill = alloca i64, align 8
  store i64 %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !270, metadata !DIExpression()), !dbg !273
  store i64 %dummy, ptr %0, align 8, !dbg !274
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !274, !srcloc !137
  %_0 = load i64, ptr %0, align 8, !dbg !274, !noundef !23
  ret i64 %_0, !dbg !275
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hfd45aa35f2d40a22E(ptr %dummy) unnamed_addr #2 !dbg !276 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !284
  store ptr %dummy, ptr %0, align 8, !dbg !285
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !285, !srcloc !137
  %_0 = load ptr, ptr %0, align 8, !dbg !285, !noundef !23
  ret ptr %_0, !dbg !286
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hc484734e3850c233E"() unnamed_addr #2 !dbg !287 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !292, metadata !DIExpression()), !dbg !294
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !293, metadata !DIExpression()), !dbg !294
  ret i8 0, !dbg !295
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN5alloc5alloc15exchange_malloc17h41fc3ea28df164c2E(i64 %size, i64 %align) unnamed_addr #2 !dbg !296 {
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
  store ptr @alloc_38a9d1c1fccd92e612dd2762da060982, ptr %self.dbg.spill, align 8, !dbg !330
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !356, metadata !DIExpression()), !dbg !330
  store i64 %size, ptr %size.dbg.spill, align 8, !dbg !330
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !304, metadata !DIExpression()), !dbg !359
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !360, metadata !DIExpression()), !dbg !368
  store i64 %align, ptr %align.dbg.spill, align 8, !dbg !330
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !305, metadata !DIExpression()), !dbg !370
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !367, metadata !DIExpression()), !dbg !371
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !372, metadata !DIExpression()), !dbg !379
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !381, metadata !DIExpression()), !dbg !390
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !393, metadata !DIExpression()), !dbg !404
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !406, metadata !DIExpression()), !dbg !413
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !306, metadata !DIExpression()), !dbg !415
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !357, metadata !DIExpression()), !dbg !416
  call void @llvm.dbg.declare(metadata ptr %self, metadata !417, metadata !DIExpression()), !dbg !427
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !436
  store i64 %size, ptr %0, align 8, !dbg !436
  store i64 %align, ptr %layout, align 8, !dbg !436
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !437
  %2 = load i64, ptr %1, align 8, !dbg !437, !range !438, !noundef !23
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !437
  %4 = load i64, ptr %3, align 8, !dbg !437, !noundef !23
  %5 = call { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h37e9247d7d248dc9E(ptr align 1 @alloc_38a9d1c1fccd92e612dd2762da060982, i64 %2, i64 %4, i1 zeroext false), !dbg !437
  store { ptr, i64 } %5, ptr %_4, align 8, !dbg !437
  %6 = load ptr, ptr %_4, align 8, !dbg !439, !noundef !23
  %7 = ptrtoint ptr %6 to i64, !dbg !439
  %8 = icmp eq i64 %7, 0, !dbg !439
  %_5 = select i1 %8, i64 1, i64 0, !dbg !439
  %9 = icmp eq i64 %_5, 0, !dbg !440
  br i1 %9, label %bb3, label %bb1, !dbg !440

bb3:                                              ; preds = %start
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 0, !dbg !441
  %ptr.0 = load ptr, ptr %10, align 8, !dbg !441, !nonnull !23, !noundef !23
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_4, i32 0, i32 1, !dbg !441
  %ptr.1 = load i64, ptr %11, align 8, !dbg !441, !noundef !23
  %12 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 0, !dbg !441
  store ptr %ptr.0, ptr %12, align 8, !dbg !441
  %13 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill, i32 0, i32 1, !dbg !441
  store i64 %ptr.1, ptr %13, align 8, !dbg !441
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !317, metadata !DIExpression()), !dbg !442
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !434, metadata !DIExpression()), !dbg !443
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !444, metadata !DIExpression()), !dbg !450
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !452, metadata !DIExpression()), !dbg !462
  %14 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 0, !dbg !464
  store ptr %ptr.0, ptr %14, align 8, !dbg !464
  %15 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill1, i32 0, i32 1, !dbg !464
  store i64 %ptr.1, ptr %15, align 8, !dbg !464
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill1, metadata !465, metadata !DIExpression()), !dbg !473
  store ptr %ptr.0, ptr %ptr.dbg.spill2, align 8, !dbg !475
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !476, metadata !DIExpression()), !dbg !482
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !484, metadata !DIExpression()), !dbg !492
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill2, metadata !495, metadata !DIExpression()), !dbg !501
  store ptr %ptr.0, ptr %self, align 8, !dbg !503
  %_16 = load ptr, ptr %self, align 8, !dbg !504, !noundef !23
  ret ptr %_16, !dbg !505

bb1:                                              ; preds = %start
  %16 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !506
  %17 = load i64, ptr %16, align 8, !dbg !506, !range !438, !noundef !23
  %18 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !506
  %19 = load i64, ptr %18, align 8, !dbg !506, !noundef !23
  call void @_ZN5alloc5alloc18handle_alloc_error17h2f9582cde13fb799E(i64 %17, i64 %19) #15, !dbg !506
  unreachable, !dbg !506

bb2:                                              ; No predecessors!
  unreachable, !dbg !439
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal { ptr, i64 } @_ZN5alloc5alloc6Global10alloc_impl17h37e9247d7d248dc9E(ptr align 1 %self, i64 %layout.0, i64 %layout.1, i1 zeroext %zeroed) unnamed_addr #2 !dbg !507 {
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
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill, metadata !521, metadata !DIExpression()), !dbg !543
  store i64 0, ptr %len.dbg.spill, align 8, !dbg !544
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill, metadata !551, metadata !DIExpression()), !dbg !544
  store i64 0, ptr %len.dbg.spill1, align 8, !dbg !553
  call void @llvm.dbg.declare(metadata ptr %len.dbg.spill1, metadata !559, metadata !DIExpression()), !dbg !553
  store i64 0, ptr %metadata.dbg.spill, align 8, !dbg !561
  call void @llvm.dbg.declare(metadata ptr %metadata.dbg.spill, metadata !570, metadata !DIExpression()), !dbg !561
  store ptr @__rust_no_alloc_shim_is_unstable, ptr %src.dbg.spill, align 8, !dbg !572
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !577, metadata !DIExpression()), !dbg !572
  call void @llvm.dbg.declare(metadata ptr %err.dbg.spill, metadata !585, metadata !DIExpression()), !dbg !623
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill, metadata !625, metadata !DIExpression()), !dbg !653
  call void @llvm.dbg.declare(metadata ptr %residual.dbg.spill2, metadata !655, metadata !DIExpression()), !dbg !677
  call void @llvm.dbg.declare(metadata ptr %e.dbg.spill3, metadata !673, metadata !DIExpression()), !dbg !679
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !680, metadata !DIExpression()), !dbg !689
  store ptr %self, ptr %self.dbg.spill, align 8, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !512, metadata !DIExpression()), !dbg !691
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !689
  store i64 %layout.0, ptr %1, align 8, !dbg !689
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !689
  store i64 %layout.1, ptr %2, align 8, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !513, metadata !DIExpression()), !dbg !692
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !693, metadata !DIExpression()), !dbg !701
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill4, align 8, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !703, metadata !DIExpression()), !dbg !709
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill5, align 8, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill5, metadata !711, metadata !DIExpression()), !dbg !715
  %3 = zext i1 %zeroed to i8, !dbg !689
  store i8 %3, ptr %zeroed.dbg.spill, align 1, !dbg !689
  call void @llvm.dbg.declare(metadata ptr %zeroed.dbg.spill, metadata !514, metadata !DIExpression()), !dbg !717
  call void @llvm.dbg.declare(metadata ptr %data, metadata !550, metadata !DIExpression()), !dbg !718
  call void @llvm.dbg.declare(metadata ptr %data, metadata !719, metadata !DIExpression()), !dbg !722
  call void @llvm.dbg.declare(metadata ptr %raw_ptr, metadata !517, metadata !DIExpression()), !dbg !724
  call void @llvm.dbg.declare(metadata ptr %self6, metadata !650, metadata !DIExpression()), !dbg !725
  call void @llvm.dbg.declare(metadata ptr %self7, metadata !620, metadata !DIExpression()), !dbg !726
  store i64 %layout.1, ptr %size.dbg.spill, align 8, !dbg !727
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !515, metadata !DIExpression()), !dbg !728
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !729, metadata !DIExpression()), !dbg !733
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !735, metadata !DIExpression()), !dbg !739
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !741, metadata !DIExpression()), !dbg !745
  %4 = icmp eq i64 %layout.1, 0, !dbg !747
  br i1 %4, label %bb2, label %bb1, !dbg !747

bb2:                                              ; preds = %start
  store i64 %layout.0, ptr %self.dbg.spill8, align 8, !dbg !748
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill8, metadata !749, metadata !DIExpression()), !dbg !755
  store i64 %layout.0, ptr %_18, align 8, !dbg !757
  %_19 = load i64, ptr %_18, align 8, !dbg !757, !range !438, !noundef !23
  %_20 = icmp uge i64 %_19, 1, !dbg !757
  %_21 = icmp ule i64 %_19, -9223372036854775808, !dbg !757
  %_22 = and i1 %_20, %_21, !dbg !757
  call void @llvm.assume(i1 %_22), !dbg !757
  store i64 %_19, ptr %addr.dbg.spill, align 8, !dbg !757
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill, metadata !758, metadata !DIExpression()), !dbg !763
  %ptr = inttoptr i64 %_19 to ptr, !dbg !765
  store ptr %ptr, ptr %ptr.dbg.spill, align 8, !dbg !765
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !766, metadata !DIExpression()), !dbg !769
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !771, metadata !DIExpression()), !dbg !775
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !778, metadata !DIExpression()), !dbg !781
  store ptr %ptr, ptr %data, align 8, !dbg !783
  %_27 = load ptr, ptr %data, align 8, !dbg !784, !noundef !23
  store ptr %_27, ptr %data.dbg.spill, align 8, !dbg !784
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !558, metadata !DIExpression()), !dbg !785
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill, metadata !786, metadata !DIExpression()), !dbg !793
  store ptr %_27, ptr %data_address.dbg.spill, align 8, !dbg !795
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill, metadata !569, metadata !DIExpression()), !dbg !796
  store ptr %_27, ptr %_30, align 8, !dbg !797
  %5 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !797
  store i64 0, ptr %5, align 8, !dbg !797
  %6 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 0, !dbg !798
  %7 = load ptr, ptr %6, align 8, !dbg !798, !noundef !23
  %8 = getelementptr inbounds { ptr, i64 }, ptr %_30, i32 0, i32 1, !dbg !798
  %9 = load i64, ptr %8, align 8, !dbg !798, !noundef !23
  %10 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !798
  store ptr %7, ptr %10, align 8, !dbg !798
  %11 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !798
  store i64 %9, ptr %11, align 8, !dbg !798
  %12 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 0, !dbg !798
  %ptr.0 = load ptr, ptr %12, align 8, !dbg !798, !noundef !23
  %13 = getelementptr inbounds { ptr, i64 }, ptr %_29, i32 0, i32 1, !dbg !798
  %ptr.1 = load i64, ptr %13, align 8, !dbg !798, !noundef !23
  %14 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 0, !dbg !798
  store ptr %ptr.0, ptr %14, align 8, !dbg !798
  %15 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill9, i32 0, i32 1, !dbg !798
  store i64 %ptr.1, ptr %15, align 8, !dbg !798
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !799, metadata !DIExpression()), !dbg !805
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !807, metadata !DIExpression()), !dbg !813
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill9, metadata !816, metadata !DIExpression()), !dbg !821
  %16 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !823
  store ptr %ptr.0, ptr %16, align 8, !dbg !823
  %17 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !823
  store i64 %ptr.1, ptr %17, align 8, !dbg !823
  %18 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 0, !dbg !824
  %19 = load ptr, ptr %18, align 8, !dbg !824, !nonnull !23, !noundef !23
  %20 = getelementptr inbounds { ptr, i64 }, ptr %_5, i32 0, i32 1, !dbg !824
  %21 = load i64, ptr %20, align 8, !dbg !824, !noundef !23
  %22 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !824
  store ptr %19, ptr %22, align 8, !dbg !824
  %23 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !824
  store i64 %21, ptr %23, align 8, !dbg !824
  br label %bb10, !dbg !825

bb1:                                              ; preds = %start
  br i1 %zeroed, label %bb3, label %bb4, !dbg !826

bb10:                                             ; preds = %bb9, %bb7, %bb2
  %24 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !827
  %25 = load ptr, ptr %24, align 8, !dbg !827, !noundef !23
  %26 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !827
  %27 = load i64, ptr %26, align 8, !dbg !827
  %28 = insertvalue { ptr, i64 } poison, ptr %25, 0, !dbg !827
  %29 = insertvalue { ptr, i64 } %28, i64 %27, 1, !dbg !827
  ret { ptr, i64 } %29, !dbg !827

bb4:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill10, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill10, metadata !583, metadata !DIExpression()), !dbg !829
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill11, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill11, metadata !830, metadata !DIExpression()), !dbg !833
  store ptr %layout.dbg.spill10, ptr %self.ref0.dbg.spill12, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill12, metadata !835, metadata !DIExpression()), !dbg !838
  store i64 %layout.0, ptr %layout.dbg.spill13, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !583, metadata !DIExpression()), !dbg !829
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill14, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill14, metadata !830, metadata !DIExpression()), !dbg !833
  store ptr %layout.dbg.spill13, ptr %self.ref0.dbg.spill15, align 8, !dbg !828
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill15, metadata !835, metadata !DIExpression()), !dbg !838
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill13, metadata !840, metadata !DIExpression()), !dbg !843
  %30 = load volatile i8, ptr @__rust_no_alloc_shim_is_unstable, align 1, !dbg !845
  store i8 %30, ptr %0, align 1, !dbg !845
  %_40 = load i8, ptr %0, align 1, !dbg !845, !noundef !23
  store i64 %layout.0, ptr %_44, align 8, !dbg !846
  %_45 = load i64, ptr %_44, align 8, !dbg !846, !range !438, !noundef !23
  %_46 = icmp uge i64 %_45, 1, !dbg !846
  %_47 = icmp ule i64 %_45, -9223372036854775808, !dbg !846
  %_48 = and i1 %_46, %_47, !dbg !846
  call void @llvm.assume(i1 %_48), !dbg !846
  %31 = call ptr @__rust_alloc(i64 %layout.1, i64 %_45) #16, !dbg !847
  store ptr %31, ptr %raw_ptr, align 8, !dbg !847
  br label %bb5, !dbg !848

bb3:                                              ; preds = %bb1
  store i64 %layout.1, ptr %layout.dbg.spill16, align 8, !dbg !849
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill16, metadata !850, metadata !DIExpression()), !dbg !853
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill17, align 8, !dbg !849
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill17, metadata !855, metadata !DIExpression()), !dbg !858
  store ptr %layout.dbg.spill16, ptr %self.ref0.dbg.spill18, align 8, !dbg !849
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill18, metadata !860, metadata !DIExpression()), !dbg !863
  store i64 %layout.0, ptr %layout.dbg.spill19, align 8, !dbg !849
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !850, metadata !DIExpression()), !dbg !853
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill20, align 8, !dbg !849
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill20, metadata !855, metadata !DIExpression()), !dbg !858
  store ptr %layout.dbg.spill19, ptr %self.ref0.dbg.spill21, align 8, !dbg !849
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill21, metadata !860, metadata !DIExpression()), !dbg !863
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill19, metadata !865, metadata !DIExpression()), !dbg !868
  store i64 %layout.0, ptr %_35, align 8, !dbg !870
  %_36 = load i64, ptr %_35, align 8, !dbg !870, !range !438, !noundef !23
  %_37 = icmp uge i64 %_36, 1, !dbg !870
  %_38 = icmp ule i64 %_36, -9223372036854775808, !dbg !870
  %_39 = and i1 %_37, %_38, !dbg !870
  call void @llvm.assume(i1 %_39), !dbg !870
  %32 = call ptr @__rust_alloc_zeroed(i64 %layout.1, i64 %_36) #16, !dbg !871
  store ptr %32, ptr %raw_ptr, align 8, !dbg !871
  br label %bb5, !dbg !848

bb5:                                              ; preds = %bb3, %bb4
  %ptr22 = load ptr, ptr %raw_ptr, align 8, !dbg !872, !noundef !23
  store ptr %ptr22, ptr %ptr.dbg.spill23, align 8, !dbg !872
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !873, metadata !DIExpression()), !dbg !879
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !880, metadata !DIExpression()), !dbg !883
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !885, metadata !DIExpression()), !dbg !889
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !891, metadata !DIExpression()), !dbg !896
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !898, metadata !DIExpression()), !dbg !901
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !903, metadata !DIExpression()), !dbg !906
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !908, metadata !DIExpression()), !dbg !912
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill23, metadata !915, metadata !DIExpression()), !dbg !918
  %_52 = ptrtoint ptr %ptr22 to i64, !dbg !920
  %_50 = icmp eq i64 %_52, 0, !dbg !921
  %_49 = xor i1 %_50, true, !dbg !922
  br i1 %_49, label %bb14, label %bb15, !dbg !922

bb15:                                             ; preds = %bb5
  store ptr null, ptr %self7, align 8, !dbg !923
  br label %bb16, !dbg !924

bb14:                                             ; preds = %bb5
  store ptr %ptr22, ptr %_51, align 8, !dbg !925
  %33 = load ptr, ptr %_51, align 8, !dbg !926, !nonnull !23, !noundef !23
  store ptr %33, ptr %self7, align 8, !dbg !926
  br label %bb16, !dbg !924

bb16:                                             ; preds = %bb14, %bb15
  %34 = load ptr, ptr %self7, align 8, !dbg !927, !noundef !23
  %35 = ptrtoint ptr %34 to i64, !dbg !927
  %36 = icmp eq i64 %35, 0, !dbg !927
  %_56 = select i1 %36, i64 0, i64 1, !dbg !927
  %37 = icmp eq i64 %_56, 0, !dbg !928
  br i1 %37, label %bb17, label %bb18, !dbg !928

bb17:                                             ; preds = %bb16
  store ptr null, ptr %self6, align 8, !dbg !929
  br label %bb19, !dbg !930

bb18:                                             ; preds = %bb16
  %v = load ptr, ptr %self7, align 8, !dbg !931, !nonnull !23, !noundef !23
  store ptr %v, ptr %v.dbg.spill, align 8, !dbg !931
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !621, metadata !DIExpression()), !dbg !932
  store ptr %v, ptr %self6, align 8, !dbg !933
  br label %bb19, !dbg !934

bb19:                                             ; preds = %bb18, %bb17
  %38 = load ptr, ptr %self6, align 8, !dbg !935, !noundef !23
  %39 = ptrtoint ptr %38 to i64, !dbg !935
  %40 = icmp eq i64 %39, 0, !dbg !935
  %_58 = select i1 %40, i64 1, i64 0, !dbg !935
  %41 = icmp eq i64 %_58, 0, !dbg !936
  br i1 %41, label %bb21, label %bb20, !dbg !936

bb21:                                             ; preds = %bb19
  %v24 = load ptr, ptr %self6, align 8, !dbg !937, !nonnull !23, !noundef !23
  store ptr %v24, ptr %v.dbg.spill25, align 8, !dbg !937
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill25, metadata !651, metadata !DIExpression()), !dbg !938
  store ptr %v24, ptr %_8, align 8, !dbg !939
  br label %bb6, !dbg !940

bb20:                                             ; preds = %bb19
  store ptr null, ptr %_8, align 8, !dbg !941
  br label %bb6, !dbg !942

bb6:                                              ; preds = %bb20, %bb21
  %42 = load ptr, ptr %_8, align 8, !dbg !654, !noundef !23
  %43 = ptrtoint ptr %42 to i64, !dbg !654
  %44 = icmp eq i64 %43, 0, !dbg !654
  %_12 = select i1 %44, i64 1, i64 0, !dbg !654
  %45 = icmp eq i64 %_12, 0, !dbg !654
  br i1 %45, label %bb7, label %bb9, !dbg !654

bb7:                                              ; preds = %bb6
  %ptr26 = load ptr, ptr %_8, align 8, !dbg !654, !nonnull !23, !noundef !23
  store ptr %ptr26, ptr %ptr.dbg.spill27, align 8, !dbg !654
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !519, metadata !DIExpression()), !dbg !943
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !541, metadata !DIExpression()), !dbg !944
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !732, metadata !DIExpression()), !dbg !945
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill27, metadata !946, metadata !DIExpression()), !dbg !949
  store ptr %ptr26, ptr %data.dbg.spill28, align 8, !dbg !951
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !738, metadata !DIExpression()), !dbg !952
  call void @llvm.dbg.declare(metadata ptr %data.dbg.spill28, metadata !953, metadata !DIExpression()), !dbg !956
  store ptr %ptr26, ptr %data_address.dbg.spill29, align 8, !dbg !958
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill29, metadata !744, metadata !DIExpression()), !dbg !959
  store ptr %ptr26, ptr %_65, align 8, !dbg !960
  %46 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !960
  store i64 %layout.1, ptr %46, align 8, !dbg !960
  %47 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 0, !dbg !961
  %48 = load ptr, ptr %47, align 8, !dbg !961, !noundef !23
  %49 = getelementptr inbounds { ptr, i64 }, ptr %_65, i32 0, i32 1, !dbg !961
  %50 = load i64, ptr %49, align 8, !dbg !961, !noundef !23
  %51 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !961
  store ptr %48, ptr %51, align 8, !dbg !961
  %52 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !961
  store i64 %50, ptr %52, align 8, !dbg !961
  %53 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 0, !dbg !961
  %ptr.030 = load ptr, ptr %53, align 8, !dbg !961, !noundef !23
  %54 = getelementptr inbounds { ptr, i64 }, ptr %_64, i32 0, i32 1, !dbg !961
  %ptr.131 = load i64, ptr %54, align 8, !dbg !961, !noundef !23
  %55 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 0, !dbg !961
  store ptr %ptr.030, ptr %55, align 8, !dbg !961
  %56 = getelementptr inbounds { ptr, i64 }, ptr %ptr.dbg.spill32, i32 0, i32 1, !dbg !961
  store i64 %ptr.131, ptr %56, align 8, !dbg !961
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !962, metadata !DIExpression()), !dbg !965
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !967, metadata !DIExpression()), !dbg !971
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill32, metadata !974, metadata !DIExpression()), !dbg !977
  %57 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !979
  store ptr %ptr.030, ptr %57, align 8, !dbg !979
  %58 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !979
  store i64 %ptr.131, ptr %58, align 8, !dbg !979
  %59 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 0, !dbg !980
  %60 = load ptr, ptr %59, align 8, !dbg !980, !nonnull !23, !noundef !23
  %61 = getelementptr inbounds { ptr, i64 }, ptr %_14, i32 0, i32 1, !dbg !980
  %62 = load i64, ptr %61, align 8, !dbg !980, !noundef !23
  %63 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 0, !dbg !980
  store ptr %60, ptr %63, align 8, !dbg !980
  %64 = getelementptr inbounds { ptr, i64 }, ptr %_0, i32 0, i32 1, !dbg !980
  store i64 %62, ptr %64, align 8, !dbg !980
  br label %bb10, !dbg !981

bb9:                                              ; preds = %bb6
  store ptr null, ptr %_0, align 8, !dbg !982
  br label %bb10, !dbg !827

bb8:                                              ; No predecessors!
  unreachable, !dbg !654
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h5e61e469675680a5E"(ptr align 1 %self, ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #2 !dbg !983 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !987, metadata !DIExpression()), !dbg !990
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !988, metadata !DIExpression()), !dbg !991
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !992, metadata !DIExpression()), !dbg !995
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !989, metadata !DIExpression()), !dbg !997
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !998, metadata !DIExpression()), !dbg !1001
  %2 = icmp eq i64 %layout.1, 0, !dbg !1003
  br i1 %2, label %bb2, label %bb1, !dbg !1003

bb2:                                              ; preds = %start
  br label %bb3, !dbg !1004

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill1, align 8, !dbg !1005
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill1, metadata !1006, metadata !DIExpression()), !dbg !1012
  store i64 %layout.1, ptr %layout.dbg.spill2, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill2, metadata !1011, metadata !DIExpression()), !dbg !1015
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill3, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill3, metadata !1016, metadata !DIExpression()), !dbg !1019
  store ptr %layout.dbg.spill2, ptr %self.ref0.dbg.spill4, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill4, metadata !1021, metadata !DIExpression()), !dbg !1024
  store i64 %layout.0, ptr %layout.dbg.spill5, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1011, metadata !DIExpression()), !dbg !1015
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill6, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill6, metadata !1016, metadata !DIExpression()), !dbg !1019
  store ptr %layout.dbg.spill5, ptr %self.ref0.dbg.spill7, align 8, !dbg !1014
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill7, metadata !1021, metadata !DIExpression()), !dbg !1024
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill5, metadata !1026, metadata !DIExpression()), !dbg !1029
  store i64 %layout.0, ptr %_8, align 8, !dbg !1031
  %_9 = load i64, ptr %_8, align 8, !dbg !1031, !range !438, !noundef !23
  %_10 = icmp uge i64 %_9, 1, !dbg !1031
  %_11 = icmp ule i64 %_9, -9223372036854775808, !dbg !1031
  %_12 = and i1 %_10, %_11, !dbg !1031
  call void @llvm.assume(i1 %_12), !dbg !1031
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_9) #16, !dbg !1032
  br label %bb3, !dbg !1004

bb3:                                              ; preds = %bb1, %bb2
  ret void, !dbg !1033
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE"(ptr align 8 %self) unnamed_addr #2 !dbg !1034 {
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
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !1042, metadata !DIExpression()), !dbg !1062
  call void @llvm.dbg.declare(metadata ptr %layout, metadata !1058, metadata !DIExpression()), !dbg !1063
  store ptr %layout, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !1064, metadata !DIExpression()), !dbg !1067
  call void @llvm.dbg.declare(metadata ptr %self1, metadata !1069, metadata !DIExpression()), !dbg !1072
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1089, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1097, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %unique, metadata !1105, metadata !DIExpression()), !dbg !1108
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !1097, metadata !DIExpression()), !dbg !1103
  call void @llvm.dbg.declare(metadata ptr %unique.dbg.spill, metadata !1089, metadata !DIExpression()), !dbg !1095
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1043, metadata !DIExpression()), !dbg !1110
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1111, metadata !DIExpression()), !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !1087, metadata !DIExpression()), !dbg !1120
  %ptr = load ptr, ptr %self, align 8, !dbg !1121, !nonnull !23, !noundef !23
  store ptr %ptr, ptr %ptr.dbg.spill3, align 8, !dbg !1121
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1043, metadata !DIExpression()), !dbg !1110
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1111, metadata !DIExpression()), !dbg !1118
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1122, metadata !DIExpression()), !dbg !1128
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1087, metadata !DIExpression()), !dbg !1120
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1130, metadata !DIExpression()), !dbg !1136
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill3, metadata !1138, metadata !DIExpression()), !dbg !1141
  store ptr %ptr, ptr %t.dbg.spill, align 8, !dbg !1143
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1144, metadata !DIExpression()), !dbg !1153
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1155, metadata !DIExpression()), !dbg !1160
  call void @llvm.dbg.declare(metadata ptr %t.dbg.spill, metadata !1162, metadata !DIExpression()), !dbg !1165
  store i64 8, ptr %1, align 8, !dbg !1167
  %_10 = load i64, ptr %1, align 8, !dbg !1167, !noundef !23
  store i64 1, ptr %0, align 8, !dbg !1168
  %_11 = load i64, ptr %0, align 8, !dbg !1168, !noundef !23
  store i64 %_10, ptr %size.dbg.spill, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1150, metadata !DIExpression()), !dbg !1170
  call void @llvm.dbg.declare(metadata ptr %size.dbg.spill, metadata !1171, metadata !DIExpression()), !dbg !1175
  store i64 %_11, ptr %align.dbg.spill, align 8, !dbg !1169
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1152, metadata !DIExpression()), !dbg !1177
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1174, metadata !DIExpression()), !dbg !1178
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1179, metadata !DIExpression()), !dbg !1182
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1184, metadata !DIExpression()), !dbg !1188
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1191, metadata !DIExpression()), !dbg !1195
  call void @llvm.dbg.declare(metadata ptr %align.dbg.spill, metadata !1197, metadata !DIExpression()), !dbg !1201
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1203
  store i64 %_10, ptr %2, align 8, !dbg !1203
  store i64 %_11, ptr %layout, align 8, !dbg !1203
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1204
  %_5 = load i64, ptr %3, align 8, !dbg !1204, !noundef !23
  %4 = icmp eq i64 %_5, 0, !dbg !1205
  br i1 %4, label %bb3, label %bb1, !dbg !1205

bb3:                                              ; preds = %start
  br label %bb4, !dbg !1206

bb1:                                              ; preds = %start
  store ptr %ptr, ptr %ptr.dbg.spill4, align 8, !dbg !1207
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1208, metadata !DIExpression()), !dbg !1211
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1213, metadata !DIExpression()), !dbg !1217
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill4, metadata !1220, metadata !DIExpression()), !dbg !1223
  store ptr %ptr, ptr %self1, align 8, !dbg !1225
  %_22 = load ptr, ptr %self1, align 8, !dbg !1226, !noundef !23
  store ptr %_22, ptr %ptr.dbg.spill5, align 8, !dbg !1226
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1227, metadata !DIExpression()), !dbg !1233
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1235, metadata !DIExpression()), !dbg !1238
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1240, metadata !DIExpression()), !dbg !1244
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill5, metadata !1247, metadata !DIExpression()), !dbg !1250
  store ptr %_22, ptr %unique, align 8, !dbg !1252
  %_27 = load ptr, ptr %unique, align 8, !dbg !1253, !noundef !23
  store ptr %_27, ptr %ptr.dbg.spill6, align 8, !dbg !1253
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1254, metadata !DIExpression()), !dbg !1257
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1259, metadata !DIExpression()), !dbg !1263
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill6, metadata !1266, metadata !DIExpression()), !dbg !1269
  store ptr %_27, ptr %_8, align 8, !dbg !1271
  %5 = load ptr, ptr %_8, align 8, !dbg !1272, !nonnull !23, !noundef !23
  %6 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 0, !dbg !1272
  %7 = load i64, ptr %6, align 8, !dbg !1272, !range !438, !noundef !23
  %8 = getelementptr inbounds { i64, i64 }, ptr %layout, i32 0, i32 1, !dbg !1272
  %9 = load i64, ptr %8, align 8, !dbg !1272, !noundef !23
  call void @"_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h5e61e469675680a5E"(ptr align 1 %self, ptr %5, i64 %7, i64 %9), !dbg !1272
  br label %bb4, !dbg !1206

bb4:                                              ; preds = %bb1, %bb3
  ret void, !dbg !1273
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN37b51_memmove_dynamic_extent_may_effect4main17hdd3a984d43b95823E() unnamed_addr #1 personality ptr @rust_eh_personality !dbg !1274 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %1 = alloca i64, align 8
  %x.i5 = alloca [8 x i8], align 1
  %2 = alloca { ptr, i32 }, align 8
  %3 = alloca i64, align 8
  %x.i = alloca [8 x i8], align 1
  %self.dbg.spill.i4 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i3 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i2 = alloca ptr, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %count.dbg.spill = alloca i64, align 8
  %4 = alloca { ptr, i32 }, align 8
  %_22 = alloca i8, align 1
  %_21 = alloca i8, align 1
  %_4 = alloca [8 x i8], align 1
  %dst = alloca ptr, align 8
  %_2 = alloca [8 x i8], align 1
  %src = alloca ptr, align 8
  call void @llvm.dbg.declare(metadata ptr %src, metadata !1278, metadata !DIExpression()), !dbg !1284
  call void @llvm.dbg.declare(metadata ptr %dst, metadata !1280, metadata !DIExpression()), !dbg !1285
  store i8 0, ptr %_22, align 1, !dbg !1286
  store i8 0, ptr %_21, align 1, !dbg !1286
  %5 = getelementptr inbounds [8 x i8], ptr %_2, i64 0, i64 0, !dbg !1287
  call void @llvm.memset.p0.i64(ptr align 1 %5, i8 1, i64 8, i1 false), !dbg !1287
  store i8 1, ptr %_22, align 1, !dbg !1288
  %6 = load i64, ptr %_2, align 1, !dbg !1288
  store i64 %6, ptr %1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i5, ptr align 8 %1, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i5, metadata !1289, metadata !DIExpression()), !dbg !1295
  %_4.i6 = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h41fc3ea28df164c2E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8" unwind label %cleanup.i7, !dbg !1297

cleanup.i7:                                       ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  store ptr %8, ptr %0, align 8
  %10 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %9, ptr %10, align 8
  %11 = load ptr, ptr %0, align 8, !dbg !1298, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !1298
  %13 = load i32, ptr %12, align 8, !dbg !1298, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !1298
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !1298
  resume { ptr, i32 } %15, !dbg !1298

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8": ; preds = %start
  %16 = load <8 x i8>, ptr %x.i5, align 1, !dbg !1299
  store <8 x i8> %16, ptr %_4.i6, align 1, !dbg !1299
  store ptr %_4.i6, ptr %src, align 8, !dbg !1288
  %17 = getelementptr inbounds [8 x i8], ptr %_4, i64 0, i64 0, !dbg !1300
  call void @llvm.memset.p0.i64(ptr align 1 %17, i8 2, i64 8, i1 false), !dbg !1300
  %18 = load i64, ptr %_4, align 1, !dbg !1301
  store i64 %18, ptr %3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %x.i, ptr align 8 %3, i64 8, i1 false)
  call void @llvm.dbg.declare(metadata ptr %x.i, metadata !1289, metadata !DIExpression()), !dbg !1302
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc17h41fc3ea28df164c2E(i64 8, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit" unwind label %cleanup.i, !dbg !1304

cleanup.i:                                        ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8"
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  %21 = extractvalue { ptr, i32 } %19, 1
  store ptr %20, ptr %2, align 8
  %22 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1
  store i32 %21, ptr %22, align 8
  %23 = load ptr, ptr %2, align 8, !dbg !1305, !noundef !23
  %24 = getelementptr inbounds { ptr, i32 }, ptr %2, i32 0, i32 1, !dbg !1305
  %25 = load i32, ptr %24, align 8, !dbg !1305, !noundef !23
  %26 = insertvalue { ptr, i32 } poison, ptr %23, 0, !dbg !1305
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1, !dbg !1305
  br label %cleanup.body

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit": ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit8"
  %28 = load <8 x i8>, ptr %x.i, align 1, !dbg !1306
  store <8 x i8> %28, ptr %_4.i, align 1, !dbg !1306
  br label %bb2, !dbg !1307

bb16:                                             ; preds = %bb13, %bb14, %cleanup.body
  %29 = load i8, ptr %_22, align 1, !dbg !1308, !range !1309, !noundef !23
  %30 = trunc i8 %29 to i1, !dbg !1308
  br i1 %30, label %bb15, label %bb12, !dbg !1308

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
  br label %bb16

bb2:                                              ; preds = %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E.exit"
  store ptr %_4.i, ptr %dst, align 8, !dbg !1301
  store i8 1, ptr %_21, align 1, !dbg !1310
  %count = invoke i64 @_ZN4core4hint9black_box17hf661583ea5dd2429E(i64 8)
          to label %bb3 unwind label %cleanup1, !dbg !1311

bb14:                                             ; preds = %cleanup1
  %36 = load i8, ptr %_21, align 1, !dbg !1312, !range !1309, !noundef !23
  %37 = trunc i8 %36 to i1, !dbg !1312
  br i1 %37, label %bb13, label %bb16, !dbg !1312

cleanup1:                                         ; preds = %bb10, %bb9, %bb8, %bb7, %bb2
  %38 = landingpad { ptr, i32 }
          cleanup
  %39 = extractvalue { ptr, i32 } %38, 0
  %40 = extractvalue { ptr, i32 } %38, 1
  %41 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 0
  store ptr %39, ptr %41, align 8
  %42 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1
  store i32 %40, ptr %42, align 8
  br label %bb14

bb3:                                              ; preds = %bb2
  store i64 %count, ptr %count.dbg.spill, align 8, !dbg !1311
  call void @llvm.dbg.declare(metadata ptr %count.dbg.spill, metadata !1282, metadata !DIExpression()), !dbg !1313
  %_23 = load ptr, ptr %dst, align 8, !dbg !1314, !noundef !23
  store ptr %_23, ptr %self.dbg.spill.i3, align 8
  %43 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i3, i32 0, i32 1
  store i64 8, ptr %43, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i3, metadata !1315, metadata !DIExpression()), !dbg !1327
  br label %bb4, !dbg !1329

bb4:                                              ; preds = %bb3
  store ptr %_23, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !1330, metadata !DIExpression()), !dbg !1337
  br label %bb5, !dbg !1339

bb5:                                              ; preds = %bb4
  %_24 = load ptr, ptr %src, align 8, !dbg !1340, !noundef !23
  store ptr %_24, ptr %self.dbg.spill.i4, align 8
  %44 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i4, i32 0, i32 1
  store i64 8, ptr %44, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i4, metadata !1341, metadata !DIExpression()), !dbg !1350
  br label %bb6, !dbg !1352

bb6:                                              ; preds = %bb5
  store ptr %_24, ptr %self.dbg.spill.i2, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i2, metadata !1353, metadata !DIExpression()), !dbg !1362
  br label %bb7, !dbg !1364

bb7:                                              ; preds = %bb6
  %_7 = invoke ptr @memmove(ptr %_23, ptr %_24, i64 %count)
          to label %bb8 unwind label %cleanup1, !dbg !1365

bb8:                                              ; preds = %bb7
  %_6 = invoke ptr @_ZN4core4hint9black_box17hfd45aa35f2d40a22E(ptr %_7)
          to label %bb9 unwind label %cleanup1, !dbg !1366

bb9:                                              ; preds = %bb8
  store i8 0, ptr %_22, align 1, !dbg !1367
  %_18 = load ptr, ptr %src, align 8, !dbg !1367, !nonnull !23, !align !1368, !noundef !23
  invoke void @_ZN4core3mem4drop17h0728033d90d51e3eE(ptr align 1 %_18)
          to label %bb10 unwind label %cleanup1, !dbg !1369

bb10:                                             ; preds = %bb9
  store i8 0, ptr %_21, align 1, !dbg !1370
  %_20 = load ptr, ptr %dst, align 8, !dbg !1370, !nonnull !23, !align !1368, !noundef !23
  invoke void @_ZN4core3mem4drop17h0728033d90d51e3eE(ptr align 1 %_20)
          to label %bb11 unwind label %cleanup1, !dbg !1371

bb11:                                             ; preds = %bb10
  store i8 0, ptr %_21, align 1, !dbg !1312
  store i8 0, ptr %_22, align 1, !dbg !1308
  ret void, !dbg !1372

bb13:                                             ; preds = %bb14
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %dst) #13
          to label %bb16 unwind label %terminate, !dbg !1312

terminate:                                        ; preds = %bb15, %bb13
  %45 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %46 = extractvalue { ptr, i32 } %45, 0
  %47 = extractvalue { ptr, i32 } %45, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #14, !dbg !1373
  unreachable, !dbg !1373

bb12:                                             ; preds = %bb15, %bb16
  %48 = load ptr, ptr %4, align 8, !dbg !1373, !noundef !23
  %49 = getelementptr inbounds { ptr, i32 }, ptr %4, i32 0, i32 1, !dbg !1373
  %50 = load i32, ptr %49, align 8, !dbg !1373, !noundef !23
  %51 = insertvalue { ptr, i32 } poison, ptr %48, 0, !dbg !1373
  %52 = insertvalue { ptr, i32 } %51, i32 %50, 1, !dbg !1373
  resume { ptr, i32 } %52, !dbg !1373

bb15:                                             ; preds = %bb16
  invoke void @"_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E"(ptr align 8 %src) #13
          to label %bb12 unwind label %terminate, !dbg !1308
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
declare ptr @memmove(ptr, ptr, i64) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #12 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17ha037724cd3e2af56E(ptr @_ZN37b51_memmove_dynamic_extent_may_effect4main17hdd3a984d43b95823E, i64 %3, ptr %1, i8 0)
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !109, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/4l8j0o1xlydso8zj", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h4780855de2fb96c8E", scope: !112, file: !111, line: 131, type: !114, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !120, retainedNodes: !116)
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
!124 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h3dd3f1b590fe20ceE", scope: !126, file: !125, line: 292, type: !127, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !129)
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
!137 = !{i32 337467}
!138 = !DILocation(line: 141, column: 2, scope: !110)
!139 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17ha037724cd3e2af56E", scope: !16, file: !140, line: 159, type: !141, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !146)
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
!162 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf74004fa286f4f18E", scope: !15, file: !140, line: 166, type: !163, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !130, retainedNodes: !167)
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
!173 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hac71e83aa2469655E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !188, retainedNodes: !189)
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
!188 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hac71e83aa2469655E", scope: !175, file: !174, line: 1888, type: !186, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!189 = !{!172}
!190 = !DILocation(line: 1888, column: 19, scope: !173, inlinedAt: !191)
!191 = !DILocation(line: 166, column: 92, scope: !162)
!192 = !DILocalVariable(name: "self", scope: !193, file: !194, line: 593, type: !200, align: 8)
!193 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h0e11637bdd2f40acE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !198, retainedNodes: !199)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!195 = !DISubroutineType(types: !196)
!196 = !{!165, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h0e11637bdd2f40acE", scope: !179, file: !194, line: 593, type: !195, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!199 = !{!192}
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !179, size: 64, align: 64, dwarfAddressSpace: 0)
!201 = !DILocation(line: 593, column: 19, scope: !193, inlinedAt: !202)
!202 = !DILocation(line: 1889, column: 16, scope: !173, inlinedAt: !191)
!203 = !DILocation(line: 594, column: 9, scope: !193, inlinedAt: !202)
!204 = !DILocation(line: 166, column: 100, scope: !162)
!205 = distinct !DISubprogram(name: "drop<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3mem4drop17h0728033d90d51e3eE", scope: !207, file: !206, line: 987, type: !208, scopeLine: 987, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !214)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "649b5410b75659e664abe347c740dcc3")
!207 = !DINamespace(name: "mem", scope: !35)
!208 = !DISubroutineType(types: !209)
!209 = !{null, !210}
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!211 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 64, align: 8, elements: !212)
!212 = !{!213}
!213 = !DISubrange(count: 8, lowerBound: 0)
!214 = !{!215}
!215 = !DILocalVariable(name: "_x", arg: 1, scope: !205, file: !206, line: 987, type: !210)
!216 = !{!217}
!217 = !DITemplateTypeParameter(name: "T", type: !210)
!218 = !DILocation(line: 987, column: 16, scope: !205)
!219 = !DILocation(line: 987, column: 24, scope: !205)
!220 = !DILocation(line: 987, column: 25, scope: !205)
!221 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd99f91202d87912bE", scope: !223, file: !222, line: 250, type: !226, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !229)
!222 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!223 = !DINamespace(name: "FnOnce", scope: !224)
!224 = !DINamespace(name: "function", scope: !225)
!225 = !DINamespace(name: "ops", scope: !35)
!226 = !DISubroutineType(types: !227)
!227 = !{!165, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!229 = !{!230, !231}
!230 = !DILocalVariable(arg: 1, scope: !221, file: !222, line: 250, type: !228)
!231 = !DILocalVariable(arg: 2, scope: !221, file: !222, line: 250, type: !7)
!232 = !{!233, !234}
!233 = !DITemplateTypeParameter(name: "Self", type: !14)
!234 = !DITemplateTypeParameter(name: "Args", type: !7)
!235 = !DILocation(line: 250, column: 5, scope: !221)
!236 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h3736aa30cf89aeefE", scope: !223, file: !222, line: 250, type: !237, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !232, retainedNodes: !239)
!237 = !DISubroutineType(types: !238)
!238 = !{!165, !14}
!239 = !{!240, !241}
!240 = !DILocalVariable(arg: 1, scope: !236, file: !222, line: 250, type: !14)
!241 = !DILocalVariable(arg: 2, scope: !236, file: !222, line: 250, type: !7)
!242 = !DILocation(line: 250, column: 5, scope: !236)
!243 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h52ca8edcb928fa7dE", scope: !223, file: !222, line: 250, type: !114, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !247, retainedNodes: !244)
!244 = !{!245, !246}
!245 = !DILocalVariable(arg: 1, scope: !243, file: !222, line: 250, type: !20)
!246 = !DILocalVariable(arg: 2, scope: !243, file: !222, line: 250, type: !7)
!247 = !{!248, !234}
!248 = !DITemplateTypeParameter(name: "Self", type: !20)
!249 = !DILocation(line: 250, column: 5, scope: !243)
!250 = distinct !DISubprogram(name: "drop_in_place<alloc::boxed::Box<[u8; 8], alloc::alloc::Global>>", linkageName: "_ZN4core3ptr69drop_in_place$LT$alloc..boxed..Box$LT$$u5b$u8$u3b$$u20$8$u5d$$GT$$GT$17ha1b6a19c37483751E", scope: !42, file: !251, line: 497, type: !252, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !216, retainedNodes: !255)
!251 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!255 = !{!256}
!256 = !DILocalVariable(arg: 1, scope: !250, file: !251, line: 497, type: !254)
!257 = !DILocation(line: 497, column: 1, scope: !250)
!258 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h80a4bd775f920b62E", scope: !42, file: !251, line: 497, type: !259, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !263, retainedNodes: !261)
!259 = !DISubroutineType(types: !260)
!260 = !{null, !228}
!261 = !{!262}
!262 = !DILocalVariable(arg: 1, scope: !258, file: !251, line: 497, type: !228)
!263 = !{!264}
!264 = !DITemplateTypeParameter(name: "T", type: !14)
!265 = !DILocation(line: 497, column: 1, scope: !258)
!266 = distinct !DISubprogram(name: "black_box<usize>", linkageName: "_ZN4core4hint9black_box17hf661583ea5dd2429E", scope: !126, file: !125, line: 292, type: !267, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !271, retainedNodes: !269)
!267 = !DISubroutineType(types: !268)
!268 = !{!9, !9}
!269 = !{!270}
!270 = !DILocalVariable(name: "dummy", arg: 1, scope: !266, file: !125, line: 292, type: !9)
!271 = !{!272}
!272 = !DITemplateTypeParameter(name: "T", type: !9)
!273 = !DILocation(line: 292, column: 27, scope: !266)
!274 = !DILocation(line: 293, column: 5, scope: !266)
!275 = !DILocation(line: 294, column: 2, scope: !266)
!276 = distinct !DISubprogram(name: "black_box<*mut core::ffi::c_void>", linkageName: "_ZN4core4hint9black_box17hfd45aa35f2d40a22E", scope: !126, file: !125, line: 292, type: !277, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !282, retainedNodes: !280)
!277 = !DISubroutineType(types: !278)
!278 = !{!279, !279}
!279 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!280 = !{!281}
!281 = !DILocalVariable(name: "dummy", arg: 1, scope: !276, file: !125, line: 292, type: !279)
!282 = !{!283}
!283 = !DITemplateTypeParameter(name: "T", type: !279)
!284 = !DILocation(line: 292, column: 27, scope: !276)
!285 = !DILocation(line: 293, column: 5, scope: !276)
!286 = !DILocation(line: 294, column: 2, scope: !276)
!287 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17hc484734e3850c233E", scope: !288, file: !174, line: 2252, type: !289, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !291)
!288 = !DINamespace(name: "{impl#53}", scope: !176)
!289 = !DISubroutineType(types: !290)
!290 = !{!175, !7}
!291 = !{!292, !293}
!292 = !DILocalVariable(name: "self", scope: !287, file: !174, line: 2252, type: !7, align: 1)
!293 = !DILocalVariable(arg: 1, scope: !287, file: !174, line: 2252, type: !7)
!294 = !DILocation(line: 2252, column: 15, scope: !287)
!295 = !DILocation(line: 2254, column: 6, scope: !287)
!296 = distinct !DISubprogram(name: "exchange_malloc", linkageName: "_ZN5alloc5alloc15exchange_malloc17h41fc3ea28df164c2E", scope: !298, file: !297, line: 328, type: !300, scopeLine: 328, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !303)
!297 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!298 = !DINamespace(name: "alloc", scope: !299)
!299 = !DINamespace(name: "alloc", scope: null)
!300 = !DISubroutineType(types: !301)
!301 = !{!302, !9, !9}
!302 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!303 = !{!304, !305, !306, !317}
!304 = !DILocalVariable(name: "size", arg: 1, scope: !296, file: !297, line: 328, type: !9)
!305 = !DILocalVariable(name: "align", arg: 2, scope: !296, file: !297, line: 328, type: !9)
!306 = !DILocalVariable(name: "layout", scope: !307, file: !297, line: 329, type: !308, align: 8)
!307 = distinct !DILexicalBlock(scope: !296, file: !297, line: 329, column: 5)
!308 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !309, file: !2, size: 128, align: 64, elements: !311, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!309 = !DINamespace(name: "layout", scope: !310)
!310 = !DINamespace(name: "alloc", scope: !35)
!311 = !{!312, !313}
!312 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !308, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !308, file: !2, baseType: !314, size: 64, align: 64)
!314 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !315, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!315 = !{!316}
!316 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !314, file: !2, baseType: !40, size: 64, align: 64)
!317 = !DILocalVariable(name: "ptr", scope: !318, file: !297, line: 331, type: !319, align: 8)
!318 = distinct !DILexicalBlock(scope: !307, file: !297, line: 331, column: 9)
!319 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8]>", scope: !320, file: !2, size: 128, align: 64, elements: !321, templateParams: !328, identifier: "ea95251820f559e0bdd42ec243da4f79")
!320 = !DINamespace(name: "non_null", scope: !42)
!321 = !{!322}
!322 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !319, file: !2, baseType: !323, size: 128, align: 64)
!323 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*const [u8]", file: !2, size: 128, align: 64, elements: !324, templateParams: !23, identifier: "a329dffc2f36de2e98a77091932cf429")
!324 = !{!325, !327}
!325 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !323, file: !2, baseType: !326, size: 64, align: 64)
!326 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !323, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!328 = !{!329}
!329 = !DITemplateTypeParameter(name: "T", type: !36)
!330 = !DILocation(line: 240, column: 17, scope: !331, inlinedAt: !358)
!331 = distinct !DISubprogram(name: "allocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$8allocate17h3135f574b0db5a92E", scope: !332, file: !297, line: 240, type: !333, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !355)
!332 = !DINamespace(name: "{impl#1}", scope: !298)
!333 = !DISubroutineType(types: !334)
!334 = !{!335, !353, !308}
!335 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError>", scope: !336, file: !2, size: 128, align: 64, elements: !337, templateParams: !23, identifier: "470de7d6de9fbee3663d1e141671a6e")
!336 = !DINamespace(name: "result", scope: !35)
!337 = !{!338}
!338 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !335, file: !2, size: 128, align: 64, elements: !339, templateParams: !23, identifier: "51aed2fc79160140893dd6b7deb9b642", discriminator: !352)
!339 = !{!340, !348}
!340 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !338, file: !2, baseType: !341, size: 128, align: 64)
!341 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !335, file: !2, size: 128, align: 64, elements: !342, templateParams: !344, identifier: "5f970237e6f55a03c8a6d5e546051fe2")
!342 = !{!343}
!343 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !341, file: !2, baseType: !319, size: 128, align: 64)
!344 = !{!345, !346}
!345 = !DITemplateTypeParameter(name: "T", type: !319)
!346 = !DITemplateTypeParameter(name: "E", type: !347)
!347 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "AllocError", scope: !310, file: !2, align: 8, elements: !23, identifier: "4a206373d5ca551dd28e3255f57855ed")
!348 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !338, file: !2, baseType: !349, size: 128, align: 64, extraData: i128 0)
!349 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !335, file: !2, size: 128, align: 64, elements: !350, templateParams: !344, identifier: "1daada0c240980d7c5e9605bf575cfcd")
!350 = !{!351}
!351 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !349, file: !2, baseType: !347, align: 8)
!352 = !DIDerivedType(tag: DW_TAG_member, scope: !335, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::alloc::Global", baseType: !354, size: 64, align: 64, dwarfAddressSpace: 0)
!354 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !298, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!355 = !{!356, !357}
!356 = !DILocalVariable(name: "self", scope: !331, file: !297, line: 240, type: !353, align: 8)
!357 = !DILocalVariable(name: "layout", arg: 2, scope: !331, file: !297, line: 240, type: !308)
!358 = !DILocation(line: 330, column: 18, scope: !307)
!359 = !DILocation(line: 328, column: 27, scope: !296)
!360 = !DILocalVariable(name: "size", arg: 1, scope: !361, file: !362, line: 118, type: !9)
!361 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hdf96982efb804970E", scope: !308, file: !362, line: 118, type: !363, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !365, retainedNodes: !366)
!362 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!363 = !DISubroutineType(types: !364)
!364 = !{!308, !9, !9}
!365 = !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hdf96982efb804970E", scope: !308, file: !362, line: 118, type: !363, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!366 = !{!360, !367}
!367 = !DILocalVariable(name: "align", arg: 2, scope: !361, file: !362, line: 118, type: !9)
!368 = !DILocation(line: 118, column: 51, scope: !361, inlinedAt: !369)
!369 = !DILocation(line: 329, column: 27, scope: !296)
!370 = !DILocation(line: 328, column: 40, scope: !296)
!371 = !DILocation(line: 118, column: 64, scope: !361, inlinedAt: !369)
!372 = !DILocalVariable(name: "align", arg: 1, scope: !373, file: !374, line: 77, type: !9)
!373 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h68ade01cd646838aE", scope: !314, file: !374, line: 77, type: !375, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !377, retainedNodes: !378)
!374 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!375 = !DISubroutineType(types: !376)
!376 = !{!314, !9}
!377 = !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h68ade01cd646838aE", scope: !314, file: !374, line: 77, type: !375, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!378 = !{!372}
!379 = !DILocation(line: 77, column: 39, scope: !373, inlinedAt: !380)
!380 = !DILocation(line: 120, column: 40, scope: !361, inlinedAt: !369)
!381 = !DILocalVariable(name: "align", arg: 1, scope: !382, file: !374, line: 80, type: !9)
!382 = !DILexicalBlockFile(scope: !383, file: !374, discriminator: 0)
!383 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !385, file: !384, line: 2507, type: !387, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !389)
!384 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/intrinsics.rs", directory: "", checksumkind: CSK_MD5, checksum: "7539ce1ad5cc4da50c7ebea7f944cff0")
!385 = !DINamespace(name: "new_unchecked", scope: !386)
!386 = !DINamespace(name: "{impl#0}", scope: !41)
!387 = !DISubroutineType(types: !388)
!388 = !{null, !9}
!389 = !{!381}
!390 = !DILocation(line: 80, column: 13, scope: !382, inlinedAt: !391)
!391 = !DILocation(line: 2519, column: 13, scope: !392, inlinedAt: !380)
!392 = !DILexicalBlockFile(scope: !373, file: !384, discriminator: 0)
!393 = !DILocalVariable(name: "self", arg: 1, scope: !394, file: !395, line: 1267, type: !9)
!394 = !DILexicalBlockFile(scope: !396, file: !395, discriminator: 0)
!395 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "485b7f1260dde1d93a4b675baf0b06e5")
!396 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !398, file: !397, line: 2169, type: !400, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !403)
!397 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/num/uint_macros.rs", directory: "", checksumkind: CSK_MD5, checksum: "9f9a8c2611080e433b531f707b01187e")
!398 = !DINamespace(name: "{impl#11}", scope: !399)
!399 = !DINamespace(name: "num", scope: !35)
!400 = !DISubroutineType(types: !401)
!401 = !{!402, !9}
!402 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!403 = !{!393}
!404 = !DILocation(line: 1267, column: 5, scope: !394, inlinedAt: !405)
!405 = !DILocation(line: 82, column: 41, scope: !382, inlinedAt: !391)
!406 = !DILocalVariable(name: "self", arg: 1, scope: !407, file: !395, line: 1267, type: !9)
!407 = !DILexicalBlockFile(scope: !408, file: !395, discriminator: 0)
!408 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !398, file: !397, line: 106, type: !409, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !412)
!409 = !DISubroutineType(types: !410)
!410 = !{!411, !9}
!411 = !DIBasicType(name: "u32", size: 32, encoding: DW_ATE_unsigned)
!412 = !{!406}
!413 = !DILocation(line: 1267, column: 5, scope: !407, inlinedAt: !414)
!414 = !DILocation(line: 2170, column: 18, scope: !396, inlinedAt: !405)
!415 = !DILocation(line: 329, column: 9, scope: !307)
!416 = !DILocation(line: 240, column: 24, scope: !331, inlinedAt: !358)
!417 = !DILocalVariable(name: "self", arg: 1, scope: !418, file: !419, line: 325, type: !420)
!418 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !425, retainedNodes: !426)
!419 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!420 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !320, file: !2, size: 64, align: 64, elements: !421, templateParams: !328, identifier: "90e58bc23055dca9c3925004006e86")
!421 = !{!422}
!422 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !420, file: !2, baseType: !145, size: 64, align: 64)
!423 = !DISubroutineType(types: !424)
!424 = !{!302, !420}
!425 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!426 = !{!417}
!427 = !DILocation(line: 325, column: 25, scope: !418, inlinedAt: !428)
!428 = !DILocation(line: 582, column: 32, scope: !429, inlinedAt: !435)
!429 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h57153c451a6d5cb3E", scope: !319, file: !419, line: 581, type: !430, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !432, retainedNodes: !433)
!430 = !DISubroutineType(types: !431)
!431 = !{!302, !319}
!432 = !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$10as_mut_ptr17h57153c451a6d5cb3E", scope: !319, file: !419, line: 581, type: !430, scopeLine: 581, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!433 = !{!434}
!434 = !DILocalVariable(name: "self", arg: 1, scope: !429, file: !419, line: 581, type: !319)
!435 = !DILocation(line: 331, column: 24, scope: !318)
!436 = !DILocation(line: 120, column: 18, scope: !361, inlinedAt: !369)
!437 = !DILocation(line: 241, column: 9, scope: !331, inlinedAt: !358)
!438 = !{i64 1, i64 -9223372036854775807}
!439 = !DILocation(line: 330, column: 11, scope: !307)
!440 = !DILocation(line: 330, column: 5, scope: !307)
!441 = !DILocation(line: 331, column: 12, scope: !307)
!442 = !DILocation(line: 331, column: 12, scope: !318)
!443 = !DILocation(line: 581, column: 29, scope: !429, inlinedAt: !435)
!444 = !DILocalVariable(name: "self", arg: 1, scope: !445, file: !419, line: 561, type: !319)
!445 = distinct !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h6040a8fc414502a2E", scope: !319, file: !419, line: 561, type: !446, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !448, retainedNodes: !449)
!446 = !DISubroutineType(types: !447)
!447 = !{!420, !319}
!448 = !DISubprogram(name: "as_non_null_ptr<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$15as_non_null_ptr17h6040a8fc414502a2E", scope: !319, file: !419, line: 561, type: !446, scopeLine: 561, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!449 = !{!444}
!450 = !DILocation(line: 561, column: 34, scope: !445, inlinedAt: !451)
!451 = !DILocation(line: 582, column: 14, scope: !429, inlinedAt: !435)
!452 = !DILocalVariable(name: "self", arg: 1, scope: !453, file: !419, line: 325, type: !319)
!453 = distinct !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2d5351b1fdf40cdfE", scope: !319, file: !419, line: 325, type: !454, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !460, retainedNodes: !461)
!454 = !DISubroutineType(types: !455)
!455 = !{!456, !319}
!456 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [u8]", file: !2, size: 128, align: 64, elements: !457, templateParams: !23, identifier: "bd558e033735f213c244d7572860f8f0")
!457 = !{!458, !459}
!458 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !456, file: !2, baseType: !326, size: 64, align: 64)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !456, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!460 = !DISubprogram(name: "as_ptr<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h2d5351b1fdf40cdfE", scope: !319, file: !419, line: 325, type: !454, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!461 = !{!452}
!462 = !DILocation(line: 325, column: 25, scope: !453, inlinedAt: !463)
!463 = !DILocation(line: 563, column: 46, scope: !445, inlinedAt: !451)
!464 = !DILocation(line: 326, column: 9, scope: !453, inlinedAt: !463)
!465 = !DILocalVariable(name: "self", arg: 1, scope: !466, file: !467, line: 2015, type: !456)
!466 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core3ptr7mut_ptr41_$LT$impl$u20$$BP$mut$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h94fb28481a2b027fE", scope: !468, file: !467, line: 2015, type: !470, scopeLine: 2015, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !472)
!467 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!468 = !DINamespace(name: "{impl#1}", scope: !469)
!469 = !DINamespace(name: "mut_ptr", scope: !42)
!470 = !DISubroutineType(types: !471)
!471 = !{!302, !456}
!472 = !{!465}
!473 = !DILocation(line: 2015, column: 29, scope: !466, inlinedAt: !474)
!474 = !DILocation(line: 563, column: 55, scope: !445, inlinedAt: !451)
!475 = !DILocation(line: 2016, column: 9, scope: !466, inlinedAt: !474)
!476 = !DILocalVariable(name: "ptr", arg: 1, scope: !477, file: !419, line: 197, type: !302)
!477 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !480, retainedNodes: !481)
!478 = !DISubroutineType(types: !479)
!479 = !{!420, !302}
!480 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!481 = !{!476}
!482 = !DILocation(line: 197, column: 39, scope: !477, inlinedAt: !483)
!483 = !DILocation(line: 563, column: 18, scope: !445, inlinedAt: !451)
!484 = !DILocalVariable(name: "ptr", arg: 1, scope: !485, file: !419, line: 200, type: !302)
!485 = !DILexicalBlockFile(scope: !486, file: !419, discriminator: 0)
!486 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !487, file: !384, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !491)
!487 = !DINamespace(name: "new_unchecked", scope: !488)
!488 = !DINamespace(name: "{impl#3}", scope: !320)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !302}
!491 = !{!484}
!492 = !DILocation(line: 200, column: 13, scope: !485, inlinedAt: !493)
!493 = !DILocation(line: 2519, column: 13, scope: !494, inlinedAt: !483)
!494 = !DILexicalBlockFile(scope: !477, file: !384, discriminator: 0)
!495 = !DILocalVariable(name: "self", arg: 1, scope: !496, file: !467, line: 34, type: !302)
!496 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !500)
!497 = !DINamespace(name: "{impl#0}", scope: !469)
!498 = !DISubroutineType(types: !499)
!499 = !{!402, !302}
!500 = !{!495}
!501 = !DILocation(line: 34, column: 26, scope: !496, inlinedAt: !502)
!502 = !DILocation(line: 200, column: 138, scope: !485, inlinedAt: !493)
!503 = !DILocation(line: 201, column: 13, scope: !477, inlinedAt: !483)
!504 = !DILocation(line: 326, column: 9, scope: !418, inlinedAt: !428)
!505 = !DILocation(line: 334, column: 2, scope: !296)
!506 = !DILocation(line: 332, column: 19, scope: !307)
!507 = distinct !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h37e9247d7d248dc9E", scope: !354, file: !297, line: 176, type: !508, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !510, retainedNodes: !511)
!508 = !DISubroutineType(types: !509)
!509 = !{!335, !353, !308, !402}
!510 = !DISubprogram(name: "alloc_impl", linkageName: "_ZN5alloc5alloc6Global10alloc_impl17h37e9247d7d248dc9E", scope: !354, file: !297, line: 176, type: !508, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!511 = !{!512, !513, !514, !515, !517, !519, !521, !541}
!512 = !DILocalVariable(name: "self", arg: 1, scope: !507, file: !297, line: 176, type: !353)
!513 = !DILocalVariable(name: "layout", arg: 2, scope: !507, file: !297, line: 176, type: !308)
!514 = !DILocalVariable(name: "zeroed", arg: 3, scope: !507, file: !297, line: 176, type: !402)
!515 = !DILocalVariable(name: "size", scope: !516, file: !297, line: 180, type: !9, align: 8)
!516 = distinct !DILexicalBlock(scope: !507, file: !297, line: 180, column: 13)
!517 = !DILocalVariable(name: "raw_ptr", scope: !518, file: !297, line: 181, type: !302, align: 8)
!518 = distinct !DILexicalBlock(scope: !516, file: !297, line: 181, column: 17)
!519 = !DILocalVariable(name: "ptr", scope: !520, file: !297, line: 182, type: !420, align: 8)
!520 = distinct !DILexicalBlock(scope: !518, file: !297, line: 182, column: 17)
!521 = !DILocalVariable(name: "residual", scope: !522, file: !297, line: 182, type: !523, align: 1)
!522 = distinct !DILexicalBlock(scope: !518, file: !297, line: 182, column: 66)
!523 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::convert::Infallible, core::alloc::AllocError>", scope: !336, file: !2, align: 8, elements: !524, templateParams: !23, identifier: "6483f73126044c05cc97441547ea288c")
!524 = !{!525}
!525 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !523, file: !2, align: 8, elements: !526, templateParams: !23, identifier: "eb2dad56da4c22ca433e9470ac3e399")
!526 = !{!527, !537}
!527 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !525, file: !2, baseType: !528, align: 8)
!528 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !523, file: !2, align: 8, elements: !529, templateParams: !535, identifier: "8aa4f10c78b59ee8dd356b443ef0272e")
!529 = !{!530}
!530 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !528, file: !2, baseType: !531, align: 8)
!531 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Infallible", scope: !532, file: !2, align: 8, elements: !533, templateParams: !23, identifier: "4b5e73032079eca1a92db1fdb16a024")
!532 = !DINamespace(name: "convert", scope: !35)
!533 = !{!534}
!534 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !531, file: !2, align: 8, elements: !23, identifier: "61f793cc911023eb491abdce4f35d471")
!535 = !{!536, !346}
!536 = !DITemplateTypeParameter(name: "T", type: !531)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !525, file: !2, baseType: !538, align: 8)
!538 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !523, file: !2, align: 8, elements: !539, templateParams: !535, identifier: "2d78e01b790a412d9e5db3ec421de039")
!539 = !{!540}
!540 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !538, file: !2, baseType: !347, align: 8)
!541 = !DILocalVariable(name: "val", scope: !542, file: !297, line: 182, type: !420, align: 8)
!542 = distinct !DILexicalBlock(scope: !518, file: !297, line: 182, column: 27)
!543 = !DILocation(line: 182, column: 66, scope: !522)
!544 = !DILocation(line: 517, column: 57, scope: !545, inlinedAt: !552)
!545 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h4fa04cb22aed8c6fE", scope: !319, file: !419, line: 517, type: !546, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !548, retainedNodes: !549)
!546 = !DISubroutineType(types: !547)
!547 = !{!319, !420, !9}
!548 = !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h4fa04cb22aed8c6fE", scope: !319, file: !419, line: 517, type: !546, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!549 = !{!550, !551}
!550 = !DILocalVariable(name: "data", arg: 1, scope: !545, file: !419, line: 517, type: !420)
!551 = !DILocalVariable(name: "len", scope: !545, file: !419, line: 517, type: !9, align: 8)
!552 = !DILocation(line: 178, column: 21, scope: !507)
!553 = !DILocation(line: 773, column: 56, scope: !554, inlinedAt: !560)
!554 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h669f161ffd697965E", scope: !42, file: !251, line: 773, type: !555, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !557)
!555 = !DISubroutineType(types: !556)
!556 = !{!456, !302, !9}
!557 = !{!558, !559}
!558 = !DILocalVariable(name: "data", arg: 1, scope: !554, file: !251, line: 773, type: !302)
!559 = !DILocalVariable(name: "len", scope: !554, file: !251, line: 773, type: !9, align: 8)
!560 = !DILocation(line: 519, column: 38, scope: !545, inlinedAt: !552)
!561 = !DILocation(line: 130, column: 5, scope: !562, inlinedAt: !571)
!562 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h979a2d2d7e770547E", scope: !564, file: !563, line: 128, type: !565, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !568)
!563 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!564 = !DINamespace(name: "metadata", scope: !42)
!565 = !DISubroutineType(types: !566)
!566 = !{!456, !567, !9}
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!568 = !{!569, !570}
!569 = !DILocalVariable(name: "data_address", arg: 1, scope: !562, file: !563, line: 129, type: !567)
!570 = !DILocalVariable(name: "metadata", scope: !562, file: !563, line: 130, type: !9, align: 8)
!571 = !DILocation(line: 774, column: 5, scope: !554, inlinedAt: !560)
!572 = !DILocation(line: 1536, column: 32, scope: !573, inlinedAt: !578)
!573 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17ha4f55851df35f5fcE", scope: !42, file: !251, line: 1536, type: !574, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !576)
!574 = !DISubroutineType(types: !575)
!575 = !{!36, !145}
!576 = !{!577}
!577 = !DILocalVariable(name: "src", scope: !573, file: !251, line: 1536, type: !145, align: 8)
!578 = !DILocation(line: 96, column: 9, scope: !579, inlinedAt: !584)
!579 = distinct !DISubprogram(name: "alloc", linkageName: "_ZN5alloc5alloc5alloc17h0fa98b4052e312ceE", scope: !298, file: !297, line: 92, type: !580, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !582)
!580 = !DISubroutineType(types: !581)
!581 = !{!302, !308}
!582 = !{!583}
!583 = !DILocalVariable(name: "layout", scope: !579, file: !297, line: 92, type: !308, align: 8)
!584 = !DILocation(line: 181, column: 73, scope: !516)
!585 = !DILocalVariable(name: "err", scope: !586, file: !587, line: 1207, type: !347, align: 1)
!586 = distinct !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hea3e935a444352ecE", scope: !588, file: !587, line: 1207, type: !602, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !612, declaration: !618, retainedNodes: !619)
!587 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/option.rs", directory: "", checksumkind: CSK_MD5, checksum: "e360d39c1fcd7b986ad585271cd47867")
!588 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Option<core::ptr::non_null::NonNull<u8>>", scope: !589, file: !2, size: 64, align: 64, elements: !590, templateParams: !23, identifier: "efa0cccd4852b06257c336f5346600bf")
!589 = !DINamespace(name: "option", scope: !35)
!590 = !{!591}
!591 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !588, file: !2, size: 64, align: 64, elements: !592, templateParams: !23, identifier: "254745ba4b2e3a70cd1666d9d81e3510", discriminator: !601)
!592 = !{!593, !597}
!593 = !DIDerivedType(tag: DW_TAG_member, name: "None", scope: !591, file: !2, baseType: !594, size: 64, align: 64, extraData: i128 0)
!594 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "None", scope: !588, file: !2, size: 64, align: 64, elements: !23, templateParams: !595, identifier: "153bcace1956b6211e8959704a624e41")
!595 = !{!596}
!596 = !DITemplateTypeParameter(name: "T", type: !420)
!597 = !DIDerivedType(tag: DW_TAG_member, name: "Some", scope: !591, file: !2, baseType: !598, size: 64, align: 64)
!598 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Some", scope: !588, file: !2, size: 64, align: 64, elements: !599, templateParams: !595, identifier: "7dd11dd161ed51293720a52a1a2243b")
!599 = !{!600}
!600 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !598, file: !2, baseType: !420, size: 64, align: 64)
!601 = !DIDerivedType(tag: DW_TAG_member, scope: !588, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!602 = !DISubroutineType(types: !603)
!603 = !{!604, !588, !347}
!604 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Result<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", scope: !336, file: !2, size: 64, align: 64, elements: !605, templateParams: !23, identifier: "ae4735918fc9bc935c2013fc5a42782a")
!605 = !{!606}
!606 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !604, file: !2, size: 64, align: 64, elements: !607, templateParams: !23, identifier: "cb2abf5162d6c3c2a2199a679e57ef44", discriminator: !617)
!607 = !{!608, !613}
!608 = !DIDerivedType(tag: DW_TAG_member, name: "Ok", scope: !606, file: !2, baseType: !609, size: 64, align: 64)
!609 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ok", scope: !604, file: !2, size: 64, align: 64, elements: !610, templateParams: !612, identifier: "16688262f6865a0167ebcfdabcbea8f8")
!610 = !{!611}
!611 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !609, file: !2, baseType: !420, size: 64, align: 64)
!612 = !{!596, !346}
!613 = !DIDerivedType(tag: DW_TAG_member, name: "Err", scope: !606, file: !2, baseType: !614, size: 64, align: 64, extraData: i128 0)
!614 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Err", scope: !604, file: !2, size: 64, align: 64, elements: !615, templateParams: !612, identifier: "8b0c006a701159c6ebc86ff402d6fa3b")
!615 = !{!616}
!616 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !614, file: !2, baseType: !347, align: 8)
!617 = !DIDerivedType(tag: DW_TAG_member, scope: !604, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!618 = !DISubprogram(name: "ok_or<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN4core6option15Option$LT$T$GT$5ok_or17hea3e935a444352ecE", scope: !588, file: !587, line: 1207, type: !602, scopeLine: 1207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !612)
!619 = !{!620, !585, !621}
!620 = !DILocalVariable(name: "self", arg: 1, scope: !586, file: !587, line: 1207, type: !588)
!621 = !DILocalVariable(name: "v", scope: !622, file: !587, line: 1209, type: !420, align: 8)
!622 = distinct !DILexicalBlock(scope: !586, file: !587, line: 1209, column: 13)
!623 = !DILocation(line: 1207, column: 27, scope: !586, inlinedAt: !624)
!624 = !DILocation(line: 182, column: 49, scope: !518)
!625 = !DILocalVariable(name: "e", scope: !626, file: !627, line: 1950, type: !347, align: 1)
!626 = distinct !DILexicalBlock(scope: !628, file: !627, line: 1950, column: 13)
!627 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/result.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc5a60bd854808f064598d4193434956")
!628 = distinct !DISubprogram(name: "branch<core::ptr::non_null::NonNull<u8>, core::alloc::AllocError>", linkageName: "_ZN79_$LT$core..result..Result$LT$T$C$E$GT$$u20$as$u20$core..ops..try_trait..Try$GT$6branch17h489d5c0d5d57b107E", scope: !629, file: !627, line: 1947, type: !630, scopeLine: 1947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !612, retainedNodes: !649)
!629 = !DINamespace(name: "{impl#26}", scope: !336)
!630 = !DISubroutineType(types: !631)
!631 = !{!632, !604}
!632 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ControlFlow<core::result::Result<core::convert::Infallible, core::alloc::AllocError>, core::ptr::non_null::NonNull<u8>>", scope: !633, file: !2, size: 64, align: 64, elements: !634, templateParams: !23, identifier: "2b1bc1f25ca4f7899b86e2e7039c4df9")
!633 = !DINamespace(name: "control_flow", scope: !225)
!634 = !{!635}
!635 = distinct !DICompositeType(tag: DW_TAG_variant_part, scope: !632, file: !2, size: 64, align: 64, elements: !636, templateParams: !23, identifier: "fd1316eb2883f5ae608cf6f1ac568676", discriminator: !648)
!636 = !{!637, !644}
!637 = !DIDerivedType(tag: DW_TAG_member, name: "Continue", scope: !635, file: !2, baseType: !638, size: 64, align: 64)
!638 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Continue", scope: !632, file: !2, size: 64, align: 64, elements: !639, templateParams: !641, identifier: "e7ebe7feacb8f42da794555eb78a7240")
!639 = !{!640}
!640 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !638, file: !2, baseType: !420, size: 64, align: 64)
!641 = !{!642, !643}
!642 = !DITemplateTypeParameter(name: "B", type: !523)
!643 = !DITemplateTypeParameter(name: "C", type: !420)
!644 = !DIDerivedType(tag: DW_TAG_member, name: "Break", scope: !635, file: !2, baseType: !645, size: 64, align: 64, extraData: i128 0)
!645 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Break", scope: !632, file: !2, size: 64, align: 64, elements: !646, templateParams: !641, identifier: "99f79ef63e652b8dfab744ac31b0a50d")
!646 = !{!647}
!647 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !645, file: !2, baseType: !523, align: 8)
!648 = !DIDerivedType(tag: DW_TAG_member, scope: !632, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagArtificial)
!649 = !{!650, !651, !625}
!650 = !DILocalVariable(name: "self", arg: 1, scope: !628, file: !627, line: 1947, type: !604)
!651 = !DILocalVariable(name: "v", scope: !652, file: !627, line: 1949, type: !420, align: 8)
!652 = distinct !DILexicalBlock(scope: !628, file: !627, line: 1949, column: 13)
!653 = !DILocation(line: 1950, column: 17, scope: !626, inlinedAt: !654)
!654 = !DILocation(line: 182, column: 27, scope: !518)
!655 = !DILocalVariable(name: "residual", scope: !656, file: !627, line: 1959, type: !523, align: 1)
!656 = distinct !DISubprogram(name: "from_residual<core::ptr::non_null::NonNull<[u8]>, core::alloc::AllocError, core::alloc::AllocError>", linkageName: "_ZN153_$LT$core..result..Result$LT$T$C$F$GT$$u20$as$u20$core..ops..try_trait..FromResidual$LT$core..result..Result$LT$core..convert..Infallible$C$E$GT$$GT$$GT$13from_residual17hb69ab1df912d8222E", scope: !657, file: !627, line: 1959, type: !658, scopeLine: 1959, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !675, retainedNodes: !672)
!657 = !DINamespace(name: "{impl#27}", scope: !336)
!658 = !DISubroutineType(types: !659)
!659 = !{!335, !523, !660}
!660 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::panic::location::Location", baseType: !661, size: 64, align: 64, dwarfAddressSpace: 0)
!661 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Location", scope: !662, file: !2, size: 192, align: 64, elements: !664, templateParams: !23, identifier: "f862a06a515bcb95b0a2474a4028877b")
!662 = !DINamespace(name: "location", scope: !663)
!663 = !DINamespace(name: "panic", scope: !35)
!664 = !{!665, !670, !671}
!665 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !661, file: !2, baseType: !666, size: 128, align: 64)
!666 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&str", file: !2, size: 128, align: 64, elements: !667, templateParams: !23, identifier: "857c99401054bcaa39f98e6e0c6d74b")
!667 = !{!668, !669}
!668 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !666, file: !2, baseType: !326, size: 64, align: 64)
!669 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !666, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!670 = !DIDerivedType(tag: DW_TAG_member, name: "line", scope: !661, file: !2, baseType: !411, size: 32, align: 32, offset: 128)
!671 = !DIDerivedType(tag: DW_TAG_member, name: "col", scope: !661, file: !2, baseType: !411, size: 32, align: 32, offset: 160)
!672 = !{!655, !673}
!673 = !DILocalVariable(name: "e", scope: !674, file: !627, line: 1961, type: !347, align: 1)
!674 = distinct !DILexicalBlock(scope: !656, file: !627, line: 1961, column: 13)
!675 = !{!345, !346, !676}
!676 = !DITemplateTypeParameter(name: "F", type: !347)
!677 = !DILocation(line: 1959, column: 22, scope: !656, inlinedAt: !678)
!678 = !DILocation(line: 182, column: 27, scope: !522)
!679 = !DILocation(line: 1961, column: 17, scope: !674, inlinedAt: !678)
!680 = !DILocalVariable(name: "t", scope: !681, file: !682, line: 725, type: !347, align: 1)
!681 = distinct !DISubprogram(name: "from<core::alloc::AllocError>", linkageName: "_ZN50_$LT$T$u20$as$u20$core..convert..From$LT$T$GT$$GT$4from17hf08a003113ea0501E", scope: !683, file: !682, line: 725, type: !684, scopeLine: 725, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !687, retainedNodes: !686)
!682 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/convert/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "531608a51cd1b9b3916a83566b62987f")
!683 = !DINamespace(name: "{impl#4}", scope: !532)
!684 = !DISubroutineType(types: !685)
!685 = !{null, !347}
!686 = !{!680}
!687 = !{!688}
!688 = !DITemplateTypeParameter(name: "T", type: !347)
!689 = !DILocation(line: 725, column: 13, scope: !681, inlinedAt: !690)
!690 = !DILocation(line: 1961, column: 27, scope: !674, inlinedAt: !678)
!691 = !DILocation(line: 176, column: 19, scope: !507)
!692 = !DILocation(line: 176, column: 26, scope: !507)
!693 = !DILocalVariable(name: "self", arg: 1, scope: !694, file: !362, line: 128, type: !700)
!694 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !698, retainedNodes: !699)
!695 = !DISubroutineType(types: !696)
!696 = !{!9, !697}
!697 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !308, size: 64, align: 64, dwarfAddressSpace: 0)
!698 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!699 = !{!693}
!700 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !308, size: 64, align: 64, dwarfAddressSpace: 0)
!701 = !DILocation(line: 128, column: 23, scope: !694, inlinedAt: !702)
!702 = !DILocation(line: 177, column: 22, scope: !507)
!703 = !DILocalVariable(name: "self", arg: 1, scope: !704, file: !362, line: 214, type: !700)
!704 = distinct !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h533639fd51da73a4E", scope: !308, file: !362, line: 214, type: !705, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !707, retainedNodes: !708)
!705 = !DISubroutineType(types: !706)
!706 = !{!420, !697}
!707 = !DISubprogram(name: "dangling", linkageName: "_ZN4core5alloc6layout6Layout8dangling17h533639fd51da73a4E", scope: !308, file: !362, line: 214, type: !705, scopeLine: 214, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!708 = !{!703}
!709 = !DILocation(line: 214, column: 27, scope: !704, inlinedAt: !710)
!710 = !DILocation(line: 178, column: 58, scope: !507)
!711 = !DILocalVariable(name: "self", arg: 1, scope: !712, file: !362, line: 139, type: !700)
!712 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ced0fc81754301aE", scope: !308, file: !362, line: 139, type: !695, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !713, retainedNodes: !714)
!713 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ced0fc81754301aE", scope: !308, file: !362, line: 139, type: !695, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!714 = !{!711}
!715 = !DILocation(line: 139, column: 24, scope: !712, inlinedAt: !716)
!716 = !DILocation(line: 216, column: 76, scope: !704, inlinedAt: !710)
!717 = !DILocation(line: 176, column: 42, scope: !507)
!718 = !DILocation(line: 517, column: 39, scope: !545, inlinedAt: !552)
!719 = !DILocalVariable(name: "self", arg: 1, scope: !720, file: !419, line: 325, type: !420)
!720 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !425, retainedNodes: !721)
!721 = !{!719}
!722 = !DILocation(line: 325, column: 25, scope: !720, inlinedAt: !723)
!723 = !DILocation(line: 519, column: 75, scope: !545, inlinedAt: !552)
!724 = !DILocation(line: 181, column: 21, scope: !518)
!725 = !DILocation(line: 1947, column: 15, scope: !628, inlinedAt: !654)
!726 = !DILocation(line: 1207, column: 21, scope: !586, inlinedAt: !624)
!727 = !DILocation(line: 129, column: 9, scope: !694, inlinedAt: !702)
!728 = !DILocation(line: 180, column: 13, scope: !516)
!729 = !DILocalVariable(name: "len", arg: 2, scope: !730, file: !419, line: 517, type: !9)
!730 = distinct !DISubprogram(name: "slice_from_raw_parts<u8>", linkageName: "_ZN4core3ptr8non_null26NonNull$LT$$u5b$T$u5d$$GT$20slice_from_raw_parts17h4fa04cb22aed8c6fE", scope: !319, file: !419, line: 517, type: !546, scopeLine: 517, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !548, retainedNodes: !731)
!731 = !{!732, !729}
!732 = !DILocalVariable(name: "data", arg: 1, scope: !730, file: !419, line: 517, type: !420)
!733 = !DILocation(line: 517, column: 57, scope: !730, inlinedAt: !734)
!734 = !DILocation(line: 183, column: 20, scope: !520)
!735 = !DILocalVariable(name: "len", arg: 2, scope: !736, file: !251, line: 773, type: !9)
!736 = distinct !DISubprogram(name: "slice_from_raw_parts_mut<u8>", linkageName: "_ZN4core3ptr24slice_from_raw_parts_mut17h669f161ffd697965E", scope: !42, file: !251, line: 773, type: !555, scopeLine: 773, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !737)
!737 = !{!738, !735}
!738 = !DILocalVariable(name: "data", arg: 1, scope: !736, file: !251, line: 773, type: !302)
!739 = !DILocation(line: 773, column: 56, scope: !736, inlinedAt: !740)
!740 = !DILocation(line: 519, column: 38, scope: !730, inlinedAt: !734)
!741 = !DILocalVariable(name: "metadata", arg: 2, scope: !742, file: !563, line: 130, type: !9)
!742 = distinct !DISubprogram(name: "from_raw_parts_mut<[u8]>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h979a2d2d7e770547E", scope: !564, file: !563, line: 128, type: !565, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !743)
!743 = !{!744, !741}
!744 = !DILocalVariable(name: "data_address", arg: 1, scope: !742, file: !563, line: 129, type: !567)
!745 = !DILocation(line: 130, column: 5, scope: !742, inlinedAt: !746)
!746 = !DILocation(line: 774, column: 5, scope: !736, inlinedAt: !740)
!747 = !DILocation(line: 177, column: 9, scope: !507)
!748 = !DILocation(line: 140, column: 9, scope: !712, inlinedAt: !716)
!749 = !DILocalVariable(name: "self", arg: 1, scope: !750, file: !374, line: 95, type: !314)
!750 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he0a12c0cc907b477E", scope: !314, file: !374, line: 95, type: !751, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !753, retainedNodes: !754)
!751 = !DISubroutineType(types: !752)
!752 = !{!9, !314}
!753 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he0a12c0cc907b477E", scope: !314, file: !374, line: 95, type: !751, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!754 = !{!749}
!755 = !DILocation(line: 95, column: 27, scope: !750, inlinedAt: !756)
!756 = !DILocation(line: 140, column: 20, scope: !712, inlinedAt: !716)
!757 = !DILocation(line: 96, column: 9, scope: !750, inlinedAt: !756)
!758 = !DILocalVariable(name: "addr", arg: 1, scope: !759, file: !251, line: 600, type: !9)
!759 = distinct !DISubprogram(name: "invalid_mut<u8>", linkageName: "_ZN4core3ptr11invalid_mut17hd9b62d93a6a69dedE", scope: !42, file: !251, line: 600, type: !760, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !762)
!760 = !DISubroutineType(types: !761)
!761 = !{!302, !9}
!762 = !{!758}
!763 = !DILocation(line: 600, column: 29, scope: !759, inlinedAt: !764)
!764 = !DILocation(line: 216, column: 41, scope: !704, inlinedAt: !710)
!765 = !DILocation(line: 606, column: 14, scope: !759, inlinedAt: !764)
!766 = !DILocalVariable(name: "ptr", arg: 1, scope: !767, file: !419, line: 197, type: !302)
!767 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !480, retainedNodes: !768)
!768 = !{!766}
!769 = !DILocation(line: 197, column: 39, scope: !767, inlinedAt: !770)
!770 = !DILocation(line: 216, column: 18, scope: !704, inlinedAt: !710)
!771 = !DILocalVariable(name: "ptr", arg: 1, scope: !772, file: !419, line: 200, type: !302)
!772 = !DILexicalBlockFile(scope: !773, file: !419, discriminator: 0)
!773 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !487, file: !384, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !774)
!774 = !{!771}
!775 = !DILocation(line: 200, column: 13, scope: !772, inlinedAt: !776)
!776 = !DILocation(line: 2519, column: 13, scope: !777, inlinedAt: !770)
!777 = !DILexicalBlockFile(scope: !767, file: !384, discriminator: 0)
!778 = !DILocalVariable(name: "self", arg: 1, scope: !779, file: !467, line: 34, type: !302)
!779 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !780)
!780 = !{!778}
!781 = !DILocation(line: 34, column: 26, scope: !779, inlinedAt: !782)
!782 = !DILocation(line: 200, column: 138, scope: !772, inlinedAt: !776)
!783 = !DILocation(line: 201, column: 13, scope: !767, inlinedAt: !770)
!784 = !DILocation(line: 326, column: 9, scope: !720, inlinedAt: !723)
!785 = !DILocation(line: 773, column: 42, scope: !554, inlinedAt: !560)
!786 = !DILocalVariable(name: "self", arg: 1, scope: !787, file: !467, line: 58, type: !302)
!787 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h669fca1328a65c6fE", scope: !497, file: !467, line: 58, type: !788, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !791, retainedNodes: !790)
!788 = !DISubroutineType(types: !789)
!789 = !{!567, !302}
!790 = !{!786}
!791 = !{!329, !792}
!792 = !DITemplateTypeParameter(name: "U", type: !7)
!793 = !DILocation(line: 58, column: 26, scope: !787, inlinedAt: !794)
!794 = !DILocation(line: 774, column: 29, scope: !554, inlinedAt: !560)
!795 = !DILocation(line: 59, column: 9, scope: !787, inlinedAt: !794)
!796 = !DILocation(line: 129, column: 5, scope: !562, inlinedAt: !571)
!797 = !DILocation(line: 135, column: 36, scope: !562, inlinedAt: !571)
!798 = !DILocation(line: 135, column: 14, scope: !562, inlinedAt: !571)
!799 = !DILocalVariable(name: "ptr", arg: 1, scope: !800, file: !419, line: 197, type: !456)
!800 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h12f35b13a32978f7E", scope: !319, file: !419, line: 197, type: !801, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !803, retainedNodes: !804)
!801 = !DISubroutineType(types: !802)
!802 = !{!319, !456}
!803 = !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h12f35b13a32978f7E", scope: !319, file: !419, line: 197, type: !801, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!804 = !{!799}
!805 = !DILocation(line: 197, column: 39, scope: !800, inlinedAt: !806)
!806 = !DILocation(line: 519, column: 18, scope: !545, inlinedAt: !552)
!807 = !DILocalVariable(name: "ptr", arg: 1, scope: !808, file: !419, line: 200, type: !456)
!808 = !DILexicalBlockFile(scope: !809, file: !419, discriminator: 0)
!809 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h20247c79b0c9d4cfE", scope: !487, file: !384, line: 2507, type: !810, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !812)
!810 = !DISubroutineType(types: !811)
!811 = !{null, !456}
!812 = !{!807}
!813 = !DILocation(line: 200, column: 13, scope: !808, inlinedAt: !814)
!814 = !DILocation(line: 2519, column: 13, scope: !815, inlinedAt: !806)
!815 = !DILexicalBlockFile(scope: !800, file: !384, discriminator: 0)
!816 = !DILocalVariable(name: "self", arg: 1, scope: !817, file: !467, line: 34, type: !456)
!817 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4b5108d92d9fde6aE", scope: !497, file: !467, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !820)
!818 = !DISubroutineType(types: !819)
!819 = !{!402, !456}
!820 = !{!816}
!821 = !DILocation(line: 34, column: 26, scope: !817, inlinedAt: !822)
!822 = !DILocation(line: 200, column: 138, scope: !808, inlinedAt: !814)
!823 = !DILocation(line: 201, column: 13, scope: !800, inlinedAt: !806)
!824 = !DILocation(line: 178, column: 18, scope: !507)
!825 = !DILocation(line: 178, column: 72, scope: !507)
!826 = !DILocation(line: 181, column: 34, scope: !516)
!827 = !DILocation(line: 186, column: 6, scope: !507)
!828 = !DILocation(line: 181, column: 79, scope: !516)
!829 = !DILocation(line: 92, column: 21, scope: !579, inlinedAt: !584)
!830 = !DILocalVariable(name: "self", scope: !831, file: !362, line: 128, type: !700, align: 8)
!831 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !698, retainedNodes: !832)
!832 = !{!830}
!833 = !DILocation(line: 128, column: 23, scope: !831, inlinedAt: !834)
!834 = !DILocation(line: 98, column: 29, scope: !579, inlinedAt: !584)
!835 = !DILocalVariable(name: "self", scope: !836, file: !362, line: 139, type: !700, align: 8)
!836 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ced0fc81754301aE", scope: !308, file: !362, line: 139, type: !695, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !713, retainedNodes: !837)
!837 = !{!835}
!838 = !DILocation(line: 139, column: 24, scope: !836, inlinedAt: !839)
!839 = !DILocation(line: 98, column: 44, scope: !579, inlinedAt: !584)
!840 = !DILocalVariable(name: "self", arg: 1, scope: !841, file: !374, line: 95, type: !314)
!841 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he0a12c0cc907b477E", scope: !314, file: !374, line: 95, type: !751, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !753, retainedNodes: !842)
!842 = !{!840}
!843 = !DILocation(line: 95, column: 27, scope: !841, inlinedAt: !844)
!844 = !DILocation(line: 140, column: 20, scope: !836, inlinedAt: !839)
!845 = !DILocation(line: 1543, column: 9, scope: !573, inlinedAt: !578)
!846 = !DILocation(line: 96, column: 9, scope: !841, inlinedAt: !844)
!847 = !DILocation(line: 98, column: 9, scope: !579, inlinedAt: !584)
!848 = !DILocation(line: 181, column: 31, scope: !516)
!849 = !DILocation(line: 181, column: 56, scope: !516)
!850 = !DILocalVariable(name: "layout", scope: !851, file: !297, line: 169, type: !308, align: 8)
!851 = distinct !DISubprogram(name: "alloc_zeroed", linkageName: "_ZN5alloc5alloc12alloc_zeroed17h33dd7b0be97b16beE", scope: !298, file: !297, line: 169, type: !580, scopeLine: 169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !852)
!852 = !{!850}
!853 = !DILocation(line: 169, column: 28, scope: !851, inlinedAt: !854)
!854 = !DILocation(line: 181, column: 43, scope: !516)
!855 = !DILocalVariable(name: "self", scope: !856, file: !362, line: 128, type: !700, align: 8)
!856 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !698, retainedNodes: !857)
!857 = !{!855}
!858 = !DILocation(line: 128, column: 23, scope: !856, inlinedAt: !859)
!859 = !DILocation(line: 170, column: 41, scope: !851, inlinedAt: !854)
!860 = !DILocalVariable(name: "self", scope: !861, file: !362, line: 139, type: !700, align: 8)
!861 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ced0fc81754301aE", scope: !308, file: !362, line: 139, type: !695, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !713, retainedNodes: !862)
!862 = !{!860}
!863 = !DILocation(line: 139, column: 24, scope: !861, inlinedAt: !864)
!864 = !DILocation(line: 170, column: 56, scope: !851, inlinedAt: !854)
!865 = !DILocalVariable(name: "self", arg: 1, scope: !866, file: !374, line: 95, type: !314)
!866 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he0a12c0cc907b477E", scope: !314, file: !374, line: 95, type: !751, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !753, retainedNodes: !867)
!867 = !{!865}
!868 = !DILocation(line: 95, column: 27, scope: !866, inlinedAt: !869)
!869 = !DILocation(line: 140, column: 20, scope: !861, inlinedAt: !864)
!870 = !DILocation(line: 96, column: 9, scope: !866, inlinedAt: !869)
!871 = !DILocation(line: 170, column: 14, scope: !851, inlinedAt: !854)
!872 = !DILocation(line: 182, column: 40, scope: !518)
!873 = !DILocalVariable(name: "ptr", arg: 1, scope: !874, file: !419, line: 222, type: !302)
!874 = distinct !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h55d7c1a098e09c30E", scope: !420, file: !419, line: 222, type: !875, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !877, retainedNodes: !878)
!875 = !DISubroutineType(types: !876)
!876 = !{!588, !302}
!877 = !DISubprogram(name: "new<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$3new17h55d7c1a098e09c30E", scope: !420, file: !419, line: 222, type: !875, scopeLine: 222, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!878 = !{!873}
!879 = !DILocation(line: 222, column: 22, scope: !874, inlinedAt: !654)
!880 = !DILocalVariable(name: "self", arg: 1, scope: !881, file: !467, line: 34, type: !302)
!881 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !882)
!882 = !{!880}
!883 = !DILocation(line: 34, column: 26, scope: !881, inlinedAt: !884)
!884 = !DILocation(line: 223, column: 17, scope: !874, inlinedAt: !654)
!885 = !DILocalVariable(name: "ptr", arg: 1, scope: !886, file: !467, line: 36, type: !302)
!886 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h700c3895a27e6655E", scope: !887, file: !467, line: 36, type: !498, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !888)
!887 = !DINamespace(name: "is_null", scope: !497)
!888 = !{!885}
!889 = !DILocation(line: 36, column: 25, scope: !886, inlinedAt: !890)
!890 = !DILocation(line: 51, column: 18, scope: !881, inlinedAt: !884)
!891 = !DILocalVariable(name: "self", arg: 1, scope: !892, file: !467, line: 210, type: !302)
!892 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h166cf1a118696223E", scope: !497, file: !467, line: 210, type: !893, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !895)
!893 = !DISubroutineType(types: !894)
!894 = !{!9, !302}
!895 = !{!891}
!896 = !DILocation(line: 210, column: 17, scope: !892, inlinedAt: !897)
!897 = !DILocation(line: 37, column: 17, scope: !886, inlinedAt: !890)
!898 = !DILocalVariable(name: "self", arg: 1, scope: !899, file: !467, line: 58, type: !302)
!899 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h669fca1328a65c6fE", scope: !497, file: !467, line: 58, type: !788, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !791, retainedNodes: !900)
!900 = !{!898}
!901 = !DILocation(line: 58, column: 26, scope: !899, inlinedAt: !902)
!902 = !DILocation(line: 214, column: 38, scope: !892, inlinedAt: !897)
!903 = !DILocalVariable(name: "ptr", arg: 1, scope: !904, file: !419, line: 197, type: !302)
!904 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !480, retainedNodes: !905)
!905 = !{!903}
!906 = !DILocation(line: 197, column: 39, scope: !904, inlinedAt: !907)
!907 = !DILocation(line: 225, column: 27, scope: !874, inlinedAt: !654)
!908 = !DILocalVariable(name: "ptr", arg: 1, scope: !909, file: !419, line: 200, type: !302)
!909 = !DILexicalBlockFile(scope: !910, file: !419, discriminator: 0)
!910 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !487, file: !384, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !911)
!911 = !{!908}
!912 = !DILocation(line: 200, column: 13, scope: !909, inlinedAt: !913)
!913 = !DILocation(line: 2519, column: 13, scope: !914, inlinedAt: !907)
!914 = !DILexicalBlockFile(scope: !904, file: !384, discriminator: 0)
!915 = !DILocalVariable(name: "self", arg: 1, scope: !916, file: !467, line: 34, type: !302)
!916 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !917)
!917 = !{!915}
!918 = !DILocation(line: 34, column: 26, scope: !916, inlinedAt: !919)
!919 = !DILocation(line: 200, column: 138, scope: !909, inlinedAt: !913)
!920 = !DILocation(line: 214, column: 18, scope: !892, inlinedAt: !897)
!921 = !DILocation(line: 37, column: 13, scope: !886, inlinedAt: !890)
!922 = !DILocation(line: 223, column: 12, scope: !874, inlinedAt: !654)
!923 = !DILocation(line: 227, column: 13, scope: !874, inlinedAt: !654)
!924 = !DILocation(line: 223, column: 9, scope: !874, inlinedAt: !654)
!925 = !DILocation(line: 201, column: 13, scope: !904, inlinedAt: !907)
!926 = !DILocation(line: 225, column: 13, scope: !874, inlinedAt: !654)
!927 = !DILocation(line: 1208, column: 15, scope: !586, inlinedAt: !624)
!928 = !DILocation(line: 1208, column: 9, scope: !586, inlinedAt: !624)
!929 = !DILocation(line: 1210, column: 21, scope: !586, inlinedAt: !624)
!930 = !DILocation(line: 1210, column: 28, scope: !586, inlinedAt: !624)
!931 = !DILocation(line: 1209, column: 18, scope: !586, inlinedAt: !624)
!932 = !DILocation(line: 1209, column: 18, scope: !622, inlinedAt: !624)
!933 = !DILocation(line: 1209, column: 24, scope: !622, inlinedAt: !624)
!934 = !DILocation(line: 1209, column: 28, scope: !586, inlinedAt: !624)
!935 = !DILocation(line: 1948, column: 15, scope: !628, inlinedAt: !654)
!936 = !DILocation(line: 1948, column: 9, scope: !628, inlinedAt: !654)
!937 = !DILocation(line: 1949, column: 16, scope: !628, inlinedAt: !654)
!938 = !DILocation(line: 1949, column: 16, scope: !652, inlinedAt: !654)
!939 = !DILocation(line: 1949, column: 22, scope: !652, inlinedAt: !654)
!940 = !DILocation(line: 1949, column: 45, scope: !628, inlinedAt: !654)
!941 = !DILocation(line: 1950, column: 23, scope: !626, inlinedAt: !654)
!942 = !DILocation(line: 1950, column: 48, scope: !628, inlinedAt: !654)
!943 = !DILocation(line: 182, column: 21, scope: !520)
!944 = !DILocation(line: 182, column: 27, scope: !542)
!945 = !DILocation(line: 517, column: 39, scope: !730, inlinedAt: !734)
!946 = !DILocalVariable(name: "self", arg: 1, scope: !947, file: !419, line: 325, type: !420)
!947 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !425, retainedNodes: !948)
!948 = !{!946}
!949 = !DILocation(line: 325, column: 25, scope: !947, inlinedAt: !950)
!950 = !DILocation(line: 519, column: 75, scope: !730, inlinedAt: !734)
!951 = !DILocation(line: 326, column: 9, scope: !947, inlinedAt: !950)
!952 = !DILocation(line: 773, column: 42, scope: !736, inlinedAt: !740)
!953 = !DILocalVariable(name: "self", arg: 1, scope: !954, file: !467, line: 58, type: !302)
!954 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h669fca1328a65c6fE", scope: !497, file: !467, line: 58, type: !788, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !791, retainedNodes: !955)
!955 = !{!953}
!956 = !DILocation(line: 58, column: 26, scope: !954, inlinedAt: !957)
!957 = !DILocation(line: 774, column: 29, scope: !736, inlinedAt: !740)
!958 = !DILocation(line: 59, column: 9, scope: !954, inlinedAt: !957)
!959 = !DILocation(line: 129, column: 5, scope: !742, inlinedAt: !746)
!960 = !DILocation(line: 135, column: 36, scope: !742, inlinedAt: !746)
!961 = !DILocation(line: 135, column: 14, scope: !742, inlinedAt: !746)
!962 = !DILocalVariable(name: "ptr", arg: 1, scope: !963, file: !419, line: 197, type: !456)
!963 = distinct !DISubprogram(name: "new_unchecked<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17h12f35b13a32978f7E", scope: !319, file: !419, line: 197, type: !801, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !803, retainedNodes: !964)
!964 = !{!962}
!965 = !DILocation(line: 197, column: 39, scope: !963, inlinedAt: !966)
!966 = !DILocation(line: 519, column: 18, scope: !730, inlinedAt: !734)
!967 = !DILocalVariable(name: "ptr", arg: 1, scope: !968, file: !419, line: 200, type: !456)
!968 = !DILexicalBlockFile(scope: !969, file: !419, discriminator: 0)
!969 = distinct !DISubprogram(name: "runtime<[u8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17h20247c79b0c9d4cfE", scope: !487, file: !384, line: 2507, type: !810, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !970)
!970 = !{!967}
!971 = !DILocation(line: 200, column: 13, scope: !968, inlinedAt: !972)
!972 = !DILocation(line: 2519, column: 13, scope: !973, inlinedAt: !966)
!973 = !DILexicalBlockFile(scope: !963, file: !384, discriminator: 0)
!974 = !DILocalVariable(name: "self", arg: 1, scope: !975, file: !467, line: 34, type: !456)
!975 = distinct !DISubprogram(name: "is_null<[u8]>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h4b5108d92d9fde6aE", scope: !497, file: !467, line: 34, type: !818, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !976)
!976 = !{!974}
!977 = !DILocation(line: 34, column: 26, scope: !975, inlinedAt: !978)
!978 = !DILocation(line: 200, column: 138, scope: !968, inlinedAt: !972)
!979 = !DILocation(line: 201, column: 13, scope: !963, inlinedAt: !966)
!980 = !DILocation(line: 183, column: 17, scope: !520)
!981 = !DILocation(line: 184, column: 13, scope: !507)
!982 = !DILocation(line: 1961, column: 23, scope: !674, inlinedAt: !678)
!983 = distinct !DISubprogram(name: "deallocate", linkageName: "_ZN63_$LT$alloc..alloc..Global$u20$as$u20$core..alloc..Allocator$GT$10deallocate17h5e61e469675680a5E", scope: !332, file: !297, line: 250, type: !984, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !986)
!984 = !DISubroutineType(types: !985)
!985 = !{null, !353, !420, !308}
!986 = !{!987, !988, !989}
!987 = !DILocalVariable(name: "self", arg: 1, scope: !983, file: !297, line: 250, type: !353)
!988 = !DILocalVariable(name: "ptr", arg: 2, scope: !983, file: !297, line: 250, type: !420)
!989 = !DILocalVariable(name: "layout", arg: 3, scope: !983, file: !297, line: 250, type: !308)
!990 = !DILocation(line: 250, column: 26, scope: !983)
!991 = !DILocation(line: 250, column: 33, scope: !983)
!992 = !DILocalVariable(name: "self", arg: 1, scope: !993, file: !419, line: 325, type: !420)
!993 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !425, retainedNodes: !994)
!994 = !{!992}
!995 = !DILocation(line: 325, column: 25, scope: !993, inlinedAt: !996)
!996 = !DILocation(line: 254, column: 34, scope: !983)
!997 = !DILocation(line: 250, column: 51, scope: !983)
!998 = !DILocalVariable(name: "self", arg: 1, scope: !999, file: !362, line: 128, type: !700)
!999 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !698, retainedNodes: !1000)
!1000 = !{!998}
!1001 = !DILocation(line: 128, column: 23, scope: !999, inlinedAt: !1002)
!1002 = !DILocation(line: 251, column: 19, scope: !983)
!1003 = !DILocation(line: 251, column: 12, scope: !983)
!1004 = !DILocation(line: 251, column: 9, scope: !983)
!1005 = !DILocation(line: 326, column: 9, scope: !993, inlinedAt: !996)
!1006 = !DILocalVariable(name: "ptr", arg: 1, scope: !1007, file: !297, line: 116, type: !302)
!1007 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17h26b6e25218b59f16E", scope: !298, file: !297, line: 116, type: !1008, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1010)
!1008 = !DISubroutineType(types: !1009)
!1009 = !{null, !302, !308}
!1010 = !{!1006, !1011}
!1011 = !DILocalVariable(name: "layout", scope: !1007, file: !297, line: 116, type: !308, align: 8)
!1012 = !DILocation(line: 116, column: 23, scope: !1007, inlinedAt: !1013)
!1013 = !DILocation(line: 254, column: 22, scope: !983)
!1014 = !DILocation(line: 254, column: 44, scope: !983)
!1015 = !DILocation(line: 116, column: 37, scope: !1007, inlinedAt: !1013)
!1016 = !DILocalVariable(name: "self", scope: !1017, file: !362, line: 128, type: !700, align: 8)
!1017 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !698, retainedNodes: !1018)
!1018 = !{!1016}
!1019 = !DILocation(line: 128, column: 23, scope: !1017, inlinedAt: !1020)
!1020 = !DILocation(line: 117, column: 41, scope: !1007, inlinedAt: !1013)
!1021 = !DILocalVariable(name: "self", scope: !1022, file: !362, line: 139, type: !700, align: 8)
!1022 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h1ced0fc81754301aE", scope: !308, file: !362, line: 139, type: !695, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !713, retainedNodes: !1023)
!1023 = !{!1021}
!1024 = !DILocation(line: 139, column: 24, scope: !1022, inlinedAt: !1025)
!1025 = !DILocation(line: 117, column: 56, scope: !1007, inlinedAt: !1013)
!1026 = !DILocalVariable(name: "self", arg: 1, scope: !1027, file: !374, line: 95, type: !314)
!1027 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17he0a12c0cc907b477E", scope: !314, file: !374, line: 95, type: !751, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !753, retainedNodes: !1028)
!1028 = !{!1026}
!1029 = !DILocation(line: 95, column: 27, scope: !1027, inlinedAt: !1030)
!1030 = !DILocation(line: 140, column: 20, scope: !1022, inlinedAt: !1025)
!1031 = !DILocation(line: 96, column: 9, scope: !1027, inlinedAt: !1030)
!1032 = !DILocation(line: 117, column: 14, scope: !1007, inlinedAt: !1013)
!1033 = !DILocation(line: 256, column: 6, scope: !983)
!1034 = distinct !DISubprogram(name: "drop<[u8; 8], alloc::alloc::Global>", linkageName: "_ZN72_$LT$alloc..boxed..Box$LT$T$C$A$GT$$u20$as$u20$core..ops..drop..Drop$GT$4drop17h4756b1ea76bfc1deE", scope: !1036, file: !1035, line: 1227, type: !1038, scopeLine: 1227, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1060, retainedNodes: !1041)
!1035 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!1036 = !DINamespace(name: "{impl#8}", scope: !1037)
!1037 = !DINamespace(name: "boxed", scope: !299)
!1038 = !DISubroutineType(types: !1039)
!1039 = !{null, !1040}
!1040 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut alloc::boxed::Box<[u8; 8], alloc::alloc::Global>", baseType: !210, size: 64, align: 64, dwarfAddressSpace: 0)
!1041 = !{!1042, !1043, !1058}
!1042 = !DILocalVariable(name: "self", arg: 1, scope: !1034, file: !1035, line: 1227, type: !1040)
!1043 = !DILocalVariable(name: "ptr", scope: !1044, file: !1035, line: 1230, type: !1045, align: 8)
!1044 = distinct !DILexicalBlock(scope: !1034, file: !1035, line: 1230, column: 9)
!1045 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 8]>", scope: !1046, file: !2, size: 64, align: 64, elements: !1047, templateParams: !1053, identifier: "57079f3cbe2d0cffdd47add65000cb93")
!1046 = !DINamespace(name: "unique", scope: !42)
!1047 = !{!1048, !1055}
!1048 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1045, file: !2, baseType: !1049, size: 64, align: 64)
!1049 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 8]>", scope: !320, file: !2, size: 64, align: 64, elements: !1050, templateParams: !1053, identifier: "3f920d05121492355591a16a79cc340")
!1050 = !{!1051}
!1051 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1049, file: !2, baseType: !1052, size: 64, align: 64)
!1052 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1053 = !{!1054}
!1054 = !DITemplateTypeParameter(name: "T", type: !211)
!1055 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1045, file: !2, baseType: !1056, align: 8)
!1056 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 8]>", scope: !1057, file: !2, align: 8, elements: !23, templateParams: !1053, identifier: "7fbfa8022441f38939d49c57281d5aa3")
!1057 = !DINamespace(name: "marker", scope: !35)
!1058 = !DILocalVariable(name: "layout", scope: !1059, file: !1035, line: 1233, type: !308, align: 8)
!1059 = distinct !DILexicalBlock(scope: !1044, file: !1035, line: 1233, column: 13)
!1060 = !{!1054, !1061}
!1061 = !DITemplateTypeParameter(name: "A", type: !354)
!1062 = !DILocation(line: 1227, column: 13, scope: !1034)
!1063 = !DILocation(line: 1233, column: 17, scope: !1059)
!1064 = !DILocalVariable(name: "self", arg: 1, scope: !1065, file: !362, line: 128, type: !700)
!1065 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17h7331d7b7c094edbeE", scope: !308, file: !362, line: 128, type: !695, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !698, retainedNodes: !1066)
!1066 = !{!1064}
!1067 = !DILocation(line: 128, column: 23, scope: !1065, inlinedAt: !1068)
!1068 = !DILocation(line: 1234, column: 23, scope: !1059)
!1069 = !DILocalVariable(name: "self", arg: 1, scope: !1070, file: !419, line: 325, type: !420)
!1070 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !425, retainedNodes: !1071)
!1071 = !{!1069}
!1072 = !DILocation(line: 325, column: 25, scope: !1070, inlinedAt: !1073)
!1073 = !DILocation(line: 142, column: 60, scope: !1074, inlinedAt: !1088)
!1074 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5373519e94457795E", scope: !1045, file: !1075, line: 139, type: !1076, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1084, declaration: !1083, retainedNodes: !1086)
!1075 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!1076 = !DISubroutineType(types: !1077)
!1077 = !{!1078, !1045}
!1078 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !1046, file: !2, size: 64, align: 64, elements: !1079, templateParams: !328, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!1079 = !{!1080, !1081}
!1080 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !1078, file: !2, baseType: !420, size: 64, align: 64)
!1081 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !1078, file: !2, baseType: !1082, align: 8)
!1082 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !1057, file: !2, align: 8, elements: !23, templateParams: !328, identifier: "74c925ef05305f202bb19a00dc87a715")
!1083 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$4cast17h5373519e94457795E", scope: !1045, file: !1075, line: 139, type: !1076, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1084)
!1084 = !{!1054, !1085}
!1085 = !DITemplateTypeParameter(name: "U", type: !36)
!1086 = !{!1087}
!1087 = !DILocalVariable(name: "self", scope: !1074, file: !1075, line: 139, type: !1045, align: 8)
!1088 = !DILocation(line: 1235, column: 50, scope: !1059)
!1089 = !DILocalVariable(name: "unique", scope: !1090, file: !419, line: 796, type: !1078, align: 8)
!1090 = distinct !DISubprogram(name: "from<u8>", linkageName: "_ZN119_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..unique..Unique$LT$T$GT$$GT$$GT$4from17h403a44b08e0bbd15E", scope: !1091, file: !419, line: 796, type: !1092, scopeLine: 796, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1094)
!1091 = !DINamespace(name: "{impl#16}", scope: !320)
!1092 = !DISubroutineType(types: !1093)
!1093 = !{!420, !1078}
!1094 = !{!1089}
!1095 = !DILocation(line: 796, column: 13, scope: !1090, inlinedAt: !1096)
!1096 = !DILocation(line: 1235, column: 35, scope: !1059)
!1097 = !DILocalVariable(name: "self", scope: !1098, file: !1075, line: 106, type: !1078, align: 8)
!1098 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc1f4531a77cb7337E", scope: !1078, file: !1075, line: 106, type: !1099, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !1101, retainedNodes: !1102)
!1099 = !DISubroutineType(types: !1100)
!1100 = !{!302, !1078}
!1101 = !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hc1f4531a77cb7337E", scope: !1078, file: !1075, line: 106, type: !1099, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!1102 = !{!1097}
!1103 = !DILocation(line: 106, column: 25, scope: !1098, inlinedAt: !1104)
!1104 = !DILocation(line: 799, column: 48, scope: !1090, inlinedAt: !1096)
!1105 = !DILocalVariable(name: "self", arg: 1, scope: !1106, file: !419, line: 325, type: !420)
!1106 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h5594b8cf9d4b45f6E", scope: !420, file: !419, line: 325, type: !423, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !425, retainedNodes: !1107)
!1107 = !{!1105}
!1108 = !DILocation(line: 325, column: 25, scope: !1106, inlinedAt: !1109)
!1109 = !DILocation(line: 107, column: 22, scope: !1098, inlinedAt: !1104)
!1110 = !DILocation(line: 1230, column: 13, scope: !1044)
!1111 = !DILocalVariable(name: "self", scope: !1112, file: !1075, line: 106, type: !1045, align: 8)
!1112 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbd41b86b6528d008E", scope: !1045, file: !1075, line: 106, type: !1113, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, declaration: !1116, retainedNodes: !1117)
!1113 = !DISubroutineType(types: !1114)
!1114 = !{!1115, !1045}
!1115 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 8]", baseType: !211, size: 64, align: 64, dwarfAddressSpace: 0)
!1116 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17hbd41b86b6528d008E", scope: !1045, file: !1075, line: 106, type: !1113, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1053)
!1117 = !{!1111}
!1118 = !DILocation(line: 106, column: 25, scope: !1112, inlinedAt: !1119)
!1119 = !DILocation(line: 1233, column: 52, scope: !1044)
!1120 = !DILocation(line: 139, column: 26, scope: !1074, inlinedAt: !1088)
!1121 = !DILocation(line: 1230, column: 19, scope: !1034)
!1122 = !DILocalVariable(name: "self", arg: 1, scope: !1123, file: !419, line: 325, type: !1049)
!1123 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3ccf88b01662d895E", scope: !1049, file: !419, line: 325, type: !1124, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, declaration: !1126, retainedNodes: !1127)
!1124 = !DISubroutineType(types: !1125)
!1125 = !{!1115, !1049}
!1126 = !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3ccf88b01662d895E", scope: !1049, file: !419, line: 325, type: !1124, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1053)
!1127 = !{!1122}
!1128 = !DILocation(line: 325, column: 25, scope: !1123, inlinedAt: !1129)
!1129 = !DILocation(line: 107, column: 22, scope: !1112, inlinedAt: !1119)
!1130 = !DILocalVariable(name: "self", arg: 1, scope: !1131, file: !419, line: 448, type: !1049)
!1131 = distinct !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0fd686186d69bf6bE", scope: !1049, file: !419, line: 448, type: !1132, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1084, declaration: !1134, retainedNodes: !1135)
!1132 = !DISubroutineType(types: !1133)
!1133 = !{!420, !1049}
!1134 = !DISubprogram(name: "cast<[u8; 8], u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$4cast17h0fd686186d69bf6bE", scope: !1049, file: !419, line: 448, type: !1132, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1084)
!1135 = !{!1130}
!1136 = !DILocation(line: 448, column: 26, scope: !1131, inlinedAt: !1137)
!1137 = !DILocation(line: 142, column: 53, scope: !1074, inlinedAt: !1088)
!1138 = !DILocalVariable(name: "self", arg: 1, scope: !1139, file: !419, line: 325, type: !1049)
!1139 = distinct !DISubprogram(name: "as_ptr<[u8; 8]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h3ccf88b01662d895E", scope: !1049, file: !419, line: 325, type: !1124, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, declaration: !1126, retainedNodes: !1140)
!1140 = !{!1138}
!1141 = !DILocation(line: 325, column: 25, scope: !1139, inlinedAt: !1142)
!1142 = !DILocation(line: 450, column: 46, scope: !1131, inlinedAt: !1137)
!1143 = !DILocation(line: 1233, column: 48, scope: !1044)
!1144 = !DILocalVariable(name: "t", arg: 1, scope: !1145, file: !362, line: 197, type: !1052)
!1145 = distinct !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hff407e2ce7358e28E", scope: !308, file: !362, line: 197, type: !1146, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, declaration: !1148, retainedNodes: !1149)
!1146 = !DISubroutineType(types: !1147)
!1147 = !{!308, !1052}
!1148 = !DISubprogram(name: "for_value_raw<[u8; 8]>", linkageName: "_ZN4core5alloc6layout6Layout13for_value_raw17hff407e2ce7358e28E", scope: !308, file: !362, line: 197, type: !1146, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !1053)
!1149 = !{!1144, !1150, !1152}
!1150 = !DILocalVariable(name: "size", scope: !1151, file: !362, line: 199, type: !9, align: 8)
!1151 = distinct !DILexicalBlock(scope: !1145, file: !362, line: 199, column: 9)
!1152 = !DILocalVariable(name: "align", scope: !1151, file: !362, line: 199, type: !9, align: 8)
!1153 = !DILocation(line: 197, column: 50, scope: !1145, inlinedAt: !1154)
!1154 = !DILocation(line: 1233, column: 26, scope: !1044)
!1155 = !DILocalVariable(name: "val", arg: 1, scope: !1156, file: !206, line: 392, type: !1052)
!1156 = distinct !DISubprogram(name: "size_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem15size_of_val_raw17h0e210f408ff95d5dE", scope: !207, file: !206, line: 392, type: !1157, scopeLine: 392, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, retainedNodes: !1159)
!1157 = !DISubroutineType(types: !1158)
!1158 = !{!9, !1052}
!1159 = !{!1155}
!1160 = !DILocation(line: 392, column: 48, scope: !1156, inlinedAt: !1161)
!1161 = !DILocation(line: 199, column: 39, scope: !1145, inlinedAt: !1154)
!1162 = !DILocalVariable(name: "val", arg: 1, scope: !1163, file: !206, line: 534, type: !1052)
!1163 = distinct !DISubprogram(name: "align_of_val_raw<[u8; 8]>", linkageName: "_ZN4core3mem16align_of_val_raw17h98c02df622de70b4E", scope: !207, file: !206, line: 534, type: !1157, scopeLine: 534, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, retainedNodes: !1164)
!1164 = !{!1162}
!1165 = !DILocation(line: 534, column: 49, scope: !1163, inlinedAt: !1166)
!1166 = !DILocation(line: 199, column: 64, scope: !1145, inlinedAt: !1154)
!1167 = !DILocation(line: 394, column: 14, scope: !1156, inlinedAt: !1161)
!1168 = !DILocation(line: 536, column: 14, scope: !1163, inlinedAt: !1166)
!1169 = !DILocation(line: 199, column: 38, scope: !1145, inlinedAt: !1154)
!1170 = !DILocation(line: 199, column: 14, scope: !1151, inlinedAt: !1154)
!1171 = !DILocalVariable(name: "size", arg: 1, scope: !1172, file: !362, line: 118, type: !9)
!1172 = distinct !DISubprogram(name: "from_size_align_unchecked", linkageName: "_ZN4core5alloc6layout6Layout25from_size_align_unchecked17hdf96982efb804970E", scope: !308, file: !362, line: 118, type: !363, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !365, retainedNodes: !1173)
!1173 = !{!1171, !1174}
!1174 = !DILocalVariable(name: "align", arg: 2, scope: !1172, file: !362, line: 118, type: !9)
!1175 = !DILocation(line: 118, column: 51, scope: !1172, inlinedAt: !1176)
!1176 = !DILocation(line: 201, column: 18, scope: !1151, inlinedAt: !1154)
!1177 = !DILocation(line: 199, column: 20, scope: !1151, inlinedAt: !1154)
!1178 = !DILocation(line: 118, column: 64, scope: !1172, inlinedAt: !1176)
!1179 = !DILocalVariable(name: "align", arg: 1, scope: !1180, file: !374, line: 77, type: !9)
!1180 = distinct !DISubprogram(name: "new_unchecked", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked17h68ade01cd646838aE", scope: !314, file: !374, line: 77, type: !375, scopeLine: 77, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !377, retainedNodes: !1181)
!1181 = !{!1179}
!1182 = !DILocation(line: 77, column: 39, scope: !1180, inlinedAt: !1183)
!1183 = !DILocation(line: 120, column: 40, scope: !1172, inlinedAt: !1176)
!1184 = !DILocalVariable(name: "align", arg: 1, scope: !1185, file: !374, line: 80, type: !9)
!1185 = !DILexicalBlockFile(scope: !1186, file: !374, discriminator: 0)
!1186 = distinct !DISubprogram(name: "runtime", linkageName: "_ZN4core3ptr9alignment9Alignment13new_unchecked7runtime17h395d79cb6a7f7695E", scope: !385, file: !384, line: 2507, type: !387, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1187)
!1187 = !{!1184}
!1188 = !DILocation(line: 80, column: 13, scope: !1185, inlinedAt: !1189)
!1189 = !DILocation(line: 2519, column: 13, scope: !1190, inlinedAt: !1183)
!1190 = !DILexicalBlockFile(scope: !1180, file: !384, discriminator: 0)
!1191 = !DILocalVariable(name: "self", arg: 1, scope: !1192, file: !395, line: 1267, type: !9)
!1192 = !DILexicalBlockFile(scope: !1193, file: !395, discriminator: 0)
!1193 = distinct !DISubprogram(name: "is_power_of_two", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$15is_power_of_two17ha691d8ee172ef09fE", scope: !398, file: !397, line: 2169, type: !400, scopeLine: 2169, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1194)
!1194 = !{!1191}
!1195 = !DILocation(line: 1267, column: 5, scope: !1192, inlinedAt: !1196)
!1196 = !DILocation(line: 82, column: 41, scope: !1185, inlinedAt: !1189)
!1197 = !DILocalVariable(name: "self", arg: 1, scope: !1198, file: !395, line: 1267, type: !9)
!1198 = !DILexicalBlockFile(scope: !1199, file: !395, discriminator: 0)
!1199 = distinct !DISubprogram(name: "count_ones", linkageName: "_ZN4core3num23_$LT$impl$u20$usize$GT$10count_ones17h3ad5423c9de36b3cE", scope: !398, file: !397, line: 106, type: !409, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !1200)
!1200 = !{!1197}
!1201 = !DILocation(line: 1267, column: 5, scope: !1198, inlinedAt: !1202)
!1202 = !DILocation(line: 2170, column: 18, scope: !1193, inlinedAt: !1196)
!1203 = !DILocation(line: 120, column: 18, scope: !1172, inlinedAt: !1176)
!1204 = !DILocation(line: 129, column: 9, scope: !1065, inlinedAt: !1068)
!1205 = !DILocation(line: 1234, column: 16, scope: !1059)
!1206 = !DILocation(line: 1234, column: 13, scope: !1059)
!1207 = !DILocation(line: 450, column: 41, scope: !1131, inlinedAt: !1137)
!1208 = !DILocalVariable(name: "ptr", arg: 1, scope: !1209, file: !419, line: 197, type: !302)
!1209 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !480, retainedNodes: !1210)
!1210 = !{!1208}
!1211 = !DILocation(line: 197, column: 39, scope: !1209, inlinedAt: !1212)
!1212 = !DILocation(line: 450, column: 18, scope: !1131, inlinedAt: !1137)
!1213 = !DILocalVariable(name: "ptr", arg: 1, scope: !1214, file: !419, line: 200, type: !302)
!1214 = !DILexicalBlockFile(scope: !1215, file: !419, discriminator: 0)
!1215 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !487, file: !384, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1216)
!1216 = !{!1213}
!1217 = !DILocation(line: 200, column: 13, scope: !1214, inlinedAt: !1218)
!1218 = !DILocation(line: 2519, column: 13, scope: !1219, inlinedAt: !1212)
!1219 = !DILexicalBlockFile(scope: !1209, file: !384, discriminator: 0)
!1220 = !DILocalVariable(name: "self", arg: 1, scope: !1221, file: !467, line: 34, type: !302)
!1221 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1222)
!1222 = !{!1220}
!1223 = !DILocation(line: 34, column: 26, scope: !1221, inlinedAt: !1224)
!1224 = !DILocation(line: 200, column: 138, scope: !1214, inlinedAt: !1218)
!1225 = !DILocation(line: 201, column: 13, scope: !1209, inlinedAt: !1212)
!1226 = !DILocation(line: 326, column: 9, scope: !1070, inlinedAt: !1073)
!1227 = !DILocalVariable(name: "ptr", arg: 1, scope: !1228, file: !1075, line: 88, type: !302)
!1228 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9fab36d4cab5981cE", scope: !1078, file: !1075, line: 88, type: !1229, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !1231, retainedNodes: !1232)
!1229 = !DISubroutineType(types: !1230)
!1230 = !{!1078, !302}
!1231 = !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$13new_unchecked17h9fab36d4cab5981cE", scope: !1078, file: !1075, line: 88, type: !1229, scopeLine: 88, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !328)
!1232 = !{!1227}
!1233 = !DILocation(line: 88, column: 39, scope: !1228, inlinedAt: !1234)
!1234 = !DILocation(line: 142, column: 18, scope: !1074, inlinedAt: !1088)
!1235 = !DILocalVariable(name: "ptr", arg: 1, scope: !1236, file: !419, line: 197, type: !302)
!1236 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !480, retainedNodes: !1237)
!1237 = !{!1235}
!1238 = !DILocation(line: 197, column: 39, scope: !1236, inlinedAt: !1239)
!1239 = !DILocation(line: 90, column: 36, scope: !1228, inlinedAt: !1234)
!1240 = !DILocalVariable(name: "ptr", arg: 1, scope: !1241, file: !419, line: 200, type: !302)
!1241 = !DILexicalBlockFile(scope: !1242, file: !419, discriminator: 0)
!1242 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !487, file: !384, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1243)
!1243 = !{!1240}
!1244 = !DILocation(line: 200, column: 13, scope: !1241, inlinedAt: !1245)
!1245 = !DILocation(line: 2519, column: 13, scope: !1246, inlinedAt: !1239)
!1246 = !DILexicalBlockFile(scope: !1236, file: !384, discriminator: 0)
!1247 = !DILocalVariable(name: "self", arg: 1, scope: !1248, file: !467, line: 34, type: !302)
!1248 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1249)
!1249 = !{!1247}
!1250 = !DILocation(line: 34, column: 26, scope: !1248, inlinedAt: !1251)
!1251 = !DILocation(line: 200, column: 138, scope: !1241, inlinedAt: !1245)
!1252 = !DILocation(line: 201, column: 13, scope: !1236, inlinedAt: !1239)
!1253 = !DILocation(line: 326, column: 9, scope: !1106, inlinedAt: !1109)
!1254 = !DILocalVariable(name: "ptr", arg: 1, scope: !1255, file: !419, line: 197, type: !302)
!1255 = distinct !DISubprogram(name: "new_unchecked<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked17ha56ae210c7724b4fE", scope: !420, file: !419, line: 197, type: !478, scopeLine: 197, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, declaration: !480, retainedNodes: !1256)
!1256 = !{!1254}
!1257 = !DILocation(line: 197, column: 39, scope: !1255, inlinedAt: !1258)
!1258 = !DILocation(line: 799, column: 18, scope: !1090, inlinedAt: !1096)
!1259 = !DILocalVariable(name: "ptr", arg: 1, scope: !1260, file: !419, line: 200, type: !302)
!1260 = !DILexicalBlockFile(scope: !1261, file: !419, discriminator: 0)
!1261 = distinct !DISubprogram(name: "runtime<u8>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$13new_unchecked7runtime17hf655109a0fecb714E", scope: !487, file: !384, line: 2507, type: !489, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1262)
!1262 = !{!1259}
!1263 = !DILocation(line: 200, column: 13, scope: !1260, inlinedAt: !1264)
!1264 = !DILocation(line: 2519, column: 13, scope: !1265, inlinedAt: !1258)
!1265 = !DILexicalBlockFile(scope: !1255, file: !384, discriminator: 0)
!1266 = !DILocalVariable(name: "self", arg: 1, scope: !1267, file: !467, line: 34, type: !302)
!1267 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hf09dce156d9aeb87E", scope: !497, file: !467, line: 34, type: !498, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1268)
!1268 = !{!1266}
!1269 = !DILocation(line: 34, column: 26, scope: !1267, inlinedAt: !1270)
!1270 = !DILocation(line: 200, column: 138, scope: !1260, inlinedAt: !1264)
!1271 = !DILocation(line: 201, column: 13, scope: !1255, inlinedAt: !1258)
!1272 = !DILocation(line: 1235, column: 17, scope: !1059)
!1273 = !DILocation(line: 1238, column: 6, scope: !1034)
!1274 = distinct !DISubprogram(name: "main", linkageName: "_ZN37b51_memmove_dynamic_extent_may_effect4main17hdd3a984d43b95823E", scope: !1276, file: !1275, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !1277)
!1275 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "df7d7cfd4b14a1636e773194a0c914e5")
!1276 = !DINamespace(name: "b51_memmove_dynamic_extent_may_effect", scope: null)
!1277 = !{!1278, !1280, !1282}
!1278 = !DILocalVariable(name: "src", scope: !1279, file: !1275, line: 10, type: !210, align: 8)
!1279 = distinct !DILexicalBlock(scope: !1274, file: !1275, line: 10, column: 5)
!1280 = !DILocalVariable(name: "dst", scope: !1281, file: !1275, line: 11, type: !210, align: 8)
!1281 = distinct !DILexicalBlock(scope: !1279, file: !1275, line: 11, column: 5)
!1282 = !DILocalVariable(name: "count", scope: !1283, file: !1275, line: 12, type: !9, align: 8)
!1283 = distinct !DILexicalBlock(scope: !1281, file: !1275, line: 12, column: 5)
!1284 = !DILocation(line: 10, column: 9, scope: !1279)
!1285 = !DILocation(line: 11, column: 9, scope: !1281)
!1286 = !DILocation(line: 10, column: 9, scope: !1274)
!1287 = !DILocation(line: 10, column: 24, scope: !1274)
!1288 = !DILocation(line: 10, column: 15, scope: !1274)
!1289 = !DILocalVariable(name: "x", arg: 1, scope: !1290, file: !1035, line: 215, type: !211)
!1290 = distinct !DISubprogram(name: "new<[u8; 8]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h9d66865e1c2b6c62E", scope: !1291, file: !1035, line: 215, type: !1292, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1053, retainedNodes: !1294)
!1291 = !DINamespace(name: "{impl#0}", scope: !1037)
!1292 = !DISubroutineType(types: !1293)
!1293 = !{!210, !211}
!1294 = !{!1289}
!1295 = !DILocation(line: 215, column: 16, scope: !1290, inlinedAt: !1296)
!1296 = distinct !DILocation(line: 10, column: 15, scope: !1274)
!1297 = !DILocation(line: 217, column: 9, scope: !1290, inlinedAt: !1296)
!1298 = !DILocation(line: 215, column: 5, scope: !1290, inlinedAt: !1296)
!1299 = !DILocation(line: 217, column: 18, scope: !1290, inlinedAt: !1296)
!1300 = !DILocation(line: 11, column: 28, scope: !1279)
!1301 = !DILocation(line: 11, column: 19, scope: !1279)
!1302 = !DILocation(line: 215, column: 16, scope: !1290, inlinedAt: !1303)
!1303 = distinct !DILocation(line: 11, column: 19, scope: !1279)
!1304 = !DILocation(line: 217, column: 9, scope: !1290, inlinedAt: !1303)
!1305 = !DILocation(line: 215, column: 5, scope: !1290, inlinedAt: !1303)
!1306 = !DILocation(line: 217, column: 18, scope: !1290, inlinedAt: !1303)
!1307 = !DILocation(line: 218, column: 6, scope: !1290, inlinedAt: !1303)
!1308 = !DILocation(line: 22, column: 1, scope: !1274)
!1309 = !{i8 0, i8 2}
!1310 = !DILocation(line: 11, column: 37, scope: !1279)
!1311 = !DILocation(line: 12, column: 17, scope: !1281)
!1312 = !DILocation(line: 22, column: 1, scope: !1279)
!1313 = !DILocation(line: 12, column: 9, scope: !1283)
!1314 = !DILocation(line: 15, column: 13, scope: !1283)
!1315 = !DILocalVariable(name: "self", arg: 1, scope: !1316, file: !1317, line: 765, type: !1322)
!1316 = distinct !DISubprogram(name: "as_mut_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$10as_mut_ptr17h5b07fdba23fc8191E", scope: !1318, file: !1317, line: 765, type: !1320, scopeLine: 765, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1326)
!1317 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!1318 = !DINamespace(name: "{impl#0}", scope: !1319)
!1319 = !DINamespace(name: "slice", scope: !35)
!1320 = !DISubroutineType(types: !1321)
!1321 = !{!302, !1322}
!1322 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&mut [u8]", file: !2, size: 128, align: 64, elements: !1323, templateParams: !23, identifier: "5acbf15c847666982b641ea58cf98317")
!1323 = !{!1324, !1325}
!1324 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1322, file: !2, baseType: !326, size: 64, align: 64)
!1325 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1322, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1326 = !{!1315}
!1327 = !DILocation(line: 765, column: 29, scope: !1316, inlinedAt: !1328)
!1328 = distinct !DILocation(line: 15, column: 13, scope: !1283)
!1329 = !DILocation(line: 767, column: 6, scope: !1316, inlinedAt: !1328)
!1330 = !DILocalVariable(name: "self", arg: 1, scope: !1331, file: !467, line: 58, type: !302)
!1331 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hf7ce98efe5a9f2a7E", scope: !497, file: !467, line: 58, type: !1332, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1335, retainedNodes: !1334)
!1332 = !DISubroutineType(types: !1333)
!1333 = !{!279, !302}
!1334 = !{!1330}
!1335 = !{!329, !1336}
!1336 = !DITemplateTypeParameter(name: "U", type: !33)
!1337 = !DILocation(line: 58, column: 26, scope: !1331, inlinedAt: !1338)
!1338 = distinct !DILocation(line: 15, column: 13, scope: !1283)
!1339 = !DILocation(line: 60, column: 6, scope: !1331, inlinedAt: !1338)
!1340 = !DILocation(line: 16, column: 13, scope: !1283)
!1341 = !DILocalVariable(name: "self", arg: 1, scope: !1342, file: !1317, line: 735, type: !1345)
!1342 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h51460bce86db60a5E", scope: !1318, file: !1317, line: 735, type: !1343, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !328, retainedNodes: !1349)
!1343 = !DISubroutineType(types: !1344)
!1344 = !{!145, !1345}
!1345 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !1346, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!1346 = !{!1347, !1348}
!1347 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !1345, file: !2, baseType: !326, size: 64, align: 64)
!1348 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !1345, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!1349 = !{!1341}
!1350 = !DILocation(line: 735, column: 25, scope: !1342, inlinedAt: !1351)
!1351 = distinct !DILocation(line: 16, column: 13, scope: !1283)
!1352 = !DILocation(line: 737, column: 6, scope: !1342, inlinedAt: !1351)
!1353 = !DILocalVariable(name: "self", arg: 1, scope: !1354, file: !1355, line: 59, type: !145)
!1354 = distinct !DISubprogram(name: "cast<u8, core::ffi::c_void>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17hed2d6068cfe1b4e7E", scope: !1356, file: !1355, line: 59, type: !1358, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !1335, retainedNodes: !1361)
!1355 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!1356 = !DINamespace(name: "{impl#0}", scope: !1357)
!1357 = !DINamespace(name: "const_ptr", scope: !42)
!1358 = !DISubroutineType(types: !1359)
!1359 = !{!1360, !145}
!1360 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!1361 = !{!1353}
!1362 = !DILocation(line: 59, column: 26, scope: !1354, inlinedAt: !1363)
!1363 = distinct !DILocation(line: 16, column: 13, scope: !1283)
!1364 = !DILocation(line: 61, column: 6, scope: !1354, inlinedAt: !1363)
!1365 = !DILocation(line: 14, column: 19, scope: !1283)
!1366 = !DILocation(line: 14, column: 9, scope: !1283)
!1367 = !DILocation(line: 20, column: 10, scope: !1283)
!1368 = !{i64 1}
!1369 = !DILocation(line: 20, column: 5, scope: !1283)
!1370 = !DILocation(line: 21, column: 10, scope: !1283)
!1371 = !DILocation(line: 21, column: 5, scope: !1283)
!1372 = !DILocation(line: 22, column: 2, scope: !1274)
!1373 = !DILocation(line: 9, column: 1, scope: !1274)
