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


#ifndef SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TINY_HMAC_H_
#define SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TINY_HMAC_H_

#include <stdint.h>

#include "sw/device/lib/testing/test_rom/puppeteer_utils/opentitan_hmac.h"
#include "sw/device/lib/testing/test_rom/puppeteer_utils/tiny_io.h"

//------------------------------------------------------------------------------
// Tiny wrapper around OpenTitan's HMAC hardware.

class TinyHMAC {
 public:
  explicit TinyHMAC(TinyIO io);
  void init(uint32_t* key);
  void hash(uint8_t* buffer, int size);
  void finish(uint32_t* digest);

 private:
  void wait_empty();
  volatile OpenTitanHMAC* hmac;
  volatile uint32_t* fifo;
  TinyIO io;
};

//------------------------------------------------------------------------------

#endif  // SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TINY_HMAC_H_
