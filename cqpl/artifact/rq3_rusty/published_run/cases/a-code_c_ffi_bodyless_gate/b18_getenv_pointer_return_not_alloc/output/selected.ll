; ModuleID = 'rusty-main-module'
source_filename = "rusty-main-module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>" = type { ptr, [3 x i64] }

@vtable.0 = private constant <{ ptr, [16 x i8], ptr, ptr, ptr }> <{ ptr @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h30fdc6659be5e2a3E", [16 x i8] c"\08\00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb0a2862f0e974be9E", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE", ptr @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE" }>, align 8, !dbg !0
@alloc_00ae4b301f7fab8ac9617c03fcbd7274 = private unnamed_addr constant <{ [43 x i8] }> <{ [43 x i8] c"called `Result::unwrap()` on an `Err` value" }>, align 1
@vtable.1 = private constant <{ ptr, [16 x i8], ptr }> <{ ptr @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h682863e19f693c2cE", [16 x i8] c" \00\00\00\00\00\00\00\08\00\00\00\00\00\00\00", ptr @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E" }>, align 8, !dbg !24
@alloc_0961b107d08cfdc5d889c0427a765b76 = private unnamed_addr constant <{ [4 x i8] }> <{ [4 x i8] c"PATH" }>, align 1
@alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d = private unnamed_addr constant <{ [11 x i8] }> <{ [11 x i8] c"src/main.rs" }>, align 1
@alloc_034f75c6803526516e493aa7489acbda = private unnamed_addr constant <{ ptr, [16 x i8] }> <{ ptr @alloc_3ba7eeeabd3d9c4a56f56d0cfe62277d, [16 x i8] c"\0B\00\00\00\00\00\00\00\0A\00\00\00%\00\00\00" }>, align 8
@__rustc_debug_gdb_scripts_section__ = linkonce_odr unnamed_addr constant [34 x i8] c"\01gdb_load_rust_pretty_printers.py\00", section ".debug_gdb_scripts", align 1

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr85drop_in_place$LT$std..rt..lang_start$LT$$LP$$RP$$GT$..$u7b$$u7b$closure$u7d$$u7d$$GT$17h30fdc6659be5e2a3E"(ptr align 8) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hb0a2862f0e974be9E"(ptr) unnamed_addr #0

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local i32 @"_ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h9a791765c35d705bE"(ptr align 8) unnamed_addr #0

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nonlazybind uwtable
declare i32 @rust_eh_personality(i32, i32, i64, ptr, ptr) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr48drop_in_place$LT$alloc..ffi..c_str..NulError$GT$17h682863e19f693c2cE"(ptr align 8) unnamed_addr #2

; Function Attrs: nonlazybind uwtable
declare zeroext i1 @"_ZN64_$LT$alloc..ffi..c_str..NulError$u20$as$u20$core..fmt..Debug$GT$3fmt17hfa3fe58b0da03993E"(ptr align 8, ptr align 8) unnamed_addr #2

; Function Attrs: cold noinline noreturn nounwind nonlazybind uwtable
declare void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() unnamed_addr #3

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E(ptr align 1 %self.0, i64 %self.1) unnamed_addr #0 !dbg !149 {
start:
  %self.ref0.dbg.spill = alloca { ptr, i64 }, align 8
  %self.dbg.spill = alloca { ptr, i64 }, align 8
  %0 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  store ptr %self.0, ptr %0, align 8
  %1 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  store i64 %self.1, ptr %1, align 8
  call void @llvm.dbg.declare(metadata ptr %self.dbg.spill, metadata !167, metadata !DIExpression()), !dbg !168
  %2 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 0
  %3 = load ptr, ptr %2, align 8, !nonnull !23, !align !169, !noundef !23
  %4 = getelementptr inbounds { ptr, i64 }, ptr %self.dbg.spill, i32 0, i32 1
  %5 = load i64, ptr %4, align 8, !noundef !23
  store ptr %3, ptr %self.ref0.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %self.ref0.dbg.spill, metadata !170, metadata !DIExpression()), !dbg !189
  ret ptr %self.0, !dbg !191
}

