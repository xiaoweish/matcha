// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0


#include "simple_system_common.h"
#include "simple_system_mmu.h"

// ====== CSR-related functions ======

uint32_t get_csr_mcause() {
    uint32_t result;
    asm volatile("csrr %0, scause;" : "=r"(result));
    return result;
}

uint32_t get_csr_mstatus() {
    uint32_t result;
    asm volatile("csrr %0, mstatus;" : "=r"(result));
    return result;
}

uint32_t get_csr_satp() {
    uint32_t result;
    asm volatile("csrr %0, satp;" : "=r"(result));
    return result;
}

uint32_t get_csr_sepc() {
    uint32_t result;
    asm volatile("csrr %0, sepc;" : "=r"(result));
    return result;
}

uint32_t get_csr_sscratch() {
    uint32_t result;
    asm volatile("csrr %0, sscratch;" : "=r"(result));
    return result;
}

uint32_t get_csr_sstatus() {
    uint32_t result;
    asm volatile("csrr %0, sstatus;" : "=r"(result));
    return result;
}



void set_csr_satp(uint32_t val) {
    asm volatile("csrw satp, %0\n" : : "r"(val));
}

void set_csr_sscratch(uint32_t val) {
    asm volatile("csrw sscratch, %0\n" : : "r"(val));
}

void set_csr_sstatus(uint32_t val) {
    asm volatile("csrw sstatus, %0\n" : : "r"(val));
}

void set_satp_asid(uint32_t val) {
    // Max ASID width is 9 bits wide
    assert(val < 512);

    uint32_t result, asid;

    asid = val << PPN_WIDTH;
    asm volatile("csrr %0, satp" : "=r"(result));

    result &= ~SATP_ASID;
    result |= asid;

    puts("-Setting ASID to: ");
    puthex(val);
    puts("\n");
    asm volatile("csrw satp, %0\n" : : "r"(result));

    asm volatile("csrr %0, satp" : "=r"(result));
    assert(((result & SATP_ASID) >> PPN_WIDTH) == val);
}


// ====== MMU-related functions ======

void mmode_to_smode() {
    print_start();

    uint32_t result;

    // Set MPP to S mode
    asm volatile("csrr %0, mstatus" : "=r"(result));
    result &= ~MSTATUS_MPP_MASK;
    result |= (1 << MSTATUS_MPP_PRIV_S);
    asm volatile("csrw mstatus, %0\n" : : "r"(result));

    // Set MEPC to change PC after running MRET
    asm volatile("csrw mepc, %0\n" : : "r"(__builtin_return_address(0)));

    print_end();
    // Send MRET to get to S-mode and manually fix SP. RISC-V spec requires
    // the SP to grow downward and be 16-byte aligned.
    asm volatile("lw ra,16(sp)");
    asm volatile("addi sp,sp,16");
    asm volatile("mret\n");
    __builtin_unreachable();
}

bool is_paging_enabled() {
    uint32_t result;
    uint32_t mode;
    asm volatile("csrr %0, satp" : "=r"(result));

    mode = result & (1 << SATP_MODE);
    return ((mode == 0x80000000) ? true : false);
}

void set_main_satp() {
    set_csr_satp(0x80000130);
}

void set_sim_satp() {
    is_paging_enabled() ? set_csr_satp(0x80000120) : set_csr_satp(0x00000120);

}

void enable_paging() {
    asm volatile("csrs satp, %0\n" : : "r"(0x80000000));
}

void disable_paging() {
    uint32_t result;
    asm volatile("csrr %0, satp" : "=r"(result));
    result &= ~SATP_MODE_MASK;
    set_csr_satp(result);
}

void clear_satp() {
    set_csr_satp(0);
}

void setup_ecall_handler() {
    asm volatile("csrw mtvec, %0\n" : : "r"(ECALL_HANDLER_BASE));
}

void setup_mtvec_handler() {
    asm volatile("csrw mtvec, %0\n" : : "r"(TRAP_HANDLER_BASE));
}

void setup_stvec_handler() {
    asm volatile("csrw stvec, %0\n" : : "r"(TRAP_HANDLER_BASE));
}

