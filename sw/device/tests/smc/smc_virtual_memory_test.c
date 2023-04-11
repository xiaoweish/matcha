// Copyright 2023 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

#define CAUSE_USER_ECALL (0x8)
#define PAGE_SIZE 0x1000
uint32_t supervisor_l1pt[PAGE_SIZE / sizeof(uint32_t)]
    __attribute__((aligned(PAGE_SIZE)));
uint32_t supervisor_l2pt[PAGE_SIZE / sizeof(uint32_t)]
    __attribute__((aligned(PAGE_SIZE)));
uint32_t user_l2pt[PAGE_SIZE / sizeof(uint32_t)]
    __attribute__((aligned(PAGE_SIZE)));

extern uint32_t __VIRTUAL_ROM;
extern uint32_t __virtual_start;
extern uint32_t __virtual_end;
extern uint32_t __SUPER_VIRTUAL_ROM;
extern uint32_t __super_virtual_start;
extern uint32_t __super_virtual_end;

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

// Generate 2-level page table entries to cover a specified region.
static void machine_map_region(uint32_t paddr, uint32_t vaddr_start,
                               uint32_t vaddr_end, uint32_t *l1pt,
                               uint32_t *l2pt, bool user) {
  CHECK((vaddr_start % PAGE_SIZE) == 0);
  CHECK((paddr % PAGE_SIZE) == 0);

  uint32_t ppn1 = vaddr_start >> 22;
  uint32_t pte_lvl1 = (((uint32_t)l2pt & 0xFFFFFC00U) >> 2) | 1;
  l1pt[ppn1] = pte_lvl1;
  uint32_t page_count = vaddr_end - vaddr_start;
  page_count = (page_count + (PAGE_SIZE - 1)) & ~(PAGE_SIZE - 1);
  page_count /= PAGE_SIZE;
  for (int i = 0; i < page_count; ++i) {
    uint32_t paddr_l2 = paddr + (PAGE_SIZE * i);
    uint32_t vaddr_l2 = vaddr_start + (PAGE_SIZE * i);
    uint32_t ppn1_2 = vaddr_l2 >> 22;
    uint32_t ppn0_2 = (vaddr_l2 >> 12) & 0x3FF;
    uint32_t pte_lvl2 = ((paddr_l2 & 0xFFFFFC00) >> 2);
    if (user) {
      pte_lvl2 |= 0xDF;
    } else {
      pte_lvl2 |= 0xCF;
    }
    l2pt[ppn0_2] = pte_lvl2;
  }
}

// Simple method for U-mode. Simply does an ecall.
// Due to how we configure delegation in main, this ecall will
// be handled by S-mode.
__attribute__((section(".virtual"))) static void umode_fn(void) {
  asm volatile(
      ".option push \n"
      ".option norvc \n"
      "ecall \n"
      ".option pop \n");
}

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
// Passes a virtual function address to the U-mode trampoline.
static __attribute__((section(".super_virtual"))) void smode_fn(void) {
  umode_trampoline((uint32_t)umode_fn);
}

// S-mode trap handler.
// We simply ecall into M-mode.
static __attribute__((section(".super_virtual")))
__attribute__((naked, aligned(256))) void
stvec(void) {
  asm volatile(
      ".option push \n"
      ".option norvc \n"
      "ecall \n"
      ".option pop \n");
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
  machine_map_megapage((void *)TOP_MATCHA_RAM_SMC_BASE_ADDR,
                       (void *)TOP_MATCHA_RAM_SMC_BASE_ADDR,
                       (uint32_t *)supervisor_l1pt);
  machine_map_megapage((void *)TOP_MATCHA_SMC_UART_BASE_ADDR,
                       (void *)TOP_MATCHA_SMC_UART_BASE_ADDR,
                       (uint32_t *)supervisor_l1pt);

  // Set up 2-level page tables, one set for user-mode and one set for
  // supervisor-mode.
  machine_map_region((uint32_t)&__VIRTUAL_ROM, (uint32_t)&__virtual_start,
                     (uint32_t)&__virtual_end, supervisor_l1pt, user_l2pt,
                     true);
  machine_map_region(
      (uint32_t)&__SUPER_VIRTUAL_ROM, (uint32_t)&__super_virtual_start,
      (uint32_t)&__super_virtual_end, supervisor_l1pt, supervisor_l2pt, false);

  // Calculate the value of the SATP register.
  // We enable SV32 virtual memory, and store the page
  // containing our page tables.
  uint32_t satp = (uint32_t)(0x1llu << 31) | ((uint32_t)supervisor_l1pt >> 12);

  // Delegate U-mode ecalls to S-mode.
  uint32_t medeleg = (1 << CAUSE_USER_ECALL);

  // Execute smode_fn in supervisor mode, after enabling virtual memory.
  trampoline((uint32_t)smode_fn, (uint32_t)satp, (uint32_t)medeleg,
             (uint32_t)stvec);
  __builtin_unreachable();
}
