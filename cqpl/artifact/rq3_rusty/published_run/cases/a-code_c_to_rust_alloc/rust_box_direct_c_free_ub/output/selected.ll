; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::alloc::AllocError" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h29d1a46b0c685a3fE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9f46ce86cb4ca02aE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h963f223902e726a2E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h963f223902e726a2E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h29d1a46b0c685a3fE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h9f46ce86cb4ca02aE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h963f223902e726a2E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hdfc40c5acaf71a74E"(ptr align 4 %b) unnamed_addr #0 !dbg !110 {
start:
  %reference.dbg.spill = alloca ptr, align 8
  %self.dbg.spill2 = alloca ptr, align 8
  %leaked.dbg.spill = alloca %"core::alloc::AllocError", align 1
  %self.dbg.spill = alloca %"core::alloc::AllocError", align 1
  %self.ref0.dbg.spill = alloca ptr, align 8
  %alloc.dbg.spill = alloca %"core::alloc::AllocError", align 1
  %src.ref0.dbg.spill = alloca ptr, align 8
  %b.dbg.spill = alloca ptr, align 8
  %leaked = alloca ptr, align 8
  %self = alloca ptr, align 8
  %_2 = alloca ptr, align 8
  store ptr %b, ptr %b.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !121, metadata !DIExpression()), !dbg !127
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !128, metadata !DIExpression()), !dbg !153
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !155, metadata !DIExpression()), !dbg !166
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !168, metadata !DIExpression()), !dbg !178
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !180, metadata !DIExpression()), !dbg !186
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !188, metadata !DIExpression()), !dbg !202
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !152, metadata !DIExpression()), !dbg !204
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !164, metadata !DIExpression()), !dbg !205
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !206, metadata !DIExpression()), !dbg !215
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !216, metadata !DIExpression()), !dbg !223
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !137, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !226, metadata !DIExpression()), !dbg !232
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !241, metadata !DIExpression()), !dbg !244
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !246, metadata !DIExpression()), !dbg !253
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !137, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !241, metadata !DIExpression()), !dbg !244
  store ptr %b, ptr %self, align 8, !dbg !255
  %self1 = load ptr, ptr %self, align 8, !dbg !203, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !203
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !216, metadata !DIExpression()), !dbg !223
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !256, metadata !DIExpression()), !dbg !259
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !261
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !239, metadata !DIExpression()), !dbg !262
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !263, metadata !DIExpression()), !dbg !269
  store ptr %self1, ptr %leaked, align 8, !dbg !271
  %_13 = load ptr, ptr %leaked, align 8, !dbg !272, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !273
  %_0 = load ptr, ptr %_2, align 8, !dbg !154, !noundef !23
  ret ptr %_0, !dbg !274
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN25rust_box_direct_c_free_ub4main17h08b11a04d0176ad4E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !275 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %x.dbg.spill.i = alloca i32, align 4
  %self.dbg.spill.i = alloca ptr, align 8
  %raw.dbg.spill = alloca ptr, align 8, !dbg !283
  %owner.dbg.spill = alloca ptr, align 8, !dbg !283
  store i32 17, ptr %x.dbg.spill.i, align 4
  call void @llvm.dbg.declare(metadata ptr %x.dbg.spill.i, metadata !284, metadata !DIExpression()), !dbg !290
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 4, i64 4)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17h76ac26698fe074c8E.exit" unwind label %cleanup.i, !dbg !292

cleanup.i:                                        ; preds = %start
  %1 = landingpad { ptr, i32 }
          cleanup
  %2 = extractvalue { ptr, i32 } %1, 0
  %3 = extractvalue { ptr, i32 } %1, 1
  store ptr %2, ptr %0, align 8
  %4 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %3, ptr %4, align 8
  %5 = load ptr, ptr %0, align 8, !dbg !293, !noundef !23
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !293
  %7 = load i32, ptr %6, align 8, !dbg !293, !noundef !23
  %8 = insertvalue { ptr, i32 } poison, ptr %5, 0, !dbg !293
  %9 = insertvalue { ptr, i32 } %8, i32 %7, 1, !dbg !293
  resume { ptr, i32 } %9, !dbg !293

