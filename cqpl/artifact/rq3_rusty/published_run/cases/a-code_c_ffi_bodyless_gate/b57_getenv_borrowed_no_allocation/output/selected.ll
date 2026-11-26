; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb5ec49a1c6c3a91fE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h469f923b91d43aefE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1cd33a260179d5bdE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1cd33a260179d5bdE" }>, align 8, !dbg !0
@alloc_ed70a0e65d0face19e6bbe1b42f40bcd = private unnamed_addr constant <{ [5 x i8] }> <{ [5 x i8] c"PATH\00" }>, align 1
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb5ec49a1c6c3a91fE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h469f923b91d43aefE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h1cd33a260179d5bdE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17h7854e4da0467238aE(ptr %dummy) unnamed_addr #0 !dbg !33 {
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
define internal void @_ZN33b57_getenv_borrowed_no_allocation4main17haa3e9b4d2c1c5223E() unnamed_addr #2 !dbg !49 {
start:
  %self.dbg.spill.i1 = alloca { ptr, i64 }, align 8
  %self.dbg.spill.i = alloca ptr, align 8
  store ptr @alloc_ed70a0e65d0face19e6bbe1b42f40bcd, ptr %self.dbg.spill.i1, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill.i1, i32 0, i32 1
  store i64 5, ptr %0, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i1, metadata !52, metadata !DIExpression()), !dbg !69
  store ptr @alloc_ed70a0e65d0face19e6bbe1b42f40bcd, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !71, metadata !DIExpression()), !dbg !83
  %_2 = call ptr @getenv(ptr @alloc_ed70a0e65d0face19e6bbe1b42f40bcd), !dbg !85
  %_1 = call ptr @_ZN4core4hint9black_box17h7854e4da0467238aE(ptr %_2), !dbg !86
  ret void, !dbg !87
}

; Function Attrs: nonlazybind uwtable
declare ptr @getenv(ptr) unnamed_addr #2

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
!26 = !DIFile(filename: "src/main.rs/@/204px8k45rvsrqhe", directory: "/tmp/project")
!27 = !{!0}
!28 = !{i32 8, !"PIC Level", i32 2}
!29 = !{i32 7, !"PIE Level", i32 2}
!30 = !{i32 2, !"RtLibUseGOT", i32 1}
!31 = !{i32 2, !"Dwarf Version", i32 4}
!32 = !{i32 2, !"Debug Info Version", i32 3}
!33 = distinct !DISubprogram(name: "black_box<*mut i8>", linkageName: "_ZN4core4hint9black_box17h7854e4da0467238aE", scope: !35, file: !34, line: 292, type: !37, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !43, retainedNodes: !41)
!34 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!35 = !DINamespace(name: "hint", scope: !36)
!36 = !DINamespace(name: "core", scope: null)
!37 = !DISubroutineType(types: !38)
!38 = !{!39, !39}
!39 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !40, size: 64, align: 64, dwarfAddressSpace: 0)
!40 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!41 = !{!42}
!42 = !DILocalVariable(name: "dummy", arg: 1, scope: !33, file: !34, line: 292, type: !39)
!43 = !{!44}
!44 = !DITemplateTypeParameter(name: "T", type: !39)
!45 = !DILocation(line: 292, column: 27, scope: !33)
!46 = !DILocation(line: 293, column: 5, scope: !33)
!47 = !{i32 311282}
!48 = !DILocation(line: 294, column: 2, scope: !33)
!49 = distinct !DISubprogram(name: "main", linkageName: "_ZN33b57_getenv_borrowed_no_allocation4main17haa3e9b4d2c1c5223E", scope: !51, file: !50, line: 5, type: !21, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !23)
!50 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "8959c3436c52baf14b62d37c9f929e3c")
!51 = !DINamespace(name: "b57_getenv_borrowed_no_allocation", scope: null)
!52 = !DILocalVariable(name: "self", arg: 1, scope: !53, file: !54, line: 735, type: !61)
!53 = distinct !DISubprogram(name: "as_ptr<u8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17hd4fcfa0a6084fa51E", scope: !55, file: !54, line: 735, type: !57, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !67, retainedNodes: !66)
!54 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!55 = !DINamespace(name: "{impl#0}", scope: !56)
!56 = !DINamespace(name: "slice", scope: !36)
!57 = !DISubroutineType(types: !58)
!58 = !{!59, !61}
!59 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !60, size: 64, align: 64, dwarfAddressSpace: 0)
!60 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!61 = !DICompositeType(tag: DW_TAG_structure_type, name: "&[u8]", file: !2, size: 128, align: 64, elements: !62, templateParams: !23, identifier: "4f7d759e2003ffb713a77bd933fd0146")
!62 = !{!63, !65}
!63 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !61, file: !2, baseType: !64, size: 64, align: 64)
!64 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !60, size: 64, align: 64, dwarfAddressSpace: 0)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !61, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!66 = !{!52}
!67 = !{!68}
!68 = !DITemplateTypeParameter(name: "T", type: !60)
!69 = !DILocation(line: 735, column: 25, scope: !53, inlinedAt: !70)
!70 = distinct !DILocation(line: 5, column: 39, scope: !49)
!71 = !DILocalVariable(name: "self", arg: 1, scope: !72, file: !73, line: 59, type: !59)
!72 = distinct !DISubprogram(name: "cast<u8, i8>", linkageName: "_ZN4core3ptr9const_ptr33_$LT$impl$u20$$BP$const$u20$T$GT$4cast17ha526c7fb58eb9432E", scope: !74, file: !73, line: 59, type: !77, scopeLine: 59, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !81, retainedNodes: !80)
!73 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/const_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "e1bff70015183f22ab04002807588cb8")
!74 = !DINamespace(name: "{impl#0}", scope: !75)
!75 = !DINamespace(name: "const_ptr", scope: !76)
!76 = !DINamespace(name: "ptr", scope: !36)
!77 = !DISubroutineType(types: !78)
!78 = !{!79, !59}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !40, size: 64, align: 64, dwarfAddressSpace: 0)
!80 = !{!71}
!81 = !{!68, !82}
!82 = !DITemplateTypeParameter(name: "U", type: !40)
!83 = !DILocation(line: 59, column: 26, scope: !72, inlinedAt: !84)
!84 = distinct !DILocation(line: 5, column: 39, scope: !49)
!85 = !DILocation(line: 5, column: 32, scope: !49)
!86 = !DILocation(line: 5, column: 22, scope: !49)
!87 = !DILocation(line: 5, column: 71, scope: !49)
