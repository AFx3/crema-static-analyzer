; ModuleID = '/tmp/project/target/debug/build/warning_UB-2cbab0c3cd08348f/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_bool(ptr noundef %0) #0 !dbg !14 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !18, metadata !DIExpression()), !dbg !19
  %2 = icmp ne ptr %0, null, !dbg !20
  br i1 %2, label %3, label %4, !dbg !22

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #3, !dbg !23
  br label %4, !dbg !25

4:                                                ; preds = %3, %1
  ret void, !dbg !26
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_str(ptr noundef %0) #0 !dbg !27 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !32, metadata !DIExpression()), !dbg !33
  %2 = icmp ne ptr %0, null, !dbg !34
  br i1 %2, label %3, label %4, !dbg !36

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #3, !dbg !37
  br label %4, !dbg !39

4:                                                ; preds = %3, %1
  ret void, !dbg !40
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @cast_and_free_pointer(ptr noundef %0) #0 !dbg !41 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !42, metadata !DIExpression()), !dbg !43
  call void @llvm.dbg.value(metadata ptr %0, metadata !44, metadata !DIExpression()), !dbg !43
  call void @free(ptr noundef %0) #3, !dbg !45
  ret void, !dbg !46
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_int(ptr noundef %0) #0 !dbg !47 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !48, metadata !DIExpression()), !dbg !49
  call void @llvm.dbg.value(metadata ptr %0, metadata !50, metadata !DIExpression()), !dbg !49
  call void @free(ptr noundef %0) #3, !dbg !51
  ret void, !dbg !52
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_string(ptr noundef %0) #0 !dbg !53 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !54, metadata !DIExpression()), !dbg !55
  %2 = icmp ne ptr %0, null, !dbg !56
  br i1 %2, label %3, label %4, !dbg !58

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #3, !dbg !59
  br label %4, !dbg !61

4:                                                ; preds = %3, %1
  ret void, !dbg !62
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
!1 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "4c7590c833f0b0a0da717f538782ebcb")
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
!14 = distinct !DISubprogram(name: "free_bool", scope: !1, file: !1, line: 4, type: !15, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!15 = !DISubroutineType(types: !16)
!16 = !{null, !3}
!17 = !{}
!18 = !DILocalVariable(name: "ptr", arg: 1, scope: !14, file: !1, line: 4, type: !3)
!19 = !DILocation(line: 0, scope: !14)
!20 = !DILocation(line: 5, column: 13, scope: !21)
!21 = distinct !DILexicalBlock(scope: !14, file: !1, line: 5, column: 9)
!22 = !DILocation(line: 5, column: 9, scope: !14)
!23 = !DILocation(line: 6, column: 9, scope: !24)
!24 = distinct !DILexicalBlock(scope: !21, file: !1, line: 5, column: 22)
!25 = !DILocation(line: 7, column: 5, scope: !24)
!26 = !DILocation(line: 8, column: 1, scope: !14)
!27 = distinct !DISubprogram(name: "free_str", scope: !1, file: !1, line: 10, type: !28, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!28 = !DISubroutineType(types: !29)
!29 = !{null, !30}
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 64)
!31 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!32 = !DILocalVariable(name: "str", arg: 1, scope: !27, file: !1, line: 10, type: !30)
!33 = !DILocation(line: 0, scope: !27)
!34 = !DILocation(line: 11, column: 13, scope: !35)
!35 = distinct !DILexicalBlock(scope: !27, file: !1, line: 11, column: 9)
!36 = !DILocation(line: 11, column: 9, scope: !27)
!37 = !DILocation(line: 12, column: 9, scope: !38)
!38 = distinct !DILexicalBlock(scope: !35, file: !1, line: 11, column: 22)
!39 = !DILocation(line: 13, column: 5, scope: !38)
!40 = !DILocation(line: 14, column: 1, scope: !27)
!41 = distinct !DISubprogram(name: "cast_and_free_pointer", scope: !1, file: !1, line: 15, type: !15, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!42 = !DILocalVariable(name: "ptr", arg: 1, scope: !41, file: !1, line: 15, type: !3)
!43 = !DILocation(line: 0, scope: !41)
!44 = !DILocalVariable(name: "int_ptr", scope: !41, file: !1, line: 18, type: !4)
!45 = !DILocation(line: 20, column: 5, scope: !41)
!46 = !DILocation(line: 21, column: 6, scope: !41)
!47 = distinct !DISubprogram(name: "free_int", scope: !1, file: !1, line: 23, type: !15, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!48 = !DILocalVariable(name: "ptr", arg: 1, scope: !47, file: !1, line: 23, type: !3)
!49 = !DILocation(line: 0, scope: !47)
!50 = !DILocalVariable(name: "int_ptr", scope: !47, file: !1, line: 24, type: !4)
!51 = !DILocation(line: 25, column: 6, scope: !47)
!52 = !DILocation(line: 26, column: 2, scope: !47)
!53 = distinct !DISubprogram(name: "free_string", scope: !1, file: !1, line: 28, type: !28, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!54 = !DILocalVariable(name: "str", arg: 1, scope: !53, file: !1, line: 28, type: !30)
!55 = !DILocation(line: 0, scope: !53)
!56 = !DILocation(line: 29, column: 14, scope: !57)
!57 = distinct !DILexicalBlock(scope: !53, file: !1, line: 29, column: 10)
!58 = !DILocation(line: 29, column: 10, scope: !53)
!59 = !DILocation(line: 30, column: 10, scope: !60)
!60 = distinct !DILexicalBlock(scope: !57, file: !1, line: 29, column: 23)
!61 = !DILocation(line: 31, column: 6, scope: !60)
!62 = !DILocation(line: 32, column: 2, scope: !53)
