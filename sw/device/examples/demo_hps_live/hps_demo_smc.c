// Copyright 2023 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// ISP live stream mode with user defined resolution: 320 x 240 in grayscale.

#include "hw/top_matcha/ip/ml_top/data/ml_top_regs.h"  // Generated.
#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/examples/testdata/kelvin_model_ml_bin.h"  // Generated.
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/camera_hm01b0.h"
#include "sw/device/lib/dif/dif_cam_ctrl.h"
#include "sw/device/lib/dif/dif_isp_wrapper.h"
#include "sw/device/lib/dif/dif_ml_top.h"
#include "sw/device/lib/dif/dif_rv_plic.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/irq.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

#define TOP_MATCHA_RAM_ML_DMEM_IMG_OFFSET_ADDR 0x00300000
#define TOP_MATCHA_RAM_ML_DMEM_OUT_OFFSET_ADDR 0x00380000
#define IMAGE_FRAME_SIZE 320 * 240

OTTF_DEFINE_TEST_CONFIG();

static dif_cam_ctrl_t cam_ctrl;
static dif_isp_wrapper_t isp_wrapper;
static dif_ml_top_t ml_top;
static dif_rv_plic_t plic_smc;
static dif_uart_t smc_uart;

const uint32_t delay_time_micros = 10;

static void handle_isp_wrapper_isp_irq() {
  // Start up Kelvin core running the model
  mmio_region_t ml_core =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR);
  mmio_region_write32(ml_core, ML_TOP_CTRL_REG_OFFSET, 0x0);
  LOG_INFO("[SMC] Kelvin starts running model.");

  // Send the frame to host by uart
  LOG_INFO("[SMC] Start of a frame.");
  // Print the frame to uart.
  size_t bytes_remaining = IMAGE_FRAME_SIZE;
  size_t bytes_written = 0;
  uint32_t frame_written_addr =
      TOP_MATCHA_RAM_ML_DMEM_BASE_ADDR + TOP_MATCHA_RAM_ML_DMEM_IMG_OFFSET_ADDR;
  while (bytes_remaining) {
    CHECK_DIF_OK(dif_uart_bytes_send(&smc_uart, (void *)frame_written_addr,
                                     bytes_remaining, &bytes_written));
    bytes_remaining -= bytes_written;
    frame_written_addr += bytes_written;
  }
  base_printf("End of a frame\r\n");

  // Wait until Kelvin finishes. Reset Kelvin core.
  uint32_t intr_state =
      mmio_region_read32(ml_core, ML_TOP_INTR_STATE_REG_OFFSET);
  while (intr_state == 0x0) {
    intr_state = mmio_region_read32(ml_core, ML_TOP_INTR_STATE_REG_OFFSET);
    busy_spin_micros(delay_time_micros);
  }
  mmio_region_write32(ml_core, ML_TOP_CTRL_REG_OFFSET, ML_TOP_CTRL_REG_RESVAL);
  mmio_region_write32(ml_core, ML_TOP_INTR_STATE_REG_OFFSET, intr_state);
  LOG_INFO("[SMC] Kelvin finished running model.");

  // Log model score
  mmio_region_t ml_model_out_base =
      mmio_region_from_addr(TOP_MATCHA_RAM_ML_DMEM_BASE_ADDR +
                            TOP_MATCHA_RAM_ML_DMEM_OUT_OFFSET_ADDR);
  const int8_t model_out_val0 = mmio_region_read8(ml_model_out_base, 0);
  const int8_t model_out_val1 = mmio_region_read8(ml_model_out_base, 1);
  LOG_INFO("[SMC] Score 0: %d, Score 1: %d.", model_out_val0, model_out_val1);
}

static void handle_isp_wrapper_isrs(const dif_rv_plic_irq_id_t interrupt_id) {
  // NOTE: This initialization is superfluous, since the `default` case below
  // is effectively noreturn, but the compiler is unable to prove this.
  switch (interrupt_id) {
    case kTopMatchaPlicIrqIdIspWrapperIsp:
      handle_isp_wrapper_isp_irq();
      CHECK_DIF_OK(dif_isp_wrapper_isp_irq_done(&isp_wrapper));
      break;
    case kTopMatchaPlicIrqIdIspWrapperMi:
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
                                    }));
  base_uart_stdout(&smc_uart);
  LOG_INFO("[SMC] ISP_WRAPPER test start.");

  // Init ML_TOP
  CHECK_DIF_OK(dif_ml_top_init(
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR), &ml_top));
  dif_ml_top_reset_ctrl_en(&ml_top);
  LOG_INFO("[SMC] ML_TOP INIT.");

  // Fill the memory with zeroes.
  mmio_region_t ml_dmem =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  for (int i = 0; i < TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES / sizeof(uint32_t);
       ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t), 0);
  }
  LOG_INFO("[SMC] Finished initializing ML DMEM");

  // Load Kelvin binary.
  // TODO: update kelvin binary from greg
  uint32_t *kelvin_bin_uint32 = (uint32_t *)kelvin_bin;
  for (int i = 0; i < kelvin_bin_len / sizeof(uint32_t); ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t), kelvin_bin_uint32[i]);
  }
  LOG_INFO("[SMC] Finished loading Kelvin binary");

  plic_smc_configure_irqs(&plic_smc);
  irq_global_ctrl(true);
  irq_external_ctrl(true);
  LOG_INFO("ISP interrupt finshed setup!");

  // Initialize camera
  CHECK_DIF_OK(camera_hm01b0_init());
  // Initialize the written address of the frame
  memset((void *)TOP_MATCHA_RAM_ML_DMEM_BASE_ADDR +
             TOP_MATCHA_RAM_ML_DMEM_IMG_OFFSET_ADDR,
         0, IMAGE_FRAME_SIZE);
  CHECK_DIF_OK(
      camera_hm01b0_set_default_registers(kCameraHm01b0Resolution320x240));
  CHECK_DIF_OK(camera_hm01b0_set_test_pattern(kCameraHm01b0TestPatternNone));
  // Set ISP into 320x320 mode and start camera
  CHECK_DIF_OK(dif_isp_wrapper_set_ml_mem_byp_320x240_en(&isp_wrapper));
  CHECK_DIF_OK(dif_cam_ctrl_set_en(&cam_ctrl));

  LOG_INFO("ISP finshed setup Cam Ctrl!");

  while (true) {
    asm volatile("wfi");
  }
}
