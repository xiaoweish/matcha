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
