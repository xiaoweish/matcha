MATCHA_HW_TEST_SRC := $(MATCHA_SRC_DIR)/sw/hw_tests
MATCHA_HW_TEST_OUT := $(MATCHA_OUT_DIR)/sw/hw_tests

GCC := $(CACHE)/toolchain/bin/riscv32-unknown-elf-gcc
OPENTITAN := $(ROOTDIR)/hw/opentitan-upstream

all: $(MATCHA_HW_TEST_OUT)/matcha_hw_test.elf

$(MATCHA_HW_TEST_OUT):
	mkdir -p $(MATCHA_HW_TEST_OUT)

$(MATCHA_HW_TEST_OUT)/flash_crt.S.o: $(MATCHA_HW_TEST_SRC)/flash_crt.S | $(MATCHA_HW_TEST_OUT)
	$(GCC) -march=rv32imac -mabi=ilp32 -g -c $< -o $@

$(MATCHA_HW_TEST_OUT)/crt.S.o: $(OPENTITAN)/sw/device/lib/crt/crt.S | $(MATCHA_HW_TEST_OUT)
	$(GCC) -march=rv32imac -mabi=ilp32 -g -c $< -o $@

$(MATCHA_HW_TEST_OUT)/main.o: $(MATCHA_HW_TEST_SRC)/main.c | $(MATCHA_HW_TEST_OUT)
	$(GCC) -march=rv32imac -mabi=ilp32 -g -std=gnu11 -c $< -o $@

$(MATCHA_HW_TEST_OUT)/matcha_hw_test.elf: \
		$(MATCHA_HW_TEST_OUT)/flash_crt.S.o \
		$(MATCHA_HW_TEST_OUT)/crt.S.o \
		$(MATCHA_HW_TEST_OUT)/main.o \
		| $(MATCHA_HW_TEST_OUT)
	$(GCC) -Wl,-L$(MATCHA_SRC_DIR) -Wl,-L$(OPENTITAN) -g -nostartfiles -static -nostdlib -Wl,-Tflash_link.ld $^ -o $@
