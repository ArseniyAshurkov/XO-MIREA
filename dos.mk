dos:
	lua compile.lua
	gcc -m16 -Os -march=i386 -ffreestanding -fno-pic -fno-pie -fno-stack-protector -S dos.c -o dos.s
	as --32 dos.s -o dos.o
	ld -m i386pe --image-base 0 -T dos.ld dos.o -o dos.tmp
	objcopy -O binary -j .text dos.tmp XO.COM
	lua checkdos.lua
