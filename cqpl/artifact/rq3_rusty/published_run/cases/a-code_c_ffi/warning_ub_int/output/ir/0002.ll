; ModuleID = '/tmp/project/target/debug/build/warning_UB-2cbab0c3cd08348f/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_str(ptr noundef %0) #0 !dbg !14 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !20, metadata !DIExpression()), !dbg !21
  %2 = icmp ne ptr %0, null, !dbg !22
  br i1 %2, label %3, label %4, !dbg !24

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #3, !dbg !25
  br label %4, !dbg !27

4:                                                ; preds = %3, %1
  ret void, !dbg !28
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @cast_and_free_pointer(ptr noundef %0) #0 !dbg !29 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !32, metadata !DIExpression()), !dbg !33
  call void @llvm.dbg.value(metadata ptr %0, metadata !34, metadata !DIExpression()), !dbg !33
  call void @free(ptr noundef %0) #3, !dbg !35
  ret void, !dbg !36
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_int(ptr noundef %0) #0 !dbg !37 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !38, metadata !DIExpression()), !dbg !39
  call void @llvm.dbg.value(metadata ptr %0, metadata !40, metadata !DIExpression()), !dbg !39
  call void @free(ptr noundef %0) #3, !dbg !41
  ret void, !dbg !42
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_string(ptr noundef %0) #0 !dbg !43 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !44, metadata !DIExpression()), !dbg !45
  %2 = icmp ne ptr %0, null, !dbg !46
  br i1 %2, label %3, label %4, !dbg !48

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #3, !dbg !49
  br label %4, !dbg !51

4:                                                ; preds = %3, %1
  ret void, !dbg !52
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!6, !7, !8, !9, !10, !11, !12}
!llvm.ident = !{!13}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "2e018d4fc5638dad213452e1992f9204")
!2 = !{!3, !4}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!4 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!5 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!6 = !{i32 7, !"Dwarf Version", i32 5}
!7 = !{i32 2, !"Debug Info Version", i32 3}
!8 = !{i32 1, !"wchar_size", i32 4}
!9 = !{i32 8, !"PIC Level", i32 2}
!10 = !{i32 7, !"PIE Level", i32 2}
!11 = !{i32 7, !"uwtable", i32 2}
!12 = !{i32 7, !"frame-pointer", i32 2}
!13 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!14 = distinct !DISubprogram(name: "free_str", scope: !1, file: !1, line: 4, type: !15, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!19 = !{}
!20 = !DILocalVariable(name: "str", arg: 1, scope: !14, file: !1, line: 4, type: !17)
!21 = !DILocation(line: 0, scope: !14)
!22 = !DILocation(line: 5, column: 13, scope: !23)
!23 = distinct !DILexicalBlock(scope: !14, file: !1, line: 5, column: 9)
!24 = !DILocation(line: 5, column: 9, scope: !14)
!25 = !DILocation(line: 6, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !1, line: 5, column: 22)
!27 = !DILocation(line: 7, column: 5, scope: !26)
!28 = !DILocation(line: 8, column: 1, scope: !14)
!29 = distinct !DISubprogram(name: "cast_and_free_pointer", scope: !1, file: !1, line: 9, type: !30, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!30 = !DISubroutineType(types: !31)
!31 = !{null, !3}
!32 = !DILocalVariable(name: "ptr", arg: 1, scope: !29, file: !1, line: 9, type: !3)
!33 = !DILocation(line: 0, scope: !29)
!34 = !DILocalVariable(name: "int_ptr", scope: !29, file: !1, line: 12, type: !4)
!35 = !DILocation(line: 14, column: 5, scope: !29)
!36 = !DILocation(line: 15, column: 6, scope: !29)
!37 = distinct !DISubprogram(name: "free_int", scope: !1, file: !1, line: 17, type: !30, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!38 = !DILocalVariable(name: "ptr", arg: 1, scope: !37, file: !1, line: 17, type: !3)
!39 = !DILocation(line: 0, scope: !37)
!40 = !DILocalVariable(name: "int_ptr", scope: !37, file: !1, line: 18, type: !4)
!41 = !DILocation(line: 19, column: 6, scope: !37)
!42 = !DILocation(line: 20, column: 2, scope: !37)
!43 = distinct !DISubprogram(name: "free_string", scope: !1, file: !1, line: 22, type: !15, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!44 = !DILocalVariable(name: "str", arg: 1, scope: !43, file: !1, line: 22, type: !17)
!45 = !DILocation(line: 0, scope: !43)
!46 = !DILocation(line: 23, column: 14, scope: !47)
!47 = distinct !DILexicalBlock(scope: !43, file: !1, line: 23, column: 10)
!48 = !DILocation(line: 23, column: 10, scope: !43)
!49 = !DILocation(line: 24, column: 10, scope: !50)
!50 = distinct !DILexicalBlock(scope: !47, file: !1, line: 23, column: 23)
!51 = !DILocation(line: 25, column: 6, scope: !50)
!52 = !DILocation(line: 26, column: 2, scope: !43)
