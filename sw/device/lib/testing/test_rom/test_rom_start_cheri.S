// Copyright 2023 Google LLC
// Copyright lowRISC contributors
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

// CHERIoT version of test_rom_start.
// NB: no puppeteer support

#include "hw/top_matcha/sw/autogen/top_matcha_memory.h"
#include "sw/device/lib/base/macros.h"
#include "sw/device/lib/base/multibits_asm.h"
#include "ast_regs.h"
#include "csrng_regs.h"
#include "edn_regs.h"
#include "entropy_src_regs.h"
#include "otp_ctrl_regs.h"
#include "sensor_ctrl_regs.h"
#include "sram_ctrl_regs.h"

//.include "assembly-helpers.s"

/// Load the absolute address of a symbol.
.macro la_abs reg, symbol
    lui             \reg, %hi(\symbol)
    addi            \reg, \reg, %lo(\symbol)
.endm

/**
 * Helper macro for zeroing a single register.
 * Use c.li to guarantee it's 2 bytes and in the base ISA.
 */
.macro zeroOne reg
	c.li \reg, 0
.endm

/**
 * Helper macro for applying a macro to each argument in a list.  Calls `m`
 * once for each subsequent argument.
 */
.macro forall m rhead rtail:vararg
	\m \rhead
	.ifnb \rtail
	forall \m \rtail
	.endif
.endm

/// Zero all of the registers in a list
.macro zeroRegisters reg1, regs:vararg
	forall zeroOne, \reg1, \regs
.endm


/**
 * Test ROM interrupt vectors.
 *
 * After reset all interrupts are disabled. Only exceptions (interrupt 0) and
 * non-maskable interrupts (interrupt 31) are possible. For simplicity however
 * we just set all interrupt handlers in the Test ROM to use the same handler,
 * which loops forever.
 *
 * Interrupt vectors in Ibex have 32 entries for 32 possible interrupts. The
 * vector must be 256-byte aligned, as Ibex's vectoring mechanism requires that.
 *
 * Note that the Ibex reset handler (entry point) immediately follows this
 * interrupt vector and can be thought of as an extra entry.
 *
 * More information about Ibex's interrupts can be found here:
 *   https://ibex-core.readthedocs.io/en/latest/03_reference/exception_interrupts.html
 */

  // Push Test ROM interrupt vector options.
  .option push

  // Disable RISC-V instruction compression: we need all instructions to
  // be exactly word wide in the interrupt vector.
  .option norvc

  // Disable RISC-V linker relaxation, as it can compress instructions at
  // link-time, which we also really don't want.
  .option norelax

  // NOTE: The "ax" flag below is necessary to ensure that this section
  // is allocated executable space in ROM by the linker.
  .section .vectors, "ax"
  .balign 256
  .global _test_rom_interrupt_vector
  .type _test_rom_interrupt_vector, @function
_test_rom_interrupt_vector:

  // Each jump instruction must be exactly 4 bytes in order to ensure that the
  // entries are properly located.
  .rept 32
  j _test_rom_irq_handler
  .endr

  // Ibex reset vector, the initial entry point after reset. (This falls at IRQ
  // handler 0x80.)
  j _reset_start

  // Set size so this vector can be disassembled.
  .size _test_rom_interrupt_vector, .-_test_rom_interrupt_vector

  // Pop ROM interrupt vector options.
  //
  // Re-enable compressed instructions, linker relaxation.
  .option pop

// -----------------------------------------------------------------------------
/**
 * Test ROM runtime initialization code.
 */

  // NOTE: The "ax" flag below is necessary to ensure that this section
  // is allocated executable space in ROM by the linker.
  .section .crt, "ax"

  /**
   * Entry point after reset. This symbol is jumped to from the handler
   * for IRQ 0x80.
   */
  .balign 4
  .global _reset_start
  .type _reset_start, @function

