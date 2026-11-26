; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h202134541cf9a9aaE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h49e476a37040cd55E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h202134541cf9a9aaE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h49e476a37040cd55E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17ha4b7399c645dc39aE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @_ZN4core3ptr13read_volatile17he7c316a121128ba6E(ptr %src) unnamed_addr #0 !dbg !47 {
start:
  %0 = alloca i8, align 1
  %src.dbg.spill = alloca ptr, align 8
  store ptr %src, ptr %src.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.dbg.spill, metadata !54, metadata !DIExpression()), !dbg !57
  %1 = load volatile i8, ptr %src, align 1, !dbg !58
  store i8 %1, ptr %0, align 1, !dbg !58
  %_0 = load i8, ptr %0, align 1, !dbg !58, !noundef !23
  ret i8 %_0, !dbg !59
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE"(ptr %self) unnamed_addr #0 !dbg !60 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !69, metadata !DIExpression()), !dbg !72
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !73
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !74, metadata !DIExpression()), !dbg !81
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !83, metadata !DIExpression()), !dbg !88
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !90, metadata !DIExpression()), !dbg !98
  %_3 = ptrtoint ptr %self to i64, !dbg !100
  %_0 = icmp eq i64 %_3, 0, !dbg !101
  ret i1 %_0, !dbg !102
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i8 @_ZN4core4hint9black_box17ha55fc105fb82f1a3E(i8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
define internal void @_ZN37b20g_realloc_success_result_use_clean4main17he2c4fc9184e510f5E() unnamed_addr #2 !dbg !103 {
start:
  %self.dbg.spill.i = alloca ptr, align 8
  %q.dbg.spill = alloca ptr, align 8, !dbg !111
  %p.dbg.spill = alloca ptr, align 8, !dbg !111
  %p = call ptr @gate_seed_malloc(i64 16), !dbg !111
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !111
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !107, metadata !DIExpression()), !dbg !112
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE"(ptr %p), !dbg !113
  br i1 %_2, label %bb11, label %bb3, !dbg !113

bb3:                                              ; preds = %start
  %q = call ptr @realloc(ptr %p, i64 64), !dbg !114
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !114
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !109, metadata !DIExpression()), !dbg !115
  %_6 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE"(ptr %q), !dbg !116
  br i1 %_6, label %bb6, label %bb7, !dbg !116

bb11:                                             ; preds = %bb6, %bb7, %start
  ret void, !dbg !117

bb7:                                              ; preds = %bb3
  store ptr %q, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !118, metadata !DIExpression()), !dbg !125
  %_10 = call i8 @_ZN4core3ptr13read_volatile17he7c316a121128ba6E(ptr %q), !dbg !127
  %_9 = call i8 @_ZN4core4hint9black_box17ha55fc105fb82f1a3E(i8 %_10), !dbg !128
  call void @free(ptr %q), !dbg !129
  br label %bb11, !dbg !129

