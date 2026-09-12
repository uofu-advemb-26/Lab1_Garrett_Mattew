PICO_TOOLCHAIN_PATH?=/usr/bin
CPP=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-cpp

main.i: main.c
	$(CPP) main.c > main.i

main.s: main.i
	$(CC) -S main.i

main.o: main.s
	$(AS) main.s -o main.o

second.s: second.c
	$(CC) -S second.c

second.o: second.s
	$(AS) second.s -o second.o

hello.txt:
	echo "hello world!" > hello.txt

clean:
	rm -f main.i hello.txt

.PHONY: clean
