; Simple hello world in LLVM IR

declare i32 @printf(i8*, ...)

@msg = constant [14 x i8] c"Hello World!\0A\00"

define i32 @main() {
entry:
    %ptr = getelementptr [14 x i8], [14 x i8]* @msg, i64 0, i64 0
    call i32 (i8*, ...) @printf(i8* %ptr)
    ret i32 0
}
