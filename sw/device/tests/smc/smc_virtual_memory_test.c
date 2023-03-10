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

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t smc_uart;

static void smode_fn(void) { test_status_set(kTestStatusPassed); }

// Add a page table entry for a megapage, which maps
// a 4MB region in virtual memory.
static void machine_map_megapage(void *paddr, void *vaddr, uint32_t *pt) {
  uint32_t page = (uint32_t)vaddr >> 22;
  uint32_t leaf = (((uint32_t)paddr & 0xFFFFFC00) >> 2) | 0xCF;
  pt[page] = leaf;
}

// Simple trampoline that loads SATP, enables VM and returns to supervisor mode.
static __attribute__((naked)) void trampoline(uint32_t a0_smode,
                                              uint32_t a1_satp) {
  asm volatile(
      ".option push\n"
      ".option norelax\n"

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
                                    }));
  base_uart_stdout(&smc_uart);

  LOG_INFO("Hello from the SMC!");

  // Map our code space and UART peripheral.
  // Both are mapped such that the virtual addresses
  // and physical addresses are the same, but this still
  // causes address translation to happen.
  machine_map_megapage((void *)0x50000000, (void *)0x50000000,
                       (uint32_t *)supervisor_l1pt);
  machine_map_megapage((void *)0x54000000, (void *)0x54000000,
                       (uint32_t *)supervisor_l1pt);

  // Calculate the value of the SATP register.
  // We enable SV32 virtual memory, and store the page
  // containing our page tables.
  uint32_t satp = (uint32_t)(0x1llu << 31) | ((uint32_t)supervisor_l1pt >> 12);

  // Execute smode_fn in supervisor mode, after enabling virtual memory.
  trampoline((uint32_t)smode_fn, (uint32_t)satp);
  __builtin_unreachable();
}
