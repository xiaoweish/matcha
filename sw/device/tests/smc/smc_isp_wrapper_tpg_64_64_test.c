// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// ISP TPG mode with user defined resolution: 120x64, which covers the reg
// access, dma to dl_mem path

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/dif/dif_isp_wrapper.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"

OTTF_DEFINE_TEST_CONFIG();

void _ottf_main(void) {
  dif_uart_t smc_uart;
  dif_isp_wrapper_t isp_wrapper;
  uint32_t en_result = 0x0;

  uint32_t golden_data[32] = {
      0xffffffff, 0xfaffffff, 0xe1e1e1e5, 0xc1dee1e1, 0xb3b3b1a9, 0xabb2b3b3,
      0x95959597, 0xa7a99595, 0x6a6a6a63, 0x696a6a6a, 0x4c4c4f58, 0x394e4c4c,
      0x1e1e1e1f, 0x1c1e1e1e, 0x209,      0x0,        0x80808080, 0x82728080,
      0x94009113, 0x780f9400, 0xac0b82,   0x49200ac,  0x142c1239, 0x6738162c,
      0xecd4e3b7, 0xedcaecd4, 0xff57fa78, 0xd28cff57, 0x6cff70fa, 0x6ef16cff,
      0x80807c96, 0x80808080};

  uint32_t golden_data_mask = 0xf;
  uint32_t golden_data_size = 0x2000;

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

  LOG_INFO("Hello from the SMC!");

  CHECK_DIF_OK(dif_isp_wrapper_init(
                   mmio_region_from_addr(TOP_MATCHA_ISP_WRAPPER_BASE_ADDR),
                   &isp_wrapper),
               "isp_wrapper failed to start");

  CHECK_DIF_OK(dif_isp_wrapper_set_tpg_64_64_en(&isp_wrapper),
               "isp_wrapper failed to set to 64*64 TPG mode");

  while (en_result != 0x3D) {
    CHECK_DIF_OK(dif_isp_wrapper_read_en(&isp_wrapper, &en_result));
  }

  mmio_region_t ml_dmem_base_addr =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);

  uint32_t mem_val;
  uint32_t golden_val;

  // Compare memory data
  // Y data resides in 0x0-0xfff. Cb data resides in 0x1000-0x1fff
  for (uint32_t offset = 0, idx = 0; offset < golden_data_size;
       offset = offset + 4, idx = (idx + 1) & golden_data_mask) {
    uint32_t blk_offset = (offset >> 12) << 4;
    mem_val = mmio_region_read32(ml_dmem_base_addr, offset);
    golden_val = golden_data[blk_offset + idx];
    CHECK(mem_val == golden_val,
          "Mismatch data at offset %h - Expected: %h | Actual: %h", offset,
          golden_val, mem_val);
  }

  test_status_set(kTestStatusPassed);
}