_reset_start:
  // Set up the trap vector, mostly for debugging
  cspecialr  ca2, mtcc
  la_abs  t0, _test_rom_irq_handler
  csetaddr  ca2, ca2, t0
  cspecialw  mtcc, ca2

  cspecialr ca4, mtdc     // Keep the RW memory root in ca4

  // Set up the stack at the end of RAM. XXX set proper perms
  la_abs  t0, _stack_start
  csetaddr csp, ca4, t0
  la_abs  t1, _stack_end
  sub t1, t1, t0
  csetbounds csp, csp, t1
  cincoffset csp, csp, t1

  // Set up the global pointer. This assumes .bss follows .data.
  la_abs t0, _data_start
  csetaddr cgp, ca4, t0
  la_abs t1, _bss_end
  sub t1, t1, t0
  csetbounds cgp, cgp, t1
  srli t1, t1, 1
  cincoffset cgp, cgp, t1

  // Clobber all writeable registers
//  zeroRegisters  x1, x2, x4, x5, x6, x7, x8, x9, x10, x11, x12, x13, x14, x15

  // Explicit fall-through to `_start`.

  .size _reset_start, .-_reset_start

// -----------------------------------------------------------------------------

  /**
   * Callable entry point for the boot rom.
   *
   * Currently, this zeroes the `.bss` section, copies initial data to
   * `.data`, and then jumps to the program entry point.
   */
  .balign 4
  .global _start
  .type _start, @function
_start:
  cspecialr ca4, mtdc     // Keep the RW memory root in ca4

#if !OT_IS_ENGLISH_BREAKFAST
#if !OTP_IS_RAM
  // Check if AST initialization should be skipped.
  li   t0, (TOP_MATCHA_OTP_CTRL_CORE_BASE_ADDR + \
            OTP_CTRL_SW_CFG_WINDOW_REG_OFFSET)
  cincoffset ca0, ca4, t0
  clw  t0, OTP_CTRL_PARAM_CREATOR_SW_CFG_AST_INIT_EN_OFFSET(ca0)
  li   t1, MULTIBIT_ASM_BOOL4_TRUE
  bne  t0, t1, .L_ast_init_skip

  // Copy the AST configuration from OTP.
  li   t0, (TOP_MATCHA_AST_BASE_ADDR)
  cincoffset   ca0, ca4, t0
  li   t0, (TOP_MATCHA_AST_BASE_ADDR + AST_REGAL_REG_OFFSET + 4)
  cincoffset   ca1, ca4, t0
  li   t0, (TOP_MATCHA_OTP_CTRL_CORE_BASE_ADDR + \
            OTP_CTRL_SW_CFG_WINDOW_REG_OFFSET + \
            OTP_CTRL_PARAM_CREATOR_SW_CFG_AST_CFG_OFFSET)
  cincoffset   ca2, ca4, t0
  cjal crt_section_copy
#else // OTP_IS_RAM
  j .L_ast_init_skip
#endif

  // Wait for AST initialization to complete.
  li   t0, TOP_MATCHA_SENSOR_CTRL_BASE_ADDR
  cincoffset   ca0, ca4, t0
.L_ast_done_loop:
  clw   t0, SENSOR_CTRL_STATUS_REG_OFFSET(ca0)
  srli t0, t0, SENSOR_CTRL_STATUS_AST_INIT_DONE_BIT // no-op as bit index is currently 0
  andi t0, t0, 0x1
  beqz t0, .L_ast_done_loop

