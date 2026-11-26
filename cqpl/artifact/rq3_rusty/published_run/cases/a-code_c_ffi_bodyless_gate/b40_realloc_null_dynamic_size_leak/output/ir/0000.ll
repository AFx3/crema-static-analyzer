; ModuleID = '/tmp/project/target/debug/deps/b40_realloc_null_dynamic_size_leak-36eb3378ecf840fa.ll'
source_filename = "40pyk877o67atxir"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::ptr::metadata::PtrComponents<core::ffi::c_void>" = type { ptr, {} }
%"core::ptr::metadata::PtrRepr<core::ffi::c_void>" = type { [1 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2c8af3d703a9d4c3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hef7c827863967663E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E" }>, align 8, !dbg !0
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: noinline nonlazybind uwtable
define internal void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2759fa14846f46abE(ptr %f) unnamed_addr #0 !dbg !41 {
start:
  %result.dbg.spill = alloca {}, align 1
  %f.dbg.spill = alloca ptr, align 8
  %dummy.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !54, metadata !DIExpression()), !dbg !62
  store ptr %f, ptr %f.dbg.spill, align 8, !dbg !62
  call void @llvm.dbg.declare(metadata ptr %f.dbg.spill, metadata !48, metadata !DIExpression()), !dbg !64
  call void @llvm.dbg.declare(metadata ptr %result.dbg.spill, metadata !49, metadata !DIExpression()), !dbg !65
  call void @_ZN4core3ops8function6FnOnce9call_once17h023bebb2bb584f42E(ptr %f), !dbg !66
  call void asm sideeffect "", "~{memory}"(), !dbg !67, !srcloc !68
  ret void, !dbg !69
}

; Function Attrs: nonlazybind uwtable
define hidden i64 @_ZN3std2rt10lang_start17he35b3d780f0c9579E(ptr %main, i64 %argc, ptr %argv, i8 %sigpipe) unnamed_addr #1 !dbg !70 {
start:
  %v.dbg.spill = alloca i64, align 8
  %sigpipe.dbg.spill = alloca i8, align 1
  %argv.dbg.spill = alloca ptr, align 8
  %argc.dbg.spill = alloca i64, align 8
  %main.dbg.spill = alloca ptr, align 8
  %_8 = alloca ptr, align 8
  %_5 = alloca i64, align 8
  store ptr %main, ptr %main.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %main.dbg.spill, metadata !78, metadata !DIExpression()), !dbg !84
  store i64 %argc, ptr %argc.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argc.dbg.spill, metadata !79, metadata !DIExpression()), !dbg !85
  store ptr %argv, ptr %argv.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %argv.dbg.spill, metadata !80, metadata !DIExpression()), !dbg !86
  store i8 %sigpipe, ptr %sigpipe.dbg.spill, align 1
  call void @llvm.dbg.declare(metadata ptr %sigpipe.dbg.spill, metadata !81, metadata !DIExpression()), !dbg !87
  store ptr %main, ptr %_8, align 8, !dbg !88
  %0 = call i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1 %_8, ptr align 8 @vtable.0, i64 %argc, ptr %argv, i8 %sigpipe), !dbg !89
  store i64 %0, ptr %_5, align 8, !dbg !89
  %v = load i64, ptr %_5, align 8, !dbg !90, !noundef !23
  store i64 %v, ptr %v.dbg.spill, align 8, !dbg !90
  call void @llvm.dbg.declare(metadata ptr %v.dbg.spill, metadata !82, metadata !DIExpression()), !dbg !91
  ret i64 %v, !dbg !92
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E"(ptr align 8 %_1) unnamed_addr #2 !dbg !93 {
start:
  %self.ref0.dbg.spill = alloca ptr, align 8
  %self.dbg.spill = alloca i8, align 1
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !99, metadata !DIExpression(DW_OP_deref)), !dbg !100
  %_4 = load ptr, ptr %_1, align 8, !dbg !101, !nonnull !23, !noundef !23
  call void @_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2759fa14846f46abE(ptr %_4), !dbg !102
  %self = call i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9a02b11b8023857cE"(), !dbg !102
  store i8 %self, ptr %self.dbg.spill, align 1, !dbg !102
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !103, metadata !DIExpression()), !dbg !121
  store ptr %self.dbg.spill, ptr %self.ref0.dbg.spill, align 8, !dbg !102
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !123, metadata !DIExpression()), !dbg !132
  %_0 = zext i8 %self to i32, !dbg !134
  ret i32 %_0, !dbg !135
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hef7c827863967663E"(ptr %_1) unnamed_addr #2 !dbg !136 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !145, metadata !DIExpression()), !dbg !150
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !146, metadata !DIExpression()), !dbg !150
  %0 = load ptr, ptr %_1, align 8, !dbg !150, !nonnull !23, !noundef !23
  %_0 = call i32 @_ZN4core3ops8function6FnOnce9call_once17hb0e169b5225139b5E(ptr %0), !dbg !150
  ret i32 %_0, !dbg !150
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @_ZN4core3ops8function6FnOnce9call_once17h023bebb2bb584f42E(ptr %_1) unnamed_addr #2 !dbg !151 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  %_2 = alloca {}, align 1
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !153, metadata !DIExpression()), !dbg !157
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !154, metadata !DIExpression()), !dbg !157
  call void %_1(), !dbg !157
  ret void, !dbg !157
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i32 @_ZN4core3ops8function6FnOnce9call_once17hb0e169b5225139b5E(ptr %0) unnamed_addr #2 personality ptr @rust_eh_personality !dbg !158 {
start:
  %1 = alloca { ptr, i32 }, align 8
  %_2 = alloca {}, align 1
  %_1 = alloca ptr, align 8
  store ptr %0, ptr %_1, align 8
  call void @llvm.dbg.declare(metadata ptr %_1, metadata !162, metadata !DIExpression()), !dbg !164
  call void @llvm.dbg.declare(metadata ptr %_2, metadata !163, metadata !DIExpression()), !dbg !164
  %_0 = invoke i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E"(ptr align 8 %_1)
          to label %bb1 unwind label %cleanup, !dbg !164

