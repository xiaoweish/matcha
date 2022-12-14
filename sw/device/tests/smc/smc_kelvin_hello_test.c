// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include <unistd.h>

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/hart.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t smc_uart;

void _ottf_main(void) {
  uint32_t mem_val;
  uint32_t intr_state;

  CHECK_DIF_OK(
      dif_uart_init(mmio_region_from_addr(TOP_MATCHA_SMC_UART_BASE_ADDR), &smc_uart));
  CHECK_DIF_OK(
      dif_uart_configure(&smc_uart, (dif_uart_config_t){
                                    .baudrate = kUartBaudrate,
                                    .clk_freq_hz = kClockFreqPeripheralHz,
                                    .parity_enable = kDifToggleDisabled,
                                    .parity = kDifUartParityEven,
                                }));
  base_uart_stdout(&smc_uart);

  base_printf("Hello Shodan! let's do a Kelvin core simple test!\n");

  // Start testing ML_TOP_Core
  test_status_set(kTestStatusInTest);

  base_printf("Test ML_TOP Control!\n");
  mmio_region_t base_addr =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR);
  base_printf("ML_TOP_Core_Baseaddress - readout: %x\n", base_addr);

  intr_state = mmio_region_read32(base_addr, 0x0);
  base_printf("ML_TOP_Core offset 0 INTR_STATE - Expected: 0 | Actual: %x\n",
           intr_state);
  base_printf("Write 1 to clear INTR_STATE!\n");
  mmio_region_write32(base_addr, 0x0, 0x1);
  intr_state = mmio_region_read32(base_addr, 0x0);
  base_printf(
      "ML_TOP_Core offset 0 INTR_STATE  read  again - Expected: 0 | Actual: %x\n",
      intr_state);

  mem_val = mmio_region_read32(base_addr, 0x4);
  base_printf("ML_TOP_TOP offset 4 INTR_ENABLE - Expected: 0 | Actual: %x\n",
           mem_val);
  mem_val = mmio_region_read32(base_addr, 0x8);
  base_printf("ML_TOP_TOP offset 8 INTR_TEST  - Expected: 0 | Actual: %x\n",
           mem_val);

  mem_val = mmio_region_read32(base_addr, 0xc);
  base_printf("ML_TOP_TOP offset 0xc ML_CTRL  - Expected: 2 | Actual: %x\n",
           mem_val);

  base_printf("Un-freeze clock and Reset the ML_TOP !\n");
  mmio_region_write32(base_addr, 0xc, 0x2);
  mem_val = mmio_region_read32(base_addr, 0xc);
  base_printf("ML_TOP_CTRL - Expected: 0x2 | Actual: %x\n", mem_val);
  CHECK(mem_val == 0x2, "ML_TOP_CTRL read out: expected : 0x2 | actual: %x",
        mem_val);

  base_printf("Release the Reset the ML_TOP !\n");
  mmio_region_write32(base_addr, 0xc, 0x0);
  mem_val = mmio_region_read32(base_addr, 0xc);
  base_printf("ML_TOP_CTRL - Expected: 0x0 | Actual: %x\n", mem_val);
  CHECK(mem_val == 0x0, "ML_TOP_CTRL read out: expected : 0x0 | actual: %x",
        mem_val);

  base_printf("Wait for a interrupt\n");
  intr_state = mmio_region_read32(base_addr, 0x0);
  base_printf("ML_TOP_Core offset 0 INTR_STATE - Expected: 00 | Actual: %x\n",
           intr_state);

  while (intr_state == 0x0) {
    intr_state = mmio_region_read32(base_addr, 0x0);
    base_printf("ML_TOP_Core offset 0 INTR_STATE - Received: %x\n", intr_state);

    busy_spin_micros(10 * 1000);
  }

  base_printf(
      "Received interrupts from Kelvin core, check if only FINISH asserted\n");
  base_printf("INTR_STATE read out: expected : 0x2  | Actual: %x\n", intr_state);
  CHECK(intr_state == 0x2, "INTR_STATE read out: expected : 0x2 | actual: %x",
        intr_state);

  base_printf("End of kelvin_hello_test.\n");
  test_status_set(kTestStatusPassed);
}
