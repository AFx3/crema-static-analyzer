; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h182d5dd8d4898787E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h1e54d08e2fc487faE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb41c84fcdce13410E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb41c84fcdce13410E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h182d5dd8d4898787E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h1e54d08e2fc487faE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb41c84fcdce13410E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h51541c38ee10f1d1E"(ptr %self) unnamed_addr #0 !dbg !47 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !57, metadata !DIExpression()), !dbg !60
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !61
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !62, metadata !DIExpression()), !dbg !69
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !71, metadata !DIExpression()), !dbg !78
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !80, metadata !DIExpression()), !dbg !88
  %_3 = ptrtoint ptr %self to i64, !dbg !90
  %_0 = icmp eq i64 %_3, 0, !dbg !91
  ret i1 %_0, !dbg !92
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN28b09_malloc_free_family_match4main17h096571819719dafaE() unnamed_addr #2 !dbg !93 {
start:
  %p.dbg.spill = alloca ptr, align 8, !dbg !99
  %p = call ptr @gate_seed_malloc(i64 64), !dbg !99
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !99
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !97, metadata !DIExpression()), !dbg !100
  %_3 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h51541c38ee10f1d1E"(ptr %p), !dbg !101
  %_2 = xor i1 %_3, true, !dbg !102
  br i1 %_2, label %bb3, label %bb4, !dbg !102

bb4:                                              ; preds = %bb3, %start
  ret void, !dbg !103

bb3:                                              ; preds = %start
  call void @gate_seed_free(ptr %p), !dbg !104
  br label %bb4, !dbg !104
}

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @gate_seed_malloc(i64 noundef %0) #3 !dbg !105 {
  call void @llvm.dbg.value(metadata i64 %0, metadata !112, metadata !DIExpression()), !dbg !113
  %2 = call noalias ptr @malloc(i64 noundef %0) #6, !dbg !114
  ret ptr %2, !dbg !115
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @gate_seed_free(ptr noundef %0) #3 !dbg !116 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !119, metadata !DIExpression()), !dbg !120
  call void @free(ptr noundef %0) #7, !dbg !121
  ret void, !dbg !122
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #5

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }

