; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrComponents<core::ffi::c_void>" = type { ptr, {} }
%"core::ptr::metadata::PtrRepr<core::ffi::c_void>" = type { [1 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17haf87df9b5dc61012E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd71af2619f8b1877E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc5d739b691b78e03E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc5d739b691b78e03E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17haf87df9b5dc61012E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hd71af2619f8b1877E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc5d739b691b78e03E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hdfb7fc4496623e2eE"(ptr %self) unnamed_addr #0 !dbg !41 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !51, metadata !DIExpression()), !dbg !54
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !55
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !56, metadata !DIExpression()), !dbg !63
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !65, metadata !DIExpression()), !dbg !72
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !74, metadata !DIExpression()), !dbg !82
  %_3 = ptrtoint ptr %self to i64, !dbg !84
  %_0 = icmp eq i64 %_3, 0, !dbg !85
  ret i1 %_0, !dbg !86
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b41_realloc_null_free_then_use_uaf4main17h34d924d0f95d6bfdE() unnamed_addr #2 !dbg !87 {
start:
  %_2.i = alloca %"core::ptr::metadata::PtrComponents<core::ffi::c_void>", align 8
  %_1.i = alloca %"core::ptr::metadata::PtrRepr<core::ffi::c_void>", align 8
  %data_address.dbg.spill.i = alloca ptr, align 8
  %addr.dbg.spill.i = alloca i64, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  %_byte.dbg.spill = alloca i8, align 1, !dbg !95
  %q.dbg.spill = alloca ptr, align 8, !dbg !95
  store i64 0, ptr %addr.dbg.spill.i, align 8, !dbg !96
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill.i, metadata !102, metadata !DIExpression()), !dbg !96
  store ptr null, ptr %data_address.dbg.spill.i, align 8, !dbg !110
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill.i, metadata !117, metadata !DIExpression()), !dbg !110
  call void @llvm.dbg.declare(metadata ptr undef, metadata !118, metadata !DIExpression()), !dbg !120
  store ptr null, ptr %_2.i, align 8, !dbg !121
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_1.i, ptr align 8 %_2.i, i64 8, i1 false), !dbg !122
  %_0.i = load ptr, ptr %_1.i, align 8, !dbg !122, !noundef !23
  %q = call ptr @realloc(ptr %_0.i, i64 64), !dbg !123
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !123
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !91, metadata !DIExpression()), !dbg !124
  %_4 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hdfb7fc4496623e2eE"(ptr %q), !dbg !125
  %_3 = xor i1 %_4, true, !dbg !126
  br i1 %_3, label %bb4, label %bb7, !dbg !126

bb7:                                              ; preds = %bb4, %start
  ret void, !dbg !127

