// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/hart.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

#include "hw/top_matcha/sw/autogen/top_matcha.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t uart;

void _ottf_main(void) {
  uint32_t mem_val;

  CHECK_DIF_OK(dif_uart_init(
      mmio_region_from_addr(TOP_MATCHA_UART0_BASE_ADDR), &uart));
  CHECK_DIF_OK(
      dif_uart_configure(&uart, (dif_uart_config_t){
                                    .baudrate = kUartBaudrate,
                                    .clk_freq_hz = kClockFreqPeripheralHz,
                                    .parity_enable = kDifToggleDisabled,
                                    .parity = kDifUartParityEven,
                                }));
  base_uart_stdout(&uart);

  LOG_INFO("Hello Shodan! let's do memory test!");

  // Start testing SMC SRAM
  test_status_set(kTestStatusInTest);

  LOG_INFO("Test SMC SRAM!");
  mmio_region_t base_addr = mmio_region_from_addr(TOP_MATCHA_RAM_SMC_BASE_ADDR);
  LOG_INFO("RAM_SMC_Baseaddress - readout: %x", base_addr);

  mem_val = mmio_region_read32(base_addr, 0x0);
  LOG_INFO("RAM_SMC - Expected: 0 | Actual: %x", mem_val);

  mmio_region_write32(base_addr, 0x0, 0x55aa55aa);
  mem_val = mmio_region_read32(base_addr, 0x0);
  LOG_INFO("RAM_SMC - Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ram_smc read out: expected : 0x55aa55aa | actual: %x", mem_val);

  mmio_region_write32(base_addr, 0x4, 0x12345678);
  mem_val = mmio_region_read32(base_addr, 0x4);
  LOG_INFO("RAM_SMC - Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ram_smc read out: expected : 0x12345678 | actual: %x", mem_val);

  mmio_region_write32(base_addr, (TOP_MATCHA_RAM_SMC_SIZE_BYTES -4), 0xaa55aa55);
  mem_val = mmio_region_read32(base_addr, (TOP_MATCHA_RAM_SMC_SIZE_BYTES -4));
  LOG_INFO("ML_DMEM - Expected: 0xaa55aa55 | Actual: %x", mem_val);
  CHECK(mem_val == 0xaa55aa55,
        "ml_dmem read out: expected : 0xaa55aa55 | actual: %x", mem_val);

// Start testing ML_TOP_DMEM
  LOG_INFO("Test ML_TOP_DMEM!");
  mmio_region_t ml_dmem_base_addr = mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  LOG_INFO("ML_DMEM_Base_address - readout: %x", ml_dmem_base_addr);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x0);
  LOG_INFO("ML_DMEM Init value- Expected: 0 | Actual: %x", mem_val);

  mmio_region_write32(ml_dmem_base_addr, 0x0, 0x55aa55aa);
  mmio_region_write32(ml_dmem_base_addr, 0x4, 0x12345678);
  mmio_region_write32(ml_dmem_base_addr, 0x8, 0x55aa55aa);
  mmio_region_write32(ml_dmem_base_addr, 0xc, 0x12345678);
  mmio_region_write32(ml_dmem_base_addr, 0x10, 0x55aa55aa);
  mmio_region_write32(ml_dmem_base_addr, 0x14, 0x12345678);
  mmio_region_write32(ml_dmem_base_addr, 0x18, 0x55aa55aa);
  mmio_region_write32(ml_dmem_base_addr, 0x1c, 0x12345678);
  mmio_region_write32(ml_dmem_base_addr, 0x20, 0x55aa55aa);
  mmio_region_write32(ml_dmem_base_addr, 0x2c, 0x12345678);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x0);
  LOG_INFO("ML_DMEM at offset 0x0- Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ml_dmem read out: expected : 0x55aa55aa | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x4);
  LOG_INFO("ML_DMEM at offset 0x4- Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x8);
  LOG_INFO("ML_DMEM at offset 0x8- Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ml_dmem read out: expected : 0x55aa55aa | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0xc);
  LOG_INFO("ML_DMEM at offset 0xc- Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x10);
  LOG_INFO("ML_DMEM at offset 0x10- Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ml_dmem read out: expected : 0x55aa55aa | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x14);
  LOG_INFO("ML_DMEM at offset 0x14- Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x18);
  LOG_INFO("ML_DMEM at offset 0x18- Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ml_dmem read out: expected : 0x55aa55aa | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x1c);
  LOG_INFO("ML_DMEM at offset 0x1c- Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x20);
  LOG_INFO("ML_DMEM at offset 0x20- Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x2c);
  LOG_INFO("ML_DMEM at offset 0x2c- Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mmio_region_write32(ml_dmem_base_addr, (TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES - 32), 0xaa55aa55);
  mem_val = mmio_region_read32(ml_dmem_base_addr, (TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES - 32));
  LOG_INFO("ML_DMEM at offset -32 - Expected: 0xaa55aa55 | Actual: %x", mem_val);
  CHECK(mem_val == 0xaa55aa55,
        "ml_dmem read out: expected : 0xaa55aa55 | actual: %x", mem_val);

  mmio_region_write32(ml_dmem_base_addr, (TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES - 4), 0x12345678);
  mem_val = mmio_region_read32(ml_dmem_base_addr, (TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES - 4));
  LOG_INFO("ML_DMEM at offset -4 - Expected: 0x0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0xaa55aa55 | actual: %x", mem_val);

  LOG_INFO("More test at MB boundary!");
  mmio_region_write32(ml_dmem_base_addr, 0x0, 0x55aa55aa);
  mmio_region_write32(ml_dmem_base_addr, 0x100000, 0x12345678);
  mmio_region_write32(ml_dmem_base_addr, 0x200000, 0xaa55aa55);
  mmio_region_write32(ml_dmem_base_addr, 0x300000, 0x87654321);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x0);
  LOG_INFO("ML_DMEM at offset 0x0- Expected: 0x55aa55aa | Actual: %x", mem_val);
  CHECK(mem_val == 0x55aa55aa,
        "ml_dmem read out: expected : 0x55aa55aa | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x100000);
  LOG_INFO("ML_DMEM at offset 0x100000- Expected: 0x12345678 | Actual: %x", mem_val);
  CHECK(mem_val == 0x12345678,
        "ml_dmem read out: expected : 0x12345678 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x200000);
  LOG_INFO("ML_DMEM at offset 0x200000- Expected: 0xaa55aa55 | Actual: %x", mem_val);
  CHECK(mem_val == 0xaa55aa55,
        "ml_dmem read out: expected : 0xaa55aa55 | actual: %x", mem_val);

  mem_val = mmio_region_read32(ml_dmem_base_addr, 0x300000);
  LOG_INFO("ML_DMEM at offset 0x300000- Expected: 0x87654321 | Actual: %x", mem_val);
  CHECK(mem_val == 0x87654321,
        "ml_dmem read out: expected : 0x87654321 | actual: %x", mem_val);

  LOG_INFO("End of mem_test.");
  test_status_set(kTestStatusPassed);
}
