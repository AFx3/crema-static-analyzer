; ModuleID = '/tmp/project/target/debug/deps/b20g_realloc_success_result_use_clean-5cbf2daf42de66cf.ll'
source_filename = "2e9c5hohznn6jnvu"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h202134541cf9a9aaE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h49e476a37040cd55E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h573b1a815a23b20eE(ptr %f) unnamed_addr #0 !dbg !41 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !54, metadata !DIExpression()), !dbg !62
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !62
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !48, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !49, metadata !DIExpression()), !dbg !65
  call void @_ZN4core3ops8function6FnOnce9call_once17h510e4701a5e25a73E(ptr %f), !dbg !66
  call void asm sideeffect "", "~{memory}"(), !dbg !67, !srcloc !68
  ret void, !dbg !69
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17hea08bd03b1b295bfE(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !70 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !78, metadata !DIExpression()), !dbg !84
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !79, metadata !DIExpression()), !dbg !85
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !80, metadata !DIExpression()), !dbg !86
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !81, metadata !DIExpression()), !dbg !87
  store ptr %main, ptr %_8, align 8, !dbg !88
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !89
  store i64 %0, ptr %_5, align 8, !dbg !89
  %v = load i64, ptr %_5, align 8, !dbg !90, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !90
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !82, metadata !DIExpression()), !dbg !91
  ret i64 %v, !dbg !92
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE"(ptr align 8 %_1) unnamed_addr #2 !dbg !93 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !99, metadata !DIExpression(DW_OP_deref)), !dbg !100
  %_4 = load ptr, ptr %_1, align 8, !dbg !101, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h573b1a815a23b20eE(ptr %_4), !dbg !102
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h12adc81bae670f31E"(), !dbg !102
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !102
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !103, metadata !DIExpression()), !dbg !121
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !102
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !132
  %_0 = zext i8 %self to i32, !dbg !134
  ret i32 %_0, !dbg !135
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h49e476a37040cd55E"(ptr %_1) unnamed_addr #2 !dbg !136 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !145, metadata !DIExpression()), !dbg !150
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !146, metadata !DIExpression()), !dbg !150
  %0 = load ptr, ptr %_1, align 8, !dbg !150, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hc93d2ca803dad2ebE(ptr %0), !dbg !150
  ret i32 %_0, !dbg !150
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h510e4701a5e25a73E(ptr %_1) unnamed_addr #2 !dbg !151 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !153, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !154, metadata !DIExpression()), !dbg !157
  call void %_1(), !dbg !157
  ret void, !dbg !157
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hc93d2ca803dad2ebE(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !158 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !162, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !163, metadata !DIExpression()), !dbg !164
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !164

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !164, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !164
  %4 = load i32, ptr %3, align 8, !dbg !164, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !164
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !164
  resume { ptr, i32 } %6, !dbg !164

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
  ret i32 %_0, !dbg !164
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core3ptr13read_volatile17he7c316a121128ba6E(ptr %src) unnamed_addr #2 !dbg !165 {
start:
  %0 = alloca i8, align 1
  %src.dbg.spill = alloca ptr, align 8
  store ptr %src, ptr %src.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !171, metadata !DIExpression()), !dbg !174
  %1 = load volatile i8, ptr %src, align 1, !dbg !175
  store i8 %1, ptr %0, align 1, !dbg !175
  %_0 = load i8, ptr %0, align 1, !dbg !175, !noundef !23
  ret i8 %_0, !dbg !176
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE"(ptr %self) unnamed_addr #2 !dbg !177 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !186, metadata !DIExpression()), !dbg !189
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !190
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !191, metadata !DIExpression()), !dbg !198
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !200, metadata !DIExpression()), !dbg !205
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !207, metadata !DIExpression()), !dbg !215
  %_3 = ptrtoint ptr %self to i64, !dbg !217
  %_0 = icmp eq i64 %_3, 0, !dbg !218
  ret i1 %_0, !dbg !219
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h202134541cf9a9aaE"(ptr align 8 %_1) unnamed_addr #2 !dbg !220 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !224, metadata !DIExpression()), !dbg !227
  ret void, !dbg !227
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core4hint9black_box17ha55fc105fb82f1a3E(i8 %dummy) unnamed_addr #2 !dbg !228 {
start:
  %0 = alloca i8, align 1
  %dummy.dbg.spill = alloca i8, align 1
  store i8 %dummy, ptr %dummy.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !232, metadata !DIExpression()), !dbg !233
  store i8 %dummy, ptr %0, align 1, !dbg !234
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !234, !srcloc !68
  %_0 = load i8, ptr %0, align 1, !dbg !234, !noundef !23
  ret i8 %_0, !dbg !235
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h12adc81bae670f31E"() unnamed_addr #2 !dbg !236 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !241, metadata !DIExpression()), !dbg !243
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !242, metadata !DIExpression()), !dbg !243
  ret i8 0, !dbg !244
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN37b20g_realloc_success_result_use_clean4main17he2c4fc9184e510f5E() unnamed_addr #1 !dbg !245 {
start:
  %self.dbg.spill.i = alloca ptr, align 8
  %q.dbg.spill = alloca ptr, align 8, !dbg !253
  %p.dbg.spill = alloca ptr, align 8, !dbg !253
  %p = call ptr @gate_seed_malloc(i64 16), !dbg !253
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !253
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !249, metadata !DIExpression()), !dbg !254
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE"(ptr %p), !dbg !255
  br i1 %_2, label %bb11, label %bb3, !dbg !255