; Function Attrs: nonlazybind uwtable
declare dso_local void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E"(ptr align 8) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
define internal ptr @_ZN4core4hint9black_box17h7ec2ae62ab1f6fccE(ptr %dummy) unnamed_addr #0 !dbg !192 {
start:
  %0 = alloca ptr, align 8
  %dummy.dbg.spill = alloca ptr, align 8
  store ptr %dummy, ptr %dummy.dbg.spill, align 8
  call void @llvm.dbg.declare(metadata ptr %dummy.dbg.spill, metadata !199, metadata !DIExpression()), !dbg !202
  store ptr %dummy, ptr %0, align 8, !dbg !203
  call void asm sideeffect "", "r,~{memory}"(ptr %0), !dbg !203, !srcloc !204
  %_0 = load ptr, ptr %0, align 8, !dbg !203, !noundef !23
  ret ptr %_0, !dbg !205
}

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h1532fce67359e7e6E"(ptr align 8, ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
declare dso_local void @_ZN5alloc3ffi5c_str7CString3new17hc4f1be777991c2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8, ptr align 1, i64) unnamed_addr #2

; Function Attrs: inlinehint nonlazybind uwtable
declare dso_local { ptr, i64 } @"_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17h4d4cbdd8a89f12bcE"(ptr align 8) unnamed_addr #0

; Function Attrs: nonlazybind uwtable
define internal void @_ZN35b18_getenv_pointer_return_not_alloc4main17h94a0a0a440d1b7f6E() unnamed_addr #2 personality ptr @rust_eh_personality !dbg !206 {
start:
  %0 = alloca { ptr, i32 }, align 8
  %_2 = alloca %"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>", align 8
  %name = alloca { ptr, i64 }, align 8
  call void @llvm.dbg.declare(metadata ptr %name, metadata !210, metadata !DIExpression()), !dbg !220
  call void @_ZN5alloc3ffi5c_str7CString3new17hc4f1be777991c2a3E(ptr sret(%"core::result::Result<alloc::ffi::c_str::CString, alloc::ffi::c_str::NulError>") align 8 %_2, ptr align 1 @alloc_0961b107d08cfdc5d889c0427a765b76, i64 4), !dbg !221
  %1 = call { ptr, i64 } @"_ZN4core6result19Result$LT$T$C$E$GT$6unwrap17h1532fce67359e7e6E"(ptr align 8 %_2, ptr align 8 @alloc_034f75c6803526516e493aa7489acbda), !dbg !221
  store { ptr, i64 } %1, ptr %name, align 8, !dbg !221
  %2 = invoke { ptr, i64 } @"_ZN70_$LT$alloc..ffi..c_str..CString$u20$as$u20$core..ops..deref..Deref$GT$5deref17h4d4cbdd8a89f12bcE"(ptr align 8 %name)
          to label %bb3 unwind label %cleanup, !dbg !222

bb8:                                              ; preds = %cleanup
  invoke void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E"(ptr align 8 %name) #4
          to label %bb9 unwind label %terminate, !dbg !223

cleanup:                                          ; preds = %bb5, %bb4, %bb3, %start
  %3 = landingpad { ptr, i32 }
          cleanup
  %4 = extractvalue { ptr, i32 } %3, 0
  %5 = extractvalue { ptr, i32 } %3, 1
  %6 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 0
  store ptr %4, ptr %6, align 8
  %7 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1
  store i32 %5, ptr %7, align 8
  br label %bb8

bb3:                                              ; preds = %start
  %_7.0 = extractvalue { ptr, i64 } %2, 0, !dbg !222
  %_7.1 = extractvalue { ptr, i64 } %2, 1, !dbg !222
  %_5 = invoke ptr @_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E(ptr align 1 %_7.0, i64 %_7.1)
          to label %bb4 unwind label %cleanup, !dbg !222

bb4:                                              ; preds = %bb3
  %_4 = invoke ptr @getenv(ptr %_5)
          to label %bb5 unwind label %cleanup, !dbg !224

bb5:                                              ; preds = %bb4
  %_3 = invoke ptr @_ZN4core4hint9black_box17h7ec2ae62ab1f6fccE(ptr %_4)
          to label %bb6 unwind label %cleanup, !dbg !225

bb6:                                              ; preds = %bb5
  call void @"_ZN4core3ptr47drop_in_place$LT$alloc..ffi..c_str..CString$GT$17hc57fca5ed0d82878E"(ptr align 8 %name), !dbg !223
  ret void, !dbg !226

