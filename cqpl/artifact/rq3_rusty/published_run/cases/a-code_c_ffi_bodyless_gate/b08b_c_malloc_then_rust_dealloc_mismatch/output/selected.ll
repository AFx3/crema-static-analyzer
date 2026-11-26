; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h103f8fae4715574bE", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h050be1259fc9998dE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E" }>, align 8, !dbg !0
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr53drop_in_place$LT$core..alloc..layout..LayoutError$GT$17h3e2e15e05ecd1859E", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00", ptr @"_ZN69_$LT$core..alloc..layout..LayoutError$u20$as$u20$core..fmt..Debug$GT$3fmt17h3d42fead4503bdf1E" }>, align 8, !dbg !24
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_1a988eb911b990f16496bf6b12d60874 = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0E\00\00\005\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h103f8fae4715574bE"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h050be1259fc9998dE"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc3e9287eb0c512d6E"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr53drop_in_place$LT$core..alloc..layout..LayoutError$GT$17h3e2e15e05ecd1859E"(ptr align 1) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN69_$LT$core..alloc..layout..LayoutError$u20$as$u20$core..fmt..Debug$GT$3fmt17h3d42fead4503bdf1E"(ptr align 1, ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he611c3f02e22058dE"(ptr %self) unnamed_addr #0 !dbg !115 {
start:
  %ptr.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca ptr, align 8
  store ptr %self, ptr %self.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !125, metadata !DIExpression()), !dbg !128
  store ptr %self, ptr %ptr.dbg.spill, align 8, !dbg !129
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !130, metadata !DIExpression()), !dbg !134
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !136, metadata !DIExpression()), !dbg !141
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !143, metadata !DIExpression()), !dbg !151
  %_3 = ptrtoint ptr %self to i64, !dbg !153
  %_0 = icmp eq i64 %_3, 0, !dbg !154
  ret i1 %_0, !dbg !155
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local { i64, i64 } @_ZN4core5alloc6layout6Layout15from_size_align17h761e76e869c51d3bE(i64, i64) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.assume(i1 noundef) #3

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local { i64, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h59f9c7ea499ad7f0E"(i64, i64, ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN5alloc5alloc7dealloc17ha094e84fa281a91fE(ptr %ptr, i64 %layout.0, i64 %layout.1) unnamed_addr #0 !dbg !156 {
start:
  %self.dbg.spill = alloca i64, align 8
  %self.ref0.dbg.spill1 = alloca ptr, align 8
  %self.ref0.dbg.spill = alloca ptr, align 8
  %layout.dbg.spill = alloca { i64, i64 }, align 8
  %ptr.dbg.spill = alloca ptr, align 8
  %_6 = alloca i64, align 8
  store ptr %ptr, ptr %ptr.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %ptr.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !172
  %0 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0
  store i64 %layout.0, ptr %0, align 8
  %1 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1
  store i64 %layout.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !171, metadata !DIExpression()), !dbg !173
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !174, metadata !DIExpression()), !dbg !183
  store ptr %layout.dbg.spill, ptr %self.ref0.dbg.spill1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill1, metadata !185, metadata !DIExpression()), !dbg !189
  store i64 %layout.0, ptr %self.dbg.spill, align 8, !dbg !191
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !192, metadata !DIExpression()), !dbg !199
  store i64 %layout.0, ptr %_6, align 8, !dbg !201
  %_7 = load i64, ptr %_6, align 8, !dbg !201, !range !202, !noundef !23
  %_8 = icmp uge i64 %_7, 1, !dbg !201
  %_9 = icmp ule i64 %_7, -9223372036854775808, !dbg !201
  %_10 = and i1 %_8, %_9, !dbg !201
  call void @llvm.assume(i1 %_10), !dbg !201
  call void @__rust_dealloc(ptr %ptr, i64 %layout.1, i64 %_7) #5, !dbg !203
  ret void, !dbg !204
}

; Function Attrs: nounwind nonlazybind allockind("free") uwtable
declare void @__rust_dealloc(ptr allocptr, i64, i64) unnamed_addr #4

; Function Attrs: nonlazybind uwtable
define internal void @_ZN40b08b_c_malloc_then_rust_dealloc_mismatch4main17h84a0b570cafcf7f8E() unnamed_addr #2 !dbg !205 {
start:
  %layout.dbg.spill = alloca { i64, i64 }, align 8, !dbg !213
  %p.dbg.spill = alloca ptr, align 8, !dbg !213
  %_2 = call ptr @malloc(i64 32), !dbg !213
  store ptr %_2, ptr %p.dbg.spill, align 8, !dbg !213
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !209, metadata !DIExpression()), !dbg !214
  %_3 = call zeroext i1 @"_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he611c3f02e22058dE"(ptr %_2), !dbg !215
  br i1 %_3, label %bb6, label %bb3, !dbg !215

