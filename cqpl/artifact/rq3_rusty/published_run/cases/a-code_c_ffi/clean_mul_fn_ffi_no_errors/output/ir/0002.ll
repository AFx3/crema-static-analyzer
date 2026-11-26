; ModuleID = '/tmp/project/target/debug/build/diff_fn_cargo-31a9f7bd90521bd8/out/src/ffi.o.ll'
source_filename = "src/ffi.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-linux-gnu"

; Function Attrs: noinline nounwind uwtable
define dso_local ptr @alloc_c_string(ptr noundef %0) #0 !dbg !10 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !18, metadata !DIExpression()), !dbg !19
  %2 = call i64 @strlen(ptr noundef %0) #5, !dbg !20
  %3 = add i64 %2, 1, !dbg !21
  %4 = call noalias ptr @malloc(i64 noundef %3) #6, !dbg !22
  call void @llvm.dbg.value(metadata ptr %4, metadata !23, metadata !DIExpression()), !dbg !19
  %5 = call ptr @strcpy(ptr noundef %4, ptr noundef %0) #7, !dbg !24
  ret ptr %4, !dbg !25
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #2

; Function Attrs: nounwind willreturn memory(read)
declare i64 @strlen(ptr noundef) #3

; Function Attrs: nounwind
declare ptr @strcpy(ptr noundef, ptr noundef) #4

; Function Attrs: noinline nounwind uwtable
define dso_local void @free_c_string(ptr noundef %0) #0 !dbg !26 {
  call void @llvm.dbg.value(metadata ptr %0, metadata !29, metadata !DIExpression()), !dbg !30
  call void @free(ptr noundef %0) #7, !dbg !31
  ret void, !dbg !32
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare void @llvm.dbg.value(metadata, metadata, metadata) #1

attributes #0 = { noinline nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind willreturn memory(read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #4 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { nounwind willreturn memory(read) }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!2, !3, !4, !5, !6, !7, !8}
!llvm.ident = !{!9}

!0 = distinct !DICompileUnit(language: DW_LANG_C11, file: !1, producer: "Debian clang version 16.0.6 (15~deb12u1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "src/ffi.c", directory: "/tmp/project", checksumkind: CSK_MD5, checksum: "3eb65b189da714b0fc5af8f9f3e9ba06")
!2 = !{i32 7, !"Dwarf Version", i32 5}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{i32 8, !"PIC Level", i32 2}
!6 = !{i32 7, !"PIE Level", i32 2}
!7 = !{i32 7, !"uwtable", i32 2}
!8 = !{i32 7, !"frame-pointer", i32 2}
!9 = !{!"Debian clang version 16.0.6 (15~deb12u1)"}
!10 = distinct !DISubprogram(name: "alloc_c_string", scope: !1, file: !1, line: 4, type: !11, scopeLine: 4, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!11 = !DISubroutineType(types: !12)
!12 = !{!13, !15}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!14 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !14)
!17 = !{}
!18 = !DILocalVariable(name: "msg", arg: 1, scope: !10, file: !1, line: 4, type: !15)
!19 = !DILocation(line: 0, scope: !10)
!20 = !DILocation(line: 5, column: 24, scope: !10)
!21 = !DILocation(line: 5, column: 36, scope: !10)
!22 = !DILocation(line: 5, column: 17, scope: !10)
!23 = !DILocalVariable(name: "buf", scope: !10, file: !1, line: 5, type: !13)
!24 = !DILocation(line: 6, column: 5, scope: !10)
!25 = !DILocation(line: 7, column: 5, scope: !10)
!26 = distinct !DISubprogram(name: "free_c_string", scope: !1, file: !1, line: 10, type: !27, scopeLine: 10, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !0, retainedNodes: !17)
!27 = !DISubroutineType(types: !28)
!28 = !{null, !13}
!29 = !DILocalVariable(name: "s", arg: 1, scope: !26, file: !1, line: 10, type: !13)
!30 = !DILocation(line: 0, scope: !26)
!31 = !DILocation(line: 11, column: 5, scope: !26)
!32 = !DILocation(line: 12, column: 1, scope: !26)
