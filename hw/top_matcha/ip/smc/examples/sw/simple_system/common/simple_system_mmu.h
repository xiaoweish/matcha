// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#ifndef SIMPLE_SYSTEM_MMU_H
#define SIMPLE_SYSTEM_MMU_H

#include <stdbool.h>
#include <assert.h>

#include "simple_system_common.h"
#include <stdio.h>

// ====== Definitions ======
#define SATP_MODE                   31

#define PAGE_SIZE                   4
#define MSTATUS_MPP_PRIV_S          11
#define MSTATUS_MPRV_BIT            17
#define MSTATUS_MXR_BIT             19
#define MSTATUS_TVM_BIT             20
#define MSTATUS_TSR_BIT             22
#define PPN_WIDTH                   22
#define ASID_WIDTH                  0xFF
#define ASID_VALUE                  0x1
#define RV32_PHY_ADDR_SHIFT         2
#define PAGE_OFFSET                 12

#define MIP_SSIP                    1
#define MIP_MSIP                    3
#define MIP_STIP                    5
#define MIP_MTIP                    7
#define MIP_SEIP                    9
#define MIP_MEIP                    11

#define PTE_PPN1_SHIFT              20
#define PTE_PPN0_SHIFT              10
#define PTE_RSW_SHIFT               8
#define PTE_D_BIT                   7
#define PTE_A_BIT                   6
#define PTE_G_BIT                   5
#define PTE_U_BIT                   4
#define PTE_X_BIT                   3
#define PTE_W_BIT                   2
#define PTE_R_BIT                   1
#define PTE_V_BIT                   0

#define EXC_CODE_MTIMER             7


// ====== Bit Masks ======
#define SATP_MODE_MASK              0x80000000

#define MIP_SSIP_MASK               (1 << MIP_SSIP)
#define MIP_MSIP_MASK               (1 << MIP_MSIP)
#define MIP_STIP_MASK               (1 << MIP_STIP)
#define MIP_MTIP_MASK               (1 << MIP_MTIP)
#define MIP_SEIP_MASK               (1 << MIP_SEIP)
#define MIP_MEIP_MASK               (1 << MIP_MEIP)

#define MSTATUS_MPP_MASK            0x00001800
#define MSTATUS_MPIE_MASK           0x00000003
#define MSTATUS_MIE_MASK            MIP_MSIP_MASK
#define MSTATUS_SIE_MASK            MIP_SSIP_MASK


#define VPN1_MASK 0xFFC00000
#define VPN0_MASK 0x003FF000

#define SATP_PPN                    0x003FFFFF
#define SATP_ASID                   0x7FC00000

#define EXC_STORE_PAGE_FAULT        0x0000000F

// Since we always truncate upper 2 bits of Sv2 PA, mask is 10 bits and not 12.
#define PTE_PPN1_ADDR_MASK          0xFFC00000
#define PTE_PPN0_ADDR_MASK          0x003FF000

#define PTE_PPN1_ENTRY_MASK         0xFFF00000
#define PTE_PPN0_ENTRY_MASK         0x000FFC00

#define PTE_FLAGS_MASK              0x000003FF
#define PTE_RSW_MASK                0x00000300
#define PTE_D_BIT_MASK              (1 << PTE_D_BIT)
#define PTE_A_BIT_MASK              (1 << PTE_A_BIT)
#define PTE_G_BIT_MASK              (1 << PTE_G_BIT)
#define PTE_U_BIT_MASK              (1 << PTE_U_BIT)
#define PTE_X_BIT_MASK              (1 << PTE_X_BIT)
#define PTE_W_BIT_MASK              (1 << PTE_W_BIT)
#define PTE_R_BIT_MASK              (1 << PTE_R_BIT)
#define PTE_V_BIT_MASK              (1 << PTE_V_BIT)


// ====== Addresses ======

/*
 * RAM   : 0x00100000 - 0x001F8000
 * STACK : 0x00130000 - 0x00137FFF
 *
 * SIM   : 0x00020000 - 0x00020008
 *
 * Above is system memory map but RAM IP used is 32M
 * so we can technically use memory outside of the RAM
 * address range defined in the linker script.
*/

#define PTE_LVL1_ADDR_BASE          0x00110000
#define PTE_LVL2_ADDR_BASE          0x00480000
#define PTE_LVL2_ADDR_BASE_PTR      0x00120000
#define SUPERPAGE_ADDR_BASE         0x00800000

#define INSTR_ADDR_BASE             0x00100000
#define STACK_ADDR_BASE             0x00137000
#define SIM_ADDR_BASE               0x00020000
#define BOUND_ADDR_BASE             0x00101000
#define X_ONLY_ADDR_BASE            0x00102000
#define PUTS_ADDR_BASE              0x00104000
#define TIMER_ADDR_BASE             0x00105000
#define DEADBEEF_ADDR_BASE          0x00106000
#define BEEFB0BA_ADDR               0x00106004

#define TRAP_HANDLER_BASE           0x00100100
#define ECALL_HANDLER_BASE          0x00100200


// ====== Data Structures ======
typedef struct {
    uint32_t ppn1 : 12;
    uint32_t ppn2 : 10;
    uint32_t rsw  :  2;
    uint32_t d    :  1;
    uint32_t a    :  1;
    uint32_t g    :  1;
    uint32_t u    :  1;
    uint32_t x    :  1;
    uint32_t w    :  1;
    uint32_t r    :  1;
    uint32_t v    :  1;
} PageTableEntry;


// ====== Function Macros ======
#define print_start() \
    puts("Starting "); \
    puts(__func__); \
    puts("...\n");

#define print_end() \
    puts("Finished "); \
    puts(__func__); \
    puts("\n");

#define load_lvl1_pte(addr, content) \
    DEV_WRITE((PTE_LVL1_ADDR_BASE | \
             ((addr & PTE_PPN1_ADDR_MASK) >> PTE_PPN1_SHIFT)), content);

#define load_lvl2_pte(addr, content) \
    DEV_WRITE((PTE_LVL2_ADDR_BASE | \
             ((addr & PTE_PPN0_ADDR_MASK) >> PTE_PPN0_SHIFT)), content);


// ====== CSR-related Functions ======
uint32_t get_csr_mcause();
uint32_t get_csr_mstatus();
uint32_t get_csr_satp();
uint32_t get_csr_sepc();
uint32_t get_csr_sscratch();
uint32_t get_csr_sstatus();

void set_csr_satp(uint32_t val);
void set_csr_sscratch(uint32_t val);
void set_csr_sstatus(uint32_t val);
void set_satp_asid(uint32_t val);


// ====== MMU-related Functions ======
void mmode_to_smode();
bool is_paging_enabled();
void set_main_satp();
void set_sim_satp();
void enable_paging();
void disable_paging();
void clear_satp();
void setup_ecall_handler();
void setup_mtvec_handler();
void setup_stvec_handler();
uint32_t pte_read(uint32_t addr);
void populate_ptes();
void setup_default_lvl1_pte(uint32_t *pte);
void setup_default_lvl2_pte(uint32_t *pte);


// ====== Tests ======
void test_sscratch();
void test_sstatus();
void test_asid();
void test_sfence();
void test_paging_toggle();
void test_jump_after_ptw();
void test_superpage();
void test_illegal_smode();
void test_smode_wfi();
void test_smode_irqs();
void test_pte_lsu_perms();

void test_lr_sc();


// ====== Trap Handlers ======
void testing_exc_handler();
void testing_trap_handler();
void wfi_int_handler();
void smode_ext_int_handler();
void smode_sw_int_handler();

#endif
