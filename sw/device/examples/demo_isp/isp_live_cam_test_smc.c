// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// ISP TPG mode with user defined resolution: 120x64, which covers the reg
// access, two interrupts, dma to dl_mem path.

#include "external/isp/isppico/simulator_linux/code_sample/includeISP/isp_wrapper_register_address.h"
#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/camera_hm01b0.h"
#include "sw/device/lib/dif/dif_cam_ctrl.h"
#include "sw/device/lib/dif/dif_isp_wrapper.h"
#include "sw/device/lib/dif/dif_rv_plic.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/irq.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_cam_ctrl_t cam_ctrl;
static dif_uart_t smc_uart;
static dif_isp_wrapper_t isp_wrapper;
static dif_rv_plic_t plic_smc;

// These flags are used in the test routine to verify that a corresponding
// interrupt has elapsed, and has been serviced. These are declared as volatile
// since they are referenced in the ISR routine as well as in the main program
// flow.
static volatile uint32_t isp_wrapper_isp_handled;
static volatile uint32_t isp_wrapper_mi_handled;

static void handle_isp_wrapper_isp_irq() {
  mmio_region_t ml_dmem_base_addr =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  uint32_t mem_val;
  LOG_INFO("Start of a frame.");
  // Print the frame to uart.
  size_t bytes_remaining = 320 * 240;
  size_t bytes_written = 0;
  uint32_t frame_written_addr = TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR;
  while (bytes_remaining) {
    CHECK_DIF_OK(dif_uart_bytes_send(&smc_uart, (void *)frame_written_addr,
                                     bytes_remaining, &bytes_written));
    bytes_remaining -= bytes_written;
    frame_written_addr += bytes_written;
  }
  base_printf("End of a frame\r\n");
  LOG_INFO("[SMC] Score 0: %d, Score 1: %d.", 0, 0);
}

static void handle_isp_wrapper_isrs(const dif_rv_plic_irq_id_t interrupt_id) {
  // NOTE: This initialization is superfluous, since the `default` case below
  // is effectively noreturn, but the compiler is unable to prove this.
  //  dif_isp_wrapper_irq_t isp_ctrl_irq = 0;
  uint32_t isp_status = mmio_region_read32(isp_wrapper.base_addr, ISP_MIS);
  uint32_t mi_status =
      mmio_region_read32(isp_wrapper.base_addr, ISP_MI_MIS_ADDR);

  switch (interrupt_id) {
    case kTopMatchaPlicIrqIdIspWrapperIsp:
      isp_wrapper_isp_handled++;
      handle_isp_wrapper_isp_irq();
      CHECK_DIF_OK(dif_isp_wrapper_isp_irq_done(&isp_wrapper));
      break;
    case kTopMatchaPlicIrqIdIspWrapperMi:
      isp_wrapper_mi_handled++;
      CHECK_DIF_OK(dif_isp_wrapper_mi_irq_done(&isp_wrapper));
      break;
    default:
      LOG_FATAL("ISR is not implemented!");
  }
}

void ottf_external_isr(void) {
  // Claim the IRQ by reading the Ibex specific CC register.
  dif_rv_plic_irq_id_t interrupt_id;

  CHECK_DIF_OK(dif_rv_plic_irq_claim(&plic_smc, kTopMatchaPlicTargetIbex0Smc,
                                     &interrupt_id));

  // Check if the interrupted peripheral is ISP WRAPPER.
  top_matcha_plic_peripheral_smc_t peripheral_id =
      top_matcha_plic_interrupt_for_peripheral_smc[interrupt_id];
  CHECK(peripheral_id == kTopMatchaPlicPeripheralIspWrapper ||
            peripheral_id == kTopMatchaPlicPeripheralCamI2c,
        "ISR interrupted peripheral is ISP_WRAPPER!");
  switch (peripheral_id) {
    case kTopMatchaPlicPeripheralCamI2c: {
      CHECK_DIF_OK(camera_hm01b0_irq_handler(interrupt_id));
      break;
    }
    case kTopMatchaPlicPeripheralIspWrapper:
      handle_isp_wrapper_isrs(interrupt_id);
      break;
    default:
      LOG_FATAL("Peripheral is not implemented!");
  }

  // Complete the IRQ by writing the IRQ source to the Ibex specific CC
  // register.
  CHECK_DIF_OK(dif_rv_plic_irq_complete(&plic_smc, kTopMatchaPlicTargetIbex0Smc,
                                        interrupt_id));
}

/*
 * Configures all the relevant interrupts in PLIC_SEC.
 */
static void plic_smc_configure_irqs(dif_rv_plic_t *plic) {
  CHECK_DIF_OK(camera_hm01b0_irq_init(plic, kTopMatchaPlicTargetIbex0Smc));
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

  isp_wrapper_isp_handled = 0;
  isp_wrapper_mi_handled = 0;

  CHECK_DIF_OK(dif_cam_ctrl_init(
      mmio_region_from_addr(TOP_MATCHA_CAM_CTRL_BASE_ADDR), &cam_ctrl));
  CHECK_DIF_OK(dif_isp_wrapper_init(
      mmio_region_from_addr(TOP_MATCHA_ISP_WRAPPER_BASE_ADDR), &isp_wrapper));
  CHECK_DIF_OK(dif_rv_plic_init(
      mmio_region_from_addr(TOP_MATCHA_RV_PLIC_SMC_BASE_ADDR), &plic_smc));
  LOG_INFO("Configure isp into CAM live mode.");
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
  LOG_INFO("[SMC] ISP_WRAPPER test start.");

  plic_smc_configure_irqs(&plic_smc);
  irq_global_ctrl(true);
  irq_external_ctrl(true);
  LOG_INFO("ISP interrupt finshed setup!");

  // Initialize camera
  CHECK_DIF_OK(camera_hm01b0_init());
  // Initialize the written address of the frame
  memset((void *)TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR, 0, 320 * 240);
  CHECK_DIF_OK(camera_hm01b0_set_default_registers(
      kCameraHm01b0Resolution320x240, kCameraHm01b0FrameRate1Fps));
  CHECK_DIF_OK(camera_hm01b0_set_test_pattern(kCameraHm01b0TestPatternNone));
  // Set ISP into 320x320 mode and start camera
  CHECK_DIF_OK(dif_isp_wrapper_set_raw_320x240_byp_320x240_en(&isp_wrapper));
  CHECK_DIF_OK(dif_cam_ctrl_set_en(&cam_ctrl));

  LOG_INFO("ISP finshed setup Cam Ctrl!");

  while (true) {
    asm volatile("wfi");
  }
}
