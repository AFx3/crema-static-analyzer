; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrComponents<core::ffi::c_void>" = type { ptr, {} }
%"core::ptr::metadata::PtrRepr<core::ffi::c_void>" = type { [1 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2c8af3d703a9d4c3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hef7c827863967663E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2c8af3d703a9d4c3E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hef7c827863967663E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b40_realloc_null_dynamic_size_leak4main17h1d75afa293aa49aaE() unnamed_addr #2 !dbg !41 {
start:
  %_2.i = alloca %"core::ptr::metadata::PtrComponents<core::ffi::c_void>", align 8
  %_1.i = alloca %"core::ptr::metadata::PtrRepr<core::ffi::c_void>", align 8
  %data_address.dbg.spill.i = alloca ptr, align 8
  %addr.dbg.spill.i = alloca i64, align 8
  %_q.dbg.spill = alloca ptr, align 8, !dbg !52
  %p.dbg.spill = alloca ptr, align 8, !dbg !52
  %n.dbg.spill = alloca i64, align 8, !dbg !52
  %_2 = call i32 @_ZN3std7process2id17h9576468084bbf6e5E(), !dbg !52
  %n = zext i32 %_2 to i64, !dbg !52
  store i64 %n, ptr %n.dbg.spill, align 8, !dbg !52
  call void @llvm.dbg.declare(metadata ptr %n.dbg.spill, metadata !45, metadata !DIExpression()), !dbg !53
  store i64 0, ptr %addr.dbg.spill.i, align 8, !dbg !54
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill.i, metadata !62, metadata !DIExpression()), !dbg !54
  store ptr null, ptr %data_address.dbg.spill.i, align 8, !dbg !72
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill.i, metadata !79, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.declare(metadata ptr undef, metadata !80, metadata !DIExpression()), !dbg !82
  store ptr null, ptr %_2.i, align 8, !dbg !83
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_1.i, ptr align 8 %_2.i, i64 8, i1 false), !dbg !84
  %_0.i = load ptr, ptr %_1.i, align 8, !dbg !84, !noundef !23
  store ptr %_0.i, ptr %p.dbg.spill, align 8, !dbg !85
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !47, metadata !DIExpression()), !dbg !86
  %_q = call ptr @realloc(ptr %_0.i, i64 %n), !dbg !87
  store ptr %_q, ptr %_q.dbg.spill, align 8, !dbg !87
  call void @llvm.dbg.declare(metadata ptr %_q.dbg.spill, metadata !50, metadata !DIExpression()), !dbg !88
  ret void, !dbg !89
}

; Function Attrs: nonlazybind uwtable
declare i32 @_ZN3std7process2id17h9576468084bbf6e5E() unnamed_addr #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.ident = !{!24}
!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!36, !37, !38, !39, !40}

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
!25 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !26, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !27, globals: !35, splitDebugInlining: false)
!26 = !DIFile(filename: "src/main.rs/@/40pyk877o67atxir", directory: "/tmp/project")
!27 = !{!28}
!28 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !29, file: !2, baseType: !31, size: 8, align: 8, flags: DIFlagEnumClass, elements: !32)
!29 = !DINamespace(name: "ffi", scope: !30)
!30 = !DINamespace(name: "core", scope: null)
!31 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!32 = !{!33, !34}
!33 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!34 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!35 = !{!0}
!36 = !{i32 8, !"PIC Level", i32 2}
!37 = !{i32 7, !"PIE Level", i32 2}
!38 = !{i32 2, !"RtLibUseGOT", i32 1}
!39 = !{i32 2, !"Dwarf Version", i32 4}
!40 = !{i32 2, !"Debug Info Version", i32 3}
!41 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b40_realloc_null_dynamic_size_leak4main17h1d75afa293aa49aaE", scope: !43, file: !42, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !44)
!42 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "e292b3a2798cd536b92664c5cad89ec7")
!43 = !DINamespace(name: "b40_realloc_null_dynamic_size_leak", scope: null)
!44 = !{!45, !47, !50}
!45 = !DILocalVariable(name: "n", scope: !46, file: !42, line: 12, type: !9, align: 8)
!46 = distinct !DILexicalBlock(scope: !41, file: !42, line: 12, column: 5)
!47 = !DILocalVariable(name: "p", scope: !48, file: !42, line: 14, type: !49, align: 8)
!48 = distinct !DILexicalBlock(scope: !46, file: !42, line: 14, column: 9)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!50 = !DILocalVariable(name: "_q", scope: !51, file: !42, line: 15, type: !49, align: 8)
!51 = distinct !DILexicalBlock(scope: !48, file: !42, line: 15, column: 9)
!52 = !DILocation(line: 12, column: 13, scope: !41)
!53 = !DILocation(line: 12, column: 9, scope: !46)
!54 = !DILocation(line: 600, column: 29, scope: !55, inlinedAt: !65)
!55 = distinct !DISubprogram(name: "invalid_mut<()>", linkageName: "_ZN4core3ptr11invalid_mut17hcccdf5a28ab108dcE", scope: !57, file: !56, line: 600, type: !58, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !63, retainedNodes: !61)
!56 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!57 = !DINamespace(name: "ptr", scope: !30)
!58 = !DISubroutineType(types: !59)
!59 = !{!60, !9}
!60 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!61 = !{!62}
!62 = !DILocalVariable(name: "addr", scope: !55, file: !56, line: 600, type: !9, align: 8)
!63 = !{!64}
!64 = !DITemplateTypeParameter(name: "T", type: !7)
!65 = distinct !DILocation(line: 544, column: 24, scope: !66, inlinedAt: !71)
!66 = distinct !DISubprogram(name: "null_mut<core::ffi::c_void>", linkageName: "_ZN4core3ptr8null_mut17hc433d33504f2d732E", scope: !57, file: !56, line: 543, type: !67, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !69, retainedNodes: !23)
!67 = !DISubroutineType(types: !68)
!68 = !{!49}
!69 = !{!70}
!70 = !DITemplateTypeParameter(name: "T", type: !28)
!71 = distinct !DILocation(line: 14, column: 30, scope: !46)
!72 = !DILocation(line: 129, column: 5, scope: !73, inlinedAt: !81)
!73 = distinct !DISubprogram(name: "from_raw_parts_mut<core::ffi::c_void>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h5849b75bde3e7a54E", scope: !75, file: !74, line: 128, type: !76, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !69, retainedNodes: !78)
!74 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!75 = !DINamespace(name: "metadata", scope: !57)
!76 = !DISubroutineType(types: !77)
!77 = !{!49, !60, !7}
!78 = !{!79, !80}
!79 = !DILocalVariable(name: "data_address", scope: !73, file: !74, line: 129, type: !60, align: 8)
!80 = !DILocalVariable(name: "metadata", scope: !73, file: !74, line: 130, type: !7, align: 1)
!81 = distinct !DILocation(line: 544, column: 5, scope: !66, inlinedAt: !71)
!82 = !DILocation(line: 130, column: 5, scope: !73, inlinedAt: !81)
!83 = !DILocation(line: 135, column: 36, scope: !73, inlinedAt: !81)
!84 = !DILocation(line: 135, column: 14, scope: !73, inlinedAt: !81)
!85 = !DILocation(line: 14, column: 30, scope: !46)
!86 = !DILocation(line: 14, column: 13, scope: !48)
!87 = !DILocation(line: 15, column: 18, scope: !48)
!88 = !DILocation(line: 15, column: 13, scope: !51)
!89 = !DILocation(line: 17, column: 2, scope: !41)