uint32_t pte_read(uint32_t addr) {
    uint32_t result;
    result = DEV_READ(addr, 0);
    return result;
}

void populate_ptes() {

    uint32_t pte_lvl1_content, pte_lvl2_content;

    // Load PTEs for instruction addresses (VPN=00100)
    setup_default_lvl1_pte(&pte_lvl1_content);
    pte_lvl1_content |= PTE_LVL2_ADDR_BASE_PTR;

    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= INSTR_ADDR_BASE;

    load_lvl1_pte(INSTR_ADDR_BASE, pte_lvl1_content);
    load_lvl2_pte(INSTR_ADDR_BASE, pte_lvl2_content);

    // Load leaf PTE for stack (VPN=00137)
    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= STACK_ADDR_BASE
                     |  PTE_D_BIT_MASK;

    load_lvl2_pte(STACK_ADDR_BASE, pte_lvl2_content);

    // Load leaf PTE for sim addr (VPN=00020h)
    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= SIM_ADDR_BASE
                     |  PTE_D_BIT_MASK
                     |  PTE_G_BIT_MASK;

    load_lvl2_pte(SIM_ADDR_BASE, pte_lvl2_content);

    // Load leaf PTE for puts function addr (VPN=00104h)
    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= PUTS_ADDR_BASE;

    load_lvl2_pte(PUTS_ADDR_BASE, pte_lvl2_content);

    // Load leaf PTE for timer (VPN=00105h)
    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= TIMER_ADDR_BASE;

    load_lvl2_pte(TIMER_ADDR_BASE, pte_lvl2_content);

    // Load leaf PTE for address offset boundary (VPN=00101h)
    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= BOUND_ADDR_BASE;

    load_lvl2_pte(BOUND_ADDR_BASE, pte_lvl2_content);

    // Load PTE that's execute only to test LOAD page fault (VPN=00102h)
    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= X_ONLY_ADDR_BASE;
    pte_lvl2_content &= ~(1 << PTE_R_BIT);

    load_lvl2_pte(X_ONLY_ADDR_BASE, pte_lvl2_content);

    // Load PTEs for PTE read during testing (VPN=00480h). Since VPN1 (upper 10 bits) aren't 0s
    // here, we must load a first level PTE.
    setup_default_lvl1_pte(&pte_lvl1_content);
    pte_lvl1_content |=   PTE_LVL2_ADDR_BASE_PTR
                     |    PTE_G_BIT_MASK;

    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= PTE_LVL2_ADDR_BASE
                     |  PTE_G_BIT_MASK;

    load_lvl1_pte(PTE_LVL2_ADDR_BASE, pte_lvl1_content);
    load_lvl2_pte(PTE_LVL2_ADDR_BASE, pte_lvl2_content);

    // Load PTE for superpage testing (VPN=00800). VPN chosen to have unique set of upper
    // 10 physical bits to not collide with other VPNs. In addition to default lvl 1 PTE flags,
    // we also set X,W,R flags to denote a leaf PTE.
    setup_default_lvl1_pte(&pte_lvl1_content);
    pte_lvl1_content |= SUPERPAGE_ADDR_BASE
                     |  PTE_X_BIT_MASK
                     |  PTE_W_BIT_MASK
                     |  PTE_R_BIT_MASK;

    load_lvl1_pte(SUPERPAGE_ADDR_BASE, pte_lvl1_content);
    DEV_WRITE(SUPERPAGE_ADDR_BASE, 0xDEADBEEF);

    // Load PTEs for LR.W/SC.W testing (VPN=00106h)
    setup_default_lvl1_pte(&pte_lvl1_content);
    pte_lvl1_content |= PTE_LVL2_ADDR_BASE_PTR;

    setup_default_lvl2_pte(&pte_lvl2_content);
    pte_lvl2_content |= DEADBEEF_ADDR_BASE
                     |  PTE_D_BIT_MASK;

    load_lvl1_pte(INSTR_ADDR_BASE, pte_lvl1_content);
    load_lvl2_pte(DEADBEEF_ADDR_BASE, pte_lvl2_content);

}

