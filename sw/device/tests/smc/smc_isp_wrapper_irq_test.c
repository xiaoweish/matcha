// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// ISP TPG mode with user defined resolution: 120x64, which covers the reg access, two interrupts, dma to dl_mem path.

#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/irq.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

#include "sw/device/lib/dif/dif_isp_wrapper.h"
#include "sw/device/lib/dif/dif_rv_plic.h"

#include "hw/top_matcha/sw/autogen/top_matcha.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t smc_uart;
static dif_isp_wrapper_t isp_wrapper;
static dif_rv_plic_t plic_smc;


uint32_t en_result;
uint32_t mem_val;

// These flags are used in the test routine to verify that a corresponding
// interrupt has elapsed, and has been serviced. These are declared as volatile
// since they are referenced in the ISR routine as well as in the main program
// flow.
static volatile bool isp_wrapper_isp_handled;
static volatile bool isp_wrapper_mi_handled;


static void handle_isp_ctrl_isr(const dif_rv_plic_irq_id_t interrupt_id) {
  // NOTE: This initialization is superfluous, since the `default` case below
  // is effectively noreturn, but the compiler is unable to prove this.
//  dif_isp_wrapper_irq_t isp_ctrl_irq = 0;

  switch (interrupt_id) {
    case kTopMatchaPlicIrqIdIspWrapperIsp:
	CHECK(!isp_wrapper_isp_handled,
            "ISP_WRAPPER isp IRQ asserted more than once");
        isp_wrapper_isp_handled = true;
        CHECK_DIF_OK(dif_isp_wrapper_isp_irq_mask(&isp_wrapper));
        base_printf("ISP Wrapper isp interrupt occurred!\n");
      break;
    case kTopMatchaPlicIrqIdIspWrapperMi:
      CHECK(!isp_wrapper_mi_handled,
            "ISP_WRAPPER mi IRQ asserted more than once");
        isp_wrapper_mi_handled = true;
        CHECK_DIF_OK(dif_isp_wrapper_mi_irq_mask(&isp_wrapper));
        base_printf("ISP Wrapper mi interrupt occurred!\n");
      break;
    default:
      LOG_FATAL("ISR is not implemented!");
  }
}

void ottf_external_isr(void) {
  // Claim the IRQ by reading the Ibex specific CC register.
  dif_rv_plic_irq_id_t interrupt_id;
  base_printf("Interrupt Enterred!\n");

  CHECK_DIF_OK(dif_rv_plic_irq_claim(&plic_smc, kTopMatchaPlicTargetIbex0Smc, &interrupt_id));

  // Check if the interrupted peripheral is ISP WRAPPER.
  top_matcha_plic_peripheral_smc_t peripheral_id =
      top_matcha_plic_interrupt_for_peripheral_smc[interrupt_id];
  CHECK(peripheral_id == kTopMatchaPlicPeripheralIspWrapper,
        "ISR interrupted peripheral is ISP_WRAPPER!");
  switch (peripheral_id) {
    case kTopMatchaPlicPeripheralIspWrapper:
      handle_isp_ctrl_isr(interrupt_id);
      break;
    default:
      LOG_FATAL("Peripheral is not implemented!");
  }

  // Complete the IRQ by writing the IRQ source to the Ibex specific CC
  // register.
  CHECK_DIF_OK(dif_rv_plic_irq_complete(&plic_smc, kTopMatchaPlicTargetIbex0Smc, interrupt_id));
}

/*
 * Configures all the relevant interrupts in PLIC_SEC.
 */
static void plic_smc_configure_irqs(dif_rv_plic_t *plic) {
  // Set IRQ priorities to MAX
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      plic, kTopMatchaPlicIrqIdIspWrapperIsp, kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      plic, kTopMatchaPlicIrqIdIspWrapperMi, kDifRvPlicMaxPriority));

  // Set Ibex IRQ priority threshold level
  CHECK_DIF_OK(dif_rv_plic_target_set_threshold(
      plic, kTopMatchaPlicTargetIbex0Smc, kDifRvPlicMinPriority));

  // Enable IRQs in PLIC
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      plic, kTopMatchaPlicIrqIdIspWrapperIsp, kTopMatchaPlicTargetIbex0Smc,
      kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      plic, kTopMatchaPlicIrqIdIspWrapperMi, kTopMatchaPlicTargetIbex0Smc,
      kDifToggleEnabled));
}

void _ottf_main(void) {
  test_status_set(kTestStatusInTest);
  irq_global_ctrl(true);
  irq_external_ctrl(true);

  isp_wrapper_isp_handled = false;
  isp_wrapper_mi_handled = false;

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
  base_printf("Hello from the SMC!\n");

  CHECK_DIF_OK(dif_rv_plic_init(
      mmio_region_from_addr(TOP_MATCHA_RV_PLIC_SMC_BASE_ADDR), &plic_smc));
  plic_smc_configure_irqs(&plic_smc);
  base_printf("ISP Interrupt Enabled!\n");

  base_printf("ISP_WRAPPER test start\n");

  CHECK_DIF_OK(dif_isp_wrapper_init(
      mmio_region_from_addr(TOP_MATCHA_ISP_WRAPPER_BASE_ADDR), &isp_wrapper));
  base_printf("Configure isp into TPG mode.\n");
  CHECK_DIF_OK(dif_isp_wrapper_set_en(&isp_wrapper));

  while (isp_wrapper_isp_handled != true) {
    base_printf("isp_wrapper isp irq loop.\n");
    busy_spin_micros(10);
  }
  base_printf("ISP isp irq Interrupt handled.\n");

  while (isp_wrapper_mi_handled != true) {
    base_printf("isp_wrapper isp mi loop.\n");
    busy_spin_micros(10);
  }
  base_printf("ISP mi irq Interrupt handled.\n");

  // Note: passing a test in the SMC ends the simulation, even if the secure
  // core is in the middle of a test.
  mmio_region_t ml_dmem_base_addr = mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  base_printf("ML_DMEM_Base_address - readout: %x \n", ml_dmem_base_addr);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x2000);
  CHECK(mem_val == 0x80808080,
        "ISP Write to ML_DMEM value offset 0x2000 - Expected: 0x80808080");
  base_printf("ISP Write to ML_DMEM value offset 0x2000 - Expected: 0x80808080 | Actual: %x \n", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x203C);
  CHECK(mem_val == 0xEEC7C374,
        "ISP Write to ML_DMEM value offset 0x203C - Expected: 0xEEC7C374");
  base_printf("ISP Write to ML_DMEM value offset 0x203C - Expected: 0xEEC7C374 | Actual: %x \n", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x0000);
  CHECK(mem_val == 0xFFFFFFFF,
        "ISP Write to ML_DMEM value offset 0x0000 - Expected: 0xFFFFFFFF");
  base_printf("ISP Write to ML_DMEM value offset 0x0000 - Expected: 0xFFFFFFFF | Actual: %x \n", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x000C);
  CHECK(mem_val == 0xE1E9FDF8,
        "ISP Write to ML_DMEM value offset 0x000C - Expected: 0xE1E9FDF8");
  base_printf("ISP Write to ML_DMEM value offset 0x000C - Expected: 0xE1E9FDF8 | Actual: %x \n", mem_val);

  test_status_set(kTestStatusPassed);
}
