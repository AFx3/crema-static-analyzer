; ModuleID = '/tmp/project/target/debug/deps/c_malloc_c_double_free_df-e566286bbb57466c.ll'
source_filename = "ntj7vdq69t4mord"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc6c0e27c04de7712E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h4e21410099c88c53E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hbff5c52122f80e78E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hbff5c52122f80e78E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2439ae52d38ebaadE(ptr %f) unnamed_addr #0 !dbg !33 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !46, metadata !DIExpression()), !dbg !55
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !55
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !40, metadata !DIExpression()), !dbg !57
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !41, metadata !DIExpression()), !dbg !58
  call void @_ZN4core3ops8function6FnOnce9call_once17hcd8f5bb8e4e32886E(ptr %f), !dbg !59
  call void asm sideeffect "", "~{memory}"(), !dbg !60, !srcloc !61
  ret void, !dbg !62
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17h7a244f99b52793c1E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !63 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !72, metadata !DIExpression()), !dbg !78
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !73, metadata !DIExpression()), !dbg !79
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !74, metadata !DIExpression()), !dbg !80
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !75, metadata !DIExpression()), !dbg !81
  store ptr %main, ptr %_8, align 8, !dbg !82
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !83
  store i64 %0, ptr %_5, align 8, !dbg !83
  %v = load i64, ptr %_5, align 8, !dbg !84, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !84
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !76, metadata !DIExpression()), !dbg !85
  ret i64 %v, !dbg !86
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hbff5c52122f80e78E"(ptr align 8 %_1) unnamed_addr #2 !dbg !87 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !93, metadata !DIExpression(DW_OP_deref)), !dbg !94
  %_4 = load ptr, ptr %_1, align 8, !dbg !95, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2439ae52d38ebaadE(ptr %_4), !dbg !96
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h0526086b80c138c0E"(), !dbg !96
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !96
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !97, metadata !DIExpression()), !dbg !115
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !96
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !117, metadata !DIExpression()), !dbg !126
  %_0 = zext i8 %self to i32, !dbg !128
  ret i32 %_0, !dbg !129
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h4e21410099c88c53E"(ptr %_1) unnamed_addr #2 !dbg !130 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !139, metadata !DIExpression()), !dbg !144
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !140, metadata !DIExpression()), !dbg !144
  %0 = load ptr, ptr %_1, align 8, !dbg !144, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb9ae69dbeab06c12E(ptr %0), !dbg !144
  ret i32 %_0, !dbg !144
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb9ae69dbeab06c12E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !145 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !149, metadata !DIExpression()), !dbg !151
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !150, metadata !DIExpression()), !dbg !151
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hbff5c52122f80e78E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !151

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !151, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !151
  %4 = load i32, ptr %3, align 8, !dbg !151, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !151
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !151
  resume { ptr, i32 } %6, !dbg !151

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
  ret i32 %_0, !dbg !151
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17hcd8f5bb8e4e32886E(ptr %_1) unnamed_addr #2 !dbg !152 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !154, metadata !DIExpression()), !dbg !158
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !155, metadata !DIExpression()), !dbg !158
  call void %_1(), !dbg !158
  ret void, !dbg !158
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7b48fea036f565c7E"(ptr %self) unnamed_addr #2 !dbg !159 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !169, metadata !DIExpression()), !dbg !172
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !173
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !174, metadata !DIExpression()), !dbg !181
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !183, metadata !DIExpression()), !dbg !190
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !200
  %_3 = ptrtoint ptr %self to i64, !dbg !202
  %_0 = icmp eq i64 %_3, 0, !dbg !203
  ret i1 %_0, !dbg !204
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc6c0e27c04de7712E"(ptr align 8 %_1) unnamed_addr #2 !dbg !205 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !210, metadata !DIExpression()), !dbg !213
  ret void, !dbg !213
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h0526086b80c138c0E"() unnamed_addr #2 !dbg !214 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !219, metadata !DIExpression()), !dbg !221
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !220, metadata !DIExpression()), !dbg !221
  ret i8 0, !dbg !222
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN25c_malloc_c_double_free_df4main17hac3573aba448bad1E() unnamed_addr #1 !dbg !223 {
start:
  %p.dbg.spill = alloca ptr, align 8, !dbg !229
  %p = call ptr @c_alloc_i32(i32 34), !dbg !229
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !229
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !227, metadata !DIExpression()), !dbg !230
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7b48fea036f565c7E"(ptr %p), !dbg !231
  br i1 %_2, label %bb5, label %bb3, !dbg !231

bb3:                                              ; preds = %start
  call void @c_free_i32(ptr %p), !dbg !232
  call void @c_free_i32(ptr %p), !dbg !233
  br label %bb5, !dbg !233