void setup_default_lvl1_pte(uint32_t *pte) {
    (*pte) = 0;

    (*pte) |= PTE_A_BIT_MASK
           |  PTE_V_BIT_MASK;

}

void setup_default_lvl2_pte(uint32_t *pte) {
    (*pte) = 0;

    (*pte) |= PTE_A_BIT_MASK
           |  PTE_X_BIT_MASK
           |  PTE_W_BIT_MASK
           |  PTE_R_BIT_MASK
           |  PTE_V_BIT_MASK;
}


// ====== Tests ======
// Many of these tests assume that we're already in S mode. Thus, reading M mode registers
// causes an illegal instruction to be raised.

void test_sscratch() {
    print_start();
    uint32_t value = 0xDEADBEEF;
    set_csr_sscratch(value);
    assert(get_csr_sscratch() == value);
    print_end();
}

void test_sstatus() {
    print_start();

    // Reading sstatus and mstatus yield different values as sstatus cannot know certain bits
    // in mstatus, even if they're the same register in hardware.
    uint32_t sstatus = get_csr_sstatus();

    // MIE is set high by MRET (in hardware), so reading it should yield 0 after we run
    // mmode_to_smode().
    assert((sstatus & MSTATUS_MPIE_MASK) == 0);

    print_end();
}

void test_asid() {
    print_start();
    uint32_t result;
    // Implemented ASID width should be 8 for testing (defined in ibex_simple_system.core) and
    // set to 1 from main

    // Read ASID value from SATP register
    asm volatile("csrr %0, satp" : "=r"(result));
    puts("-ASID Value: ");
    puthex((result & SATP_ASID) >> PPN_WIDTH);
    puts("\n");

    assert(((result & SATP_ASID) >> PPN_WIDTH) == ASID_VALUE);

    // Read implemented ASID length: write all 1s then perform a read
    asm volatile("csrs satp, %0\n" : : "r"(0x7FC00000));
    asm volatile("csrr %0, satp" : "=r"(result));
    puts("-Implemented ASID Width: ");
    puthex((result & SATP_ASID) >> PPN_WIDTH);
    puts("\n");

    assert(((result & SATP_ASID) >> PPN_WIDTH) == ASID_WIDTH);

    // Read ASID value from SATP register again to verify it hasn't changed
    asm volatile("csrr %0, satp" : "=r"(result));
    assert(((result & SATP_ASID) >> PPN_WIDTH) == ASID_VALUE);

    print_end();
}

void test_sfence() {
    print_start();

    // Test each case of sfence. Since sfence affects the TLB entries
    // instead of PTEs, we don't write back to memory and this cannot
    // run assertions. For now, we'll verify through GTKWave until full DV.

    /*  By the time this test is run, we have the following three DTLB entries:
     *
     *  VPN (20 bits)   ASID    G bit set?
     *  ==================================
     *     00104h         1         N
     *     00020h         1         Y
     *     001FFh         1         N
    */


    // 2. Flush entries on any level with specified ASID (ignore if global bit set).
    // Verified that entries VPN 001FFh and 00104h were evicted.
    asm volatile("li s9, 0x1\n");
    asm volatile("sfence.vma x0, s9\n");

    // 3. Flush leaf entries with specified virtual address
    // Verified that only entry with VPN 00020h was evicted.
    asm volatile("li s9, 0x20\n");
    asm volatile("sfence.vma s9, x0\n");

    // We read a different address here to load TLB with another entry,
    // with all subsequent ASIDs = 2.
    set_satp_asid(2);
    DEV_READ(PTE_LVL2_ADDR_BASE, 0);


    // 4. Flush leaf entries with specified virtual address and ASID (ignore if global bit set)

    /*  After previous flushes and loading another entry, dTLB entry states are:
     *
     *  VPN (20 bits)   ASID    G bit set?
     *  ==================================
     *     001FFh         2         N
     *     00104h         1         N
     *     00020h         1         Y
     *     00480h         2         Y
    */

    // Verified 00480h entry with ASID 2 doesn't flush due to global bit
    asm volatile("li s8, 0x480\n");
    asm volatile("li s9, 0x2\n");
    asm volatile("sfence.vma s8, s9\n");

    // Verified 00104h entry with ASID 1 doesn't flush due to different ASID
    asm volatile("li s8, 0x104\n");
    asm volatile("li s9, 0x2\n");
    asm volatile("sfence.vma s8, s9\n");

    // Verified 00104h entry with ASID 1 flushes
    asm volatile("li s8, 0x104\n");
    asm volatile("li s9, 0x1\n");
    asm volatile("sfence.vma s8, s9\n");

    // Verified 001FFh entry with ASID 2 flushes
    asm volatile("li s8, 0x1FF\n");
    asm volatile("li s9, 0x2\n");
    asm volatile("sfence.vma s8, s9\n");

    // 1. Flush all TLB entries
    // Verified all entries are flushed
    asm volatile("sfence.vma\n");

    // We verify here that when paging is disabled, flushes still update the TLB.
    disable_paging();
    asm volatile("sfence.vma\n");
    enable_paging();

    print_end();
}

