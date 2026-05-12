NASM ?= nasm
CXX ?= g++

NOC_DIR := NoC
NOC_BIN := $(NOC_DIR)/bin
NOC_IMG := $(NOC_DIR)/img/dragonos.img

.PHONY: all asm image cpp clean run

all: asm image cpp

asm: $(NOC_BIN)/bootloader.bin $(NOC_BIN)/kernel.bin $(NOC_BIN)/window.bin

$(NOC_BIN)/bootloader.bin: $(NOC_DIR)/bootloader.asm
	@mkdir -p $(NOC_BIN)
	$(NASM) -f bin $< -o $@

$(NOC_BIN)/kernel.bin: $(NOC_DIR)/kernel.asm $(NOC_DIR)/Hardware/*.lib
	@mkdir -p $(NOC_BIN)
	cd $(NOC_DIR) && $(NASM) -f bin kernel.asm -o bin/kernel.bin

$(NOC_BIN)/window.bin: $(NOC_DIR)/window.asm $(NOC_DIR)/Hardware/*.lib
	@mkdir -p $(NOC_BIN)
	cd $(NOC_DIR) && $(NASM) -f bin window.asm -o bin/window.bin

image: asm
	@mkdir -p $(NOC_DIR)/img
	dd if=/dev/zero of=$(NOC_IMG) bs=512 count=2880 status=none
	dd if=$(NOC_BIN)/bootloader.bin of=$(NOC_IMG) bs=512 seek=0 conv=notrunc status=none
	dd if=$(NOC_BIN)/kernel.bin of=$(NOC_IMG) bs=512 seek=1 conv=notrunc status=none
	dd if=$(NOC_BIN)/window.bin of=$(NOC_IMG) bs=512 seek=5 conv=notrunc status=none

cpp:
	cd WithCPP && $(NASM) -f bin bootloader.asm -o /tmp/dragonos_cpp_bootloader.bin
	$(CXX) -ffreestanding -fno-exceptions -fno-rtti -c WithCPP/kernel.cpp -o /tmp/dragonos_kernel_cpp.o

run: image
	qemu-system-i386 -drive format=raw,file=$(NOC_IMG)

clean:
	rm -f $(NOC_BIN)/bootloader.bin $(NOC_BIN)/kernel.bin $(NOC_BIN)/window.bin $(NOC_IMG)
