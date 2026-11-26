; ModuleID = '/tmp/project/target/debug/build/b60_body_present_memmove_return_control-057cb6c7c935a281/out/memmove.o.ll'
source_filename = "src/memmove.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @memmove(ptr noundef %0, ptr noundef %1, i64 noundef %2) #0 !dbg !10 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.value(metadata ptr %1, metadata !22, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.value(metadata i64 %2, metadata !23, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.value(metadata ptr %0, metadata !24, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.value(metadata ptr %1, metadata !27, metadata !DIExpression()), !dbg !21
  %4 = icmp ult ptr %0, %1, !dbg !30
  br i1 %4, label %5, label %15, !dbg !32

5:                                                ; preds = %3
  call void @llvm.dbg.value(metadata i64 0, metadata !33, metadata !DIExpression()), !dbg !36
  br label %6, !dbg !37

6:                                                ; preds = %12, %5
  %.01 = phi i64 [ 0, %5 ], [ %13, %12 ], !dbg !38
  call void @llvm.dbg.value(metadata i64 %.01, metadata !33, metadata !DIExpression()), !dbg !36
  %7 = icmp ult i64 %.01, %2, !dbg !39
  br i1 %7, label %8, label %14, !dbg !41

8:                                                ; preds = %6
  %9 = getelementptr inbounds i8, ptr %1, i64 %.01, !dbg !42
  %10 = load i8, ptr %9, align 1, !dbg !42
  %11 = getelementptr inbounds i8, ptr %0, i64 %.01, !dbg !44
  store i8 %10, ptr %11, align 1, !dbg !45
  br label %12, !dbg !46

12:                                               ; preds = %8
  %13 = add i64 %.01, 1, !dbg !47
  call void @llvm.dbg.value(metadata i64 %13, metadata !33, metadata !DIExpression()), !dbg !36
  br label %6, !dbg !48, !llvm.loop !49

14:                                               ; preds = %6
  br label %30, !dbg !52

15:                                               ; preds = %3
  %16 = icmp ugt ptr %0, %1, !dbg !53
  br i1 %16, label %17, label %29, !dbg !55

17:                                               ; preds = %15
  call void @llvm.dbg.value(metadata i64 %2, metadata !56, metadata !DIExpression()), !dbg !59
  br label %18, !dbg !60

18:                                               ; preds = %26, %17
  %.0 = phi i64 [ %2, %17 ], [ %27, %26 ], !dbg !61
  call void @llvm.dbg.value(metadata i64 %.0, metadata !56, metadata !DIExpression()), !dbg !59
  %19 = icmp ugt i64 %.0, 0, !dbg !62
  br i1 %19, label %20, label %28, !dbg !64

20:                                               ; preds = %18
  %21 = sub i64 %.0, 1, !dbg !65
  %22 = getelementptr inbounds i8, ptr %1, i64 %21, !dbg !67
  %23 = load i8, ptr %22, align 1, !dbg !67
  %24 = sub i64 %.0, 1, !dbg !68
  %25 = getelementptr inbounds i8, ptr %0, i64 %24, !dbg !69
  store i8 %23, ptr %25, align 1, !dbg !70
  br label %26, !dbg !71

26:                                               ; preds = %20
  %27 = add i64 %.0, -1, !dbg !72
  call void @llvm.dbg.value(metadata i64 %27, metadata !56, metadata !DIExpression()), !dbg !59
  br label %18, !dbg !73, !llvm.loop !74

28:                                               ; preds = %18
  br label %29, !dbg !76

29:                                               ; preds = %28, %15
  br label %30

