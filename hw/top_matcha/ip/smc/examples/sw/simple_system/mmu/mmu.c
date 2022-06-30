// Copyright Google LLC.

// Create simple program to test address translation with MMU.
// NOPs as defined in the spec (addi x0, x0, 0) appear as
// compressed instructions if the C extension is enabled.

#include "simple_system_common.h"
#include "simple_system_mmu.h"
#include <assert.h>


int main(int argc, char **argv) {
  setup_ecall_handler();
  populate_ptes();

  // Perform write for later atomics tests in VA
  DEV_WRITE(DEADBEEF_ADDR_BASE, 0xDEADBEEF);

  // Set SATP and begin MMU tests
  asm volatile("csrs satp, %0\n" : : "r"(0x00400110));
  enable_paging();
  mmode_to_smode();
  test_asid();
  test_paging_toggle();
  test_sscratch();
  test_sstatus();
  test_jump_after_ptw();
  test_sfence();
  test_superpage();
  test_illegal_smode();
  test_smode_wfi();
  test_smode_irqs();

  // Test iPTW on an IRQ that's taken. This is done here since main and trap
  // handler have different addresses that force a PTW.
  asm volatile("sfence.vma\n");
  asm volatile("csrs sie, %0\n" : : "r"(MIP_SSIP_MASK));

  test_pte_lsu_perms();

  // Perform LR/SC test and perform PTW on VA
  test_lr_sc();

  puts("Exiting main");

  return 0;
}