void test_paging_toggle() {
    enable_paging();
    disable_paging();
    asm volatile("sfence.vma\n");
    enable_paging();
}

void test_jump_after_ptw() {
    // Flush all entries, forcing a PTW right before a JALR
    print_start();
    asm volatile("sfence.vma\n");
}

void test_superpage() {
    print_start();
    // Since the superpage bit is held in the TLB structure and not in memory,
    // we confirm in GTKWave and check we're able to read the correct value.

    uint32_t pte;

    pte = DEV_READ(SUPERPAGE_ADDR_BASE, 0);
    assert(pte == 0xDEADBEEF);
    print_end();
}

void test_illegal_smode() {

    // test_illegal_smode -> testing_trap_handler ->
    // (test_illegal_smode -> testing_exc_handler) x # of caught instr ->
    // test_illegal_smode

    asm volatile("ecall");

    // Confirmed sfence caught by mstatus
    asm volatile("sfence.vma");

    // Confirmed sret caught by mstatus
    asm volatile("sret");

}

void test_smode_wfi() {
    print_start();

    // We assume that the core sleeps in S mode and the M mode timer interrupt
    // traps to M mode.

    asm volatile("wfi");

    print_end();
}

void test_smode_irqs() {
    print_start();

    setup_stvec_handler();

    // Both SEIP and SSIP bits are hardwired to one, causing the following writes
    // to immediately cause interrupts in S-mode.
    asm volatile("csrs sie, %0\n" : : "r"(MIP_SEIP_MASK));
    asm volatile("csrs sie, %0\n" : : "r"(MIP_SSIP_MASK));

    print_end();
}

void test_pte_lsu_perms() {
    print_start();


    // Perform store operation on timer address (VPN=104h), which was added to TLB during load op.
    // This forces a store page fault in the MMU to be handled in the controller during a DTLB hit.
    DEV_WRITE(TIMER_ADDR_BASE, 0x0);

    // Force a load page fault during a PTW.
    // NOTE: If enabling C extension, non 4 byte aligned compressed load page fault needs
    // to be handled differently (i.e. not just MEPC + 4).
    uint32_t result;
    result = DEV_READ(X_ONLY_ADDR_BASE, 0);

    print_end();
}

