// Copyright 2023 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

#define PAGE_SIZE 0x1000
uint32_t supervisor_l1pt[PAGE_SIZE / sizeof(uint32_t)]
    __attribute__((aligned(PAGE_SIZE)));
uint32_t supervisor_l2pt[PAGE_SIZE / sizeof(uint32_t)]
    __attribute__((aligned(PAGE_SIZE)));

const uint32_t paddr = TOP_MATCHA_RAM_SMC_BASE_ADDR;
const uint32_t vaddr = 0x10000;

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t smc_uart;

// Overrides the default supervisor ecall handler.
// From here, we will set the test pass.
void ottf_supervisor_ecall_handler(void) { test_status_set(kTestStatusPassed); }

// Add a page table entry for a megapage, which maps
// a 4MB region in virtual memory.
static void machine_map_megapage(void *paddr, void *vaddr, uint32_t *pt) {
  uint32_t page = (uint32_t)vaddr >> 22;
  uint32_t leaf = (((uint32_t)paddr & 0xFFFFFC00) >> 2) | 0xCF;
  pt[page] = leaf;
}

// Simple method for U-mode. Simply does an ecall.
// Due to how we configure delegation in main, this ecall will
// be handled by S-mode.
static void umode_fn(void) { asm volatile("ecall"); }

// Trampoline that drops into U-mode, at the given address.
static __attribute__((naked)) void umode_trampoline(uint32_t a0_umode_fn) {
  asm volatile(
      ".option push\n"
      ".option norelax\n"

      "csrw sepc, a0\n"
      "sret\n"
      ".option pop\n"
      :
      :
      : "memory");
}

// Function that will execute in S-mode.
// Calculates a virtual address for U-mode, and passes this to the trampoline.
static void smode_fn(void) {
  uint32_t umode_vptr = (uint32_t)umode_fn - paddr + vaddr;
  umode_trampoline(umode_vptr);
}

// S-mode trap handler.
// We simply ecall into M-mode.
static __attribute__((naked, aligned(256))) void stvec(void) {
  asm volatile("ecall");
}

// Trampoline that writes the page table base, exception delegation, and S-mode
// trap vector. Afterwards, returns into supervisor mode.
static __attribute__((naked)) void trampoline(uint32_t a0_smode_fn,
                                              uint32_t a1_satp,
                                              uint32_t a2_medeleg,
                                              uint32_t a3_stvec) {
  asm volatile(
      ".option push\n"
      ".option norelax\n"

      "csrw medeleg, a2\n"
      "csrw stvec, a3\n"
      "csrw satp, a1\n"
      "sfence.vma\n"

      "li x1, 0x0000080a\n"
      "csrw mstatus, x1\n"
      "csrw mepc, a0\n"
      "mret\n"
      ".option pop\n"
      :
      :
      : "memory");
}

void _ottf_main(void) {
  test_status_set(kTestStatusInTest);

  CHECK_DIF_OK(dif_uart_init(
      mmio_region_from_addr(TOP_MATCHA_SMC_UART_BASE_ADDR), &smc_uart));
  CHECK_DIF_OK(
      dif_uart_configure(&smc_uart, (dif_uart_config_t){
                                        .baudrate = kUartBaudrate,
                                        .clk_freq_hz = kClockFreqPeripheralHz,
                                        .parity_enable = kDifToggleDisabled,
                                        .parity = kDifUartParityEven,
                                        .tx_enable = kDifToggleEnabled,
                                        .rx_enable = kDifToggleDisabled,
                                    }));
  base_uart_stdout(&smc_uart);

  // Map our code space and UART peripheral.
  // Both are mapped such that the virtual addresses
  // and physical addresses are the same, but this still
  // causes address translation to happen.
  machine_map_megapage((void *)paddr, (void *)paddr,
                       (uint32_t *)supervisor_l1pt);
  machine_map_megapage((void *)TOP_MATCHA_SMC_UART_BASE_ADDR,
                       (void *)TOP_MATCHA_SMC_UART_BASE_ADDR,
                       (uint32_t *)supervisor_l1pt);

  // Set up 2-level page tables, that are configured to allow user-mode access.
  uint32_t ppn1 = vaddr >> 22;
  uint32_t ppn0 = (vaddr >> 12) & 0x3FF;
  uint32_t pte_lvl1 = (((uint32_t)&supervisor_l2pt[0] & 0xFFFFFC00U) >> 2) | 1;
  supervisor_l1pt[ppn1] = pte_lvl1;
  for (int i = 0; i < 1024; ++i) {
    uint32_t paddr2 = paddr + (PAGE_SIZE * i);
    uint32_t vaddr2 = vaddr + (PAGE_SIZE * i);
    uint32_t ppn1_2 = vaddr2 >> 22;
    uint32_t ppn0_2 = (vaddr2 >> 12) & 0x3FF;
    uint32_t pte_lvl2 = ((paddr2 & 0xFFFFFC00) >> 2) | 0xDF;
    supervisor_l2pt[ppn0_2] = pte_lvl2;
  }

  // Calculate the value of the SATP register.
  // We enable SV32 virtual memory, and store the page
  // containing our page tables.
  uint32_t satp = (uint32_t)(0x1llu << 31) | ((uint32_t)supervisor_l1pt >> 12);
  uint32_t medeleg = 1 << 8;

  // Execute smode_fn in supervisor mode, after enabling virtual memory.
  trampoline((uint32_t)smode_fn, (uint32_t)satp, (uint32_t)medeleg,
             (uint32_t)stvec);
  __builtin_unreachable();
}
