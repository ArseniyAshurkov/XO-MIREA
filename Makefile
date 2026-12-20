build:
	gcc main.c -o xo

run: build
	set "PATH=tools\lua;%PATH%" && xo.exe

test: build
	set "PATH=tools\lua;%PATH%" && lua tests.lua xo.exe

linux: build
	./xo

test-linux: build
	lua tests.lua ./xo

dos:
	set "PATH=tools\lua;%PATH%" && make -f dos.mk

.PHONY: build run test linux test-linux dos