void test_lr_sc() {
    print_start();

    uint32_t result;

    // Test lr.w: read contents from addr in s9, storing in s8, and confirming
    // contents and reservation are valid in hardware.
    asm volatile("mv s9, %0\n" : : "r"(DEADBEEF_ADDR_BASE));
    asm volatile("lr.w s8, (s9)\n");

    // Test sc.w completes successfully if there's an outstanding reservation.
    // Confirmed correct success value in s8 (0 is a success, 1 is a failure).

    // Perform PTW during SC.W and confirm register has 0.
    // A failed SC.W will always have 1 since a PTW won't even occur for VA not in the TLB.
    asm volatile("sfence.vma\n");

    asm volatile("li s7, 0xBEEFB0BA\n");
    asm volatile("mv s9, %0\n" : : "r"(BEEFB0BA_ADDR));
    asm volatile("sc.w s8, s7, (s9)\n");

    result = DEV_READ(BEEFB0BA_ADDR, 0);
    assert(result == 0xBEEFB0BA);

    // Test sc.w completes unsuccessfully if there's no outstanding reservation.
    asm volatile("li s7, 0xCAFED00D\n");
    asm volatile("sc.w s8, s7, (s9)\n");

    result = DEV_READ(BEEFB0BA_ADDR, 0);
    assert(result == 0xBEEFB0BA);

    // Confirm a PTW doesn't occur during an SC with no oustanding reservation.
    asm volatile("sfence.vma\n");
    asm volatile("li s7, 0xCAFED00D\n");
    asm volatile("sc.w s8, s7, (s9)\n");

    // Test unconditional store keeps outstanding reservation
    asm volatile("mv s9, %0\n" : : "r"(DEADBEEF_ADDR_BASE));
    asm volatile("lr.w s8, (s9)\n");
    asm volatile("sw s7, 0(s9)\n");  // CAFED00D

    asm volatile("li s7, 0xDEADBEEF\n");
    asm volatile("sc.w s8, s7, (s9)\n");
    result = DEV_READ(DEADBEEF_ADDR_BASE, 0);
    assert(result == 0xDEADBEEF);

    print_end();
}


// ====== Trap Handlers ======

void testing_exc_handler() {

    uint32_t result;

    // Increment MEPC so we don't execute offending instruction again.
    asm volatile("csrr %0, mepc;" : "=r"(result));
    asm volatile("csrw mepc, %0\n" : : "r"(result + 4));
    asm volatile("mret\n");

    __builtin_unreachable();
}

void testing_trap_handler() {
    uint32_t result;

    // Set sfence to be intercepted by mstatus.tvm and
    // sret to be intercepted by mstatus.tsr.
    // Also enable M and S mode interrupts.
    asm volatile("csrr %0, mstatus;" : "=r"(result));
    result |= (1 << MSTATUS_TVM_BIT)
           |  (1 << MSTATUS_TSR_BIT)
           |   MSTATUS_MIE_MASK
           |   MSTATUS_SIE_MASK;
    asm volatile("csrw mstatus, %0\n" : : "r"(result));

    // Set up MIDELEG bits for S-mode IRQ testing
    asm volatile("csrs mideleg, %0\n" : : "r"(MIP_SEIP_MASK));
    asm volatile("csrs mideleg, %0\n" : : "r"(MIP_SSIP_MASK));

    // Enable the M-mode timer
    timer_enable(500);

    // Set up MTVEC for when we handle upcoming instructions.
    setup_mtvec_handler();

    // ECALL saves PC to xEPC, not PC+4 (per spec).
    asm volatile("csrr %0, mepc;" : "=r"(result));
    asm volatile("csrw mepc, %0\n" : : "r"(result + 4));

    asm volatile("lw ra,12(sp)");
    asm volatile("addi sp,sp,16");

    asm volatile("mret\n");
    __builtin_unreachable();
}

void wfi_int_handler() {
    // Disable Timer
    asm volatile("csrc mie, %0\n" : : "r"(0x80));

    // Clear TVM and TSR bits to enable future S mode operations
    asm volatile("csrc mstatus, %0\n" : : "r"(1 << MSTATUS_TVM_BIT));
    asm volatile("csrc mstatus, %0\n" : : "r"(1 << MSTATUS_TSR_BIT));
    asm volatile("sfence.vma\n");

    // Return to instruction after wfi
    asm volatile("mret\n");
    __builtin_unreachable();
}

void smode_ext_int_handler() {
    // Disable SEIP (delegated)
    asm volatile("csrc sie, %0\n" : : "r"(MIP_SEIP_MASK));

    asm volatile("sret\n");
    __builtin_unreachable();
}

void smode_sw_int_handler() {
    // Disable SSIP (delegated)
    asm volatile("csrc sie, %0\n" : : "r"(MIP_SSIP_MASK));

    asm volatile("sret\n");
    __builtin_unreachable();
}
