run:
	lli main.ll

build:
	llc -filetype=obj main.ll -o main.o && clang main.o -o main 

build-all:
	llc -filetype=obj main.ll -o main.o && clang main.o -o main-arm
	llc -march=x86-64 main.ll -o main.o && clang main.o -o main-x86-64