!llvm.ident = !{!24, !25}
!llvm.dbg.cu = !{!26, !37}
!llvm.module.flags = !{!39, !40, !41, !42, !43, !44, !45, !46}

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
!25 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!26 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !27, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !28, globals: !36, splitDebugInlining: false)
!27 = !DIFile(filename: "src/main.rs/@/1i4ixthofmofaasv", directory: "/tmp/project")
!28 = !{!29}
!29 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !30, file: !2, baseType: !32, size: 8, align: 8, flags: DIFlagEnumClass, elements: !33)
!30 = !DINamespace(name: "ffi", scope: !31)
!31 = !DINamespace(name: "core", scope: null)
!32 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!33 = !{!34, !35}
!34 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!35 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!36 = !{!0}
!37 = distinct !DICompileUnit(language: DW_LANG_C11, file: !38, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!38 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "08e37fec6da4ce4a6cc9e75f2de8803a")
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"PIE Level", i32 2}
!41 = !{i32 2, !"RtLibUseGOT", i32 1}
!42 = !{i32 7, !"Dwarf Version", i32 5}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{i32 7, !"uwtable", i32 2}
!46 = !{i32 7, !"frame-pointer", i32 2}
!47 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h51541c38ee10f1d1E", scope: !49, file: !48, line: 34, type: !52, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !58, retainedNodes: !56)
!48 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!49 = !DINamespace(name: "{impl#0}", scope: !50)
!50 = !DINamespace(name: "mut_ptr", scope: !51)
!51 = !DINamespace(name: "ptr", scope: !31)
!52 = !DISubroutineType(types: !53)
!53 = !{!54, !55}
!54 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!55 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !29, size: 64, align: 64, dwarfAddressSpace: 0)
!56 = !{!57}
!57 = !DILocalVariable(name: "self", arg: 1, scope: !47, file: !48, line: 34, type: !55)
!58 = !{!59}
!59 = !DITemplateTypeParameter(name: "T", type: !29)
!60 = !DILocation(line: 34, column: 26, scope: !47)
!61 = !DILocation(line: 51, column: 37, scope: !47)
!62 = !DILocalVariable(name: "ptr", arg: 1, scope: !63, file: !48, line: 36, type: !67)
!63 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h52874ac7356c90daE", scope: !64, file: !48, line: 36, type: !65, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !68)
!64 = !DINamespace(name: "is_null", scope: !49)
!65 = !DISubroutineType(types: !66)
!66 = !{!54, !67}
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!68 = !{!62}
!69 = !DILocation(line: 36, column: 25, scope: !63, inlinedAt: !70)
!70 = !DILocation(line: 51, column: 18, scope: !47)
!71 = !DILocalVariable(name: "self", arg: 1, scope: !72, file: !48, line: 210, type: !67)
!72 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h332c921fda5fe831E", scope: !49, file: !48, line: 210, type: !73, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !76, retainedNodes: !75)
!73 = !DISubroutineType(types: !74)
!74 = !{!9, !67}
!75 = !{!71}
!76 = !{!77}
!77 = !DITemplateTypeParameter(name: "T", type: !32)
!78 = !DILocation(line: 210, column: 17, scope: !72, inlinedAt: !79)
!79 = !DILocation(line: 37, column: 17, scope: !63, inlinedAt: !70)
!80 = !DILocalVariable(name: "self", arg: 1, scope: !81, file: !48, line: 58, type: !67)
!81 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h041160da9467913cE", scope: !49, file: !48, line: 58, type: !82, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !86, retainedNodes: !85)
!82 = !DISubroutineType(types: !83)
!83 = !{!84, !67}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!85 = !{!80}
!86 = !{!77, !87}
!87 = !DITemplateTypeParameter(name: "U", type: !7)
!88 = !DILocation(line: 58, column: 26, scope: !81, inlinedAt: !89)
!89 = !DILocation(line: 214, column: 38, scope: !72, inlinedAt: !79)
!90 = !DILocation(line: 214, column: 18, scope: !72, inlinedAt: !79)
!91 = !DILocation(line: 37, column: 13, scope: !63, inlinedAt: !70)
!92 = !DILocation(line: 52, column: 6, scope: !47)
!93 = distinct !DISubprogram(name: "main", linkageName: "_ZN28b09_malloc_free_family_match4main17h096571819719dafaE", scope: !95, file: !94, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !96)
!94 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "404a80f15ca6a17992da5d073511fdc8")
!95 = !DINamespace(name: "b09_malloc_free_family_match", scope: null)
!96 = !{!97}
!97 = !DILocalVariable(name: "p", scope: !98, file: !94, line: 10, type: !55, align: 8)
!98 = distinct !DILexicalBlock(scope: !93, file: !94, line: 10, column: 9)
!99 = !DILocation(line: 10, column: 17, scope: !93)
!100 = !DILocation(line: 10, column: 13, scope: !98)
!101 = !DILocation(line: 11, column: 13, scope: !98)
!102 = !DILocation(line: 11, column: 12, scope: !98)
!103 = !DILocation(line: 15, column: 2, scope: !93)
!104 = !DILocation(line: 12, column: 13, scope: !98)
!105 = distinct !DISubprogram(name: "gate_seed_malloc", scope: !38, file: !38, line: 4, type: !106, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !23)
!106 = !DISubroutineType(types: !107)
!107 = !{!108, !109}
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !110, line: 46, baseType: !111)
!110 = !DIFile(filename: "/usr/lib/llvm-16/lib/clang/16/include/stddef.h", directory: "", checksumkind: CSK_MD5, checksum: "f95079da609b0e8f201cb8136304bf3b")
!111 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!112 = !DILocalVariable(name: "n", arg: 1, scope: !105, file: !38, line: 4, type: !109)
!113 = !DILocation(line: 0, scope: !105)
!114 = !DILocation(line: 5, column: 12, scope: !105)
!115 = !DILocation(line: 5, column: 5, scope: !105)
!116 = distinct !DISubprogram(name: "gate_seed_free", scope: !38, file: !38, line: 8, type: !117, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !23)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !108}
!119 = !DILocalVariable(name: "p", arg: 1, scope: !116, file: !38, line: 8, type: !108)
!120 = !DILocation(line: 0, scope: !116)
!121 = !DILocation(line: 9, column: 5, scope: !116)
!122 = !DILocation(line: 10, column: 1, scope: !116)