bb5:                                              ; preds = %bb3, %start
  ret void, !dbg !234
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare ptr @c_alloc_i32(i32) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare void @c_free_i32(ptr) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #4 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17h7a244f99b52793c1E(ptr @_ZN25c_malloc_c_double_free_df4main17hac3573aba448bad1E, i64 %3, ptr %1, i8 0)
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
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !32, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/ntj7vdq69t4mord", directory: "/tmp/project")
!32 = !{!0}
!33 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2439ae52d38ebaadE", scope: !35, file: !34, line: 131, type: !37, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !43, retainedNodes: !39)
!34 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!35 = !DINamespace(name: "backtrace", scope: !36)
!36 = !DINamespace(name: "sys_common", scope: !17)
!37 = !DISubroutineType(types: !38)
!38 = !{null, !20}
!39 = !{!40, !41}
!40 = !DILocalVariable(name: "f", arg: 1, scope: !33, file: !34, line: 131, type: !20)
!41 = !DILocalVariable(name: "result", scope: !42, file: !34, line: 135, type: !7, align: 1)
!42 = distinct !DILexicalBlock(scope: !33, file: !34, line: 135, column: 5)
!43 = !{!44, !45}
!44 = !DITemplateTypeParameter(name: "F", type: !20)
!45 = !DITemplateTypeParameter(name: "T", type: !7)
!46 = !DILocalVariable(name: "dummy", scope: !47, file: !48, line: 292, type: !7, align: 1)
!47 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17h8277228f8d4cdbd8E", scope: !49, file: !48, line: 292, type: !51, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !54, retainedNodes: !53)
!48 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!49 = !DINamespace(name: "hint", scope: !50)
!50 = !DINamespace(name: "core", scope: null)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !7}
!53 = !{!46}
!54 = !{!45}
!55 = !DILocation(line: 292, column: 27, scope: !47, inlinedAt: !56)
!56 = !DILocation(line: 138, column: 5, scope: !42)
!57 = !DILocation(line: 131, column: 43, scope: !33)
!58 = !DILocation(line: 135, column: 9, scope: !42)
!59 = !DILocation(line: 135, column: 18, scope: !33)
!60 = !DILocation(line: 293, column: 5, scope: !47, inlinedAt: !56)
!61 = !{i32 1377515}
!62 = !DILocation(line: 141, column: 2, scope: !33)
!63 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17h7a244f99b52793c1E", scope: !16, file: !64, line: 159, type: !65, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !54, retainedNodes: !71)
!64 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!65 = !DISubroutineType(types: !66)
!66 = !{!67, !20, !67, !68, !70}
!67 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!68 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !69, size: 64, align: 64, dwarfAddressSpace: 0)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !70, size: 64, align: 64, dwarfAddressSpace: 0)
!70 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!71 = !{!72, !73, !74, !75, !76}
!72 = !DILocalVariable(name: "main", arg: 1, scope: !63, file: !64, line: 160, type: !20)
!73 = !DILocalVariable(name: "argc", arg: 2, scope: !63, file: !64, line: 161, type: !67)
!74 = !DILocalVariable(name: "argv", arg: 3, scope: !63, file: !64, line: 162, type: !68)
!75 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !63, file: !64, line: 163, type: !70)
!76 = !DILocalVariable(name: "v", scope: !77, file: !64, line: 165, type: !67, align: 8)
!77 = distinct !DILexicalBlock(scope: !63, file: !64, line: 165, column: 5)
!78 = !DILocation(line: 160, column: 5, scope: !63)
!79 = !DILocation(line: 161, column: 5, scope: !63)
!80 = !DILocation(line: 162, column: 5, scope: !63)
!81 = !DILocation(line: 163, column: 5, scope: !63)
!82 = !DILocation(line: 166, column: 10, scope: !63)
!83 = !DILocation(line: 165, column: 17, scope: !63)
!84 = !DILocation(line: 165, column: 12, scope: !63)
!85 = !DILocation(line: 165, column: 12, scope: !77)
!86 = !DILocation(line: 172, column: 2, scope: !63)
!87 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hbff5c52122f80e78E", scope: !15, file: !64, line: 166, type: !88, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !54, retainedNodes: !92)
!88 = !DISubroutineType(types: !89)
!89 = !{!90, !91}
!90 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!92 = !{!93}
!93 = !DILocalVariable(name: "main", scope: !87, file: !64, line: 160, type: !20, align: 8)
!94 = !DILocation(line: 160, column: 5, scope: !87)
!95 = !DILocation(line: 166, column: 77, scope: !87)
!96 = !DILocation(line: 166, column: 18, scope: !87)
!97 = !DILocalVariable(name: "self", arg: 1, scope: !98, file: !99, line: 1888, type: !100)
!98 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3f581cdc07f947a5E", scope: !100, file: !99, line: 1888, type: !111, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !113, retainedNodes: !114)
!99 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !101, file: !2, size: 8, align: 8, elements: !102, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!101 = !DINamespace(name: "process", scope: !17)
!102 = !{!103}
!103 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !100, file: !2, baseType: !104, size: 8, align: 8)
!104 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !105, file: !2, size: 8, align: 8, elements: !109, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!105 = !DINamespace(name: "process_common", scope: !106)
!106 = !DINamespace(name: "process", scope: !107)
!107 = !DINamespace(name: "unix", scope: !108)
!108 = !DINamespace(name: "sys", scope: !17)
!109 = !{!110}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !104, file: !2, baseType: !70, size: 8, align: 8)
!111 = !DISubroutineType(types: !112)
!112 = !{!90, !100}
!113 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217h3f581cdc07f947a5E", scope: !100, file: !99, line: 1888, type: !111, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!114 = !{!97}
!115 = !DILocation(line: 1888, column: 19, scope: !98, inlinedAt: !116)
!116 = !DILocation(line: 166, column: 92, scope: !87)
!117 = !DILocalVariable(name: "self", scope: !118, file: !119, line: 593, type: !125, align: 8)
!118 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h368ac331619d391aE", scope: !104, file: !119, line: 593, type: !120, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !123, retainedNodes: !124)
!119 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!120 = !DISubroutineType(types: !121)
!121 = !{!90, !122}
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !104, size: 64, align: 64, dwarfAddressSpace: 0)
!123 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217h368ac331619d391aE", scope: !104, file: !119, line: 593, type: !120, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!124 = !{!117}
!125 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !104, size: 64, align: 64, dwarfAddressSpace: 0)
!126 = !DILocation(line: 593, column: 19, scope: !118, inlinedAt: !127)
!127 = !DILocation(line: 1889, column: 16, scope: !98, inlinedAt: !116)
!128 = !DILocation(line: 594, column: 9, scope: !118, inlinedAt: !127)
!129 = !DILocation(line: 166, column: 100, scope: !87)
!130 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h4e21410099c88c53E", scope: !132, file: !131, line: 250, type: !135, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !141, retainedNodes: !138)
!131 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!132 = !DINamespace(name: "FnOnce", scope: !133)
!133 = !DINamespace(name: "function", scope: !134)
!134 = !DINamespace(name: "ops", scope: !50)
!135 = !DISubroutineType(types: !136)
!136 = !{!90, !137}
!137 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!138 = !{!139, !140}
!139 = !DILocalVariable(arg: 1, scope: !130, file: !131, line: 250, type: !137)
!140 = !DILocalVariable(arg: 2, scope: !130, file: !131, line: 250, type: !7)
!141 = !{!142, !143}
!142 = !DITemplateTypeParameter(name: "Self", type: !14)
!143 = !DITemplateTypeParameter(name: "Args", type: !7)
!144 = !DILocation(line: 250, column: 5, scope: !130)
!145 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb9ae69dbeab06c12E", scope: !132, file: !131, line: 250, type: !146, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !141, retainedNodes: !148)
!146 = !DISubroutineType(types: !147)
!147 = !{!90, !14}
!148 = !{!149, !150}
!149 = !DILocalVariable(arg: 1, scope: !145, file: !131, line: 250, type: !14)
!150 = !DILocalVariable(arg: 2, scope: !145, file: !131, line: 250, type: !7)
!151 = !DILocation(line: 250, column: 5, scope: !145)
!152 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hcd8f5bb8e4e32886E", scope: !132, file: !131, line: 250, type: !37, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !156, retainedNodes: !153)
!153 = !{!154, !155}
!154 = !DILocalVariable(arg: 1, scope: !152, file: !131, line: 250, type: !20)
!155 = !DILocalVariable(arg: 2, scope: !152, file: !131, line: 250, type: !7)
!156 = !{!157, !143}
!157 = !DITemplateTypeParameter(name: "Self", type: !20)
!158 = !DILocation(line: 250, column: 5, scope: !152)
!159 = distinct !DISubprogram(name: "is_null<i32>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h7b48fea036f565c7E", scope: !161, file: !160, line: 34, type: !164, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !170, retainedNodes: !168)
!160 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!161 = !DINamespace(name: "{impl#0}", scope: !162)
!162 = !DINamespace(name: "mut_ptr", scope: !163)
!163 = !DINamespace(name: "ptr", scope: !50)
!164 = !DISubroutineType(types: !165)
!165 = !{!166, !167}
!166 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !90, size: 64, align: 64, dwarfAddressSpace: 0)
!168 = !{!169}
!169 = !DILocalVariable(name: "self", arg: 1, scope: !159, file: !160, line: 34, type: !167)
!170 = !{!171}
!171 = !DITemplateTypeParameter(name: "T", type: !90)
!172 = !DILocation(line: 34, column: 26, scope: !159)
!173 = !DILocation(line: 51, column: 37, scope: !159)
!174 = !DILocalVariable(name: "ptr", arg: 1, scope: !175, file: !160, line: 36, type: !179)
!175 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h9d9265f516fab456E", scope: !176, file: !160, line: 36, type: !177, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !180)
!176 = !DINamespace(name: "is_null", scope: !161)
!177 = !DISubroutineType(types: !178)
!178 = !{!166, !179}
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !70, size: 64, align: 64, dwarfAddressSpace: 0)
!180 = !{!174}
!181 = !DILocation(line: 36, column: 25, scope: !175, inlinedAt: !182)
!182 = !DILocation(line: 51, column: 18, scope: !159)
!183 = !DILocalVariable(name: "self", arg: 1, scope: !184, file: !160, line: 210, type: !179)
!184 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h0372ab7ba421d631E", scope: !161, file: !160, line: 210, type: !185, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !188, retainedNodes: !187)
!185 = !DISubroutineType(types: !186)
!186 = !{!9, !179}
!187 = !{!183}
!188 = !{!189}
!189 = !DITemplateTypeParameter(name: "T", type: !70)
!190 = !DILocation(line: 210, column: 17, scope: !184, inlinedAt: !191)
!191 = !DILocation(line: 37, column: 17, scope: !175, inlinedAt: !182)
!192 = !DILocalVariable(name: "self", arg: 1, scope: !193, file: !160, line: 58, type: !179)
!193 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h42d49cc94d50d82bE", scope: !161, file: !160, line: 58, type: !194, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !198, retainedNodes: !197)
!194 = !DISubroutineType(types: !195)
!195 = !{!196, !179}
!196 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!197 = !{!192}
!198 = !{!189, !199}
!199 = !DITemplateTypeParameter(name: "U", type: !7)
!200 = !DILocation(line: 58, column: 26, scope: !193, inlinedAt: !201)
!201 = !DILocation(line: 214, column: 38, scope: !184, inlinedAt: !191)
!202 = !DILocation(line: 214, column: 18, scope: !184, inlinedAt: !191)
!203 = !DILocation(line: 37, column: 13, scope: !175, inlinedAt: !182)
!204 = !DILocation(line: 52, column: 6, scope: !159)
!205 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hc6c0e27c04de7712E", scope: !163, file: !206, line: 497, type: !207, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !211, retainedNodes: !209)
!206 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!207 = !DISubroutineType(types: !208)
!208 = !{null, !137}
!209 = !{!210}
!210 = !DILocalVariable(arg: 1, scope: !205, file: !206, line: 497, type: !137)
!211 = !{!212}
!212 = !DITemplateTypeParameter(name: "T", type: !14)
!213 = !DILocation(line: 497, column: 1, scope: !205)
!214 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h0526086b80c138c0E", scope: !215, file: !99, line: 2252, type: !216, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !218)
!215 = !DINamespace(name: "{impl#53}", scope: !101)
!216 = !DISubroutineType(types: !217)
!217 = !{!100, !7}
!218 = !{!219, !220}
!219 = !DILocalVariable(name: "self", scope: !214, file: !99, line: 2252, type: !7, align: 1)
!220 = !DILocalVariable(arg: 1, scope: !214, file: !99, line: 2252, type: !7)
!221 = !DILocation(line: 2252, column: 15, scope: !214)
!222 = !DILocation(line: 2254, column: 6, scope: !214)
!223 = distinct !DISubprogram(name: "main", linkageName: "_ZN25c_malloc_c_double_free_df4main17hac3573aba448bad1E", scope: !225, file: !224, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !226)
!224 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "af9fadc941ec2ebb45748673f9b4b509")
!225 = !DINamespace(name: "c_malloc_c_double_free_df", scope: null)
!226 = !{!227}
!227 = !DILocalVariable(name: "p", scope: !228, file: !224, line: 10, type: !167, align: 8)
!228 = distinct !DILexicalBlock(scope: !223, file: !224, line: 10, column: 9)
!229 = !DILocation(line: 10, column: 17, scope: !223)
!230 = !DILocation(line: 10, column: 13, scope: !228)
!231 = !DILocation(line: 11, column: 12, scope: !228)
!232 = !DILocation(line: 16, column: 9, scope: !228)
!233 = !DILocation(line: 17, column: 9, scope: !228)
!234 = !DILocation(line: 19, column: 2, scope: !223)