terminate:                                        ; preds = %bb8
  %8 = landingpad { ptr, i32 }
          filter [0 x ptr] zeroinitializer
  %9 = extractvalue { ptr, i32 } %8, 0
  %10 = extractvalue { ptr, i32 } %8, 1
  call void @_ZN4core9panicking19panic_cannot_unwind17hc2f8dc2410a7d868E() #5, !dbg !227
  unreachable, !dbg !227

bb9:                                              ; preds = %bb8
  %11 = load ptr, ptr %0, align 8, !dbg !227, !noundef !23
  %12 = getelementptr inbounds { ptr, i32 }, ptr %0, i32 0, i32 1, !dbg !227
  %13 = load i32, ptr %12, align 8, !dbg !227, !noundef !23
  %14 = insertvalue { ptr, i32 } poison, ptr %11, 0, !dbg !227
  %15 = insertvalue { ptr, i32 } %14, i32 %13, 1, !dbg !227
  resume { ptr, i32 } %15, !dbg !227
}

; Function Attrs: nonlazybind uwtable
declare ptr @getenv(ptr) unnamed_addr #2

attributes #0 = { inlinehint nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #3 = { cold noinline noreturn nounwind nonlazybind uwtable "probe-stack"="inline-asm" "target-cpu"="x86-64" }
attributes #4 = { noinline }
attributes #5 = { noinline noreturn nounwind }

