; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h821046beb7056accE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h36acbd447d4625c3E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h309aca9c9f4c3353E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h309aca9c9f4c3353E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h821046beb7056accE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h36acbd447d4625c3E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h309aca9c9f4c3353E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0bca5d8b365c77f0E"(ptr %self) unnamed_addr #0 !dbg !47 {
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

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local zeroext i1 @_ZN4core4hint9black_box17hd8b965e99ecf64a8E(i1 zeroext) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b20h_realloc_repeated_result_check4main17hfb94eb693fd264e3E() unnamed_addr #2 !dbg !93 {
start:
  %q.dbg.spill = alloca ptr, align 8, !dbg !101
  %p.dbg.spill = alloca ptr, align 8, !dbg !101
  %p = call ptr @gate_seed_malloc(i64 16), !dbg !101
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !101
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !97, metadata !DIExpression()), !dbg !102
  %_2 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0bca5d8b365c77f0E"(ptr %p), !dbg !103
  br i1 %_2, label %bb10, label %bb3, !dbg !103

bb3:                                              ; preds = %start
  %q = call ptr @realloc(ptr %p, i64 64), !dbg !104
  store ptr %q, ptr %q.dbg.spill, align 8, !dbg !104
  call void @llvm.dbg.declare(metadata ptr %q.dbg.spill, metadata !99, metadata !DIExpression()), !dbg !105
  %_6 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0bca5d8b365c77f0E"(ptr %q), !dbg !106
  br i1 %_6, label %bb6, label %bb7, !dbg !106

bb10:                                             ; preds = %bb6, %bb7, %start
  ret void, !dbg !107

bb7:                                              ; preds = %bb3
  %_10 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0bca5d8b365c77f0E"(ptr %q), !dbg !108
  %_9 = call zeroext i1 @_ZN4core4hint9black_box17hd8b965e99ecf64a8E(i1 zeroext %_10), !dbg !109
  call void @free(ptr %q), !dbg !110
  br label %bb10, !dbg !110

bb6:                                              ; preds = %bb3
  call void @free(ptr %p), !dbg !111
  br label %bb10, !dbg !111
}

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @gate_seed_malloc(i64 noundef %0) #3 !dbg !112 {
  call void @llvm.dbg.value(metadata i64 %0, metadata !119, metadata !DIExpression()), !dbg !120
  %2 = call noalias ptr @malloc(i64 noundef %0) #5, !dbg !121
  ret ptr %2, !dbg !122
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
!27 = !DIFile(filename: "src/main.rs/@/65gk8nliy1z17wi", directory: "/tmp/project")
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
!47 = distinct !DISubprogram(name: "is_null<core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17h0bca5d8b365c77f0E", scope: !49, file: !48, line: 34, type: !52, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !58, retainedNodes: !56)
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
!63 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17h84df0e4d04f198a5E", scope: !64, file: !48, line: 36, type: !65, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !23, retainedNodes: !68)
!64 = !DINamespace(name: "is_null", scope: !49)
!65 = !DISubroutineType(types: !66)
!66 = !{!54, !67}
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !32, size: 64, align: 64, dwarfAddressSpace: 0)
!68 = !{!62}
!69 = !DILocation(line: 36, column: 25, scope: !63, inlinedAt: !70)
!70 = !DILocation(line: 51, column: 18, scope: !47)
!71 = !DILocalVariable(name: "self", arg: 1, scope: !72, file: !48, line: 210, type: !67)
!72 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hf741e6007642fb0fE", scope: !49, file: !48, line: 210, type: !73, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !76, retainedNodes: !75)
!73 = !DISubroutineType(types: !74)
!74 = !{!9, !67}
!75 = !{!71}
!76 = !{!77}
!77 = !DITemplateTypeParameter(name: "T", type: !32)
!78 = !DILocation(line: 210, column: 17, scope: !72, inlinedAt: !79)
!79 = !DILocation(line: 37, column: 17, scope: !63, inlinedAt: !70)
!80 = !DILocalVariable(name: "self", arg: 1, scope: !81, file: !48, line: 58, type: !67)
!81 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17hbc1358f6e480f924E", scope: !49, file: !48, line: 58, type: !82, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !26, templateParams: !86, retainedNodes: !85)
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
!93 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b20h_realloc_repeated_result_check4main17hfb94eb693fd264e3E", scope: !95, file: !94, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !26, templateParams: !23, retainedNodes: !96)
!94 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "f84256b77b72fa560f308f95b47bda7d")
!95 = !DINamespace(name: "b20h_realloc_repeated_result_check", scope: null)
!96 = !{!97, !99}
!97 = !DILocalVariable(name: "p", scope: !98, file: !94, line: 5, type: !55, align: 8)
!98 = distinct !DILexicalBlock(scope: !93, file: !94, line: 5, column: 21)
!99 = !DILocalVariable(name: "q", scope: !100, file: !94, line: 5, type: !55, align: 8)
!100 = distinct !DILexicalBlock(scope: !98, file: !94, line: 5, column: 73)
!101 = !DILocation(line: 5, column: 27, scope: !93)
!102 = !DILocation(line: 5, column: 25, scope: !98)
!103 = !DILocation(line: 5, column: 52, scope: !98)
!104 = !DILocation(line: 5, column: 79, scope: !98)
!105 = !DILocation(line: 5, column: 77, scope: !100)
!106 = !DILocation(line: 5, column: 97, scope: !100)
!107 = !DILocation(line: 5, column: 163, scope: !93)
!108 = !DILocation(line: 5, column: 135, scope: !100)
!109 = !DILocation(line: 5, column: 125, scope: !100)
!110 = !DILocation(line: 5, column: 149, scope: !100)
!111 = !DILocation(line: 5, column: 109, scope: !100)
!112 = distinct !DISubprogram(name: "gate_seed_malloc", scope: !38, file: !38, line: 3, type: !113, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !37, retainedNodes: !23)
!113 = !DISubroutineType(types: !114)
!114 = !{!115, !116}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!116 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !117, line: 46, baseType: !118)
!117 = !DIFile(filename: "/usr/lib/llvm-16/lib/clang/16/include/stddef.h", directory: "", checksumkind: CSK_MD5, checksum: "f95079da609b0e8f201cb8136304bf3b")
!118 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!119 = !DILocalVariable(name: "n", arg: 1, scope: !112, file: !38, line: 3, type: !116)
!120 = !DILocation(line: 0, scope: !112)
!121 = !DILocation(line: 3, column: 43, scope: !112)
!122 = !DILocation(line: 3, column: 36, scope: !112)