bb3:                                              ; preds = %cleanup
  %2 = load ptr, ptr %1, align 8, !dbg !164, !noundef !23
  %3 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1, !dbg !164
  %4 = load i32, ptr %3, align 8, !dbg !164, !noundef !23
  %5 = insertvalue { ptr, i32 } poison, ptr %2, 0, !dbg !164
  %6 = insertvalue { ptr, i32 } %5, i32 %4, 1, !dbg !164
  resume { ptr, i32 } %6, !dbg !164

cleanup:                                          ; preds = %start
  %7 = landingpad { ptr, i32 }
          cleanup
  %8 = extractvalue { ptr, i32 } %7, 0
  %9 = extractvalue { ptr, i32 } %7, 1
  %10 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 0
  store ptr %8, ptr %10, align 8
  %11 = getelementptr inbounds { ptr, i32 }, ptr %1, i32 0, i32 1
  store i32 %9, ptr %11, align 8
  br label %bb3

bb1:                                              ; preds = %start
  ret i32 %_0, !dbg !164
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2c8af3d703a9d4c3E"(ptr align 8 %_1) unnamed_addr #2 !dbg !165 {
start:
  %_1.dbg.spill = alloca ptr, align 8
  store ptr %_1, ptr %_1.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !171, metadata !DIExpression()), !dbg !174
  ret void, !dbg !174
}

; Function Attrs: inlinehint nonlazybind uwtable
define internal i8 @"_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9a02b11b8023857cE"() unnamed_addr #2 !dbg !175 {
start:
  %_1.dbg.spill = alloca {}, align 1
  %self.dbg.spill = alloca {}, align 1
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !180, metadata !DIExpression()), !dbg !182
  call void @llvm.dbg.declare(metadata ptr %_1.dbg.spill, metadata !181, metadata !DIExpression()), !dbg !182
  ret i8 0, !dbg !183
}