"_ZN5alloc5boxed12Box$LT$T$GT$3new17h76ac26698fe074c8E.exit": ; preds = %start
  store i32 17, ptr %_4.i, align 4, !dbg !294
  store ptr %_4.i, ptr %owner.dbg.spill, align 8, !dbg !283
  call void @llvm.dbg.declare(metadata ptr %owner.dbg.spill, metadata !279, metadata !DIExpression()), !dbg !295
  %raw = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hdfc40c5acaf71a74E"(ptr align 4 %_4.i), !dbg !296
  store ptr %raw, ptr %raw.dbg.spill, align 8, !dbg !296
  call void @llvm.dbg.declare(metadata ptr %raw.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !297
  store ptr %raw, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !298, metadata !DIExpression()), !dbg !309
  call void @free(ptr %raw), !dbg !311
  ret void, !dbg !312
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }

!llvm.ident = !{!24}
!llvm.dbg.cu = !{!25}
!llvm.module.flags = !{!105, !106, !107, !108, !109}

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
!25 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !26, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !27, globals: !104, splitDebugInlining: false)
!26 = !DIFile(filename: "src/main.rs/@/tbd7ri1glnu9twd", directory: "/tmp/project")
!27 = !{!28, !35}
!28 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !29, file: !2, baseType: !31, size: 8, align: 8, flags: DIFlagEnumClass, elements: !32)
!29 = !DINamespace(name: "ffi", scope: !30)
!30 = !DINamespace(name: "core", scope: null)
!31 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!32 = !{!33, !34}
!33 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!34 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!35 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !36, file: !2, baseType: !38, size: 64, align: 64, flags: DIFlagEnumClass, elements: !39)
!36 = !DINamespace(name: "alignment", scope: !37)
!37 = !DINamespace(name: "ptr", scope: !30)
!38 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!39 = !{!40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103}
!40 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!41 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!42 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!43 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!44 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!45 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!104 = !{!0}
!105 = !{i32 8, !"PIC Level", i32 2}
!106 = !{i32 7, !"PIE Level", i32 2}
!107 = !{i32 2, !"RtLibUseGOT", i32 1}
!108 = !{i32 2, !"Dwarf Version", i32 4}
!109 = !{i32 2, !"Debug Info Version", i32 3}
!110 = distinct !DISubprogram(name: "into_raw<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17hdfc40c5acaf71a74E", scope: !112, file: !111, line: 1051, type: !115, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !122, retainedNodes: !120)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!112 = !DINamespace(name: "{impl#7}", scope: !113)
!113 = !DINamespace(name: "boxed", scope: !114)
!114 = !DINamespace(name: "alloc", scope: null)
!115 = !DISubroutineType(types: !116)
!116 = !{!117, !119}
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i32", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!118 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!120 = !{!121}
!121 = !DILocalVariable(name: "b", arg: 1, scope: !110, file: !111, line: 1051, type: !119)
!122 = !{!123, !124}
!123 = !DITemplateTypeParameter(name: "T", type: !118)
!124 = !DITemplateTypeParameter(name: "A", type: !125)
!125 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !126, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!126 = !DINamespace(name: "alloc", scope: !114)
!127 = !DILocation(line: 1051, column: 21, scope: !110)
!128 = !DILocalVariable(name: "b", arg: 1, scope: !129, file: !111, line: 1103, type: !119)
!129 = distinct !DISubprogram(name: "into_raw_with_allocator<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17ha379a3b9f839a993E", scope: !112, file: !111, line: 1103, type: !130, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !122, retainedNodes: !136)
!130 = !DISubroutineType(types: !131)
!131 = !{!132, !119}
!132 = !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut i32, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !133, templateParams: !23, identifier: "ec4664abec96e0dff10657b0f0b55f7a")
!133 = !{!134, !135}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !132, file: !2, baseType: !117, size: 64, align: 64)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !132, file: !2, baseType: !125, align: 8, offset: 64)
!136 = !{!128, !137, !152}
!137 = !DILocalVariable(name: "leaked", scope: !138, file: !111, line: 1104, type: !139, align: 8)
!138 = distinct !DILexicalBlock(scope: !129, file: !111, line: 1104, column: 9)
!139 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<i32>", scope: !140, file: !2, size: 64, align: 64, elements: !141, templateParams: !148, identifier: "c222263e22048a972f7c18ab2c1d10f2")
!140 = !DINamespace(name: "unique", scope: !37)
!141 = !{!142, !149}
!142 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !139, file: !2, baseType: !143, size: 64, align: 64)
!143 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<i32>", scope: !144, file: !2, size: 64, align: 64, elements: !145, templateParams: !148, identifier: "8e222a0bc9027629c1cb3805649c2e9a")
!144 = !DINamespace(name: "non_null", scope: !37)
!145 = !{!146}
!146 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !143, file: !2, baseType: !147, size: 64, align: 64)
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i32", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!148 = !{!123}
!149 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !139, file: !2, baseType: !150, align: 8)
!150 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<i32>", scope: !151, file: !2, align: 8, elements: !23, templateParams: !148, identifier: "90d0a5a9d0f1bceed755af52530aff68")
!151 = !DINamespace(name: "marker", scope: !30)
!152 = !DILocalVariable(name: "alloc", scope: !138, file: !111, line: 1104, type: !125, align: 1)
!153 = !DILocation(line: 1103, column: 36, scope: !129, inlinedAt: !154)
!154 = !DILocation(line: 1052, column: 9, scope: !110)
!155 = !DILocalVariable(name: "b", arg: 1, scope: !156, file: !111, line: 1115, type: !119)
!156 = distinct !DISubprogram(name: "into_unique<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17he6dc8fb9b0218cfaE", scope: !112, file: !111, line: 1115, type: !157, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !122, retainedNodes: !163)
!157 = !DISubroutineType(types: !158)
!158 = !{!159, !119}
!159 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<i32>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !160, templateParams: !23, identifier: "f8a35558a19551e51a928a2551cb91a6")
!160 = !{!161, !162}
!161 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !159, file: !2, baseType: !139, size: 64, align: 64)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !159, file: !2, baseType: !125, align: 8, offset: 64)
!163 = !{!155, !164}
!164 = !DILocalVariable(name: "alloc", scope: !165, file: !111, line: 1121, type: !125, align: 1)
!165 = distinct !DILexicalBlock(scope: !156, file: !111, line: 1121, column: 9)
!166 = !DILocation(line: 1115, column: 24, scope: !156, inlinedAt: !167)
!167 = !DILocation(line: 1104, column: 31, scope: !129, inlinedAt: !154)
!168 = !DILocalVariable(name: "src", scope: !169, file: !170, line: 1146, type: !177, align: 8)
!169 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17h83b9da81c2a84570E", scope: !37, file: !170, line: 1146, type: !171, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !175, retainedNodes: !174)
!170 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!171 = !DISubroutineType(types: !172)
!172 = !{null, !173}
!173 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !125, size: 64, align: 64, dwarfAddressSpace: 0)
!174 = !{!168}
!175 = !{!176}
!176 = !DITemplateTypeParameter(name: "T", type: !125)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !125, size: 64, align: 64, dwarfAddressSpace: 0)
!178 = !DILocation(line: 1146, column: 29, scope: !169, inlinedAt: !179)
!179 = !DILocation(line: 1121, column: 30, scope: !156, inlinedAt: !167)
!180 = !DILocalVariable(name: "b", arg: 1, scope: !181, file: !111, line: 1174, type: !119)
!181 = distinct !DISubprogram(name: "leak<i32, alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17he0d2276697e5ca96E", scope: !112, file: !111, line: 1174, type: !182, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !122, retainedNodes: !185)
!182 = !DISubroutineType(types: !183)
!183 = !{!184, !119}
!184 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut i32", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!185 = !{!180}
!186 = !DILocation(line: 1174, column: 21, scope: !181, inlinedAt: !187)
!187 = !DILocation(line: 1122, column: 23, scope: !165, inlinedAt: !167)
!188 = !DILocalVariable(name: "value", arg: 1, scope: !189, file: !190, line: 70, type: !119)
!189 = distinct !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hcf027da4a460750dE", scope: !191, file: !190, line: 70, type: !198, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !196, declaration: !200, retainedNodes: !201)
!190 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!191 = !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", scope: !192, file: !2, size: 64, align: 64, elements: !194, templateParams: !196, identifier: "9661cb681c6e44777d7387ac1f3636")
!192 = !DINamespace(name: "manually_drop", scope: !193)
!193 = !DINamespace(name: "mem", scope: !30)
!194 = !{!195}
!195 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !191, file: !2, baseType: !119, size: 64, align: 64)
!196 = !{!197}
!197 = !DITemplateTypeParameter(name: "T", type: !119)
!198 = !DISubroutineType(types: !199)
!199 = !{!191, !119}
!200 = !DISubprogram(name: "new<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hcf027da4a460750dE", scope: !191, file: !190, line: 70, type: !198, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !196)
!201 = !{!188}
!202 = !DILocation(line: 70, column: 22, scope: !189, inlinedAt: !203)
!203 = !DILocation(line: 1178, column: 24, scope: !181, inlinedAt: !187)
!204 = !DILocation(line: 1104, column: 22, scope: !138, inlinedAt: !154)
!205 = !DILocation(line: 1121, column: 13, scope: !165, inlinedAt: !167)
!206 = !DILocalVariable(name: "self", arg: 1, scope: !207, file: !190, line: 152, type: !214)
!207 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<i32, alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17hfe0acf59e80770cfE", scope: !208, file: !190, line: 152, type: !209, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !196, retainedNodes: !213)
!208 = !DINamespace(name: "{impl#2}", scope: !192)
!209 = !DISubroutineType(types: !210)
!210 = !{!211, !212}
!211 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<i32, alloc::alloc::Global>", baseType: !119, size: 64, align: 64, dwarfAddressSpace: 0)
!212 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !191, size: 64, align: 64, dwarfAddressSpace: 0)
!213 = !{!206}
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<i32, alloc::alloc::Global>>", baseType: !191, size: 64, align: 64, dwarfAddressSpace: 0)
!215 = !DILocation(line: 152, column: 14, scope: !207, inlinedAt: !203)
!216 = !DILocalVariable(name: "self", scope: !217, file: !218, line: 106, type: !139, align: 8)
!217 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h08bda95641327924E", scope: !139, file: !218, line: 106, type: !219, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, declaration: !221, retainedNodes: !222)
!218 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!219 = !DISubroutineType(types: !220)
!220 = !{!117, !139}
!221 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h08bda95641327924E", scope: !139, file: !218, line: 106, type: !219, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !148)
!222 = !{!216}
!223 = !DILocation(line: 106, column: 25, scope: !217, inlinedAt: !224)
!224 = !DILocation(line: 1178, column: 52, scope: !181, inlinedAt: !187)
!225 = !DILocation(line: 1104, column: 14, scope: !138, inlinedAt: !154)
!226 = !DILocalVariable(name: "pointer", arg: 1, scope: !227, file: !218, line: 194, type: !143)
!227 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h97484287e43af069E", scope: !228, file: !218, line: 194, type: !229, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, retainedNodes: !231)
!228 = !DINamespace(name: "{impl#11}", scope: !140)
!229 = !DISubroutineType(types: !230)
!230 = !{!139, !143}
!231 = !{!226}
!232 = !DILocation(line: 194, column: 13, scope: !227, inlinedAt: !233)
!233 = !DILocation(line: 184, column: 9, scope: !234, inlinedAt: !240)
!234 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h78ee9e587127f38dE", scope: !235, file: !218, line: 183, type: !236, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, retainedNodes: !238)
!235 = !DINamespace(name: "{impl#10}", scope: !140)
!236 = !DISubroutineType(types: !237)
!237 = !{!139, !184}
!238 = !{!239}
!239 = !DILocalVariable(name: "reference", arg: 1, scope: !234, file: !218, line: 183, type: !117)
!240 = !DILocation(line: 1122, column: 10, scope: !165, inlinedAt: !167)
!241 = !DILocalVariable(name: "self", scope: !242, file: !218, line: 106, type: !139, align: 8)
!242 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h08bda95641327924E", scope: !139, file: !218, line: 106, type: !219, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, declaration: !221, retainedNodes: !243)
!243 = !{!241}
!244 = !DILocation(line: 106, column: 25, scope: !242, inlinedAt: !245)
!245 = !DILocation(line: 1105, column: 17, scope: !138, inlinedAt: !154)
!246 = !DILocalVariable(name: "self", arg: 1, scope: !247, file: !248, line: 325, type: !143)
!247 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc5750aa54bca5434E", scope: !143, file: !248, line: 325, type: !249, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, declaration: !251, retainedNodes: !252)
!248 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!249 = !DISubroutineType(types: !250)
!250 = !{!117, !143}
!251 = !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc5750aa54bca5434E", scope: !143, file: !248, line: 325, type: !249, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !148)
!252 = !{!246}
!253 = !DILocation(line: 325, column: 25, scope: !247, inlinedAt: !254)
!254 = !DILocation(line: 107, column: 22, scope: !242, inlinedAt: !245)
!255 = !DILocation(line: 71, column: 9, scope: !189, inlinedAt: !203)
!256 = !DILocalVariable(name: "self", arg: 1, scope: !257, file: !248, line: 325, type: !143)
!257 = distinct !DISubprogram(name: "as_ptr<i32>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17hc5750aa54bca5434E", scope: !143, file: !248, line: 325, type: !249, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, declaration: !251, retainedNodes: !258)
!258 = !{!256}
!259 = !DILocation(line: 325, column: 25, scope: !257, inlinedAt: !260)
!260 = !DILocation(line: 107, column: 22, scope: !217, inlinedAt: !224)
!261 = !DILocation(line: 326, column: 9, scope: !257, inlinedAt: !260)
!262 = !DILocation(line: 183, column: 13, scope: !234, inlinedAt: !240)
!263 = !DILocalVariable(name: "reference", arg: 1, scope: !264, file: !248, line: 809, type: !117)
!264 = distinct !DISubprogram(name: "from<i32>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h4b8b6e9405e634b7E", scope: !265, file: !248, line: 809, type: !266, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, retainedNodes: !268)
!265 = !DINamespace(name: "{impl#17}", scope: !144)
!266 = !DISubroutineType(types: !267)
!267 = !{!143, !184}
!268 = !{!263}
!269 = !DILocation(line: 809, column: 13, scope: !264, inlinedAt: !270)
!270 = !DILocation(line: 184, column: 20, scope: !234, inlinedAt: !240)
!271 = !DILocation(line: 811, column: 18, scope: !264, inlinedAt: !270)
!272 = !DILocation(line: 326, column: 9, scope: !247, inlinedAt: !254)
!273 = !DILocation(line: 1105, column: 9, scope: !138, inlinedAt: !154)
!274 = !DILocation(line: 1053, column: 6, scope: !110)
!275 = distinct !DISubprogram(name: "main", linkageName: "_ZN25rust_box_direct_c_free_ub4main17h08b11a04d0176ad4E", scope: !277, file: !276, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !278)
!276 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "2b1c5fe6f0bbf11c606c3f6d39c3733e")
!277 = !DINamespace(name: "rust_box_direct_c_free_ub", scope: null)
!278 = !{!279, !281}
!279 = !DILocalVariable(name: "owner", scope: !280, file: !276, line: 9, type: !119, align: 8)
!280 = distinct !DILexicalBlock(scope: !275, file: !276, line: 9, column: 9)
!281 = !DILocalVariable(name: "raw", scope: !282, file: !276, line: 10, type: !117, align: 8)
!282 = distinct !DILexicalBlock(scope: !280, file: !276, line: 10, column: 9)
!283 = !DILocation(line: 9, column: 21, scope: !275)
!284 = !DILocalVariable(name: "x", arg: 1, scope: !285, file: !111, line: 215, type: !118)
!285 = distinct !DISubprogram(name: "new<i32>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17h76ac26698fe074c8E", scope: !286, file: !111, line: 215, type: !287, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !148, retainedNodes: !289)
!286 = !DINamespace(name: "{impl#0}", scope: !113)
!287 = !DISubroutineType(types: !288)
!288 = !{!119, !118}
!289 = !{!284}
!290 = !DILocation(line: 215, column: 16, scope: !285, inlinedAt: !291)
!291 = distinct !DILocation(line: 9, column: 21, scope: !275)
!292 = !DILocation(line: 217, column: 9, scope: !285, inlinedAt: !291)
!293 = !DILocation(line: 215, column: 5, scope: !285, inlinedAt: !291)
!294 = !DILocation(line: 217, column: 18, scope: !285, inlinedAt: !291)
!295 = !DILocation(line: 9, column: 13, scope: !280)
!296 = !DILocation(line: 10, column: 19, scope: !280)
!297 = !DILocation(line: 10, column: 13, scope: !282)
!298 = !DILocalVariable(name: "self", arg: 1, scope: !299, file: !300, line: 58, type: !117)
!299 = distinct !DISubprogram(name: "cast<i32, core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h63fc18673967e58fE", scope: !301, file: !300, line: 58, type: !303, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !307, retainedNodes: !306)
!300 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!301 = !DINamespace(name: "{impl#0}", scope: !302)
!302 = !DINamespace(name: "mut_ptr", scope: !37)
!303 = !DISubroutineType(types: !304)
!304 = !{!305, !117}
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!306 = !{!298}
!307 = !{!123, !308}
!308 = !DITemplateTypeParameter(name: "U", type: !28)
!309 = !DILocation(line: 58, column: 26, scope: !299, inlinedAt: !310)
!310 = distinct !DILocation(line: 14, column: 14, scope: !282)
!311 = !DILocation(line: 14, column: 9, scope: !282)
!312 = !DILocation(line: 16, column: 2, scope: !275)
