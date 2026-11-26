; ModuleID = '/tmp/project/target/debug/build/c_malloc_rust_vec_from_raw_parts_ub-66b6d515b12dfeec/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @c_alloc_four_i32() #0 !dbg !18 {
  %1 = call noalias ptr @malloc(i64 noundef 16) #3, !dbg !22
  call void @llvm.dbg.value(metadata ptr %1, metadata !23, metadata !DIExpression()), !dbg !24
  %2 = icmp ne ptr %1, null, !dbg !25
  br i1 %2, label %3, label %8, !dbg !27

3:                                                ; preds = %0
  %4 = getelementptr inbounds i32, ptr %1, i64 0, !dbg !28
  store i32 1, ptr %4, align 4, !dbg !30
  %5 = getelementptr inbounds i32, ptr %1, i64 1, !dbg !31
  store i32 2, ptr %5, align 4, !dbg !32
  %6 = getelementptr inbounds i32, ptr %1, i64 2, !dbg !33
  store i32 3, ptr %6, align 4, !dbg !34
  %7 = getelementptr inbounds i32, ptr %1, i64 3, !dbg !35
  store i32 4, ptr %7, align 4, !dbg !36
  br label %8, !dbg !37

8:                                                ; preds = %3, %0
  ret ptr %1, !dbg !38
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind allocsize(0) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "83fe0c05206c70236d8d93d8692659bd")
!2 = !{!3, !9}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !5, line: 26, baseType: !6)
!5 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/stdint-intn.h", directory: "", checksumkind: CSK_MD5, checksum: "55bcbdc3159515ebd91d351a70d505f4")
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !7, line: 41, baseType: !8)
!7 = !DIFile(filename: "/usr/include/x86_64-linux-gnu/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "d108b5f93a74c50510d7d9bc0ab36df9")
!8 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!10 = !{i32 7, !"Dwarf Version", i32 5}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{i32 8, !"PIC Level", i32 2}
!14 = !{i32 7, !"PIE Level", i32 2}
!15 = !{i32 7, !"uwtable", i32 2}
!16 = !{i32 7, !"frame-pointer", i32 2}
!17 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!18 = distinct !DISubprogram(name: "c_alloc_four_i32", scope: !1, file: !1, line: 4, type: !19, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!19 = !DISubroutineType(types: !20)
!20 = !{!3}
!21 = !{}
!22 = !DILocation(line: 5, column: 29, scope: !18)
!23 = !DILocalVariable(name: "p", scope: !18, file: !1, line: 5, type: !3)
!24 = !DILocation(line: 0, scope: !18)
!25 = !DILocation(line: 6, column: 11, scope: !26)
!26 = distinct !DILexicalBlock(scope: !18, file: !1, line: 6, column: 9)
!27 = !DILocation(line: 6, column: 9, scope: !18)
!28 = !DILocation(line: 7, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !1, line: 6, column: 20)
!30 = !DILocation(line: 7, column: 13, scope: !29)
!31 = !DILocation(line: 7, column: 17, scope: !29)
!32 = !DILocation(line: 7, column: 21, scope: !29)
!33 = !DILocation(line: 7, column: 25, scope: !29)
!34 = !DILocation(line: 7, column: 29, scope: !29)
!35 = !DILocation(line: 7, column: 33, scope: !29)
!36 = !DILocation(line: 7, column: 37, scope: !29)
!37 = !DILocation(line: 8, column: 5, scope: !29)
!38 = !DILocation(line: 9, column: 5, scope: !18)