; Function Attrs: nonlazybind uwtable
define internal void @_ZN34b40_realloc_null_dynamic_size_leak4main17h1d75afa293aa49aaE() unnamed_addr #1 !dbg !184 {
start:
  %_2.i = alloca %"core::ptr::metadata::PtrComponents<core::ffi::c_void>", align 8
  %_1.i = alloca %"core::ptr::metadata::PtrRepr<core::ffi::c_void>", align 8
  %data_address.dbg.spill.i = alloca ptr, align 8
  %addr.dbg.spill.i = alloca i64, align 8
  %_q.dbg.spill = alloca ptr, align 8, !dbg !195
  %p.dbg.spill = alloca ptr, align 8, !dbg !195
  %n.dbg.spill = alloca i64, align 8, !dbg !195
  %_2 = call i32 @_ZN3std7process2id17h9576468084bbf6e5E(), !dbg !195
  %n = zext i32 %_2 to i64, !dbg !195
  store i64 %n, ptr %n.dbg.spill, align 8, !dbg !195
  call void @llvm.dbg.declare(metadata ptr %n.dbg.spill, metadata !188, metadata !DIExpression()), !dbg !196
  store i64 0, ptr %addr.dbg.spill.i, align 8, !dbg !197
  call void @llvm.dbg.declare(metadata ptr %addr.dbg.spill.i, metadata !203, metadata !DIExpression()), !dbg !197
  store ptr null, ptr %data_address.dbg.spill.i, align 8, !dbg !211
  call void @llvm.dbg.declare(metadata ptr %data_address.dbg.spill.i, metadata !218, metadata !DIExpression()), !dbg !211
  call void @llvm.dbg.declare(metadata ptr undef, metadata !219, metadata !DIExpression()), !dbg !221
  store ptr null, ptr %_2.i, align 8, !dbg !222
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %_1.i, ptr align 8 %_2.i, i64 8, i1 false), !dbg !223
  %_0.i = load ptr, ptr %_1.i, align 8, !dbg !223, !noundef !23
  store ptr %_0.i, ptr %p.dbg.spill, align 8, !dbg !224
  call void @llvm.dbg.declare(metadata ptr %p.dbg.spill, metadata !190, metadata !DIExpression()), !dbg !225
  %_q = call ptr @realloc(ptr %_0.i, i64 %n), !dbg !226
  store ptr %_q, ptr %_q.dbg.spill, align 8, !dbg !226
  call void @llvm.dbg.declare(metadata ptr %_q.dbg.spill, metadata !193, metadata !DIExpression()), !dbg !227
  ret void, !dbg !228
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #3

; Function Attrs: nonlazybind uwtable
declare i64 @_ZN3std2rt19lang_start_internal17h7a7eedd630d50e0eE(ptr align 1, ptr align 8, i64, ptr, i8) unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #4

; Function Attrs: nonlazybind uwtable
declare i32 @_ZN3std7process2id17h9576468084bbf6e5E() unnamed_addr #1

; Function Attrs: nonlazybind uwtable
declare ptr @realloc(ptr, i64) unnamed_addr #1

; Function Attrs: nonlazybind
define i32 @main(i32 %0, ptr %1) unnamed_addr #5 {
top:
  %2 = load volatile i8, ptr @__rustc_debug_gdb_scripts_section__, align 1
  %3 = sext i32 %0 to i64
  %4 = call i64 @_ZN3std2rt10lang_start17he35b3d780f0c9579E(ptr @_ZN34b40_realloc_null_dynamic_size_leak4main17h1d75afa293aa49aaE, i64 %3, ptr %1, i8 0)
  %5 = trunc i64 %4 to i32
  ret i32 %5
}

attributes #0 = { noinline nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #2 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nonlazybind "target-cpu"="x86-64" }

