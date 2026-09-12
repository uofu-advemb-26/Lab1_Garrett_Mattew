PICO_TOOLCHAIN_PATH?=/usr/bin
CPP=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-cpp
CC=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-gcc                               
AS=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-as
LD=$(PICO_TOOLCHAIN_PATH)/arm-none-eabi-ld
SRC=main.c second.c
OBJS=$(patsubst %.c,%.o,$(SRC))

all: firmware.elf

#main.s: main.c
#	$(CC) -S main.c

%.s: %.c
	$(CC) -S $<

%.o: %.s
	$(AS) $< -o $@

firmware.elf: $(OBJS)
	$(LD) -o $@ $^

hello.txt:
	echo "hello world!" > hello.txt

clean:
	rm -f main.s main.i hello.txt *.o firmware.elf

.PHONY: clean all
