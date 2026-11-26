; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17he023597213c2a1ffE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h26d9becfe1bb7076E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf1591a38c032e57aE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf1591a38c032e57aE" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17he023597213c2a1ffE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h26d9becfe1bb7076E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hf1591a38c032e57aE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0721ffc6e940aecbE"(ptr %self) unnamed_addr #0 !dbg !41 {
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
define internal void @_ZN21b21_calloc_free_clean4main17h546cadde3c29b1d4E() unnamed_addr #2 !dbg !87 {
start:
  %p.dbg.spill = alloca ptr, align 8, !dbg !93
  %p = call ptr @calloc(i64 4, i64 8), !dbg !93
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !93
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !91, metadata !DIExpression()), !dbg !94
  %_3 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0721ffc6e940aecbE"(ptr %p), !dbg !95
  %_2 = xor i1 %_3, true, !dbg !96
  br i1 %_2, label %bb3, label %bb4, !dbg !96

bb4:                                              ; preds = %bb3, %start
  ret void, !dbg !97

bb3:                                              ; preds = %start
  call void @free(ptr %p), !dbg !98
  br label %bb4, !dbg !98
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
!26 = !DIFile(filename: "src/main.rs/@/b7c35g0f0oir57p", directory: "/tmp/project")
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
!41 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0721ffc6e940aecbE", scope: !43, file: !42, line: 34, type: !46, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !52, retainedNodes: !50)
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
!57 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17hf300ba0d983a9e48E", scope: !58, file: !42, line: 36, type: !59, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !23, retainedNodes: !62)
!58 = !DINamespace(name: "is_null", scope: !43)
!59 = !DISubroutineType(types: !60)
!60 = !{!48, !61}
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !31, size: 64, align: 64, dwarfAddressSpace: 0)
!62 = !{!56}
!63 = !DILocation(line: 36, column: 25, scope: !57, inlinedAt: !64)
!64 = !DILocation(line: 51, column: 18, scope: !41)
!65 = !DILocalVariable(name: "self", arg: 1, scope: !66, file: !42, line: 210, type: !61)
!66 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hceebb0de42af6ab5E", scope: !43, file: !42, line: 210, type: !67, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !70, retainedNodes: !69)
!67 = !DISubroutineType(types: !68)
!68 = !{!9, !61}
!69 = !{!65}
!70 = !{!71}
!71 = !DITemplateTypeParameter(name: "T", type: !31)
!72 = !DILocation(line: 210, column: 17, scope: !66, inlinedAt: !73)
!73 = !DILocation(line: 37, column: 17, scope: !57, inlinedAt: !64)
!74 = !DILocalVariable(name: "self", arg: 1, scope: !75, file: !42, line: 58, type: !61)
!75 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hf946058192bead31E", scope: !43, file: !42, line: 58, type: !76, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !80, retainedNodes: !79)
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
!87 = distinct !DISubprogram(name: "main", linkageName: "_ZN21b21_calloc_free_clean4main17h546cadde3c29b1d4E", scope: !89, file: !88, line: 3, type: !21, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !90)
!88 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "44c72c0d7d20282b2ea0a06878ed4bad")
!89 = !DINamespace(name: "b21_calloc_free_clean", scope: null)
!90 = !{!91}
!91 = !DILocalVariable(name: "p", scope: !92, file: !88, line: 3, type: !49, align: 8)
!92 = distinct !DILexicalBlock(scope: !87, file: !88, line: 3, column: 21)
!93 = !DILocation(line: 3, column: 27, scope: !87)
!94 = !DILocation(line: 3, column: 25, scope: !92)
!95 = !DILocation(line: 3, column: 44, scope: !92)
!96 = !DILocation(line: 3, column: 43, scope: !92)
!97 = !DILocation(line: 3, column: 68, scope: !87)
!98 = !DILocation(line: 3, column: 56, scope: !92)
