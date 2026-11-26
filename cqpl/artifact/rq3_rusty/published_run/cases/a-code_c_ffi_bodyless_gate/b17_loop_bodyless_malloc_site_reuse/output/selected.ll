; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h0bcdae498796edf8E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he9ddb01b8ce4ac65E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h0bcdae498796edf8E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17he9ddb01b8ce4ac65E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc127192dfe6d89a9E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h76d3ee52a4c461c1E"(ptr %self) unnamed_addr #0 !dbg !41 {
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

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17hcd557568aa91f87dE(ptr %dummy) unnamed_addr #0 !dbg !87 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !93, metadata !DIExpression()), !dbg !96
  store ptr %dummy, ptr %0, align 8, !dbg !97
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !97, !srcloc !98
  %_0 = load ptr, ptr %0, align 8, !dbg !97, !noundef !23
  ret ptr %_0, !dbg !99
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local { i32, i32 } @"_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17h212d78dd1a5b6c31E"(ptr align 4) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local { i32, i32 } @"_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h77daf6dd7eddd808E"(i32, i32) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b17_loop_bodyless_malloc_site_reuse4main17h53413467c5489328E() unnamed_addr #2 !dbg !100 {
start:
  %p.dbg.spill = alloca ptr, align 8
  %_4 = alloca { i32, i32 }, align 4
  %iter = alloca { i32, i32 }, align 4
  %_2 = alloca { i32, i32 }, align 4
  call void @llvm.dbg.declare(metadata ptr %iter, metadata !104, metadata !DIExpression()), !dbg !117
  store i32 0, ptr %_2, align 4, !dbg !118
  %0 = getelementptr inbounds { i32, i32 }, ptr %_2, i32 0, i32 1, !dbg !118
  store i32 2, ptr %0, align 4, !dbg !118
  %1 = getelementptr inbounds { i32, i32 }, ptr %_2, i32 0, i32 0, !dbg !118
  %2 = load i32, ptr %1, align 4, !dbg !118, !noundef !23
  %3 = getelementptr inbounds { i32, i32 }, ptr %_2, i32 0, i32 1, !dbg !118
  %4 = load i32, ptr %3, align 4, !dbg !118, !noundef !23
  %5 = call { i32, i32 } @"_ZN63_$LT$I$u20$as$u20$core..iter..traits..collect..IntoIterator$GT$9into_iter17h77daf6dd7eddd808E"(i32 %2, i32 %4), !dbg !118
  %_1.0 = extractvalue { i32, i32 } %5, 0, !dbg !118
  %_1.1 = extractvalue { i32, i32 } %5, 1, !dbg !118
  %6 = getelementptr inbounds { i32, i32 }, ptr %iter, i32 0, i32 0, !dbg !118
  store i32 %_1.0, ptr %6, align 4, !dbg !118
  %7 = getelementptr inbounds { i32, i32 }, ptr %iter, i32 0, i32 1, !dbg !118
  store i32 %_1.1, ptr %7, align 4, !dbg !118
  br label %bb2, !dbg !119

bb2:                                              ; preds = %bb10, %bb4, %start
  %8 = call { i32, i32 } @"_ZN4core4iter5range101_$LT$impl$u20$core..iter..traits..iterator..Iterator$u20$for$u20$core..ops..range..Range$LT$A$GT$$GT$4next17h212d78dd1a5b6c31E"(ptr align 4 %iter), !dbg !117
  store { i32, i32 } %8, ptr %_4, align 4, !dbg !117
  %9 = load i32, ptr %_4, align 4, !dbg !117, !range !120, !noundef !23
  %_6 = zext i32 %9 to i64, !dbg !117
  %10 = icmp eq i64 %_6, 0, !dbg !117
  br i1 %10, label %bb6, label %bb4, !dbg !117

bb6:                                              ; preds = %bb2
  ret void, !dbg !121

bb4:                                              ; preds = %bb2
  %p = call ptr @malloc(i64 8), !dbg !122
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !122
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !115, metadata !DIExpression()), !dbg !123
  %_8 = call ptr @_ZN4core4hint9black_box17hcd557568aa91f87dE(ptr %p), !dbg !124
  %_11 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h76d3ee52a4c461c1E"(ptr %p), !dbg !125
  %_10 = xor i1 %_11, true, !dbg !126
  br i1 %_10, label %bb10, label %bb2, !dbg !126

bb10:                                             ; preds = %bb4
  call void @free(ptr %p), !dbg !127
  br label %bb2, !dbg !127

bb5:                                              ; No predecessors!
  unreachable, !dbg !117
}