!llvm.module.flags = !{!24, !25, !26, !27, !28}
!llvm.ident = !{!29}
!llvm.dbg.cu = !{!30}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable}", scope: null, file: !2, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "<unknown>", directory: "")
!3 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "<std::rt::lang_start::{closure_env#0}<()> as core::ops::function::Fn<()>>::{vtable_type}", file: !2, size: 384, align: 64, flags: DIFlagArtificial, elements: !4, vtableHolder: !14, templateParams: !23, identifier: "6c3fc9a3bc1e087568981c0d1c1a3bc")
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
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "{closure_env#0}<()>", scope: !15, file: !2, size: 64, align: 64, elements: !18, templateParams: !23, identifier: "aa3e705552701cd1abb89269aa077c08")
!15 = !DINamespace(name: "lang_start", scope: !16)
!16 = !DINamespace(name: "rt", scope: !17)
!17 = !DINamespace(name: "std", scope: null)
!18 = !{!19}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "main", scope: !14, file: !2, baseType: !20, size: 64, align: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "fn()", baseType: !21, size: 64, align: 64, dwarfAddressSpace: 0)
!21 = !DISubroutineType(types: !22)
!22 = !{null}
!23 = !{}
!24 = !{i32 8, !"PIC Level", i32 2}
!25 = !{i32 7, !"PIE Level", i32 2}
!26 = !{i32 2, !"RtLibUseGOT", i32 1}
!27 = !{i32 2, !"Dwarf Version", i32 4}
!28 = !{i32 2, !"Debug Info Version", i32 3}
!29 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!30 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !31, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !32, globals: !40, splitDebugInlining: false)
!31 = !DIFile(filename: "src/main.rs/@/40pyk877o67atxir", directory: "/tmp/project")
!32 = !{!33}
!33 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "c_void", scope: !34, file: !2, baseType: !36, size: 8, align: 8, flags: DIFlagEnumClass, elements: !37)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "core", scope: null)
!36 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!37 = !{!38, !39}
!38 = !DIEnumerator(name: "__variant1", value: 0, isUnsigned: true)
!39 = !DIEnumerator(name: "__variant2", value: 1, isUnsigned: true)
!40 = !{!0}
!41 = distinct !DISubprogram(name: "__rust_begin_short_backtrace<fn(), ()>", linkageName: "_ZN3std10sys_common9backtrace28__rust_begin_short_backtrace17h2759fa14846f46abE", scope: !43, file: !42, line: 131, type: !45, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !51, retainedNodes: !47)
!42 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys_common/backtrace.rs", directory: "", checksumkind: CSK_MD5, checksum: "0553836ccb1e2c5bcd0b50f9a33399f2")
!43 = !DINamespace(name: "backtrace", scope: !44)
!44 = !DINamespace(name: "sys_common", scope: !17)
!45 = !DISubroutineType(types: !46)
!46 = !{null, !20}
!47 = !{!48, !49}
!48 = !DILocalVariable(name: "f", arg: 1, scope: !41, file: !42, line: 131, type: !20)
!49 = !DILocalVariable(name: "result", scope: !50, file: !42, line: 135, type: !7, align: 1)
!50 = distinct !DILexicalBlock(scope: !41, file: !42, line: 135, column: 5)
!51 = !{!52, !53}
!52 = !DITemplateTypeParameter(name: "F", type: !20)
!53 = !DITemplateTypeParameter(name: "T", type: !7)
!54 = !DILocalVariable(name: "dummy", scope: !55, file: !56, line: 292, type: !7, align: 1)
!55 = distinct !DISubprogram(name: "black_box<()>", linkageName: "_ZN4core4hint9black_box17he7c1f38ade84d720E", scope: !57, file: !56, line: 292, type: !58, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !60)
!56 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!57 = !DINamespace(name: "hint", scope: !35)
!58 = !DISubroutineType(types: !59)
!59 = !{null, !7}
!60 = !{!54}
!61 = !{!53}
!62 = !DILocation(line: 292, column: 27, scope: !55, inlinedAt: !63)
!63 = !DILocation(line: 138, column: 5, scope: !50)
!64 = !DILocation(line: 131, column: 43, scope: !41)
!65 = !DILocation(line: 135, column: 9, scope: !50)
!66 = !DILocation(line: 135, column: 18, scope: !41)
!67 = !DILocation(line: 293, column: 5, scope: !55, inlinedAt: !63)
!68 = !{i32 1346001}
!69 = !DILocation(line: 141, column: 2, scope: !41)
!70 = distinct !DISubprogram(name: "lang_start<()>", linkageName: "_ZN3std2rt10lang_start17he35b3d780f0c9579E", scope: !16, file: !71, line: 159, type: !72, scopeLine: 159, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !77)
!71 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/rt.rs", directory: "", checksumkind: CSK_MD5, checksum: "cc84fb732e98226bd431c2a38372d049")
!72 = !DISubroutineType(types: !73)
!73 = !{!74, !20, !74, !75, !36}
!74 = !DIBasicType(name: "isize", size: 64, encoding: DW_ATE_signed)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const *const u8", baseType: !76, size: 64, align: 64, dwarfAddressSpace: 0)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !36, size: 64, align: 64, dwarfAddressSpace: 0)
!77 = !{!78, !79, !80, !81, !82}
!78 = !DILocalVariable(name: "main", arg: 1, scope: !70, file: !71, line: 160, type: !20)
!79 = !DILocalVariable(name: "argc", arg: 2, scope: !70, file: !71, line: 161, type: !74)
!80 = !DILocalVariable(name: "argv", arg: 3, scope: !70, file: !71, line: 162, type: !75)
!81 = !DILocalVariable(name: "sigpipe", arg: 4, scope: !70, file: !71, line: 163, type: !36)
!82 = !DILocalVariable(name: "v", scope: !83, file: !71, line: 165, type: !74, align: 8)
!83 = distinct !DILexicalBlock(scope: !70, file: !71, line: 165, column: 5)
!84 = !DILocation(line: 160, column: 5, scope: !70)
!85 = !DILocation(line: 161, column: 5, scope: !70)
!86 = !DILocation(line: 162, column: 5, scope: !70)
!87 = !DILocation(line: 163, column: 5, scope: !70)
!88 = !DILocation(line: 166, column: 10, scope: !70)
!89 = !DILocation(line: 165, column: 17, scope: !70)
!90 = !DILocation(line: 165, column: 12, scope: !70)
!91 = !DILocation(line: 165, column: 12, scope: !83)
!92 = !DILocation(line: 172, column: 2, scope: !70)
!93 = distinct !DISubprogram(name: "{closure#0}<()>", linkageName: "_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hb1f59c7c7a45f2d6E", scope: !15, file: !71, line: 166, type: !94, scopeLine: 166, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !98)
!94 = !DISubroutineType(types: !95)
!95 = !{!96, !97}
!96 = !DIBasicType(name: "i32", size: 32, encoding: DW_ATE_signed)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!98 = !{!99}
!99 = !DILocalVariable(name: "main", scope: !93, file: !71, line: 160, type: !20, align: 8)
!100 = !DILocation(line: 160, column: 5, scope: !93)
!101 = !DILocation(line: 166, column: 77, scope: !93)
!102 = !DILocation(line: 166, column: 18, scope: !93)
!103 = !DILocalVariable(name: "self", arg: 1, scope: !104, file: !105, line: 1888, type: !106)
!104 = distinct !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hdd57a2fe9f8c11afE", scope: !106, file: !105, line: 1888, type: !117, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !119, retainedNodes: !120)
!105 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/process.rs", directory: "", checksumkind: CSK_MD5, checksum: "a3ab41e1c7072c6722e8fac9d4b59562")
!106 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !107, file: !2, size: 8, align: 8, elements: !108, templateParams: !23, identifier: "8536e64df2e8277ae58e7b5ed6b0a094")
!107 = !DINamespace(name: "process", scope: !17)
!108 = !{!109}
!109 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !106, file: !2, baseType: !110, size: 8, align: 8)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "ExitCode", scope: !111, file: !2, size: 8, align: 8, elements: !115, templateParams: !23, identifier: "66c6440b7a4854b9e0d43b251526d08f")
!111 = !DINamespace(name: "process_common", scope: !112)
!112 = !DINamespace(name: "process", scope: !113)
!113 = !DINamespace(name: "unix", scope: !114)
!114 = !DINamespace(name: "sys", scope: !17)
!115 = !{!116}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !110, file: !2, baseType: !36, size: 8, align: 8)
!117 = !DISubroutineType(types: !118)
!118 = !{!96, !106}
!119 = !DISubprogram(name: "to_i32", linkageName: "_ZN3std7process8ExitCode6to_i3217hdd57a2fe9f8c11afE", scope: !106, file: !105, line: 1888, type: !117, scopeLine: 1888, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!120 = !{!103}
!121 = !DILocation(line: 1888, column: 19, scope: !104, inlinedAt: !122)
!122 = !DILocation(line: 166, column: 92, scope: !93)
!123 = !DILocalVariable(name: "self", scope: !124, file: !125, line: 593, type: !131, align: 8)
!124 = distinct !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hfac18b7ed73610abE", scope: !110, file: !125, line: 593, type: !126, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, declaration: !129, retainedNodes: !130)
!125 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/std/src/sys/unix/process/process_common.rs", directory: "", checksumkind: CSK_MD5, checksum: "dc99ea2d03ef7296b61bb7763bd7a561")
!126 = !DISubroutineType(types: !127)
!127 = !{!96, !128}
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "&std::sys::unix::process::process_common::ExitCode", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!129 = !DISubprogram(name: "as_i32", linkageName: "_ZN3std3sys4unix7process14process_common8ExitCode6as_i3217hfac18b7ed73610abE", scope: !110, file: !125, line: 593, type: !126, scopeLine: 593, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!130 = !{!123}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::sys::unix::process::process_common::ExitCode", baseType: !110, size: 64, align: 64, dwarfAddressSpace: 0)
!132 = !DILocation(line: 593, column: 19, scope: !124, inlinedAt: !133)
!133 = !DILocation(line: 1889, column: 16, scope: !104, inlinedAt: !122)
!134 = !DILocation(line: 594, column: 9, scope: !124, inlinedAt: !133)
!135 = !DILocation(line: 166, column: 100, scope: !93)
!136 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hef7c827863967663E", scope: !138, file: !137, line: 250, type: !141, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !147, retainedNodes: !144)
!137 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ops/function.rs", directory: "", checksumkind: CSK_MD5, checksum: "cfb73adf0f4bb6df3856d6eaf613e707")
!138 = !DINamespace(name: "FnOnce", scope: !139)
!139 = !DINamespace(name: "function", scope: !140)
!140 = !DINamespace(name: "ops", scope: !35)
!141 = !DISubroutineType(types: !142)
!142 = !{!96, !143}
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut std::rt::lang_start::{closure_env#0}<()>", baseType: !14, size: 64, align: 64, dwarfAddressSpace: 0)
!144 = !{!145, !146}
!145 = !DILocalVariable(arg: 1, scope: !136, file: !137, line: 250, type: !143)
!146 = !DILocalVariable(arg: 2, scope: !136, file: !137, line: 250, type: !7)
!147 = !{!148, !149}
!148 = !DITemplateTypeParameter(name: "Self", type: !14)
!149 = !DITemplateTypeParameter(name: "Args", type: !7)
!150 = !DILocation(line: 250, column: 5, scope: !136)
!151 = distinct !DISubprogram(name: "call_once<fn(), ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17h023bebb2bb584f42E", scope: !138, file: !137, line: 250, type: !45, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !155, retainedNodes: !152)
!152 = !{!153, !154}
!153 = !DILocalVariable(arg: 1, scope: !151, file: !137, line: 250, type: !20)
!154 = !DILocalVariable(arg: 2, scope: !151, file: !137, line: 250, type: !7)
!155 = !{!156, !149}
!156 = !DITemplateTypeParameter(name: "Self", type: !20)
!157 = !DILocation(line: 250, column: 5, scope: !151)
!158 = distinct !DISubprogram(name: "call_once<std::rt::lang_start::{closure_env#0}<()>, ()>", linkageName: "_ZN4core3ops8function6FnOnce9call_once17hb0e169b5225139b5E", scope: !138, file: !137, line: 250, type: !159, scopeLine: 250, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !147, retainedNodes: !161)
!159 = !DISubroutineType(types: !160)
!160 = !{!96, !14}
!161 = !{!162, !163}
!162 = !DILocalVariable(arg: 1, scope: !158, file: !137, line: 250, type: !14)
!163 = !DILocalVariable(arg: 2, scope: !158, file: !137, line: 250, type: !7)
!164 = !DILocation(line: 250, column: 5, scope: !158)
!165 = distinct !DISubprogram(name: "drop_in_place<std::rt::lang_start::{closure_env#0}<()>>", linkageName: "_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h2c8af3d703a9d4c3E", scope: !167, file: !166, line: 497, type: !168, scopeLine: 497, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !172, retainedNodes: !170)
!166 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "dfdd5a2e45dc68ca91fd8b633881a6d6")
!167 = !DINamespace(name: "ptr", scope: !35)
!168 = !DISubroutineType(types: !169)
!169 = !{null, !143}
!170 = !{!171}
!171 = !DILocalVariable(arg: 1, scope: !165, file: !166, line: 497, type: !143)
!172 = !{!173}
!173 = !DITemplateTypeParameter(name: "T", type: !14)
!174 = !DILocation(line: 497, column: 1, scope: !165)
!175 = distinct !DISubprogram(name: "report", linkageName: "_ZN54_$LT$$LP$$RP$$u20$as$u20$std..process..Termination$GT$6report17h9a02b11b8023857cE", scope: !176, file: !105, line: 2252, type: !177, scopeLine: 2252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !23, retainedNodes: !179)
!176 = !DINamespace(name: "{impl#53}", scope: !107)
!177 = !DISubroutineType(types: !178)
!178 = !{!106, !7}
!179 = !{!180, !181}
!180 = !DILocalVariable(name: "self", scope: !175, file: !105, line: 2252, type: !7, align: 1)
!181 = !DILocalVariable(arg: 1, scope: !175, file: !105, line: 2252, type: !7)
!182 = !DILocation(line: 2252, column: 15, scope: !175)
!183 = !DILocation(line: 2254, column: 6, scope: !175)
!184 = distinct !DISubprogram(name: "main", linkageName: "_ZN34b40_realloc_null_dynamic_size_leak4main17h1d75afa293aa49aaE", scope: !186, file: !185, line: 8, type: !21, scopeLine: 8, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !30, templateParams: !23, retainedNodes: !187)
!185 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "e292b3a2798cd536b92664c5cad89ec7")
!186 = !DINamespace(name: "b40_realloc_null_dynamic_size_leak", scope: null)
!187 = !{!188, !190, !193}
!188 = !DILocalVariable(name: "n", scope: !189, file: !185, line: 12, type: !9, align: 8)
!189 = distinct !DILexicalBlock(scope: !184, file: !185, line: 12, column: 5)
!190 = !DILocalVariable(name: "p", scope: !191, file: !185, line: 14, type: !192, align: 8)
!191 = distinct !DILexicalBlock(scope: !189, file: !185, line: 14, column: 9)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut core::ffi::c_void", baseType: !33, size: 64, align: 64, dwarfAddressSpace: 0)
!193 = !DILocalVariable(name: "_q", scope: !194, file: !185, line: 15, type: !192, align: 8)
!194 = distinct !DILexicalBlock(scope: !191, file: !185, line: 15, column: 9)
!195 = !DILocation(line: 12, column: 13, scope: !184)
!196 = !DILocation(line: 12, column: 9, scope: !189)
!197 = !DILocation(line: 600, column: 29, scope: !198, inlinedAt: !204)
!198 = distinct !DISubprogram(name: "invalid_mut<()>", linkageName: "_ZN4core3ptr11invalid_mut17hcccdf5a28ab108dcE", scope: !167, file: !166, line: 600, type: !199, scopeLine: 600, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !61, retainedNodes: !202)
!199 = !DISubroutineType(types: !200)
!200 = !{!201, !9}
!201 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut ()", baseType: !7, size: 64, align: 64, dwarfAddressSpace: 0)
!202 = !{!203}
!203 = !DILocalVariable(name: "addr", scope: !198, file: !166, line: 600, type: !9, align: 8)
!204 = distinct !DILocation(line: 544, column: 24, scope: !205, inlinedAt: !210)
!205 = distinct !DISubprogram(name: "null_mut<core::ffi::c_void>", linkageName: "_ZN4core3ptr8null_mut17hc433d33504f2d732E", scope: !167, file: !166, line: 543, type: !206, scopeLine: 543, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !208, retainedNodes: !23)
!206 = !DISubroutineType(types: !207)
!207 = !{!192}
!208 = !{!209}
!209 = !DITemplateTypeParameter(name: "T", type: !33)
!210 = distinct !DILocation(line: 14, column: 30, scope: !189)
!211 = !DILocation(line: 129, column: 5, scope: !212, inlinedAt: !220)
!212 = distinct !DISubprogram(name: "from_raw_parts_mut<core::ffi::c_void>", linkageName: "_ZN4core3ptr8metadata18from_raw_parts_mut17h5849b75bde3e7a54E", scope: !214, file: !213, line: 128, type: !215, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !30, templateParams: !208, retainedNodes: !217)
!213 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ptr/metadata.rs", directory: "", checksumkind: CSK_MD5, checksum: "02a0aa93591cf45ea40bc18b5bf8fc0d")
!214 = !DINamespace(name: "metadata", scope: !167)
!215 = !DISubroutineType(types: !216)
!216 = !{!192, !201, !7}
!217 = !{!218, !219}
!218 = !DILocalVariable(name: "data_address", scope: !212, file: !213, line: 129, type: !201, align: 8)
!219 = !DILocalVariable(name: "metadata", scope: !212, file: !213, line: 130, type: !7, align: 1)
!220 = distinct !DILocation(line: 544, column: 5, scope: !205, inlinedAt: !210)
!221 = !DILocation(line: 130, column: 5, scope: !212, inlinedAt: !220)
!222 = !DILocation(line: 135, column: 36, scope: !212, inlinedAt: !220)
!223 = !DILocation(line: 135, column: 14, scope: !212, inlinedAt: !220)
!224 = !DILocation(line: 14, column: 30, scope: !189)
!225 = !DILocation(line: 14, column: 13, scope: !191)
!226 = !DILocation(line: 15, column: 18, scope: !191)
!227 = !DILocation(line: 15, column: 13, scope: !194)
!228 = !DILocation(line: 17, column: 2, scope: !184)
