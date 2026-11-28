CC=i686-w64-mingw32-gcc
CC_64=x86_64-w64-mingw32-gcc
CFLAGS=-O1 -fno-jump-tables -shared -Wall -Wno-pointer-arith

.PHONY: all x86 x64 clean

all: x86 x64

bin:
	mkdir -p bin

x86: bin
	$(CC) -DWIN_X86 $(CFLAGS) -c src/main.c -o bin/main.x86.o
	$(CC) -DWIN_X86 $(CFLAGS) -c src/obj1.c -o bin/obj1.x86.o
	$(CC) -DWIN_X86 $(CFLAGS) -c src/obj2.c -o bin/obj2.x86.o
	$(CC) -DWIN_X86 $(CFLAGS) -c src/obj3.c -o bin/obj3.x86.o

x64: bin
	$(CC_64) -DWIN_X64 $(CFLAGS) -c src/main.c -o bin/main.x64.o
	$(CC_64) -DWIN_X64 $(CFLAGS) -c src/obj1.c -o bin/obj1.x64.o
	$(CC_64) -DWIN_X64 $(CFLAGS) -c src/obj2.c -o bin/obj2.x64.o
	$(CC_64) -DWIN_X64 $(CFLAGS) -c src/obj3.c -o bin/obj3.x64.o

clean:
	rm -rf bin