; Function Attrs: nonlazybind uwtable
declare ptr @malloc(i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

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
!26 = !DIFile(filename: "src/main.rs/@/26kkds6vgvzko6h9", directory: "/tmp/project")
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
!41 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h76d3ee52a4c461c1E", scope: !43, file: !42, line: 34, type: !46, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !52, retainedNodes: !50)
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
!57 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h3b2369c7091cf9f4E", scope: !58, file: !42, line: 36, type: !59, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !62)
!58 = !DINamespace(name: "is_null", scope: !43)
!59 = !DISubroutineType(types: !60)
!60 = !{!48, !61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !31, size: 64, align: 64, dwarfAddressSpace: 0)
!62 = !{!56}
!63 = !DILocation(line: 36, column: 25, scope: !57, inlinedAt: !64)
!64 = !DILocation(line: 51, column: 18, scope: !41)
!65 = !DILocalVariable(name: "self", arg: 1, scope: !66, file: !42, line: 210, type: !61)
!66 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17h1514a9c8723b0c6aE", scope: !43, file: !42, line: 210, type: !67, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !70, retainedNodes: !69)
!67 = !DISubroutineType(types: !68)
!68 = !{!9, !61}
!69 = !{!65}
!70 = !{!71}
!71 = !DITemplateTypeParameter(name: "T", type: !31)
!72 = !DILocation(line: 210, column: 17, scope: !66, inlinedAt: !73)
!73 = !DILocation(line: 37, column: 17, scope: !57, inlinedAt: !64)
!74 = !DILocalVariable(name: "self", arg: 1, scope: !75, file: !42, line: 58, type: !61)
!75 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hcfa006497e9353d2E", scope: !43, file: !42, line: 58, type: !76, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !80, retainedNodes: !79)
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
!87 = distinct !DISubprogram(name: "black_box<*mut core::ffi::c_void>", linkageName: "_ZN4core4hint9black_box17hcd557568aa91f87dE", scope: !89, file: !88, line: 292, type: !90, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !94, retainedNodes: !92)
!88 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!89 = !DINamespace(name: "hint", scope: !30)
!90 = !DISubroutineType(types: !91)
!91 = !{!49, !49}
!92 = !{!93}
!93 = !DILocalVariable(name: "dummy", arg: 1, scope: !87, file: !88, line: 292, type: !49)
!94 = !{!95}
!95 = !DITemplateTypeParameter(name: "T", type: !49)
!96 = !DILocation(line: 292, column: 27, scope: !87)
!97 = !DILocation(line: 293, column: 5, scope: !87)
!98 = !{i32 337306}
!99 = !DILocation(line: 294, column: 2, scope: !87)
!100 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b17_loop_bodyless_malloc_site_reuse4main17h53413467c5489328E", scope: !102, file: !101, line: 10, type: !21, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !103)
!101 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "e126ad9258ed67a86b07a19e9ea8ed1a")
!102 = !DINamespace(name: "b17_loop_bodyless_malloc_site_reuse", scope: null)
!103 = !{!104, !115}
!104 = !DILocalVariable(name: "iter", scope: !105, file: !101, line: 11, type: !106, align: 4)
!105 = distinct !DILexicalBlock(scope: !100, file: !101, line: 11, column: 5)
!106 = !DICompositeType(tag: DW_TAG_structure_type, name: "Range<i32>", scope: !107, file: !2, size: 64, align: 32, elements: !109, templateParams: !113, identifier: "eaa061def2377fc0327326f7ace1d8b3")
!107 = !DINamespace(name: "range", scope: !108)
!108 = !DINamespace(name: "ops", scope: !30)
!109 = !{!110, !112}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "start", scope: !106, file: !2, baseType: !111, size: 32, align: 32)
!111 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !106, file: !2, baseType: !111, size: 32, align: 32, offset: 32)
!113 = !{!114}
!114 = !DITemplateTypeParameter(name: "Idx", type: !111)
!115 = !DILocalVariable(name: "p", scope: !116, file: !101, line: 13, type: !49, align: 8)
!116 = distinct !DILexicalBlock(scope: !105, file: !101, line: 13, column: 13)
!117 = !DILocation(line: 11, column: 14, scope: !105)
!118 = !DILocation(line: 11, column: 14, scope: !100)
!119 = !DILocation(line: 11, column: 5, scope: !105)
!120 = !{i32 0, i32 2}
!121 = !DILocation(line: 18, column: 2, scope: !100)
!122 = !DILocation(line: 13, column: 21, scope: !105)
!123 = !DILocation(line: 13, column: 17, scope: !116)
!124 = !DILocation(line: 14, column: 13, scope: !116)
!125 = !DILocation(line: 15, column: 17, scope: !116)
!126 = !DILocation(line: 15, column: 16, scope: !116)
!127 = !DILocation(line: 15, column: 31, scope: !116)
