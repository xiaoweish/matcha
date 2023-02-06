// Copyright 2022 Google LLC
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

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
