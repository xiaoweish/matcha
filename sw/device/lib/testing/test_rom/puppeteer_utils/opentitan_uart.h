/*
 * Copyright 2023 Google LLC
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */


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