30:                                               ; preds = %29, %14
  ret ptr %0, !dbg !77
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-builtin-memmove" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "src/memmove.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "fd5fc1ed5ea404943413add217c99067")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!10 = distinct !DISubprogram(name: "memmove", scope: !1, file: !1, line: 3, type: !11, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !19)
!11 = !DISubroutineType(types: !12)
!12 = !{!13, !13, !14, !16}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!15 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !17, line: 46, baseType: !18)
!17 = !DIFile(filename: "/usr/lib/llvm-16/lib/clang/16/include/stddef.h", directory: "", checksumkind: CSK_MD5, checksum: "f95079da609b0e8f201cb8136304bf3b")
!18 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!19 = !{}
!20 = !DILocalVariable(name: "destination", arg: 1, scope: !10, file: !1, line: 3, type: !13)
!21 = !DILocation(line: 0, scope: !10)
!22 = !DILocalVariable(name: "source", arg: 2, scope: !10, file: !1, line: 3, type: !14)
!23 = !DILocalVariable(name: "count", arg: 3, scope: !10, file: !1, line: 3, type: !16)
!24 = !DILocalVariable(name: "dst", scope: !10, file: !1, line: 4, type: !25)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!26 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!27 = !DILocalVariable(name: "src", scope: !10, file: !1, line: 5, type: !28)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !29, size: 64)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !26)
!30 = !DILocation(line: 6, column: 13, scope: !31)
!31 = distinct !DILexicalBlock(scope: !10, file: !1, line: 6, column: 9)
!32 = !DILocation(line: 6, column: 9, scope: !10)
!33 = !DILocalVariable(name: "i", scope: !34, file: !1, line: 7, type: !16)
!34 = distinct !DILexicalBlock(scope: !35, file: !1, line: 7, column: 9)
!35 = distinct !DILexicalBlock(scope: !31, file: !1, line: 6, column: 20)
!36 = !DILocation(line: 0, scope: !34)
!37 = !DILocation(line: 7, column: 14, scope: !34)
!38 = !DILocation(line: 7, scope: !34)
!39 = !DILocation(line: 7, column: 30, scope: !40)
!40 = distinct !DILexicalBlock(scope: !34, file: !1, line: 7, column: 9)
!41 = !DILocation(line: 7, column: 9, scope: !34)
!42 = !DILocation(line: 8, column: 22, scope: !43)
!43 = distinct !DILexicalBlock(scope: !40, file: !1, line: 7, column: 44)
!44 = !DILocation(line: 8, column: 13, scope: !43)
!45 = !DILocation(line: 8, column: 20, scope: !43)
!46 = !DILocation(line: 9, column: 9, scope: !43)
!47 = !DILocation(line: 7, column: 39, scope: !40)
!48 = !DILocation(line: 7, column: 9, scope: !40)
!49 = distinct !{!49, !41, !50, !51}
!50 = !DILocation(line: 9, column: 9, scope: !34)
!51 = !{!"llvm.loop.mustprogress"}
!52 = !DILocation(line: 10, column: 5, scope: !35)
!53 = !DILocation(line: 10, column: 20, scope: !54)
!54 = distinct !DILexicalBlock(scope: !31, file: !1, line: 10, column: 16)
!55 = !DILocation(line: 10, column: 16, scope: !31)
!56 = !DILocalVariable(name: "i", scope: !57, file: !1, line: 11, type: !16)
!57 = distinct !DILexicalBlock(scope: !58, file: !1, line: 11, column: 9)
!58 = distinct !DILexicalBlock(scope: !54, file: !1, line: 10, column: 27)
!59 = !DILocation(line: 0, scope: !57)
!60 = !DILocation(line: 11, column: 14, scope: !57)
!61 = !DILocation(line: 11, scope: !57)
!62 = !DILocation(line: 11, column: 34, scope: !63)
!63 = distinct !DILexicalBlock(scope: !57, file: !1, line: 11, column: 9)
!64 = !DILocation(line: 11, column: 9, scope: !57)
!65 = !DILocation(line: 12, column: 32, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !1, line: 11, column: 44)
!67 = !DILocation(line: 12, column: 26, scope: !66)
!68 = !DILocation(line: 12, column: 19, scope: !66)
!69 = !DILocation(line: 12, column: 13, scope: !66)
!70 = !DILocation(line: 12, column: 24, scope: !66)
!71 = !DILocation(line: 13, column: 9, scope: !66)
!72 = !DILocation(line: 11, column: 39, scope: !63)
!73 = !DILocation(line: 11, column: 9, scope: !63)
!74 = distinct !{!74, !64, !75, !51}
!75 = !DILocation(line: 13, column: 9, scope: !57)
!76 = !DILocation(line: 14, column: 5, scope: !58)
!77 = !DILocation(line: 15, column: 5, scope: !10)
