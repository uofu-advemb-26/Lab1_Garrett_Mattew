PICO_TOOLCHAIN_PATH?=/usr/bin
CPP=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-cpp

main.i: main.c
	$(CPP) main.c > main.i

main.s: main.i
	$(CC) -S main.i

%.s: %.c
	$(CC) -S $<

%.o: %.s
	$(AS) $< -o $@

hello.txt:
	echo "hello world!" > hello.txt

clean:
	rm -f main.i hello.txt

.PHONY: clean