!llvm.ident = !{!71}
!llvm.dbg.cu = !{!72}
!llvm.module.flags = !{!144, !145, !146, !147, !148}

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
!25 = distinct !DIGlobalVariable(name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable}", scope: null, file: !2, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_structure_type, name: "<alloc::ffi::c_str::NulError as core::fmt::Debug>::{vtable_type}", file: !2, size: 256, align: 64, flags: DIFlagArtificial, elements: !27, vtableHolder: !32, templateParams: !23, identifier: "37458e2992b891afdfdea30919bf570c")
!27 = !{!28, !29, !30, !31}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "drop_in_place", scope: !26, file: !2, baseType: !6, size: 64, align: 64)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !26, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "__method3", scope: !26, file: !2, baseType: !6, size: 64, align: 64, offset: 192)
!32 = !DICompositeType(tag: DW_TAG_structure_type, name: "NulError", scope: !33, file: !2, size: 256, align: 64, elements: !36, templateParams: !23, identifier: "57b79e9a6e948629e4b14dce24213cb6")
!33 = !DINamespace(name: "c_str", scope: !34)
!34 = !DINamespace(name: "ffi", scope: !35)
!35 = !DINamespace(name: "alloc", scope: null)
!36 = !{!37, !38}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "__0", scope: !32, file: !2, baseType: !9, size: 64, align: 64, offset: 192)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "__1", scope: !32, file: !2, baseType: !39, size: 192, align: 64)
!39 = !DICompositeType(tag: DW_TAG_structure_type, name: "Vec<u8, alloc::alloc::Global>", scope: !40, file: !2, size: 192, align: 64, elements: !41, templateParams: !68, identifier: "743f7d56f9ae89816a33cfc98125b0a9")
!40 = !DINamespace(name: "vec", scope: !35)
!41 = !{!42, !70}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !39, file: !2, baseType: !43, size: 128, align: 64)
!43 = !DICompositeType(tag: DW_TAG_structure_type, name: "RawVec<u8, alloc::alloc::Global>", scope: !44, file: !2, size: 128, align: 64, elements: !45, templateParams: !68, identifier: "73c7dfeda5d19728c7779f6cb49a45e5")
!44 = !DINamespace(name: "raw_vec", scope: !35)
!45 = !{!46, !64, !65}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "ptr", scope: !43, file: !2, baseType: !47, size: 64, align: 64)
!47 = !DICompositeType(tag: DW_TAG_structure_type, name: "Unique<u8>", scope: !48, file: !2, size: 64, align: 64, elements: !51, templateParams: !59, identifier: "9f4a21bc1f200edf4d7a824b1100c8dd")
!48 = !DINamespace(name: "unique", scope: !49)
!49 = !DINamespace(name: "ptr", scope: !50)
!50 = !DINamespace(name: "core", scope: null)
!51 = !{!52, !61}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !47, file: !2, baseType: !53, size: 64, align: 64)
!53 = !DICompositeType(tag: DW_TAG_structure_type, name: "NonNull<u8>", scope: !54, file: !2, size: 64, align: 64, elements: !55, templateParams: !59, identifier: "90e58bc23055dca9c3925004006e86")
!54 = !DINamespace(name: "non_null", scope: !49)
!55 = !{!56}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "pointer", scope: !53, file: !2, baseType: !57, size: 64, align: 64)
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const u8", baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!58 = !DIBasicType(name: "u8", size: 8, encoding: DW_ATE_unsigned)
!59 = !{!60}
!60 = !DITemplateTypeParameter(name: "T", type: !58)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "_marker", scope: !47, file: !2, baseType: !62, align: 8)
!62 = !DICompositeType(tag: DW_TAG_structure_type, name: "PhantomData<u8>", scope: !63, file: !2, align: 8, elements: !23, templateParams: !59, identifier: "74c925ef05305f202bb19a00dc87a715")
!63 = !DINamespace(name: "marker", scope: !50)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "cap", scope: !43, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "alloc", scope: !43, file: !2, baseType: !66, align: 8)
!66 = !DICompositeType(tag: DW_TAG_structure_type, name: "Global", scope: !67, file: !2, align: 8, elements: !23, identifier: "88df75db01bbb9c13c65e01a4721ecc")
!67 = !DINamespace(name: "alloc", scope: !35)
!68 = !{!60, !69}
!69 = !DITemplateTypeParameter(name: "A", type: !66)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "len", scope: !39, file: !2, baseType: !9, size: 64, align: 64, offset: 128)
!71 = !{!"rustc version 1.73.0-nightly (0d95f9132 2023-07-26)"}
!72 = distinct !DICompileUnit(language: DW_LANG_Rust, file: !73, producer: "clang LLVM (rustc version 1.73.0-nightly (0d95f9132 2023-07-26))", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !74, globals: !143, splitDebugInlining: false)
!73 = !DIFile(filename: "src/main.rs/@/5dzk2zr2vckmde1", directory: "/tmp/project")
!74 = !{!75}
!75 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "AlignmentEnum64", scope: !76, file: !2, baseType: !77, size: 64, align: 64, flags: DIFlagEnumClass, elements: !78)
!76 = !DINamespace(name: "alignment", scope: !49)
!77 = !DIBasicType(name: "u64", size: 64, encoding: DW_ATE_unsigned)
!78 = !{!79, !80, !81, !82, !83, !84, !85, !86, !87, !88, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !113, !114, !115, !116, !117, !118, !119, !120, !121, !122, !123, !124, !125, !126, !127, !128, !129, !130, !131, !132, !133, !134, !135, !136, !137, !138, !139, !140, !141, !142}
!79 = !DIEnumerator(name: "_Align1Shl0", value: 1, isUnsigned: true)
!80 = !DIEnumerator(name: "_Align1Shl1", value: 2, isUnsigned: true)
!81 = !DIEnumerator(name: "_Align1Shl2", value: 4, isUnsigned: true)
!82 = !DIEnumerator(name: "_Align1Shl3", value: 8, isUnsigned: true)
!83 = !DIEnumerator(name: "_Align1Shl4", value: 16, isUnsigned: true)
!84 = !DIEnumerator(name: "_Align1Shl5", value: 32, isUnsigned: true)
!85 = !DIEnumerator(name: "_Align1Shl6", value: 64, isUnsigned: true)
!86 = !DIEnumerator(name: "_Align1Shl7", value: 128, isUnsigned: true)
!87 = !DIEnumerator(name: "_Align1Shl8", value: 256, isUnsigned: true)
!88 = !DIEnumerator(name: "_Align1Shl9", value: 512, isUnsigned: true)
!89 = !DIEnumerator(name: "_Align1Shl10", value: 1024, isUnsigned: true)
!90 = !DIEnumerator(name: "_Align1Shl11", value: 2048, isUnsigned: true)
!91 = !DIEnumerator(name: "_Align1Shl12", value: 4096, isUnsigned: true)
!92 = !DIEnumerator(name: "_Align1Shl13", value: 8192, isUnsigned: true)
!93 = !DIEnumerator(name: "_Align1Shl14", value: 16384, isUnsigned: true)
!94 = !DIEnumerator(name: "_Align1Shl15", value: 32768, isUnsigned: true)
!95 = !DIEnumerator(name: "_Align1Shl16", value: 65536, isUnsigned: true)
!96 = !DIEnumerator(name: "_Align1Shl17", value: 131072, isUnsigned: true)
!97 = !DIEnumerator(name: "_Align1Shl18", value: 262144, isUnsigned: true)
!98 = !DIEnumerator(name: "_Align1Shl19", value: 524288, isUnsigned: true)
!99 = !DIEnumerator(name: "_Align1Shl20", value: 1048576, isUnsigned: true)
!100 = !DIEnumerator(name: "_Align1Shl21", value: 2097152, isUnsigned: true)
!101 = !DIEnumerator(name: "_Align1Shl22", value: 4194304, isUnsigned: true)
!102 = !DIEnumerator(name: "_Align1Shl23", value: 8388608, isUnsigned: true)
!103 = !DIEnumerator(name: "_Align1Shl24", value: 16777216, isUnsigned: true)
!104 = !DIEnumerator(name: "_Align1Shl25", value: 33554432, isUnsigned: true)
!105 = !DIEnumerator(name: "_Align1Shl26", value: 67108864, isUnsigned: true)
!106 = !DIEnumerator(name: "_Align1Shl27", value: 134217728, isUnsigned: true)
!107 = !DIEnumerator(name: "_Align1Shl28", value: 268435456, isUnsigned: true)
!108 = !DIEnumerator(name: "_Align1Shl29", value: 536870912, isUnsigned: true)
!109 = !DIEnumerator(name: "_Align1Shl30", value: 1073741824, isUnsigned: true)
!110 = !DIEnumerator(name: "_Align1Shl31", value: 2147483648, isUnsigned: true)
!111 = !DIEnumerator(name: "_Align1Shl32", value: 4294967296, isUnsigned: true)
!112 = !DIEnumerator(name: "_Align1Shl33", value: 8589934592, isUnsigned: true)
!113 = !DIEnumerator(name: "_Align1Shl34", value: 17179869184, isUnsigned: true)
!114 = !DIEnumerator(name: "_Align1Shl35", value: 34359738368, isUnsigned: true)
!115 = !DIEnumerator(name: "_Align1Shl36", value: 68719476736, isUnsigned: true)
!116 = !DIEnumerator(name: "_Align1Shl37", value: 137438953472, isUnsigned: true)
!117 = !DIEnumerator(name: "_Align1Shl38", value: 274877906944, isUnsigned: true)
!118 = !DIEnumerator(name: "_Align1Shl39", value: 549755813888, isUnsigned: true)
!119 = !DIEnumerator(name: "_Align1Shl40", value: 1099511627776, isUnsigned: true)
!120 = !DIEnumerator(name: "_Align1Shl41", value: 2199023255552, isUnsigned: true)
!121 = !DIEnumerator(name: "_Align1Shl42", value: 4398046511104, isUnsigned: true)
!122 = !DIEnumerator(name: "_Align1Shl43", value: 8796093022208, isUnsigned: true)
!123 = !DIEnumerator(name: "_Align1Shl44", value: 17592186044416, isUnsigned: true)
!124 = !DIEnumerator(name: "_Align1Shl45", value: 35184372088832, isUnsigned: true)
!125 = !DIEnumerator(name: "_Align1Shl46", value: 70368744177664, isUnsigned: true)
!126 = !DIEnumerator(name: "_Align1Shl47", value: 140737488355328, isUnsigned: true)
!127 = !DIEnumerator(name: "_Align1Shl48", value: 281474976710656, isUnsigned: true)
!128 = !DIEnumerator(name: "_Align1Shl49", value: 562949953421312, isUnsigned: true)
!129 = !DIEnumerator(name: "_Align1Shl50", value: 1125899906842624, isUnsigned: true)
!130 = !DIEnumerator(name: "_Align1Shl51", value: 2251799813685248, isUnsigned: true)
!131 = !DIEnumerator(name: "_Align1Shl52", value: 4503599627370496, isUnsigned: true)
!132 = !DIEnumerator(name: "_Align1Shl53", value: 9007199254740992, isUnsigned: true)
!133 = !DIEnumerator(name: "_Align1Shl54", value: 18014398509481984, isUnsigned: true)
!134 = !DIEnumerator(name: "_Align1Shl55", value: 36028797018963968, isUnsigned: true)
!135 = !DIEnumerator(name: "_Align1Shl56", value: 72057594037927936, isUnsigned: true)
!136 = !DIEnumerator(name: "_Align1Shl57", value: 144115188075855872, isUnsigned: true)
!137 = !DIEnumerator(name: "_Align1Shl58", value: 288230376151711744, isUnsigned: true)
!138 = !DIEnumerator(name: "_Align1Shl59", value: 576460752303423488, isUnsigned: true)
!139 = !DIEnumerator(name: "_Align1Shl60", value: 1152921504606846976, isUnsigned: true)
!140 = !DIEnumerator(name: "_Align1Shl61", value: 2305843009213693952, isUnsigned: true)
!141 = !DIEnumerator(name: "_Align1Shl62", value: 4611686018427387904, isUnsigned: true)
!142 = !DIEnumerator(name: "_Align1Shl63", value: 9223372036854775808, isUnsigned: true)
!143 = !{!0, !24}
!144 = !{i32 8, !"PIC Level", i32 2}
!145 = !{i32 7, !"PIE Level", i32 2}
!146 = !{i32 2, !"RtLibUseGOT", i32 1}
!147 = !{i32 2, !"Dwarf Version", i32 4}
!148 = !{i32 2, !"Debug Info Version", i32 3}
!149 = distinct !DISubprogram(name: "as_ptr", linkageName: "_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E", scope: !151, file: !150, line: 511, type: !157, scopeLine: 511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !72, templateParams: !23, declaration: !165, retainedNodes: !166)
!150 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/ffi/c_str.rs", directory: "", checksumkind: CSK_MD5, checksum: "26fc1edcac913aa54f3d2a6511959cca")
!151 = !DICompositeType(tag: DW_TAG_structure_type, name: "CStr", scope: !152, file: !2, align: 8, elements: !154, templateParams: !23, identifier: "33f12900fe7fc18d5015b3c09331f7f5")
!152 = !DINamespace(name: "c_str", scope: !153)
!153 = !DINamespace(name: "ffi", scope: !50)
!154 = !{!155}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !151, file: !2, baseType: !156, align: 8)
!156 = !DIBasicType(name: "i8", size: 8, encoding: DW_ATE_signed)
!157 = !DISubroutineType(types: !158)
!158 = !{!159, !160}
!159 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*const i8", baseType: !156, size: 64, align: 64, dwarfAddressSpace: 0)
!160 = !DICompositeType(tag: DW_TAG_structure_type, name: "&core::ffi::c_str::CStr", file: !2, size: 128, align: 64, elements: !161, templateParams: !23, identifier: "94d0a5aa888e6e816065f472a4bd9296")
!161 = !{!162, !164}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !160, file: !2, baseType: !163, size: 64, align: 64)
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !151, size: 64, align: 64, dwarfAddressSpace: 0)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !160, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!165 = !DISubprogram(name: "as_ptr", linkageName: "_ZN4core3ffi5c_str4CStr6as_ptr17hdf34f5b0d70248d8E", scope: !151, file: !150, line: 511, type: !157, scopeLine: 511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit, templateParams: !23)
!166 = !{!167}
!167 = !DILocalVariable(name: "self", arg: 1, scope: !149, file: !150, line: 511, type: !160)
!168 = !DILocation(line: 511, column: 25, scope: !149)
!169 = !{i64 1}
!170 = !DILocalVariable(name: "self", scope: !171, file: !172, line: 735, type: !185, align: 8)
!171 = distinct !DISubprogram(name: "as_ptr<i8>", linkageName: "_ZN4core5slice29_$LT$impl$u20$$u5b$T$u5d$$GT$6as_ptr17h018d59fe278c9fceE", scope: !173, file: !172, line: 735, type: !175, scopeLine: 735, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !72, templateParams: !183, retainedNodes: !182)
!172 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/slice/mod.rs", directory: "", checksumkind: CSK_MD5, checksum: "0e4d4565deba429279dd63f12c3964fc")
!173 = !DINamespace(name: "{impl#0}", scope: !174)
!174 = !DINamespace(name: "slice", scope: !50)
!175 = !DISubroutineType(types: !176)
!176 = !{!159, !177}
!177 = !DICompositeType(tag: DW_TAG_structure_type, name: "&[i8]", file: !2, size: 128, align: 64, elements: !178, templateParams: !23, identifier: "48c794eb092151cccbcb9e68b1ce60bf")
!178 = !{!179, !181}
!179 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !177, file: !2, baseType: !180, size: 64, align: 64)
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !156, size: 64, align: 64, dwarfAddressSpace: 0)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !177, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!182 = !{!170}
!183 = !{!184}
!184 = !DITemplateTypeParameter(name: "T", type: !156)
!185 = !DICompositeType(tag: DW_TAG_structure_type, name: "*mut [i8]", file: !2, size: 128, align: 64, elements: !186, templateParams: !23, identifier: "543a1a03d0e59fca807fc7e6ac3337da")
!186 = !{!187, !188}
!187 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !185, file: !2, baseType: !180, size: 64, align: 64)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !185, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!189 = !DILocation(line: 735, column: 25, scope: !171, inlinedAt: !190)
!190 = !DILocation(line: 512, column: 20, scope: !149)
!191 = !DILocation(line: 513, column: 6, scope: !149)
!192 = distinct !DISubprogram(name: "black_box<*mut i8>", linkageName: "_ZN4core4hint9black_box17h7ec2ae62ab1f6fccE", scope: !194, file: !193, line: 292, type: !195, scopeLine: 292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !72, templateParams: !200, retainedNodes: !198)
!193 = !DIFile(filename: "/rustc/0d95f9132909ae7c5f2456748d0ffd1c3ba4a8e8/library/core/src/hint.rs", directory: "", checksumkind: CSK_MD5, checksum: "abfb30215b829e2044a72c49db9551bc")
!194 = !DINamespace(name: "hint", scope: !50)
!195 = !DISubroutineType(types: !196)
!196 = !{!197, !197}
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, name: "*mut i8", baseType: !156, size: 64, align: 64, dwarfAddressSpace: 0)
!198 = !{!199}
!199 = !DILocalVariable(name: "dummy", arg: 1, scope: !192, file: !193, line: 292, type: !197)
!200 = !{!201}
!201 = !DITemplateTypeParameter(name: "T", type: !197)
!202 = !DILocation(line: 292, column: 27, scope: !192)
!203 = !DILocation(line: 293, column: 5, scope: !192)
!204 = !{i32 341802}
!205 = !DILocation(line: 294, column: 2, scope: !192)
!206 = distinct !DISubprogram(name: "main", linkageName: "_ZN35b18_getenv_pointer_return_not_alloc4main17h94a0a0a440d1b7f6E", scope: !208, file: !207, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagMainSubprogram, unit: !72, templateParams: !23, retainedNodes: !209)
!207 = !DIFile(filename: "src/main.rs", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "685efd2f9f5337d3ff418d319894c90c")
!208 = !DINamespace(name: "b18_getenv_pointer_return_not_alloc", scope: null)
!209 = !{!210}
!210 = !DILocalVariable(name: "name", scope: !211, file: !207, line: 10, type: !212, align: 8)
!211 = distinct !DILexicalBlock(scope: !206, file: !207, line: 10, column: 5)
!212 = !DICompositeType(tag: DW_TAG_structure_type, name: "CString", scope: !33, file: !2, size: 128, align: 64, elements: !213, templateParams: !23, identifier: "cdd80e7eb770fcff1808e197e04751a5")
!213 = !{!214}
!214 = !DIDerivedType(tag: DW_TAG_member, name: "inner", scope: !212, file: !2, baseType: !215, size: 128, align: 64)
!215 = !DICompositeType(tag: DW_TAG_structure_type, name: "alloc::boxed::Box<[u8], alloc::alloc::Global>", file: !2, size: 128, align: 64, elements: !216, templateParams: !23, identifier: "2ca82ea3b1346c39e151701fe478544c")
!216 = !{!217, !219}
!217 = !DIDerivedType(tag: DW_TAG_member, name: "data_ptr", scope: !215, file: !2, baseType: !218, size: 64, align: 64)
!218 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64, align: 64, dwarfAddressSpace: 0)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !215, file: !2, baseType: !9, size: 64, align: 64, offset: 64)
!220 = !DILocation(line: 10, column: 9, scope: !211)
!221 = !DILocation(line: 10, column: 16, scope: !206)
!222 = !DILocation(line: 12, column: 26, scope: !211)
!223 = !DILocation(line: 14, column: 1, scope: !206)
!224 = !DILocation(line: 12, column: 19, scope: !211)
!225 = !DILocation(line: 12, column: 9, scope: !211)
!226 = !DILocation(line: 14, column: 2, scope: !206)
!227 = !DILocation(line: 9, column: 1, scope: !206)
