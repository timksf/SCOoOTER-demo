SCOOOTER_CLANG ?= clang
SCOOOTER_LLD ?= ld.lld
LLVM_OBJCOPY ?= llvm-objcopy

CFLAGS := --target=riscv32-unknown-elf -march=rv32i_zicsr -mabi=ilp32
CFLAGS += -ffreestanding -fno-builtin -fno-stack-protector -fno-pic
CFLAGS += -msmall-data-limit=0 -mno-relax -O2
CFLAGS += -ffunction-sections -fdata-sections

# The local SEGGER_RTT_Conf.h replaces the one in the submodule's Config folder.
RTT_DIR ?= ../dep/RTT/RTT
CFLAGS += -nostdinc -Ilibc -Irtt -I$(RTT_DIR)

OBJECTS := demo.o demo_start.o trap.o libc.o SEGGER_RTT.o
RTT_HEADERS := $(wildcard libc/*.h) rtt/SEGGER_RTT_Conf.h $(wildcard $(RTT_DIR)/*.h)

.PHONY: all clean

all: demo.hex

demo.o: demo.c $(RTT_HEADERS)
	$(SCOOOTER_CLANG) $(CFLAGS) -c $< -o $@

libc.o: libc/libc.c $(RTT_HEADERS)
	$(SCOOOTER_CLANG) $(CFLAGS) -c $< -o $@

SEGGER_RTT.o: $(RTT_DIR)/SEGGER_RTT.c $(RTT_HEADERS)
	$(SCOOOTER_CLANG) $(CFLAGS) -c $< -o $@

demo_start.o: demo.S
	$(SCOOOTER_CLANG) $(CFLAGS) -c $< -o $@

trap.o: trap.S
	$(SCOOOTER_CLANG) $(CFLAGS) -c $< -o $@

demo.elf: $(OBJECTS) demo.ld
	$(SCOOOTER_LLD) -flavor gnu -m elf32lriscv --gc-sections -T demo.ld $(OBJECTS) -o $@

demo.bin: demo.elf
	$(LLVM_OBJCOPY) -O binary $< $@

demo.hex: demo.bin
	od -An -tx4 -w4 -v $< | tr -d ' ' > $@

clean:
	rm -f $(OBJECTS) demo.elf demo.bin demo.hex
