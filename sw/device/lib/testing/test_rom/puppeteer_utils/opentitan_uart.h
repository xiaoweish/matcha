// Copyright 2022 Google LLC
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#ifndef SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_OPENTITAN_UART_H_
#define SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_OPENTITAN_UART_H_
#include <stdint.h>

// Register map for OpenTitan's UART peripheral, from
// https://docs.opentitan.org/hw/ip/uart/doc/

struct OpenTitanUart {
  uint32_t INTR_STATE;
  uint32_t INTR_ENABLE;
  uint32_t INTR_TEST;
  uint32_t ALERT_TEST;
  uint32_t CTRL;
  uint32_t STATUS;
  uint32_t RDATA;
  uint32_t WDATA;
  uint32_t FIFO_CTRL;
  uint32_t FIFO_STATUS;
  uint32_t OVRD;
  uint32_t VAL;
  uint32_t TIMEOUT_CTRL;
};

#endif  // SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_OPENTITAN_UART_H_
