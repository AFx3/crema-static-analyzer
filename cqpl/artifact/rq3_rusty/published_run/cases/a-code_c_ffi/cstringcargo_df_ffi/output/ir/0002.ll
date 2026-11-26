; ModuleID = '/tmp/project/target/debug/build/cstringcargo-1428c421f7d80926/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [5 x i8] c"ciao\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [21 x i8] c"Modified string: %s\0A\00", align 1, !dbg !7

; Function Attrs: noinline nounwind uwtable
define dso_local void @modify_and_free_string(ptr noundef %0) #0 !dbg !24 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = icmp eq ptr %0, null, !dbg !31
  br i1 %2, label %3, label %4, !dbg !33

3:                                                ; preds = %1
  br label %7, !dbg !34

4:                                                ; preds = %1
  %5 = call ptr @strcpy(ptr noundef %0, ptr noundef @.str) #4, !dbg !35
  %6 = call i32 (ptr, ...) @printf(ptr noundef @.str.1, ptr noundef %0), !dbg !36
  call void @free(ptr noundef %0) #4, !dbg !37
  br label %7, !dbg !38

7:                                                ; preds = %4, %3
  ret void, !dbg !38
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind
declare ptr @strcpy(ptr noundef, ptr noundef) #2

declare i32 @printf(ptr noundef, ...) #3

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!12}
!llvm.module.flags = !{!16, !17, !18, !19, !20, !21, !22}
!llvm.ident = !{!23}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 9, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "74e4a42f01a46c71641325bff1ee4dcd")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 5)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 12, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 168, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 21)
!12 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !13, globals: !15, splitDebugInlining: false, nameTableKind: None)
!13 = !{!14}
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!15 = !{!0, !7}
!16 = !{i32 7, !"Dwarf Version", i32 5}
!17 = !{i32 2, !"Debug Info Version", i32 3}
!18 = !{i32 1, !"wchar_size", i32 4}
!19 = !{i32 8, !"PIC Level", i32 2}
!20 = !{i32 7, !"PIE Level", i32 2}
!21 = !{i32 7, !"uwtable", i32 2}
!22 = !{i32 7, !"frame-pointer", i32 2}
!23 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!24 = distinct !DISubprogram(name: "modify_and_free_string", scope: !2, file: !2, line: 5, type: !25, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !12, retainedNodes: !28)
!25 = !DISubroutineType(types: !26)
!26 = !{null, !27}
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!28 = !{}
!29 = !DILocalVariable(name: "ptr", arg: 1, scope: !24, file: !2, line: 5, type: !27)
!30 = !DILocation(line: 0, scope: !24)
!31 = !DILocation(line: 6, column: 13, scope: !32)
!32 = distinct !DILexicalBlock(scope: !24, file: !2, line: 6, column: 9)
!33 = !DILocation(line: 6, column: 9, scope: !24)
!34 = !DILocation(line: 6, column: 22, scope: !32)
!35 = !DILocation(line: 9, column: 5, scope: !24)
!36 = !DILocation(line: 12, column: 5, scope: !24)
!37 = !DILocation(line: 15, column: 4, scope: !24)
!38 = !DILocation(line: 16, column: 1, scope: !24)
