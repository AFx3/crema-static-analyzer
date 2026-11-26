; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::alloc::AllocError" = type {}

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb735934e76154dd4E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f68ac8ae54bf742E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E" }>, align 8, !dbg !0
@alloc_38a9d1c1fccd92e612dd2762da060982 = private unnamed_addr constant <{}> zeroinitializer, align 1
@__rust_no_alloc_shim_is_unstable = external global i8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17hb735934e76154dd4E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3f68ac8ae54bf742E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h352f39d401e68d93E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8faf85656e853f14E"(ptr align 1 %b) unnamed_addr #0 !dbg !110 {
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
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !129
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !130, metadata !DIExpression()), !dbg !155
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !157, metadata !DIExpression()), !dbg !168
  store ptr %b.dbg.spill, ptr %src.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %src.ref0.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !180
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !182, metadata !DIExpression()), !dbg !188
  call void @llvm.dbg.declare(metadata ptr %b.dbg.spill, metadata !190, metadata !DIExpression()), !dbg !204
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !154, metadata !DIExpression()), !dbg !206
  call void @llvm.dbg.declare(metadata ptr %alloc.dbg.spill, metadata !166, metadata !DIExpression()), !dbg !207
  store ptr %self, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !208, metadata !DIExpression()), !dbg !217
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !218, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !139, metadata !DIExpression()), !dbg !227
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !228, metadata !DIExpression()), !dbg !234
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !243, metadata !DIExpression()), !dbg !246
  call void @llvm.dbg.declare(metadata ptr %leaked, metadata !248, metadata !DIExpression()), !dbg !255
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !139, metadata !DIExpression()), !dbg !227
  call void @llvm.dbg.declare(metadata ptr %leaked.dbg.spill, metadata !243, metadata !DIExpression()), !dbg !246
  store ptr %b, ptr %self, align 8, !dbg !257
  %self1 = load ptr, ptr %self, align 8, !dbg !205, !nonnull !23, !noundef !23
  store ptr %self1, ptr %self.dbg.spill2, align 8, !dbg !205
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !218, metadata !DIExpression()), !dbg !225
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill2, metadata !258, metadata !DIExpression()), !dbg !261
  store ptr %self1, ptr %reference.dbg.spill, align 8, !dbg !263
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !241, metadata !DIExpression()), !dbg !264
  call void @llvm.dbg.declare(metadata ptr %reference.dbg.spill, metadata !265, metadata !DIExpression()), !dbg !271
  store ptr %self1, ptr %leaked, align 8, !dbg !273
  %_13 = load ptr, ptr %leaked, align 8, !dbg !274, !noundef !23
  store ptr %_13, ptr %_2, align 8, !dbg !275
  %_0 = load ptr, ptr %_2, align 8, !dbg !156, !noundef !23
  ret ptr %_0, !dbg !276
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b08a_rust_box_then_c_free_mismatch4main17ha3ca330a54a0e60aE() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !277 {
start:
  %0 = alloca { ptr, i32 }, align 8, !dbg !283
  %self.dbg.spill.i = alloca ptr, align 8
  %p.dbg.spill = alloca ptr, align 8
  %_3 = alloca [32 x i8], align 1
  %1 = getelementptr inbounds [32 x i8], ptr %_3, i64 0, i64 0, !dbg !291
  call void @llvm.memset.p0.i64(ptr align 1 %1, i8 7, i64 32, i1 false), !dbg !291
  call void @llvm.dbg.declare(metadata ptr %_3, metadata !289, metadata !DIExpression()), !dbg !283
  %_4.i = invoke ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64 32, i64 1)
          to label %"_ZN5alloc5boxed12Box$LT$T$GT$3new17hdc58e91d5212dc09E.exit" unwind label %cleanup.i, !dbg !292

