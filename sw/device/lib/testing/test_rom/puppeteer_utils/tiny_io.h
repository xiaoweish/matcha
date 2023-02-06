// Copyright 2022 Google LLC
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#ifndef SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TINY_IO_H_
#define SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TINY_IO_H_
#include <stdarg.h>
#include <stdint.h>

//-----------------------------------------------------------------------------
// Tiny wrapper around a byte-oriented IO port for debugging.

// The simplified printf only supports these format options:
// %c - Print character.
// %d - Print integer.
// %b - Print 8-bit hex value with leading zeroes.
// %p - Print 32-bit hex value with leading zeroes.
// %s - Print string.

struct TinyIO {
  typedef uint8_t (*getter)(void*);
  typedef void (*putter)(void*, uint8_t c);

  getter cb_get = nullptr;
  putter cb_put = nullptr;
  void* user = nullptr;

  uint8_t get() { return cb_get ? cb_get(user) : 0; }

  void putc(char c);
  void putd(int32_t n);
  void putp(uint32_t n);
  void putb(uint8_t n);
  void puts(const char* s);

  void vprintf(const char* fmt, va_list args);
  void printf(const char* fmt, ...);

  // Puts 0x03 - the ETX (end text) symbol in ASCII - for flow control.
  void etx();

 private:
  void put(uint8_t b) {
    if (cb_put) cb_put(user, b);
  }
};

//-----------------------------------------------------------------------------

#endif  // SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TINY_IO_H_
