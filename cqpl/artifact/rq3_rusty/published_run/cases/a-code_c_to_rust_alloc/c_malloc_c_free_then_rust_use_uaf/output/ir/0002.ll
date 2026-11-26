; ModuleID = '/tmp/project/target/debug/build/c_malloc_c_free_then_rust_use_uaf-bd79f6e30f9cd25a/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @c_alloc_i32(i32 noundef %0) #0 !dbg !18 {
  call void @llvm.dbg.value(metadata i32 %0, metadata !22, metadata !DIExpression()), !dbg !23
  %2 = call noalias ptr @malloc(i64 noundef 4) #4, !dbg !24
  call void @llvm.dbg.value(metadata ptr %2, metadata !25, metadata !DIExpression()), !dbg !23
  %3 = icmp ne ptr %2, null, !dbg !26
  br i1 %3, label %4, label %5, !dbg !28

4:                                                ; preds = %1
  store i32 %0, ptr %2, align 4, !dbg !29
  br label %5, !dbg !31

5:                                                ; preds = %4, %1
  ret ptr %2, !dbg !32
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @c_free_i32(ptr noundef %0) #0 !dbg !33 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !36, metadata !DIExpression()), !dbg !37
  call void @free(ptr noundef %0) #5, !dbg !38
  ret void, !dbg !39
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind allocsize(0) }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "118da8155e8616b40580b06205d0cadc")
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
!18 = distinct !DISubprogram(name: "c_alloc_i32", scope: !1, file: !1, line: 4, type: !19, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!19 = !DISubroutineType(types: !20)
!20 = !{!3, !4}
!21 = !{}
!22 = !DILocalVariable(name: "value", arg: 1, scope: !18, file: !1, line: 4, type: !4)
!23 = !DILocation(line: 0, scope: !18)
!24 = !DILocation(line: 5, column: 29, scope: !18)
!25 = !DILocalVariable(name: "p", scope: !18, file: !1, line: 5, type: !3)
!26 = !DILocation(line: 6, column: 11, scope: !27)
!27 = distinct !DILexicalBlock(scope: !18, file: !1, line: 6, column: 9)
!28 = !DILocation(line: 6, column: 9, scope: !18)
!29 = !DILocation(line: 7, column: 12, scope: !30)
!30 = distinct !DILexicalBlock(scope: !27, file: !1, line: 6, column: 20)
!31 = !DILocation(line: 8, column: 5, scope: !30)
!32 = !DILocation(line: 9, column: 5, scope: !18)
!33 = distinct !DISubprogram(name: "c_free_i32", scope: !1, file: !1, line: 12, type: !34, scopeLine: 12, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !21)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !3}
!36 = !DILocalVariable(name: "p", arg: 1, scope: !33, file: !1, line: 12, type: !3)
!37 = !DILocation(line: 0, scope: !33)
!38 = !DILocation(line: 13, column: 5, scope: !33)
!39 = !DILocation(line: 14, column: 1, scope: !33)