bb6:                                              ; preds = %bb3
  call void @free(ptr %p), !dbg !130
  br label %bb11, !dbg !130
}

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @gate_seed_malloc(i64 noundef %0) #3 !dbg !131 {
  call void @llvm.dbg.value(metadata i64 %0, metadata !138, metadata !DIExpression()), !dbg !139
  %2 = call noalias ptr @malloc(i64 noundef %0) #5, !dbg !140
  ret ptr %2, !dbg !141
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #4

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind allocsize(0) }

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
!27 = !DIFile(filename: "src/main.rs/@/2e9c5hohznn6jnvu", directory: "/tmp/project")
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
!38 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "32b0b772134e17d9dcf3d469e2c231b6")
!39 = !{i32 8, !"PIC Level", i32 2}
!40 = !{i32 7, !"PIE Level", i32 2}
!41 = !{i32 2, !"RtLibUseGOT", i32 1}
!42 = !{i32 7, !"Dwarf Version", i32 5}
!43 = !{i32 2, !"Debug Info Version", i32 3}
!44 = !{i32 1, !"wchar_size", i32 4}
!45 = !{i32 7, !"uwtable", i32 2}
!46 = !{i32 7, !"frame-pointer", i32 2}
!47 = distinct !DISubprogram(name: "read_volatile<u8>", linkageName: "_ZN4core3ptr13read_volatile17he7c316a121128ba6E", scope: !49, file: !48, line: 1536, type: !50, scopeLine: 1536, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !55, retainedNodes: !53)
!48 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!49 = !DINamespace(name: "ptr", scope: !31)
!50 = !DISubroutineType(types: !51)
!51 = !{!32, !52}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!53 = !{!54}
!54 = !DILocalVariable(name: "src", arg: 1, scope: !47, file: !48, line: 1536, type: !52)
!55 = !{!56}
!56 = !DITemplateTypeParameter(name: "T", type: !32)
!57 = !DILocation(line: 1536, column: 32, scope: !47)
!58 = !DILocation(line: 1543, column: 9, scope: !47)
!59 = !DILocation(line: 1545, column: 2, scope: !47)
!60 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h2d0188ddecb12f1aE", scope: !62, file: !61, line: 34, type: !64, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !70, retainedNodes: !68)
!61 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!62 = !DINamespace(name: "{impl#0}", scope: !63)
!63 = !DINamespace(name: "mut_ptr", scope: !49)
!64 = !DISubroutineType(types: !65)
!65 = !{!66, !67}
!66 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !29, size: 64, align: 64, dwarfAddressSpace: 0)
!68 = !{!69}
!69 = !DILocalVariable(name: "self", arg: 1, scope: !60, file: !61, line: 34, type: !67)
!70 = !{!71}
!71 = !DITemplateTypeParameter(name: "T", type: !29)
!72 = !DILocation(line: 34, column: 26, scope: !60)
!73 = !DILocation(line: 51, column: 37, scope: !60)
!74 = !DILocalVariable(name: "ptr", arg: 1, scope: !75, file: !61, line: 36, type: !79)
!75 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17had064bc326cd28f3E", scope: !76, file: !61, line: 36, type: !77, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !80)
!76 = !DINamespace(name: "is_null", scope: !62)
!77 = !DISubroutineType(types: !78)
!78 = !{!66, !79}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!80 = !{!74}
!81 = !DILocation(line: 36, column: 25, scope: !75, inlinedAt: !82)
!82 = !DILocation(line: 51, column: 18, scope: !60)
!83 = !DILocalVariable(name: "self", arg: 1, scope: !84, file: !61, line: 210, type: !79)
!84 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17heda83b3f4c5dd984E", scope: !62, file: !61, line: 210, type: !85, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !55, retainedNodes: !87)
!85 = !DISubroutineType(types: !86)
!86 = !{!9, !79}
!87 = !{!83}
!88 = !DILocation(line: 210, column: 17, scope: !84, inlinedAt: !89)
!89 = !DILocation(line: 37, column: 17, scope: !75, inlinedAt: !82)
!90 = !DILocalVariable(name: "self", arg: 1, scope: !91, file: !61, line: 58, type: !79)
!91 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h7c099dc95398c589E", scope: !62, file: !61, line: 58, type: !92, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !96, retainedNodes: !95)
!92 = !DISubroutineType(types: !93)
!93 = !{!94, !79}
!94 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!95 = !{!90}
!96 = !{!56, !97}
!97 = !DITemplateTypeParameter(name: "U", type: !7)
!98 = !DILocation(line: 58, column: 26, scope: !91, inlinedAt: !99)
!99 = !DILocation(line: 214, column: 38, scope: !84, inlinedAt: !89)
!100 = !DILocation(line: 214, column: 18, scope: !84, inlinedAt: !89)
!101 = !DILocation(line: 37, column: 13, scope: !75, inlinedAt: !82)
!102 = !DILocation(line: 52, column: 6, scope: !60)
!103 = distinct !DISubprogram(name: "main", linkageName: "_ZN37b20g_realloc_success_result_use_clean4main17he2c4fc9184e510f5E", scope: !105, file: !104, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !106)
!104 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "9b54546ecb53fd59072d2752c5357f33")
!105 = !DINamespace(name: "b20g_realloc_success_result_use_clean", scope: null)
!106 = !{!107, !109}
!107 = !DILocalVariable(name: "p", scope: !108, file: !104, line: 5, type: !67, align: 8)
!108 = distinct !DILexicalBlock(scope: !103, file: !104, line: 5, column: 21)
!109 = !DILocalVariable(name: "q", scope: !110, file: !104, line: 5, type: !67, align: 8)
!110 = distinct !DILexicalBlock(scope: !108, file: !104, line: 5, column: 73)
!111 = !DILocation(line: 5, column: 27, scope: !103)
!112 = !DILocation(line: 5, column: 25, scope: !108)
!113 = !DILocation(line: 5, column: 52, scope: !108)
!114 = !DILocation(line: 5, column: 79, scope: !108)
!115 = !DILocation(line: 5, column: 77, scope: !110)
!116 = !DILocation(line: 5, column: 97, scope: !110)
!117 = !DILocation(line: 5, column: 191, scope: !103)
!118 = !DILocalVariable(name: "self", arg: 1, scope: !119, file: !61, line: 58, type: !67)
!119 = distinct !DISubprogram(name: "cast<core::ffi::c_void, u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h2b4806af403c7af0E", scope: !62, file: !61, line: 58, type: !120, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !123, retainedNodes: !122)
!120 = !DISubroutineType(types: !121)
!121 = !{!79, !67}
!122 = !{!118}
!123 = !{!71, !124}
!124 = !DITemplateTypeParameter(name: "U", type: !32)
!125 = !DILocation(line: 58, column: 26, scope: !119, inlinedAt: !126)
!126 = distinct !DILocation(line: 5, column: 159, scope: !110)
!127 = !DILocation(line: 5, column: 135, scope: !110)
!128 = !DILocation(line: 5, column: 125, scope: !110)
!129 = !DILocation(line: 5, column: 177, scope: !110)
!130 = !DILocation(line: 5, column: 109, scope: !110)
!131 = distinct !DISubprogram(name: "gate_seed_malloc", scope: !38, file: !38, line: 3, type: !132, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !23)
!132 = !DISubroutineType(types: !133)
!133 = !{!134, !135}
!134 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!135 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !136, line: 46, baseType: !137)
!136 = !DIFile(filename: "/usr/lib/llvm-16/lib/clang/16/include/stddef.h", directory: "", checksumkind: CSK_MD5, checksum: "f95079da609b0e8f201cb8136304bf3b")
!137 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!138 = !DILocalVariable(name: "n", arg: 1, scope: !131, file: !38, line: 3, type: !135)
!139 = !DILocation(line: 0, scope: !131)
!140 = !DILocation(line: 3, column: 43, scope: !131)
!141 = !DILocation(line: 3, column: 36, scope: !131)
