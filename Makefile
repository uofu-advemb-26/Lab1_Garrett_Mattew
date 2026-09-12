PICO_TOOLCHAIN_PATH?=/usr/bin
CPP=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-cpp

main.s: main.c
	$(CC) -S main.c

%.s: %.c
	$(CC) -S $<

%.o: %.s
	$(AS) $< -o $@

hello.txt:
	echo "hello world!" > hello.txt

clean:
	rm -f main.s main.i hello.txt *.o

.PHONY: clean