bb3:                                              ; preds = %start
  %0 = call { i64, i64 } @_ZN4core5alloc6layout6Layout15from_size_align17h761e76e869c51d3bE(i64 32, i64 8), !dbg !216
  %_5.0 = extractvalue { i64, i64 } %0, 0, !dbg !216
  %_5.1 = extractvalue { i64, i64 } %0, 1, !dbg !216
  %1 = call { i64, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h59f9c7ea499ad7f0E"(i64 %_5.0, i64 %_5.1, ptr align 8 @alloc_1a988eb911b990f16496bf6b12d60874), !dbg !216
  %layout.0 = extractvalue { i64, i64 } %1, 0, !dbg !216
  %layout.1 = extractvalue { i64, i64 } %1, 1, !dbg !216
  %2 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 0, !dbg !216
  store i64 %layout.0, ptr %2, align 8, !dbg !216
  %3 = getelementptr inbounds { i64, i64 }, ptr %layout.dbg.spill, i32 0, i32 1, !dbg !216
  store i64 %layout.1, ptr %3, align 8, !dbg !216
  call void @llvm.dbg.declare(metadata ptr %layout.dbg.spill, metadata !211, metadata !DIExpression()), !dbg !217
  call void @_ZN5alloc5alloc7dealloc17ha094e84fa281a91fE(ptr %_2, i64 %layout.0, i64 %layout.1), !dbg !218
  br label %bb6, !dbg !218

bb6:                                              ; preds = %bb3, %start
  ret void, !dbg !219
}

; Function Attrs: nonlazybind uwtable
declare ptr @malloc(i64) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #4 = { nounwind nonlazybind allockind("free") uwtable "alloc-family"="__rust_alloc" "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #5 = { nounwind }

