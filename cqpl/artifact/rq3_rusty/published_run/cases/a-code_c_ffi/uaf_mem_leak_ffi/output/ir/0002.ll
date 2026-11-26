; ModuleID = '/tmp/project/target/debug/build/uafmulcargo-98a896bcaa09e009/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [36 x i8] c"Integer received in C function: %d\0A\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [33 x i8] c"Freeing integer pointer in C...\0A\00", align 1, !dbg !7

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_str(ptr noundef %0) #0 !dbg !26 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !31, metadata !DIExpression()), !dbg !32
  %2 = icmp ne ptr %0, null, !dbg !33
  br i1 %2, label %3, label %4, !dbg !35

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #4, !dbg !36
  br label %4, !dbg !38

4:                                                ; preds = %3, %1
  ret void, !dbg !39
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind uwtable
define dso_local void @cast_and_free_pointer(ptr noundef %0) #0 !dbg !40 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !43, metadata !DIExpression()), !dbg !44
  call void @llvm.dbg.value(metadata ptr %0, metadata !45, metadata !DIExpression()), !dbg !44
  call void @free(ptr noundef %0) #4, !dbg !46
  ret void, !dbg !47
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_int(ptr noundef %0) #0 !dbg !48 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !49, metadata !DIExpression()), !dbg !50
  call void @llvm.dbg.value(metadata ptr %0, metadata !51, metadata !DIExpression()), !dbg !50
  %2 = load i32, ptr %0, align 4, !dbg !52
  %3 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %2), !dbg !53
  %4 = call i32 (ptr, ...) @printf(ptr noundef @.str.1), !dbg !54
  call void @free(ptr noundef %0) #4, !dbg !55
  ret void, !dbg !56
}

declare i32 @printf(ptr noundef, ...) #3

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_string(ptr noundef %0) #0 !dbg !57 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !58, metadata !DIExpression()), !dbg !59
  %2 = icmp ne ptr %0, null, !dbg !60
  br i1 %2, label %3, label %4, !dbg !62

3:                                                ; preds = %1
  call void @free(ptr noundef %0) #4, !dbg !63
  br label %4, !dbg !65

4:                                                ; preds = %3, %1
  ret void, !dbg !66
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!12}
!llvm.module.flags = !{!18, !19, !20, !21, !22, !23, !24}
!llvm.ident = !{!25}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 19, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "a2f94ab299f293aac42872568cff35c7")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 288, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 36)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 20, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 264, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 33)
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !13, globals: !17, splitDebugInlining: false, nameTableKind: None)
!13 = !{!14, !15}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!17 = !{!0, !7}
!18 = !{i32 7, !"Dwarf Version", i32 5}
!19 = !{i32 2, !"Debug Info Version", i32 3}
!20 = !{i32 1, !"wchar_size", i32 4}
!21 = !{i32 8, !"PIC Level", i32 2}
!22 = !{i32 7, !"PIE Level", i32 2}
!23 = !{i32 7, !"uwtable", i32 2}
!24 = !{i32 7, !"frame-pointer", i32 2}
!25 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!26 = distinct !DISubprogram(name: "free_str", scope: !2, file: !2, line: 4, type: !27, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !30)
!27 = !DISubroutineType(types: !28)
!28 = !{null, !29}
!29 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!30 = !{}
!31 = !DILocalVariable(name: "str", arg: 1, scope: !26, file: !2, line: 4, type: !29)
!32 = !DILocation(line: 0, scope: !26)
!33 = !DILocation(line: 5, column: 13, scope: !34)
!34 = distinct !DILexicalBlock(scope: !26, file: !2, line: 5, column: 9)
!35 = !DILocation(line: 5, column: 9, scope: !26)
!36 = !DILocation(line: 6, column: 9, scope: !37)
!37 = distinct !DILexicalBlock(scope: !34, file: !2, line: 5, column: 22)
!38 = !DILocation(line: 7, column: 5, scope: !37)
!39 = !DILocation(line: 8, column: 1, scope: !26)
!40 = distinct !DISubprogram(name: "cast_and_free_pointer", scope: !2, file: !2, line: 9, type: !41, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !30)
!41 = !DISubroutineType(types: !42)
!42 = !{null, !14}
!43 = !DILocalVariable(name: "ptr", arg: 1, scope: !40, file: !2, line: 9, type: !14)
!44 = !DILocation(line: 0, scope: !40)
!45 = !DILocalVariable(name: "int_ptr", scope: !40, file: !2, line: 12, type: !15)
!46 = !DILocation(line: 14, column: 5, scope: !40)
!47 = !DILocation(line: 15, column: 6, scope: !40)
!48 = distinct !DISubprogram(name: "free_int", scope: !2, file: !2, line: 17, type: !41, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !30)
!49 = !DILocalVariable(name: "ptr", arg: 1, scope: !48, file: !2, line: 17, type: !14)
!50 = !DILocation(line: 0, scope: !48)
!51 = !DILocalVariable(name: "int_ptr", scope: !48, file: !2, line: 18, type: !15)
!52 = !DILocation(line: 19, column: 53, scope: !48)
!53 = !DILocation(line: 19, column: 6, scope: !48)
!54 = !DILocation(line: 20, column: 6, scope: !48)
!55 = !DILocation(line: 21, column: 6, scope: !48)
!56 = !DILocation(line: 22, column: 2, scope: !48)
!57 = distinct !DISubprogram(name: "free_string", scope: !2, file: !2, line: 24, type: !27, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !30)
!58 = !DILocalVariable(name: "str", arg: 1, scope: !57, file: !2, line: 24, type: !29)
!59 = !DILocation(line: 0, scope: !57)
!60 = !DILocation(line: 25, column: 14, scope: !61)
!61 = distinct !DILexicalBlock(scope: !57, file: !2, line: 25, column: 10)
!62 = !DILocation(line: 25, column: 10, scope: !57)
!63 = !DILocation(line: 26, column: 10, scope: !64)
!64 = distinct !DILexicalBlock(scope: !61, file: !2, line: 25, column: 23)
!65 = !DILocation(line: 27, column: 6, scope: !64)
!66 = !DILocation(line: 28, column: 2, scope: !57)
