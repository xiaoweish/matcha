// Copyright 2023 Google LLC

#include "hw/top_matcha/ip/ml_top/data/ml_top_regs.h"  // Generated.
#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_smc_ctrl.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/spi_flash.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"
#include "sw/device/lib/testing/test_framework/test_util.h"

/*
 * Sample program to run some code on all cores in the system.
 * SC - Orchestrate the other cores, print status to UART.
 * SMC - Print to UART.
 * Kelvin - SW program built to run on Kelvin.
 */

OTTF_DEFINE_TEST_CONFIG();

static dif_smc_ctrl_t smc_ctrl;
static dif_uart_t uart;

void _ottf_main(void) {
  test_status_set(kTestStatusInTest);
  init_uart(TOP_MATCHA_UART0_BASE_ADDR, &uart);
  LOG_INFO("kelvin_test_sc");
  spi_flash_init();

  // Copy binary to SMC RAM.
  CHECK_DIF_OK(load_file_from_tar(
      "smc.bin", (void*)TOP_MATCHA_RAM_SMC_BASE_ADDR,
      (TOP_MATCHA_RAM_SMC_BASE_ADDR + TOP_MATCHA_RAM_SMC_SIZE_BYTES)));

  mmio_region_t ml_dmem =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);

  // Fill the memory with zeroes.
  for (int i = 0; i < TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES / sizeof(uint32_t);
       ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t), 0);
  }

  // Enable SMC.
  CHECK_DIF_OK(dif_smc_ctrl_init(
      mmio_region_from_addr(TOP_MATCHA_SMC_CTRL_BASE_ADDR), &smc_ctrl));
  CHECK_DIF_OK(dif_smc_ctrl_set_en(&smc_ctrl));

  // Reset and Freeze Kelvin.
  mmio_region_t base_addr =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR);
  mmio_region_write32(base_addr, ML_TOP_CTRL_REG_OFFSET,
                      ML_TOP_CTRL_REG_RESVAL | (1 << ML_TOP_CTRL_FREEZE_BIT));

  // Copy binary to ML_DMEM.
  char kelvin_bin_name[256] = {'\0'};
  size_t bin_offset = 0;
  dif_result_t kelvin_load_result;
  int test_num = 0;
  int failed_test = 0;
  while ((kelvin_load_result = load_file_prefix_from_tar(
              "kelvin_", (void*)TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR,
              (TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR +
               TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES),
              &bin_offset, kelvin_bin_name, sizeof(kelvin_bin_name))) !=
         kDifOutOfRange) {
    CHECK_DIF_OK(kelvin_load_result, "Failed to load %s", kelvin_bin_name);
    test_num++;
    LOG_INFO("Test %d: Run kelvin binary %s", test_num, kelvin_bin_name);
    // Start up Kelvin.
    mmio_region_write32(base_addr, ML_TOP_CTRL_REG_OFFSET, 0x0);
    uint32_t intr_state =
        mmio_region_read32(base_addr, ML_TOP_INTR_STATE_REG_OFFSET);
    // TODO(ykwang): Change this to interrupt handler.
    while (intr_state == 0x0) {
      busy_spin_micros(10 * 1000);  // Wait for 10ms.
      intr_state = mmio_region_read32(base_addr, ML_TOP_INTR_STATE_REG_OFFSET);
    }
    // Received interrupts from Kelvin core, check if only FINISH asserted
    if (intr_state != (1 << ML_TOP_INTR_STATE_FINISH_BIT)) {
      LOG_ERROR("INTR_STATE read out: expected : 0x%x | actual: 0x%x",
                (1 << ML_TOP_INTR_STATE_FINISH_BIT), intr_state);
      failed_test++;
    }
    // Reset and halt Kelvin
    mmio_region_write32(base_addr, ML_TOP_CTRL_REG_OFFSET,
                        ML_TOP_CTRL_REG_RESVAL | (1 << ML_TOP_CTRL_FREEZE_BIT));
    // Write 1 to clear INTR_STATE
    mmio_region_write32(base_addr, ML_TOP_INTR_STATE_REG_OFFSET, intr_state);
    intr_state = mmio_region_read32(base_addr, ML_TOP_INTR_STATE_REG_OFFSET);
    CHECK(
        intr_state == 0,
        "ML_TOP_Core offset 0 INTR_STATE  read  again - Expected: 0 | Actual: "
        "0x%x",
        intr_state);
  }
  LOG_INFO("Total test: %d, failed test: %d", test_num, failed_test);
  if (failed_test == 0) {
    test_status_set(kTestStatusPassed);
  } else {
    test_status_set(kTestStatusFailed);
  }
  asm volatile("wfi");
}