cleanup.i:                                        ; preds = %start
  %2 = landingpad { ptr, i32 }
          cleanup
  %3 = extractvalue { ptr, i32 } %2, 0
  %4 = extractvalue { ptr, i32 } %2, 1
  store ptr %3, ptr %0, align 8
  %5 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %4, ptr %5, align 8
  %6 = load ptr, ptr %0, align 8, !dbg !293, !noundef !23
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !293
  %8 = load i32, ptr %7, align 8, !dbg !293, !noundef !23
  %9 = insertvalue { ptr, i32 } poison, ptr %6, 0, !dbg !293
  %10 = insertvalue { ptr, i32 } %9, i32 %8, 1, !dbg !293
  resume { ptr, i32 } %10, !dbg !293

"_ZN5alloc5boxed12Box$LT$T$GT$3new17hdc58e91d5212dc09E.exit": ; preds = %start
  %11 = load <32 x i8>, ptr %_3, align 1, !dbg !294
  store <32 x i8> %11, ptr %_4.i, align 1, !dbg !294
  %p = call ptr @"_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8faf85656e853f14E"(ptr align 1 %_4.i), !dbg !295
  store ptr %p, ptr %p.dbg.spill, align 8, !dbg !295
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !281, metadata !DIExpression()), !dbg !296
  store ptr %p, ptr %self.dbg.spill.i, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill.i, metadata !297, metadata !DIExpression()), !dbg !308
  call void @free(ptr %p), !dbg !310
  ret void, !dbg !311
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local ptr @_ZN5alloc5alloc15exchange_malloc_rusty(i64, i64) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare void @free(ptr) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nounwind willreturn memory(argmem: write) }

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
!26 = !DIFile(filename: "src/main.rs/@/1psbi708n2sq8mwi", directory: "/tmp/project")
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
!110 = distinct !DISubprogram(name: "into_raw<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$8into_raw17h8faf85656e853f14E", scope: !112, file: !111, line: 1051, type: !115, scopeLine: 1051, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !124, retainedNodes: !122)
!111 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/boxed.rs", directory: "", checksumkind: CSK_MD5, checksum: "220b829ed773aa995e7e1275cc5f1b0b")
!112 = !DINamespace(name: "{impl#7}", scope: !113)
!113 = !DINamespace(name: "boxed", scope: !114)
!114 = !DINamespace(name: "alloc", scope: null)
!115 = !DISubroutineType(types: !116)
!116 = !{!117, !121}
!117 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut [u8; 32]", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!118 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 256, align: 8, elements: !119)
!119 = !{!120}
!120 = !DISubrange(count: 32, lowerBound: 0)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "alloc::boxed::Box<[u8; 32], alloc::alloc::Global>", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!122 = !{!123}
!123 = !DILocalVariable(name: "b", arg: 1, scope: !110, file: !111, line: 1051, type: !121)
!124 = !{!125, !126}
!125 = !DITemplateTypeParameter(name: "T", type: !118)
!126 = !DITemplateTypeParameter(name: "A", type: !127)
!127 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !128, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!128 = !DINamespace(name: "alloc", scope: !114)
!129 = !DILocation(line: 1051, column: 21, scope: !110)
!130 = !DILocalVariable(name: "b", arg: 1, scope: !131, file: !111, line: 1103, type: !121)
!131 = distinct !DISubprogram(name: "into_raw_with_allocator<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$23into_raw_with_allocator17h8fbaafad31749d3dE", scope: !112, file: !111, line: 1103, type: !132, scopeLine: 1103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !124, retainedNodes: !138)
!132 = !DISubroutineType(types: !133)
!133 = !{!134, !121}
!134 = !DICompositeType(tag: DW_TAG_structure_type, name: "(*mut [u8; 32], alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !135, templateParams: !23, identifier: "934fdadc8dfd452a163f55225cddb2d9")
!135 = !{!136, !137}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !134, file: !2, baseType: !117, size: 64, align: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !134, file: !2, baseType: !127, align: 8, offset: 64)
!138 = !{!130, !139, !154}
!139 = !DILocalVariable(name: "leaked", scope: !140, file: !111, line: 1104, type: !141, align: 8)
!140 = distinct !DILexicalBlock(scope: !131, file: !111, line: 1104, column: 9)
!141 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<[u8; 32]>", scope: !142, file: !2, size: 64, align: 64, elements: !143, templateParams: !150, identifier: "5029236b340b618a3a68f96ac9c60e0")
!142 = !DINamespace(name: "unique", scope: !37)
!143 = !{!144, !151}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !141, file: !2, baseType: !145, size: 64, align: 64)
!145 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<[u8; 32]>", scope: !146, file: !2, size: 64, align: 64, elements: !147, templateParams: !150, identifier: "2fac62897be48f7cb0d21ce7c2e9d9fb")
!146 = !DINamespace(name: "non_null", scope: !37)
!147 = !{!148}
!148 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !145, file: !2, baseType: !149, size: 64, align: 64)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const [u8; 32]", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!150 = !{!125}
!151 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !141, file: !2, baseType: !152, align: 8)
!152 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<[u8; 32]>", scope: !153, file: !2, align: 8, elements: !23, templateParams: !150, identifier: "e40163b96166ba59de7424857be20323")
!153 = !DINamespace(name: "marker", scope: !30)
!154 = !DILocalVariable(name: "alloc", scope: !140, file: !111, line: 1104, type: !127, align: 1)
!155 = !DILocation(line: 1103, column: 36, scope: !131, inlinedAt: !156)
!156 = !DILocation(line: 1052, column: 9, scope: !110)
!157 = !DILocalVariable(name: "b", arg: 1, scope: !158, file: !111, line: 1115, type: !121)
!158 = distinct !DISubprogram(name: "into_unique<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$11into_unique17h9985cdc645a10b2eE", scope: !112, file: !111, line: 1115, type: !159, scopeLine: 1115, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !124, retainedNodes: !165)
!159 = !DISubroutineType(types: !160)
!160 = !{!161, !121}
!161 = !DICompositeType(tag: DW_TAG_structure_type, name: "(core::ptr::unique::Unique<[u8; 32]>, alloc::alloc::Global)", file: !2, size: 64, align: 64, elements: !162, templateParams: !23, identifier: "7d6af2d7f9f9c4f8b6c367347804dd2b")
!162 = !{!163, !164}
!163 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !161, file: !2, baseType: !141, size: 64, align: 64)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !161, file: !2, baseType: !127, align: 8, offset: 64)
!165 = !{!157, !166}
!166 = !DILocalVariable(name: "alloc", scope: !167, file: !111, line: 1121, type: !127, align: 1)
!167 = distinct !DILexicalBlock(scope: !158, file: !111, line: 1121, column: 9)
!168 = !DILocation(line: 1115, column: 24, scope: !158, inlinedAt: !169)
!169 = !DILocation(line: 1104, column: 31, scope: !131, inlinedAt: !156)
!170 = !DILocalVariable(name: "src", scope: !171, file: !172, line: 1146, type: !179, align: 8)
!171 = distinct !DISubprogram(name: "read<alloc::alloc::Global>", linkageName: "_ZN4core3ptr4read17hb89dc455f02c81f8E", scope: !37, file: !172, line: 1146, type: !173, scopeLine: 1146, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !177, retainedNodes: !176)
!172 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!173 = !DISubroutineType(types: !174)
!174 = !{null, !175}
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const alloc::alloc::Global", baseType: !127, size: 64, align: 64, dwarfAddressSpace: 0)
!176 = !{!170}
!177 = !{!178}
!178 = !DITemplateTypeParameter(name: "T", type: !127)
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut alloc::alloc::Global", baseType: !127, size: 64, align: 64, dwarfAddressSpace: 0)
!180 = !DILocation(line: 1146, column: 29, scope: !171, inlinedAt: !181)
!181 = !DILocation(line: 1121, column: 30, scope: !158, inlinedAt: !169)
!182 = !DILocalVariable(name: "b", arg: 1, scope: !183, file: !111, line: 1174, type: !121)
!183 = distinct !DISubprogram(name: "leak<[u8; 32], alloc::alloc::Global>", linkageName: "_ZN5alloc5boxed16Box$LT$T$C$A$GT$4leak17h44be1ea3e35d3cf1E", scope: !112, file: !111, line: 1174, type: !184, scopeLine: 1174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !124, retainedNodes: !187)
!184 = !DISubroutineType(types: !185)
!185 = !{!186, !121}
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&mut [u8; 32]", baseType: !118, size: 64, align: 64, dwarfAddressSpace: 0)
!187 = !{!182}
!188 = !DILocation(line: 1174, column: 21, scope: !183, inlinedAt: !189)
!189 = !DILocation(line: 1122, column: 23, scope: !167, inlinedAt: !169)
!190 = !DILocalVariable(name: "value", arg: 1, scope: !191, file: !192, line: 70, type: !121)
!191 = distinct !DISubprogram(name: "new<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hf4658dee351489cbE", scope: !193, file: !192, line: 70, type: !200, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !198, declaration: !202, retainedNodes: !203)
!192 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/mem/manually_drop.rs", directory: "", checksumkind: CSK_MD5, checksum: "757172e61d55c773a9468e6d26f74706")
!193 = !DICompositeType(tag: DW_TAG_structure_type, name: "ManuallyDrop<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", scope: !194, file: !2, size: 64, align: 64, elements: !196, templateParams: !198, identifier: "7c32dd0e6f7055e6c61a429025aca581")
!194 = !DINamespace(name: "manually_drop", scope: !195)
!195 = !DINamespace(name: "mem", scope: !30)
!196 = !{!197}
!197 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !193, file: !2, baseType: !121, size: 64, align: 64)
!198 = !{!199}
!199 = !DITemplateTypeParameter(name: "T", type: !121)
!200 = !DISubroutineType(types: !201)
!201 = !{!193, !121}
!202 = !DISubprogram(name: "new<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", linkageName: "_ZN4core3mem13manually_drop21ManuallyDrop$LT$T$GT$3new17hf4658dee351489cbE", scope: !193, file: !192, line: 70, type: !200, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !198)
!203 = !{!190}
!204 = !DILocation(line: 70, column: 22, scope: !191, inlinedAt: !205)
!205 = !DILocation(line: 1178, column: 24, scope: !183, inlinedAt: !189)
!206 = !DILocation(line: 1104, column: 22, scope: !140, inlinedAt: !156)
!207 = !DILocation(line: 1121, column: 13, scope: !167, inlinedAt: !169)
!208 = !DILocalVariable(name: "self", arg: 1, scope: !209, file: !192, line: 152, type: !216)
!209 = distinct !DISubprogram(name: "deref<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", linkageName: "_ZN91_$LT$core..mem..manually_drop..ManuallyDrop$LT$T$GT$$u20$as$u20$core..ops..deref..Deref$GT$5deref17h0baf3f74fcaaf7f8E", scope: !210, file: !192, line: 152, type: !211, scopeLine: 152, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !198, retainedNodes: !215)
!210 = !DINamespace(name: "{impl#2}", scope: !194)
!211 = !DISubroutineType(types: !212)
!212 = !{!213, !214}
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&alloc::boxed::Box<[u8; 32], alloc::alloc::Global>", baseType: !121, size: 64, align: 64, dwarfAddressSpace: 0)
!214 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", baseType: !193, size: 64, align: 64, dwarfAddressSpace: 0)
!215 = !{!208}
!216 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::mem::manually_drop::ManuallyDrop<alloc::boxed::Box<[u8; 32], alloc::alloc::Global>>", baseType: !193, size: 64, align: 64, dwarfAddressSpace: 0)
!217 = !DILocation(line: 152, column: 14, scope: !209, inlinedAt: !205)
!218 = !DILocalVariable(name: "self", scope: !219, file: !220, line: 106, type: !141, align: 8)
!219 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7e5da19964cfb95fE", scope: !141, file: !220, line: 106, type: !221, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !223, retainedNodes: !224)
!220 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/unique.rs", directory: "", checksumkind: CSK_MD5, checksum: "b03d94b280bcfecff8d78a47d618956e")
!221 = !DISubroutineType(types: !222)
!222 = !{!117, !141}
!223 = !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7e5da19964cfb95fE", scope: !141, file: !220, line: 106, type: !221, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !150)
!224 = !{!218}
!225 = !DILocation(line: 106, column: 25, scope: !219, inlinedAt: !226)
!226 = !DILocation(line: 1178, column: 52, scope: !183, inlinedAt: !189)
!227 = !DILocation(line: 1104, column: 14, scope: !140, inlinedAt: !156)
!228 = !DILocalVariable(name: "pointer", arg: 1, scope: !229, file: !220, line: 194, type: !145)
!229 = distinct !DISubprogram(name: "from<[u8; 32]>", linkageName: "_ZN119_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$core..ptr..non_null..NonNull$LT$T$GT$$GT$$GT$4from17h18573ff9ff44bdadE", scope: !230, file: !220, line: 194, type: !231, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !233)
!230 = !DINamespace(name: "{impl#11}", scope: !142)
!231 = !DISubroutineType(types: !232)
!232 = !{!141, !145}
!233 = !{!228}
!234 = !DILocation(line: 194, column: 13, scope: !229, inlinedAt: !235)
!235 = !DILocation(line: 184, column: 9, scope: !236, inlinedAt: !242)
!236 = distinct !DISubprogram(name: "from<[u8; 32]>", linkageName: "_ZN95_$LT$core..ptr..unique..Unique$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17h0b719eccf2d24391E", scope: !237, file: !220, line: 183, type: !238, scopeLine: 183, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !240)
!237 = !DINamespace(name: "{impl#10}", scope: !142)
!238 = !DISubroutineType(types: !239)
!239 = !{!141, !186}
!240 = !{!241}
!241 = !DILocalVariable(name: "reference", arg: 1, scope: !236, file: !220, line: 183, type: !117)
!242 = !DILocation(line: 1122, column: 10, scope: !167, inlinedAt: !169)
!243 = !DILocalVariable(name: "self", scope: !244, file: !220, line: 106, type: !141, align: 8)
!244 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr6unique15Unique$LT$T$GT$6as_ptr17h7e5da19964cfb95fE", scope: !141, file: !220, line: 106, type: !221, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !223, retainedNodes: !245)
!245 = !{!243}
!246 = !DILocation(line: 106, column: 25, scope: !244, inlinedAt: !247)
!247 = !DILocation(line: 1105, column: 17, scope: !140, inlinedAt: !156)
!248 = !DILocalVariable(name: "self", arg: 1, scope: !249, file: !250, line: 325, type: !145)
!249 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8da812b7ccaff14eE", scope: !145, file: !250, line: 325, type: !251, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !253, retainedNodes: !254)
!250 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/non_null.rs", directory: "", checksumkind: CSK_MD5, checksum: "40b742b4ed978e8adca19e7a6eff23dc")
!251 = !DISubroutineType(types: !252)
!252 = !{!117, !145}
!253 = !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8da812b7ccaff14eE", scope: !145, file: !250, line: 325, type: !251, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !150)
!254 = !{!248}
!255 = !DILocation(line: 325, column: 25, scope: !249, inlinedAt: !256)
!256 = !DILocation(line: 107, column: 22, scope: !244, inlinedAt: !247)
!257 = !DILocation(line: 71, column: 9, scope: !191, inlinedAt: !205)
!258 = !DILocalVariable(name: "self", arg: 1, scope: !259, file: !250, line: 325, type: !145)
!259 = distinct !DISubprogram(name: "as_ptr<[u8; 32]>", linkageName: "_ZN4core3ptr8non_null16NonNull$LT$T$GT$6as_ptr17h8da812b7ccaff14eE", scope: !145, file: !250, line: 325, type: !251, scopeLine: 325, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, declaration: !253, retainedNodes: !260)
!260 = !{!258}
!261 = !DILocation(line: 325, column: 25, scope: !259, inlinedAt: !262)
!262 = !DILocation(line: 107, column: 22, scope: !219, inlinedAt: !226)
!263 = !DILocation(line: 326, column: 9, scope: !259, inlinedAt: !262)
!264 = !DILocation(line: 183, column: 13, scope: !236, inlinedAt: !242)
!265 = !DILocalVariable(name: "reference", arg: 1, scope: !266, file: !250, line: 809, type: !117)
!266 = distinct !DISubprogram(name: "from<[u8; 32]>", linkageName: "_ZN98_$LT$core..ptr..non_null..NonNull$LT$T$GT$$u20$as$u20$core..convert..From$LT$$RF$mut$u20$T$GT$$GT$4from17hc073b74957bfe9b5E", scope: !267, file: !250, line: 809, type: !268, scopeLine: 809, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !270)
!267 = !DINamespace(name: "{impl#17}", scope: !146)
!268 = !DISubroutineType(types: !269)
!269 = !{!145, !186}
!270 = !{!265}
!271 = !DILocation(line: 809, column: 13, scope: !266, inlinedAt: !272)
!272 = !DILocation(line: 184, column: 20, scope: !236, inlinedAt: !242)
!273 = !DILocation(line: 811, column: 18, scope: !266, inlinedAt: !272)
!274 = !DILocation(line: 326, column: 9, scope: !249, inlinedAt: !256)
!275 = !DILocation(line: 1105, column: 9, scope: !140, inlinedAt: !156)
!276 = !DILocation(line: 1053, column: 6, scope: !110)
!277 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b08a_rust_box_then_c_free_mismatch4main17ha3ca330a54a0e60aE", scope: !279, file: !278, line: 7, type: !21, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !25, templateParams: !23, retainedNodes: !280)
!278 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "0585becde72a3bfec21dd1307d6be7a1")
!279 = !DINamespace(name: "b08a_rust_box_then_c_free_mismatch", scope: null)
!280 = !{!281}
!281 = !DILocalVariable(name: "p", scope: !282, file: !278, line: 8, type: !117, align: 8)
!282 = distinct !DILexicalBlock(scope: !277, file: !278, line: 8, column: 5)
!283 = !DILocation(line: 215, column: 16, scope: !284, inlinedAt: !290)
!284 = distinct !DISubprogram(name: "new<[u8; 32]>", linkageName: "_ZN5alloc5boxed12Box$LT$T$GT$3new17hdc58e91d5212dc09E", scope: !285, file: !111, line: 215, type: !286, scopeLine: 215, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !150, retainedNodes: !288)
!285 = !DINamespace(name: "{impl#0}", scope: !113)
!286 = !DISubroutineType(types: !287)
!287 = !{!121, !118}
!288 = !{!289}
!289 = !DILocalVariable(name: "x", arg: 1, scope: !284, file: !111, line: 215, type: !118)
!290 = distinct !DILocation(line: 8, column: 27, scope: !277)
!291 = !DILocation(line: 8, column: 36, scope: !277)
!292 = !DILocation(line: 217, column: 9, scope: !284, inlinedAt: !290)
!293 = !DILocation(line: 215, column: 5, scope: !284, inlinedAt: !290)
!294 = !DILocation(line: 217, column: 18, scope: !284, inlinedAt: !290)
!295 = !DILocation(line: 8, column: 13, scope: !277)
!296 = !DILocation(line: 8, column: 9, scope: !282)
!297 = !DILocalVariable(name: "self", arg: 1, scope: !298, file: !299, line: 58, type: !117)
!298 = distinct !DISubprogram(name: "cast<[u8; 32], core::ffi::c_void>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h8575ff0034f4be54E", scope: !300, file: !299, line: 58, type: !302, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !25, templateParams: !306, retainedNodes: !305)
!299 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!300 = !DINamespace(name: "{impl#0}", scope: !301)
!301 = !DINamespace(name: "mut_ptr", scope: !37)
!302 = !DISubroutineType(types: !303)
!303 = !{!304, !117}
!304 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !28, size: 64, align: 64, dwarfAddressSpace: 0)
!305 = !{!297}
!306 = !{!125, !307}
!307 = !DITemplateTypeParameter(name: "U", type: !28)
!308 = !DILocation(line: 58, column: 26, scope: !298, inlinedAt: !309)
!309 = distinct !DILocation(line: 10, column: 14, scope: !282)
!310 = !DILocation(line: 10, column: 9, scope: !282)
!311 = !DILocation(line: 12, column: 2, scope: !277)
