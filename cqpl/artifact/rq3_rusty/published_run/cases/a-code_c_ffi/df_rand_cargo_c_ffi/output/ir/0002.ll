; ModuleID = '/tmp/project/target/debug/build/df_rand_cargo-fce86e108878a4c0/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

@.str = private unnamed_addr constant [11 x i8] c"Value: %d\0A\00", align 1, !dbg !0
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @seed_random, ptr null }]

; Function Attrs: noinline nounwind uwtable
define dso_local void @cast(ptr noundef %0) #0 !dbg !21 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !25, metadata !DIExpression()), !dbg !26
  %2 = icmp ne ptr %0, null, !dbg !27
  br i1 %2, label %3, label %6, !dbg !29

3:                                                ; preds = %1
  call void @llvm.dbg.value(metadata ptr %0, metadata !30, metadata !DIExpression()), !dbg !32
  %4 = load i32, ptr %0, align 4, !dbg !33
  %5 = call i32 (ptr, ...) @printf(ptr noundef @.str, i32 noundef %4), !dbg !34
  call void @free(ptr noundef %0) #4, !dbg !35
  br label %6, !dbg !36

6:                                                ; preds = %3, %1
  ret void, !dbg !37
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare i32 @printf(ptr noundef, ...) #2

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: noinline nounwind uwtable
define dso_local void @seed_random() #0 !dbg !38 {
  %1 = call i64 @time(ptr noundef null) #4, !dbg !41
  %2 = trunc i64 %1 to i32, !dbg !41
  call void @srand(i32 noundef %2) #4, !dbg !42
  ret void, !dbg !43
}

; Function Attrs: nounwind
declare void @srand(i32 noundef) #3

; Function Attrs: nounwind
declare i64 @time(ptr noundef) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind }

!llvm.dbg.cu = !{!7}
!llvm.module.flags = !{!13, !14, !15, !16, !17, !18, !19}
!llvm.ident = !{!20}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 9, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "84ad15e3e5d1937173fa9f1d11bbc35a")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 11)
!7 = distinct !DICompileUnit(language: DW_LANG_C11, file: !2, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !8, globals: !12, splitDebugInlining: false, nameTableKind: None)
!8 = !{!9, !10}
!9 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !{!0}
!13 = !{i32 7, !"Dwarf Version", i32 5}
!14 = !{i32 2, !"Debug Info Version", i32 3}
!15 = !{i32 1, !"wchar_size", i32 4}
!16 = !{i32 8, !"PIC Level", i32 2}
!17 = !{i32 7, !"PIE Level", i32 2}
!18 = !{i32 7, !"uwtable", i32 2}
!19 = !{i32 7, !"frame-pointer", i32 2}
!20 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!21 = distinct !DISubprogram(name: "cast", scope: !2, file: !2, line: 5, type: !22, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !7, retainedNodes: !24)
!22 = !DISubroutineType(types: !23)
!23 = !{null, !9}
!24 = !{}
!25 = !DILocalVariable(name: "ptr", arg: 1, scope: !21, file: !2, line: 5, type: !9)
!26 = !DILocation(line: 0, scope: !21)
!27 = !DILocation(line: 6, column: 13, scope: !28)
!28 = distinct !DILexicalBlock(scope: !21, file: !2, line: 6, column: 9)
!29 = !DILocation(line: 6, column: 9, scope: !21)
!30 = !DILocalVariable(name: "int_ptr", scope: !31, file: !2, line: 8, type: !10)
!31 = distinct !DILexicalBlock(scope: !28, file: !2, line: 6, column: 22)
!32 = !DILocation(line: 0, scope: !31)
!33 = !DILocation(line: 9, column: 31, scope: !31)
!34 = !DILocation(line: 9, column: 9, scope: !31)
!35 = !DILocation(line: 11, column: 9, scope: !31)
!36 = !DILocation(line: 12, column: 5, scope: !31)
!37 = !DILocation(line: 13, column: 1, scope: !21)
!38 = distinct !DISubprogram(name: "seed_random", scope: !2, file: !2, line: 15, type: !39, scopeLine: 15, spFlags: DISPFlagDefinition, unit: !7, retainedNodes: !24)
!39 = !DISubroutineType(types: !40)
!40 = !{null}
!41 = !DILocation(line: 16, column: 11, scope: !38)
!42 = !DILocation(line: 16, column: 5, scope: !38)
!43 = !DILocation(line: 17, column: 1, scope: !38)