bb3:                                              ; preds = %start
  %q = call ptr @realloc(ptr %p, i64 64), !dbg !256
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !256
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !251, metadata !DIExpression()), !dbg !257
  %_6 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE"(ptr %q), !dbg !258
  br i1 %_6, label %bb6, label %bb7, !dbg !258

bb11:                                             ; preds = %bb6, %bb7, %start
  ret void, !dbg !259

bb7:                                              ; preds = %bb3
  store ptr %q, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !260, metadata !DIExpression()), !dbg !267
  %_10 = call i8 @_ZN4core3ptr13read_volatile17he7c316a121128ba6E(ptr %q), !dbg !269
  %_9 = call i8 @_ZN4core4hint9black_box17ha55fc105fb82f1a3E(i8 %_10), !dbg !270
  call void @free(ptr %q), !dbg !271
  br label %bb11, !dbg !271

bb6:                                              ; preds = %bb3
  call void @free(ptr %p), !dbg !272
  br label %bb11, !dbg !272
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare ptr @gate_seed_malloc(i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #4 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17hea08bd03b1b295bfE(ptr @_ZN37b20g_realloc_success_result_use_clean4main17he2c4fc9184e510f5E, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nonlazybind "target-cpu"="x86-64" }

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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !40, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/2e9c5hohznn6jnvu", directory: "/tmp/project")
!32 = !{!33}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !34, file: !2, baseType: !36, size: 8, align: 8, flags: DIFlagEnumClass, elements: !37)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!37 = !{!38, !39}
!38 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!39 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!40 = !{!0}
!41 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h573b1a815a23b20eE", scope: !43, file: !42, line: 131, type: !45, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !51, retainedNodes: !47)
!42 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!43 = !DINamespace(name: "backtrace", scope: !44)
!44 = !DINamespace(name: "sys_common", scope: !17)
!45 = !DISubroutineType(types: !46)
!46 = !{null, !20}
!47 = !{!48, !49}
!48 = !DILocalVariable(name: "f", arg: 1, scope: !41, file: !42, line: 131, type: !20)
!49 = !DILocalVariable(name: "result", scope: !50, file: !42, line: 135, type: !7, align: 1)
!50 = distinct !DILexicalBlock(scope: !41, file: !42, line: 135, column: 5)
!51 = !{!52, !53}
!52 = !DITemplateTypeParameter(name: "F", type: !20)
!53 = !DITemplateTypeParameter(name: "T", type: !7)
!54 = !DILocalVariable(name: "dummy", scope: !55, file: !56, line: 292, type: !7, align: 1)
!55 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h7eecdf3e7761ad1fE", scope: !57, file: !56, line: 292, type: !58, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !60)
!56 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!57 = !DINamespace(name: "hint", scope: !35)
!58 = !DISubroutineType(types: !59)
!59 = !{null, !7}
!60 = !{!54}
!61 = !{!53}
!62 = !DILocation(line: 292, column: 27, scope: !55, inlinedAt: !63)
!63 = !DILocation(line: 138, column: 5, scope: !50)
!64 = !DILocation(line: 131, column: 43, scope: !41)
!65 = !DILocation(line: 135, column: 9, scope: !50)
!66 = !DILocation(line: 135, column: 18, scope: !41)
!67 = !DILocation(line: 293, column: 5, scope: !55, inlinedAt: !63)
!68 = !{i32 337377}
!69 = !DILocation(line: 141, column: 2, scope: !41)
!70 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17hea08bd03b1b295bfE", scope: !16, file: !71, line: 159, type: !72, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !77)
!71 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!72 = !DISubroutineType(types: !73)
!73 = !{!74, !20, !74, !75, !36}
!74 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !76, size: 64, align: 64, dwarfAddressSpace: 0)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!77 = !{!78, !79, !80, !81, !82}
!78 = !DILocalVariable(name: "main", arg: 1, scope: !70, file: !71, line: 160, type: !20)
!79 = !DILocalVariable(name: "argc", arg: 2, scope: !70, file: !71, line: 161, type: !74)
!80 = !DILocalVariable(name: "argv", arg: 3, scope: !70, file: !71, line: 162, type: !75)
!81 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !70, file: !71, line: 163, type: !36)
!82 = !DILocalVariable(name: "v", scope: !83, file: !71, line: 165, type: !74, align: 8)
!83 = distinct !DILexicalBlock(scope: !70, file: !71, line: 165, column: 5)
!84 = !DILocation(line: 160, column: 5, scope: !70)
!85 = !DILocation(line: 161, column: 5, scope: !70)
!86 = !DILocation(line: 162, column: 5, scope: !70)
!87 = !DILocation(line: 163, column: 5, scope: !70)
!88 = !DILocation(line: 166, column: 10, scope: !70)
!89 = !DILocation(line: 165, column: 17, scope: !70)
!90 = !DILocation(line: 165, column: 12, scope: !70)
!91 = !DILocation(line: 165, column: 12, scope: !83)
!92 = !DILocation(line: 172, column: 2, scope: !70)
!93 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE", scope: !15, file: !71, line: 166, type: !94, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !98)
!94 = !DISubroutineType(types: !95)
!95 = !{!96, !97}
!96 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!98 = !{!99}
!99 = !DILocalVariable(name: "main", scope: !93, file: !71, line: 160, type: !20, align: 8)
!100 = !DILocation(line: 160, column: 5, scope: !93)
!101 = !DILocation(line: 166, column: 77, scope: !93)
!102 = !DILocation(line: 166, column: 18, scope: !93)
!103 = !DILocalVariable(name: "self", arg: 1, scope: !104, file: !105, line: 1888, type: !106)
!104 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h0067009c4fc7c648E", scope: !106, file: !105, line: 1888, type: !117, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !119, retainedNodes: !120)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !107, file: !2, size: 8, align: 8, elements: !108, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!107 = !DINamespace(name: "process", scope: !17)
!108 = !{!109}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !106, file: !2, baseType: !110, size: 8, align: 8)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !111, file: !2, size: 8, align: 8, elements: !115, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!111 = !DINamespace(name: "process_common", scope: !112)
!112 = !DINamespace(name: "process", scope: !113)
!113 = !DINamespace(name: "unix", scope: !114)
!114 = !DINamespace(name: "sys", scope: !17)
!115 = !{!116}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !110, file: !2, baseType: !36, size: 8, align: 8)
!117 = !DISubroutineType(types: !118)
!118 = !{!96, !106}
!119 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h0067009c4fc7c648E", scope: !106, file: !105, line: 1888, type: !117, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!120 = !{!103}
!121 = !DILocation(line: 1888, column: 19, scope: !104, inlinedAt: !122)
!122 = !DILocation(line: 166, column: 92, scope: !93)
!123 = !DILocalVariable(name: "self", scope: !124, file: !125, line: 593, type: !131, align: 8)
!124 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h573b0794ce4f9afaE", scope: !110, file: !125, line: 593, type: !126, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !129, retainedNodes: !130)
!125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!126 = !DISubroutineType(types: !127)
!127 = !{!96, !128}
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!129 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h573b0794ce4f9afaE", scope: !110, file: !125, line: 593, type: !126, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!130 = !{!123}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!132 = !DILocation(line: 593, column: 19, scope: !124, inlinedAt: !133)
!133 = !DILocation(line: 1889, column: 16, scope: !104, inlinedAt: !122)
!134 = !DILocation(line: 594, column: 9, scope: !124, inlinedAt: !133)
!135 = !DILocation(line: 166, column: 100, scope: !93)
!136 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h49e476a37040cd55E", scope: !138, file: !137, line: 250, type: !141, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !147, retainedNodes: !144)
!137 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!138 = !DINamespace(name: "FnOnce", scope: !139)
!139 = !DINamespace(name: "function", scope: !140)
!140 = !DINamespace(name: "ops", scope: !35)
!141 = !DISubroutineType(types: !142)
!142 = !{!96, !143}
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!144 = !{!145, !146}
!145 = !DILocalVariable(arg: 1, scope: !136, file: !137, line: 250, type: !143)
!146 = !DILocalVariable(arg: 2, scope: !136, file: !137, line: 250, type: !7)
!147 = !{!148, !149}
!148 = !DITemplateTypeParameter(name: "Self", type: !14)
!149 = !DITemplateTypeParameter(name: "Args", type: !7)
!150 = !DILocation(line: 250, column: 5, scope: !136)
!151 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h510e4701a5e25a73E", scope: !138, file: !137, line: 250, type: !45, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !155, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(arg: 1, scope: !151, file: !137, line: 250, type: !20)
!154 = !DILocalVariable(arg: 2, scope: !151, file: !137, line: 250, type: !7)
!155 = !{!156, !149}
!156 = !DITemplateTypeParameter(name: "Self", type: !20)
!157 = !DILocation(line: 250, column: 5, scope: !151)
!158 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hc93d2ca803dad2ebE", scope: !138, file: !137, line: 250, type: !159, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !147, retainedNodes: !161)
!159 = !DISubroutineType(types: !160)
!160 = !{!96, !14}
!161 = !{!162, !163}
!162 = !DILocalVariable(arg: 1, scope: !158, file: !137, line: 250, type: !14)
!163 = !DILocalVariable(arg: 2, scope: !158, file: !137, line: 250, type: !7)
!164 = !DILocation(line: 250, column: 5, scope: !158)
!165 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17he7c316a121128ba6E", scope: !167, file: !166, line: 1536, type: !168, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !172, retainedNodes: !170)
!166 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!167 = !DINamespace(name: "ptr", scope: !35)
!168 = !DISubroutineType(types: !169)
!169 = !{!36, !76}
!170 = !{!171}
!171 = !DILocalVariable(name: "src", arg: 1, scope: !165, file: !166, line: 1536, type: !76)
!172 = !{!173}
!173 = !DITemplateTypeParameter(name: "T", type: !36)
!174 = !DILocation(line: 1536, column: 32, scope: !165)
!175 = !DILocation(line: 1543, column: 9, scope: !165)
!176 = !DILocation(line: 1545, column: 2, scope: !165)
!177 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE", scope: !179, file: !178, line: 34, type: !181, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !187, retainedNodes: !185)
!178 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!179 = !DINamespace(name: "{impl#0}", scope: !180)
!180 = !DINamespace(name: "mut_ptr", scope: !167)
!181 = !DISubroutineType(types: !182)
!182 = !{!183, !184}
!183 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!184 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!185 = !{!186}
!186 = !DILocalVariable(name: "self", arg: 1, scope: !177, file: !178, line: 34, type: !184)
!187 = !{!188}
!188 = !DITemplateTypeParameter(name: "T", type: !33)
!189 = !DILocation(line: 34, column: 26, scope: !177)
!190 = !DILocation(line: 51, column: 37, scope: !177)
!191 = !DILocalVariable(name: "ptr", arg: 1, scope: !192, file: !178, line: 36, type: !196)
!192 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17had064bc326cd28f3E", scope: !193, file: !178, line: 36, type: !194, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !197)
!193 = !DINamespace(name: "is_null", scope: !179)
!194 = !DISubroutineType(types: !195)
!195 = !{!183, !196}
!196 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!197 = !{!191}
!198 = !DILocation(line: 36, column: 25, scope: !192, inlinedAt: !199)
!199 = !DILocation(line: 51, column: 18, scope: !177)
!200 = !DILocalVariable(name: "self", arg: 1, scope: !201, file: !178, line: 210, type: !196)
!201 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17heda83b3f4c5dd984E", scope: !179, file: !178, line: 210, type: !202, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !172, retainedNodes: !204)
!202 = !DISubroutineType(types: !203)
!203 = !{!9, !196}
!204 = !{!200}
!205 = !DILocation(line: 210, column: 17, scope: !201, inlinedAt: !206)
!206 = !DILocation(line: 37, column: 17, scope: !192, inlinedAt: !199)
!207 = !DILocalVariable(name: "self", arg: 1, scope: !208, file: !178, line: 58, type: !196)
!208 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7c099dc95398c589E", scope: !179, file: !178, line: 58, type: !209, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !213, retainedNodes: !212)
!209 = !DISubroutineType(types: !210)
!210 = !{!211, !196}
!211 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!212 = !{!207}
!213 = !{!173, !214}
!214 = !DITemplateTypeParameter(name: "U", type: !7)
!215 = !DILocation(line: 58, column: 26, scope: !208, inlinedAt: !216)
!216 = !DILocation(line: 214, column: 38, scope: !201, inlinedAt: !206)
!217 = !DILocation(line: 214, column: 18, scope: !201, inlinedAt: !206)
!218 = !DILocation(line: 37, column: 13, scope: !192, inlinedAt: !199)
!219 = !DILocation(line: 52, column: 6, scope: !177)
!220 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h202134541cf9a9aaE", scope: !167, file: !166, line: 497, type: !221, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !225, retainedNodes: !223)
!221 = !DISubroutineType(types: !222)
!222 = !{null, !143}
!223 = !{!224}
!224 = !DILocalVariable(arg: 1, scope: !220, file: !166, line: 497, type: !143)
!225 = !{!226}
!226 = !DITemplateTypeParameter(name: "T", type: !14)
!227 = !DILocation(line: 497, column: 1, scope: !220)
!228 = distinct !DISubprogram(name: "black_box<u8>", linkageName: "_ZN4core4hint9black_box17ha55fc105fb82f1a3E", scope: !57, file: !56, line: 292, type: !229, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !172, retainedNodes: !231)
!229 = !DISubroutineType(types: !230)
!230 = !{!36, !36}
!231 = !{!232}
!232 = !DILocalVariable(name: "dummy", arg: 1, scope: !228, file: !56, line: 292, type: !36)
!233 = !DILocation(line: 292, column: 27, scope: !228)
!234 = !DILocation(line: 293, column: 5, scope: !228)
!235 = !DILocation(line: 294, column: 2, scope: !228)
!236 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h12adc81bae670f31E", scope: !237, file: !105, line: 2252, type: !238, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !240)
!237 = !DINamespace(name: "{impl#53}", scope: !107)
!238 = !DISubroutineType(types: !239)
!239 = !{!106, !7}
!240 = !{!241, !242}
!241 = !DILocalVariable(name: "self", scope: !236, file: !105, line: 2252, type: !7, align: 1)
!242 = !DILocalVariable(arg: 1, scope: !236, file: !105, line: 2252, type: !7)
!243 = !DILocation(line: 2252, column: 15, scope: !236)
!244 = !DILocation(line: 2254, column: 6, scope: !236)
!245 = distinct !DISubprogram(name: "main", linkageName: "_ZN37b20g_realloc_success_result_use_clean4main17he2c4fc9184e510f5E", scope: !247, file: !246, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !248)
!246 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "9b54546ecb53fd59072d2752c5357f33")
!247 = !DINamespace(name: "b20g_realloc_success_result_use_clean", scope: null)
!248 = !{!249, !251}
!249 = !DILocalVariable(name: "p", scope: !250, file: !246, line: 5, type: !184, align: 8)
!250 = distinct !DILexicalBlock(scope: !245, file: !246, line: 5, column: 21)
!251 = !DILocalVariable(name: "q", scope: !252, file: !246, line: 5, type: !184, align: 8)
!252 = distinct !DILexicalBlock(scope: !250, file: !246, line: 5, column: 73)
!253 = !DILocation(line: 5, column: 27, scope: !245)
!254 = !DILocation(line: 5, column: 25, scope: !250)
!255 = !DILocation(line: 5, column: 52, scope: !250)
!256 = !DILocation(line: 5, column: 79, scope: !250)
!257 = !DILocation(line: 5, column: 77, scope: !252)
!258 = !DILocation(line: 5, column: 97, scope: !252)
!259 = !DILocation(line: 5, column: 191, scope: !245)
!260 = !DILocalVariable(name: "self", arg: 1, scope: !261, file: !178, line: 58, type: !184)
!261 = distinct !DISubprogram(name: "cast<core::ffi::c_void, u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2b4806af403c7af0E", scope: !179, file: !178, line: 58, type: !262, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !265, retainedNodes: !264)
!262 = !DISubroutineType(types: !263)
!263 = !{!196, !184}
!264 = !{!260}
!265 = !{!188, !266}
!266 = !DITemplateTypeParameter(name: "U", type: !36)
!267 = !DILocation(line: 58, column: 26, scope: !261, inlinedAt: !268)
!268 = distinct !DILocation(line: 5, column: 159, scope: !252)
!269 = !DILocation(line: 5, column: 135, scope: !252)
!270 = !DILocation(line: 5, column: 125, scope: !252)
!271 = !DILocation(line: 5, column: 177, scope: !252)
!272 = !DILocation(line: 5, column: 109, scope: !252)