!llvm.ident = !{!36}
!llvm.dbg.cu = !{!37}
!llvm.module.flags = !{!110, !111, !112, !113, !114}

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
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(name: "<core::alloc::layout::LayoutError as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_structure_type, name: "<core::alloc::layout::LayoutError as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "64023ae5311699947524c49cce21907a")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = !DICompositeType(tag: DW_TAG_structure_type, name: "LayoutError", scope: !33, file: !2, align: 8, elements: !23, identifier: "6229fe9a6e5a83ffc298cb404e7346bd")
!33 = !DINamespace(name: "layout", scope: !34)
!34 = !DINamespace(name: "alloc", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!37 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !38, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !39, globals: !109, splitDebugInlining: false)
!38 = !DIFile(filename: "src/main.rs/@/15npr0ymbmngdh8m", directory: "/tmp/project")
!39 = !{!40}
!40 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !41, file: !2, baseType: !43, size: 64, align: 64, flags: DIFlagEnumClass, elements: !44)
!41 = !DINamespace(name: "alignment", scope: !42)
!42 = !DINamespace(name: "ptr", scope: !35)
!43 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!44 = !{!45, !46, !47, !48, !49, !50, !51, !52, !53, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64, !65, !66, !67, !68, !69, !70, !71, !72, !73, !74, !75, !76, !77, !78, !79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108}
!45 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!46 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!47 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!48 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!49 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!50 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!51 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!52 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!53 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!54 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!55 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!56 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!57 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!58 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!59 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!60 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!61 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!62 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!63 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!64 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!65 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!66 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!67 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!68 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!69 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!70 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!71 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!72 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!73 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!74 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!75 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!76 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!77 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!78 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!79 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!109 = !{!0, !24}
!110 = !{i32 8, !"PIC Level", i32 2}
!111 = !{i32 7, !"PIE Level", i32 2}
!112 = !{i32 2, !"RtLibUseGOT", i32 1}
!113 = !{i32 2, !"Dwarf Version", i32 4}
!114 = !{i32 2, !"Debug Info Version", i32 3}
!115 = distinct !DISubprogram(name: "is_null<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null17he611c3f02e22058dE", scope: !117, file: !116, line: 34, type: !119, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !126, retainedNodes: !124)
!116 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mut_ptr.rs", directory: "", checksumkind: CSK_MD5, checksum: "eda7c59918c57fd8d0dc6c8dafe7fdbe")
!117 = !DINamespace(name: "{impl#0}", scope: !118)
!118 = !DINamespace(name: "mut_ptr", scope: !42)
!119 = !DISubroutineType(types: !120)
!120 = !{!121, !122}
!121 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!122 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut u8", baseType: !123, size: 64, align: 64, dwarfAddressSpace: 0)
!123 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!124 = !{!125}
!125 = !DILocalVariable(name: "self", arg: 1, scope: !115, file: !116, line: 34, type: !122)
!126 = !{!127}
!127 = !DITemplateTypeParameter(name: "T", type: !123)
!128 = !DILocation(line: 34, column: 26, scope: !115)
!129 = !DILocation(line: 51, column: 37, scope: !115)
!130 = !DILocalVariable(name: "ptr", arg: 1, scope: !131, file: !116, line: 36, type: !122)
!131 = distinct !DISubprogram(name: "runtime_impl", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$7is_null12runtime_impl17ha4fcb6e91b260a36E", scope: !132, file: !116, line: 36, type: !119, scopeLine: 36, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !23, retainedNodes: !133)
!132 = !DINamespace(name: "is_null", scope: !117)
!133 = !{!130}
!134 = !DILocation(line: 36, column: 25, scope: !131, inlinedAt: !135)
!135 = !DILocation(line: 51, column: 18, scope: !115)
!136 = !DILocalVariable(name: "self", arg: 1, scope: !137, file: !116, line: 210, type: !122)
!137 = distinct !DISubprogram(name: "addr<u8>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4addr17hf37326515fbb0988E", scope: !117, file: !116, line: 210, type: !138, scopeLine: 210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !126, retainedNodes: !140)
!138 = !DISubroutineType(types: !139)
!139 = !{!9, !122}
!140 = !{!136}
!141 = !DILocation(line: 210, column: 17, scope: !137, inlinedAt: !142)
!142 = !DILocation(line: 37, column: 17, scope: !131, inlinedAt: !135)
!143 = !DILocalVariable(name: "self", arg: 1, scope: !144, file: !116, line: 58, type: !122)
!144 = distinct !DISubprogram(name: "cast<u8, ()>", linkageName: "_ZN4core3ptr7mut_ptr31_$LT$impl$u20$$BP$mut$u20$T$GT$4cast17h14b905b009f18358E", scope: !117, file: !116, line: 58, type: !145, scopeLine: 58, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !149, retainedNodes: !148)
!145 = !DISubroutineType(types: !146)
!146 = !{!147, !122}
!147 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!148 = !{!143}
!149 = !{!127, !150}
!150 = !DITemplateTypeParameter(name: "U", type: !7)
!151 = !DILocation(line: 58, column: 26, scope: !144, inlinedAt: !152)
!152 = !DILocation(line: 214, column: 38, scope: !137, inlinedAt: !142)
!153 = !DILocation(line: 214, column: 18, scope: !137, inlinedAt: !142)
!154 = !DILocation(line: 37, column: 13, scope: !131, inlinedAt: !135)
!155 = !DILocation(line: 52, column: 6, scope: !115)
!156 = distinct !DISubprogram(name: "dealloc", linkageName: "_ZN5alloc5alloc7dealloc17ha094e84fa281a91fE", scope: !158, file: !157, line: 116, type: !160, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !23, retainedNodes: !169)
!157 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/alloc/src/alloc.rs", directory: "", checksumkind: CSK_MD5, checksum: "32e6a138584dd961a3642ece9b031484")
!158 = !DINamespace(name: "alloc", scope: !159)
!159 = !DINamespace(name: "alloc", scope: null)
!160 = !DISubroutineType(types: !161)
!161 = !{null, !122, !162}
!162 = !DICompositeType(tag: DW_TAG_structure_type, name: "Layout", scope: !33, file: !2, size: 128, align: 64, elements: !163, templateParams: !23, identifier: "e572e2d8e4a66b3b4c62801a14a42022")
!163 = !{!164, !165}
!164 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !162, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !162, file: !2, baseType: !166, size: 64, align: 64)
!166 = !DICompositeType(tag: DW_TAG_structure_type, name: "Alignment", scope: !41, file: !2, size: 64, align: 64, elements: !167, templateParams: !23, identifier: "53e7465057f5059f4d4815ecaef0aed4")
!167 = !{!168}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !166, file: !2, baseType: !40, size: 64, align: 64)
!169 = !{!170, !171}
!170 = !DILocalVariable(name: "ptr", arg: 1, scope: !156, file: !157, line: 116, type: !122)
!171 = !DILocalVariable(name: "layout", arg: 2, scope: !156, file: !157, line: 116, type: !162)
!172 = !DILocation(line: 116, column: 23, scope: !156)
!173 = !DILocation(line: 116, column: 37, scope: !156)
!174 = !DILocalVariable(name: "self", arg: 1, scope: !175, file: !176, line: 128, type: !182)
!175 = distinct !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdcb587bd7305a165E", scope: !162, file: !176, line: 128, type: !177, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !23, declaration: !180, retainedNodes: !181)
!176 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/alloc/layout.rs", directory: "", checksumkind: CSK_MD5, checksum: "d613bdab018a93b8c272cd9c9695c075")
!177 = !DISubroutineType(types: !178)
!178 = !{!9, !179}
!179 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&core::alloc::layout::Layout", baseType: !162, size: 64, align: 64, dwarfAddressSpace: 0)
!180 = !DISubprogram(name: "size", linkageName: "_ZN4core5alloc6layout6Layout4size17hdcb587bd7305a165E", scope: !162, file: !176, line: 128, type: !177, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!181 = !{!174}
!182 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::alloc::layout::Layout", baseType: !162, size: 64, align: 64, dwarfAddressSpace: 0)
!183 = !DILocation(line: 128, column: 23, scope: !175, inlinedAt: !184)
!184 = !DILocation(line: 117, column: 41, scope: !156)
!185 = !DILocalVariable(name: "self", arg: 1, scope: !186, file: !176, line: 139, type: !182)
!186 = distinct !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h6b174238841e099bE", scope: !162, file: !176, line: 139, type: !177, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !23, declaration: !187, retainedNodes: !188)
!187 = !DISubprogram(name: "align", linkageName: "_ZN4core5alloc6layout6Layout5align17h6b174238841e099bE", scope: !162, file: !176, line: 139, type: !177, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!188 = !{!185}
!189 = !DILocation(line: 139, column: 24, scope: !186, inlinedAt: !190)
!190 = !DILocation(line: 117, column: 56, scope: !156)
!191 = !DILocation(line: 140, column: 9, scope: !186, inlinedAt: !190)
!192 = !DILocalVariable(name: "self", arg: 1, scope: !193, file: !194, line: 95, type: !166)
!193 = distinct !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hdd9e716aeddd5e25E", scope: !166, file: !194, line: 95, type: !195, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !37, templateParams: !23, declaration: !197, retainedNodes: !198)
!194 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/alignment.rs", directory: "", checksumkind: CSK_MD5, checksum: "09998dabf99f2d06bc79b524351f25b6")
!195 = !DISubroutineType(types: !196)
!196 = !{!9, !166}
!197 = !DISubprogram(name: "as_usize", linkageName: "_ZN4core3ptr9alignment9Alignment8as_usize17hdd9e716aeddd5e25E", scope: !166, file: !194, line: 95, type: !195, scopeLine: 95, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!198 = !{!192}
!199 = !DILocation(line: 95, column: 27, scope: !193, inlinedAt: !200)
!200 = !DILocation(line: 140, column: 20, scope: !186, inlinedAt: !190)
!201 = !DILocation(line: 96, column: 9, scope: !193, inlinedAt: !200)
!202 = !{i64 1, i64 -9223372036854775807}
!203 = !DILocation(line: 117, column: 14, scope: !156)
!204 = !DILocation(line: 118, column: 2, scope: !156)
!205 = distinct !DISubprogram(name: "main", linkageName: "_ZN40b08b_c_malloc_then_rust_dealloc_mismatch4main17h84a0b570cafcf7f8E", scope: !207, file: !206, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !37, templateParams: !23, retainedNodes: !208)
!206 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "0b016e0901924548afbfa6e9af53b71e")
!207 = !DINamespace(name: "b08b_c_malloc_then_rust_dealloc_mismatch", scope: null)
!208 = !{!209, !211}
!209 = !DILocalVariable(name: "p", scope: !210, file: !206, line: 10, type: !122, align: 8)
!210 = distinct !DILexicalBlock(scope: !205, file: !206, line: 10, column: 9)
!211 = !DILocalVariable(name: "layout", scope: !212, file: !206, line: 14, type: !162, align: 8)
!212 = distinct !DILexicalBlock(scope: !210, file: !206, line: 14, column: 9)
!213 = !DILocation(line: 10, column: 17, scope: !205)
!214 = !DILocation(line: 10, column: 13, scope: !210)
!215 = !DILocation(line: 11, column: 12, scope: !210)
!216 = !DILocation(line: 14, column: 22, scope: !210)
!217 = !DILocation(line: 14, column: 13, scope: !212)
!218 = !DILocation(line: 15, column: 9, scope: !212)
!219 = !DILocation(line: 17, column: 2, scope: !205)
