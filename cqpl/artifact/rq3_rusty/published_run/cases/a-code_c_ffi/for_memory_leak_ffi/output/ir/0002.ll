; ModuleID = '/tmp/project/target/debug/build/for_cf_cargo-8ee0d3f6bb3832db/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [12 x i8] c"String: %s\0A\00", align 1, !dbg !0

; Function Attrs: noinline nounwind uwtable
define dso_local void @print_and(ptr noundef %0) #0 !dbg !20 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !25, metadata !DIExpression()), !dbg !26
  %2 = call i32 (ptr, ...) @printf(ptr noundef @.str, ptr noundef %0), !dbg !27
  call void @free(ptr noundef %0) #4, !dbg !28
  ret void, !dbg !29
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local void @print(ptr noundef %0) #0 !dbg !30 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !31, metadata !DIExpression()), !dbg !32
  %2 = call i32 (ptr, ...) @printf(ptr noundef @.str, ptr noundef %0), !dbg !33
  ret void, !dbg !34
}

; Function Attrs: noinline nounwind uwtable
define dso_local void @cast_and_free_pointer(ptr noundef %0) #0 !dbg !35 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !39, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.value(metadata ptr %0, metadata !41, metadata !DIExpression()), !dbg !40
  call void @free(ptr noundef %0) #4, !dbg !42
  ret void, !dbg !43
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!12, !13, !14, !15, !16, !17, !18}
!llvm.ident = !{!19}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 5, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "2bbc519d5a9d562cf499f413ab791f11")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 12)
!7 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !8, globals: !11, splitDebugInlining: false, nameTableKind: None)
!8 = !{!9}
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !{!0}
!12 = !{i32 7, !"Dwarf Version", i32 5}
!13 = !{i32 2, !"Debug Info Version", i32 3}
!14 = !{i32 1, !"wchar_size", i32 4}
!15 = !{i32 8, !"PIC Level", i32 2}
!16 = !{i32 7, !"PIE Level", i32 2}
!17 = !{i32 7, !"uwtable", i32 2}
!18 = !{i32 7, !"frame-pointer", i32 2}
!19 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!20 = distinct !DISubprogram(name: "print_and", scope: !2, file: !2, line: 4, type: !21, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !7, retainedNodes: !24)
!21 = !DISubroutineType(types: !22)
!22 = !{null, !23}
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!24 = !{}
!25 = !DILocalVariable(name: "ptr", arg: 1, scope: !20, file: !2, line: 4, type: !23)
!26 = !DILocation(line: 0, scope: !20)
!27 = !DILocation(line: 5, column: 5, scope: !20)
!28 = !DILocation(line: 6, column: 5, scope: !20)
!29 = !DILocation(line: 7, column: 1, scope: !20)
!30 = distinct !DISubprogram(name: "print", scope: !2, file: !2, line: 9, type: !21, scopeLine: 9, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !7, retainedNodes: !24)
!31 = !DILocalVariable(name: "ptr", arg: 1, scope: !30, file: !2, line: 9, type: !23)
!32 = !DILocation(line: 0, scope: !30)
!33 = !DILocation(line: 10, column: 5, scope: !30)
!34 = !DILocation(line: 11, column: 1, scope: !30)
!35 = distinct !DISubprogram(name: "cast_and_free_pointer", scope: !2, file: !2, line: 13, type: !36, scopeLine: 13, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !7, retainedNodes: !24)
!36 = !DISubroutineType(types: !37)
!37 = !{null, !38}
!38 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!39 = !DILocalVariable(name: "ptr", arg: 1, scope: !35, file: !2, line: 13, type: !38)
!40 = !DILocation(line: 0, scope: !35)
!41 = !DILocalVariable(name: "int_ptr", scope: !35, file: !2, line: 16, type: !9)
!42 = !DILocation(line: 18, column: 5, scope: !35)
!43 = !DILocation(line: 19, column: 6, scope: !35)