.L_ast_init_skip:
  // The following sequence enables the minimum level of entropy required to
  // initialize memory scrambling, as well as the entropy distribution network.
  li t0, TOP_MATCHA_ENTROPY_SRC_BASE_ADDR
  cincoffset ca0, ca4, t0

  // Note for BOOT_ROM initialization the FIPS_ENABLE bit is set to kMultiBitBool4False
  // to prevent the release of FIPS entropy until all the thresholds are set
  li t0, (MULTIBIT_ASM_BOOL4_FALSE << ENTROPY_SRC_CONF_FIPS_ENABLE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_FALSE << ENTROPY_SRC_CONF_ENTROPY_DATA_REG_ENABLE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_FALSE << ENTROPY_SRC_CONF_THRESHOLD_SCOPE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_FALSE << ENTROPY_SRC_CONF_RNG_BIT_ENABLE_OFFSET)
  csw t0, ENTROPY_SRC_CONF_REG_OFFSET(ca0)

  li t0, (MULTIBIT_ASM_BOOL4_TRUE << ENTROPY_SRC_MODULE_ENABLE_MODULE_ENABLE_OFFSET)
  csw t0, ENTROPY_SRC_MODULE_ENABLE_REG_OFFSET(ca0)

  li t0, TOP_MATCHA_CSRNG_BASE_ADDR
  cincoffset ca0, ca4, t0
  li t0, (MULTIBIT_ASM_BOOL4_TRUE << CSRNG_CTRL_ENABLE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_TRUE << CSRNG_CTRL_SW_APP_ENABLE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_TRUE << CSRNG_CTRL_READ_INT_STATE_OFFSET)
  csw t0, CSRNG_CTRL_REG_OFFSET(ca0)

  li t0, TOP_MATCHA_EDN0_BASE_ADDR
  cincoffset ca0, ca4, t0
  li t0, (MULTIBIT_ASM_BOOL4_TRUE << EDN_CTRL_EDN_ENABLE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_TRUE << EDN_CTRL_BOOT_REQ_MODE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_FALSE << EDN_CTRL_AUTO_REQ_MODE_OFFSET) | \
         (MULTIBIT_ASM_BOOL4_FALSE << EDN_CTRL_CMD_FIFO_RST_OFFSET)
  csw t0, EDN_CTRL_REG_OFFSET(ca0)

#if 0
  // Remove address space protections by configuring entry 15 as
  // read-write-execute for the entire address space and then clearing
  // all other entries.
  // NOTE: This should happen before attemting to access any address outside
  // the initial ePMP RX region at reset, e.g. `kDeviceType` which is in
  // .rodata.
  li   t0, (0x9f << 24) // Locked NAPOT read-write-execute.
  csrw pmpcfg3, t0
  li   t0, 0x7fffffff   // NAPOT encoded region covering entire 34-bit address space.
  csrw pmpaddr15, t0
  csrw pmpcfg0, zero
  csrw pmpcfg1, zero
  csrw pmpcfg2, zero
#else
  // No PMP support on CHERIoT. Could use caps to do the equivalent.
#endif
#endif // !OT_IS_ENGLISH_BREAKFAST
  // Scramble and initialize main memory (main SRAM).
  // Memory accesses will stall until initialization is complete.
  // Skip SRAM initialization for DV sim device type, as the testbench handles
  // this to optimize test run times.
  la_abs   a0, kDeviceType
  csetaddr ca0, ca4, a0
  clw   t0, (ca0)
  beqz  t0, .L_sram_init_skip
  li    t0, TOP_MATCHA_SRAM_CTRL_MAIN_REGS_BASE_ADDR
  cincoffset ca0, ca4, t0
  li    t0, (1 << SRAM_CTRL_CTRL_INIT_BIT)
  csw   t0, SRAM_CTRL_CTRL_REG_OFFSET(ca0)

.L_sram_init_skip:
  // Zero out the `.bss` segment.
  la_abs   a0, _bss_start
  csetaddr ca0, ca4, a0
  la_abs   a1, _bss_end
  cjal crt_section_clear

  // Initialize the `.data` segment from the `.idata` segment.
  la_abs   a0, _data_start
  csetaddr ca0, ca4, a0     // dst start
  la_abs   a1, _data_end
  csetaddr ca1, ca4, a1     // dst end
  la_abs   a2, _data_init_start
  csetaddr ca2, ca4, a2     // src start
  cjal crt_section_copy

  // Clobber all temporary registers.
  zeroRegisters t0, t1, t2
  cmove ca0, ca4  // Pass root cap along
  // Clobber all argument registers.
  zeroRegisters a1, a2, a3, a4, a5
  // XXX is stack zero'd?
  // Jump into the C program entry point.
  cjal _boot_start

  // Enter a wait for interrupt loop, the device should reset shortly.
.L_wfi_loop:
  wfi
  j   .L_wfi_loop

  .size _start, .-_start

// -----------------------------------------------------------------------------

  /**
   * Test ROM IRQ/exception handler; loops forever.
   */
  .balign 4
  .section .text
  .global _test_rom_irq_handler
  .type _test_rom_irq_handler, @function
_test_rom_irq_handler:
  wfi
  j _test_rom_irq_handler
  .size _test_rom_irq_handler, .-_test_rom_irq_handler