bb4:                                              ; preds = %start
  call void @free(ptr %q), !dbg !128
  store ptr %q, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !129, metadata !DIExpression()), !dbg !136
  %_byte = load i8, ptr %q, align 1, !dbg !138, !noundef !23
  store i8 %_byte, ptr %_byte.dbg.spill, align 1, !dbg !138
  call void @llvm.dbg.declare(metadata ptr %_byte.dbg.spill, metadata !93, metadata !DIExpression()), !dbg !139
  br label %bb7, !dbg !140
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #3

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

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
!26 = !DIFile(filename: "src/main.rs/@/4ijqhu2n9ayr9pou", directory: "/tmp/project")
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
!41 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17hdfb7fc4496623e2eE", scope: !43, file: !42, line: 34, type: !46, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !52, retainedNodes: !50)
!42 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!43 = !DINamespace(name: "{impl#0}", scope: !44)
!44 = !DINamespace(name: "mut_ptr", scope: !45)
!45 = !DINamespace(name: "ptr", scope: !30)
!46 = !DISubroutineType(types: !47)
!47 = !{!48, !49}
!48 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!50 = !{!51}
!51 = !DILocalVariable(name: "self", arg: 1, scope: !41, file: !42, line: 34, type: !49)
!52 = !{!53}
!53 = !DITemplateTypeParameter(name: "T", type: !28)
!54 = !DILocation(line: 34, column: 26, scope: !41)
!55 = !DILocation(line: 51, column: 37, scope: !41)
!56 = !DILocalVariable(name: "ptr", arg: 1, scope: !57, file: !42, line: 36, type: !61)
!57 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h3af9536807541ef1E", scope: !58, file: !42, line: 36, type: !59, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !62)
!58 = !DINamespace(name: "is_null", scope: !43)
!59 = !DISubroutineType(types: !60)
!60 = !{!48, !61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !31, size: 64, align: 64, dwarfAddressSpace: 0)
!62 = !{!56}
!63 = !DILocation(line: 36, column: 25, scope: !57, inlinedAt: !64)
!64 = !DILocation(line: 51, column: 18, scope: !41)
!65 = !DILocalVariable(name: "self", arg: 1, scope: !66, file: !42, line: 210, type: !61)
!66 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h89f68b3c704e9d5dE", scope: !43, file: !42, line: 210, type: !67, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !70, retainedNodes: !69)
!67 = !DISubroutineType(types: !68)
!68 = !{!9, !61}
!69 = !{!65}
!70 = !{!71}
!71 = !DITemplateTypeParameter(name: "T", type: !31)
!72 = !DILocation(line: 210, column: 17, scope: !66, inlinedAt: !73)
!73 = !DILocation(line: 37, column: 17, scope: !57, inlinedAt: !64)
!74 = !DILocalVariable(name: "self", arg: 1, scope: !75, file: !42, line: 58, type: !61)
!75 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h57354ced7561cdaeE", scope: !43, file: !42, line: 58, type: !76, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !80, retainedNodes: !79)
!76 = !DISubroutineType(types: !77)
!77 = !{!78, !61}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!79 = !{!74}
!80 = !{!71, !81}
!81 = !DITemplateTypeParameter(name: "U", type: !7)
!82 = !DILocation(line: 58, column: 26, scope: !75, inlinedAt: !83)
!83 = !DILocation(line: 214, column: 38, scope: !66, inlinedAt: !73)
!84 = !DILocation(line: 214, column: 18, scope: !66, inlinedAt: !73)
!85 = !DILocation(line: 37, column: 13, scope: !57, inlinedAt: !64)
!86 = !DILocation(line: 52, column: 6, scope: !41)
!87 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b41_realloc_null_free_then_use_uaf4main17h34d924d0f95d6bfdE", scope: !89, file: !88, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !90)
!88 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "04befdc69737132a54bad74b394ffb8d")
!89 = !DINamespace(name: "b41_realloc_null_free_then_use_uaf", scope: null)
!90 = !{!91, !93}
!91 = !DILocalVariable(name: "q", scope: !92, file: !88, line: 11, type: !49, align: 8)
!92 = distinct !DILexicalBlock(scope: !87, file: !88, line: 11, column: 9)
!93 = !DILocalVariable(name: "_byte", scope: !94, file: !88, line: 14, type: !31, align: 1)
!94 = distinct !DILexicalBlock(scope: !92, file: !88, line: 14, column: 13)
!95 = !DILocation(line: 11, column: 25, scope: !87)
!96 = !DILocation(line: 600, column: 29, scope: !97, inlinedAt: !105)
!97 = distinct !DISubprogram(name: "invalid_mut<()>", linkageName: "_ZN4core3ptr11invalid_mut17h9b81500432f383c1E", scope: !45, file: !98, line: 600, type: !99, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !103, retainedNodes: !101)
!98 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!99 = !DISubroutineType(types: !100)
!100 = !{!78, !9}
!101 = !{!102}
!102 = !DILocalVariable(name: "addr", scope: !97, file: !98, line: 600, type: !9, align: 8)
!103 = !{!104}
!104 = !DITemplateTypeParameter(name: "T", type: !7)
!105 = distinct !DILocation(line: 544, column: 24, scope: !106, inlinedAt: !109)
!106 = distinct !DISubprogram(name: "null_mut<core::ffi::c_void>", linkageName: "_ZN4core3ptr8null_mut17h346e04ef894e3d1aE", scope: !45, file: !98, line: 543, type: !107, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !52, retainedNodes: !23)
!107 = !DISubroutineType(types: !108)
!108 = !{!49}
!109 = distinct !DILocation(line: 11, column: 25, scope: !87)
!110 = !DILocation(line: 129, column: 5, scope: !111, inlinedAt: !119)
!111 = distinct !DISubprogram(name: "from_raw_parts_mut<core::ffi::c_void>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h3b26a0f46321b1d3E", scope: !113, file: !112, line: 128, type: !114, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !52, retainedNodes: !116)
!112 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!113 = !DINamespace(name: "metadata", scope: !45)
!114 = !DISubroutineType(types: !115)
!115 = !{!49, !78, !7}
!116 = !{!117, !118}
!117 = !DILocalVariable(name: "data_address", scope: !111, file: !112, line: 129, type: !78, align: 8)
!118 = !DILocalVariable(name: "metadata", scope: !111, file: !112, line: 130, type: !7, align: 1)
!119 = distinct !DILocation(line: 544, column: 5, scope: !106, inlinedAt: !109)
!120 = !DILocation(line: 130, column: 5, scope: !111, inlinedAt: !119)
!121 = !DILocation(line: 135, column: 36, scope: !111, inlinedAt: !119)
!122 = !DILocation(line: 135, column: 14, scope: !111, inlinedAt: !119)
!123 = !DILocation(line: 11, column: 17, scope: !87)
!124 = !DILocation(line: 11, column: 13, scope: !92)
!125 = !DILocation(line: 12, column: 13, scope: !92)
!126 = !DILocation(line: 12, column: 12, scope: !92)
!127 = !DILocation(line: 17, column: 2, scope: !87)
!128 = !DILocation(line: 13, column: 13, scope: !92)
!129 = !DILocalVariable(name: "self", arg: 1, scope: !130, file: !42, line: 58, type: !49)
!130 = distinct !DISubprogram(name: "cast<core::ffi::c_void, u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h988e5ef73382833bE", scope: !43, file: !42, line: 58, type: !131, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !134, retainedNodes: !133)
!131 = !DISubroutineType(types: !132)
!132 = !{!61, !49}
!133 = !{!129}
!134 = !{!53, !135}
!135 = !DITemplateTypeParameter(name: "U", type: !31)
!136 = !DILocation(line: 58, column: 26, scope: !130, inlinedAt: !137)
!137 = distinct !DILocation(line: 14, column: 27, scope: !92)
!138 = !DILocation(line: 14, column: 25, scope: !92)
!139 = !DILocation(line: 14, column: 17, scope: !94)
!140 = !DILocation(line: 12, column: 9, scope: !92)
