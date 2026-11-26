; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h6e9c21f2d2aedd3aE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h455845755b938d89E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfc956d72c4c13b55E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfc956d72c4c13b55E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h6e9c21f2d2aedd3aE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h455845755b938d89E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hfc956d72c4c13b55E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hce46ba236db8dfcbE(ptr %dummy) unnamed_addr #0 !dbg !33 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !42, metadata !DIExpression()), !dbg !45
  store ptr %dummy, ptr %0, align 8, !dbg !46
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !46, !srcloc !47
  %_0 = load ptr, ptr %0, align 8, !dbg !46, !noundef !23
  ret ptr %_0, !dbg !48
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN26b64_formal_nofree_fallback4main17hb08630afc17b7319E() unnamed_addr #2 !dbg !49 {
start:
  %p.dbg.spill = alloca ptr, align 8, !dbg !55
  %p = call ptr @calloc(i64 1, i64 4), !dbg !55
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !55
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !53, metadata !DIExpression()), !dbg !56
  %_2 = call ptr @_ZN4core4hint9black_box17hce46ba236db8dfcbE(ptr %p), !dbg !57
  call void @free(ptr %p), !dbg !58
  ret void, !dbg !59
}

; Function Attrs: nonlazybind uwtable
declare ptr @calloc(i64, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

!llvm.ident = !{!24}
!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!28, !29, !30, !31, !32}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable}", scope: null, file: !2, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "<unknown>", directory: "")
!3 = !DICompositeType(tag: DW_TAG_structure_type, name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable_type}", file: !2, size: 384, align: 64, flags: DIFlagArtificial, elements: !4, vtableHolder: !14, templateParams: !23, identifier: "6c3fc9a3bc1e087568981c0d1c1a3bc")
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
!14 = !DICompositeType(tag: DW_TAG_structure_type, name: "{closure_env#0}<()>", scope: !15, file: !2, size: 64, align: 64, elements: !18, templateParams: !23, identifier: "aa3e705552701cd1abb89269aa077c08")
!15 = !DINamespace(name: "lang_start", scope: !16)
!16 = !DINamespace(name: "rt", scope: !17)
!17 = !DINamespace(name: "std", scope: null)
!18 = !{!19}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "main", scope: !14, file: !2, baseType: !20, size: 64, align: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn()", baseType: !21, size: 64, align: 64, dwarfAddressSpace: 0)
!21 = !DISubroutineType(types: !22)
!22 = !{null}
!23 = !{}
!24 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!25 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !26, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, globals: !27, splitDebugInlining: false)
!26 = !DIFile(filename: "src/main.rs/@/g1abq4ff7o20t3a", directory: "/tmp/project")
!27 = !{!0}
!28 = !{i32 8, !"PIC Level", i32 2}
!29 = !{i32 7, !"PIE Level", i32 2}
!30 = !{i32 2, !"RtLibUseGOT", i32 1}
!31 = !{i32 2, !"Dwarf Version", i32 4}
!32 = !{i32 2, !"Debug Info Version", i32 3}
!33 = distinct !DISubprogram(name: "black_box<*mut u8>", linkageName: "_ZN4core4hint9black_box17hce46ba236db8dfcbE", scope: !35, file: !34, line: 292, type: !37, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !43, retainedNodes: !41)
!34 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!35 = !DINamespace(name: "hint", scope: !36)
!36 = !DINamespace(name: "core", scope: null)
!37 = !DISubroutineType(types: !38)
!38 = !{!39, !39}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !40, size: 64, align: 64, dwarfAddressSpace: 0)
!40 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!41 = !{!42}
!42 = !DILocalVariable(name: "dummy", arg: 1, scope: !33, file: !34, line: 292, type: !39)
!43 = !{!44}
!44 = !DITemplateTypeParameter(name: "T", type: !39)
!45 = !DILocation(line: 292, column: 27, scope: !33)
!46 = !DILocation(line: 293, column: 5, scope: !33)
!47 = !{i32 903915}
!48 = !DILocation(line: 294, column: 2, scope: !33)
!49 = distinct !DISubprogram(name: "main", linkageName: "_ZN26b64_formal_nofree_fallback4main17hb08630afc17b7319E", scope: !51, file: !50, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !52)
!50 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "1bde99ae188064e0fa9b197412dfaf28")
!51 = !DINamespace(name: "b64_formal_nofree_fallback", scope: null)
!52 = !{!53}
!53 = !DILocalVariable(name: "p", scope: !54, file: !50, line: 3, type: !39, align: 8)
!54 = distinct !DILexicalBlock(scope: !49, file: !50, line: 3, column: 22)
!55 = !DILocation(line: 3, column: 30, scope: !49)
!56 = !DILocation(line: 3, column: 26, scope: !54)
!57 = !DILocation(line: 3, column: 44, scope: !54)
!58 = !DILocation(line: 3, column: 69, scope: !54)
!59 = !DILocation(line: 3, column: 81, scope: !49)
