/* Copyright lowRISC contributors. */
/* Licensed under the Apache License, Version 2.0, see LICENSE for details. */
/* SPDX-License-Identifier: Apache-2.0 */

/**
 * Partial linker script for chip memory configuration with CHERIoT.
 * NB: ROM is super-sized (for now) to deal with bloat
 * NB: 2nd-level boot goes to RAM because eFLASH is untagged
 * NB: RAM is partitioned into:
 *   ram_rom - memory used by the boot rom (e.g. data, bss, stack)
 *   ram_main - loaded 2nd-level firmware
 */
MEMORY {
  ram_ret_aon(rwx) : ORIGIN = 0x40600000, LENGTH = 0x1000
  eflash(rx) : ORIGIN = 0x20000000, LENGTH = 0x100000
  ram_main(rwx) : ORIGIN = 0x10000000, LENGTH = 0x300000
  ram_rom(rw) : ORIGIN = 0x10300000, LENGTH = 0x100000
  rom(rx) : ORIGIN = 0x00008000, LENGTH = 0xc000
  ram_ml_dmem(rwx) : ORIGIN = 0x5A000000, LENGTH = 0x400000
}

/**
 * Stack at the top of ram_rom.
 */
_stack_size = 16384;
_stack_end = ORIGIN(ram_rom) + LENGTH(ram_rom);
_stack_start = _stack_end - _stack_size;

/**
 * Size of the `.static_critical` section at the bottom of the main SRAM (in
 * bytes).
 * NB: non-CHERIoT is 8132
 */
_static_critical_size = 8312;

/**
 * `.chip_info` at the top of ROM.
 */
_chip_info_size = 128;
_chip_info_end   = ORIGIN(rom) + LENGTH(rom);
_chip_info_start = _chip_info_end - _chip_info_size;
