// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
#include <stdbool.h>

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_rv_timer.h"
#include "sw/device/lib/runtime/hart.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"

static dif_rv_timer_t rv_timer;
static dif_rv_timer_t rv_timer2;
static dif_uart_t smc_uart;

OTTF_DEFINE_TEST_CONFIG();

void _ottf_main(void) {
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

  test_status_set(kTestStatusInTest);
  uint64_t counter_start, counter_end;
  dif_rv_timer_tick_params_t tick_params;
  CHECK_DIF_OK(dif_rv_timer_approximate_tick_params(kClockFreqPeripheralHz,
                                                    1000000, &tick_params));

  LOG_INFO("Test RV_TIMER_SMC");
  CHECK_DIF_OK(dif_rv_timer_init(
      mmio_region_from_addr(TOP_MATCHA_RV_TIMER_SMC_BASE_ADDR), &rv_timer));
  CHECK_DIF_OK(dif_rv_timer_set_tick_params(&rv_timer, 0, tick_params));
  CHECK_DIF_OK(
      dif_rv_timer_counter_set_enabled(&rv_timer, 0, kDifToggleEnabled));

  CHECK_DIF_OK(dif_rv_timer_counter_read(&rv_timer, 0, &counter_start));
  busy_spin_micros(1000);
  CHECK_DIF_OK(dif_rv_timer_counter_read(&rv_timer, 0, &counter_end));
  CHECK(counter_end - counter_start >= 1000);
  CHECK(counter_end - counter_start < 2000);

  LOG_INFO("Test RV_TIMER_SMC2");
  CHECK_DIF_OK(dif_rv_timer_init(
      mmio_region_from_addr(TOP_MATCHA_RV_TIMER_SMC2_BASE_ADDR), &rv_timer2));
  CHECK_DIF_OK(dif_rv_timer_set_tick_params(&rv_timer2, 0, tick_params));

  CHECK_DIF_OK(
      dif_rv_timer_counter_set_enabled(&rv_timer2, 0, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_timer_counter_read(&rv_timer2, 0, &counter_start));
  busy_spin_micros(1000);
  CHECK_DIF_OK(dif_rv_timer_counter_read(&rv_timer2, 0, &counter_end));
  CHECK(counter_end - counter_start >= 1000);
  CHECK(counter_end - counter_start < 2000);

  test_status_set(kTestStatusPassed);

  __builtin_unreachable();
}
