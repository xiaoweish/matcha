// Copyright 2022 Google LLC
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "sw/device/lib/testing/test_rom/puppeteer_utils/tiny_io.h"

//-----------------------------------------------------------------------------
// We translate singular '\r's and '\n's into '\r\n' so that echo works
// correctly under screen

void TinyIO::putc(char c) {
  if (c == '\r' || c == '\n') {
    put('\r');
    put('\n');
  } else {
    put(c);
  }
}

void TinyIO::putd(int32_t n) {
  if (n < 0) {
    putc('-');
    putd(-n);
  } else if (n < 10) {
    putc('0' + n);
  } else {
    putd(n / 10);
    putd(n % 10);
  }
}

void TinyIO::putb(uint8_t n) {
  for (int s = 4; s >= 0; s -= 4) {
    int c = (n >> s) & 0xF;
    putc(c > 9 ? 'A' + c - 10 : '0' + c);
  }
}

void TinyIO::putp(uint32_t n) {
  for (int s = 28; s >= 0; s -= 4) {
    int c = (n >> s) & 0xF;
    putc(c > 9 ? 'A' + c - 10 : '0' + c);
  }
}

void TinyIO::puts(const char *s) {
  while (*s) putc(*s++);
}

void TinyIO::vprintf(const char *fmt, va_list args) {
  for (; *fmt; fmt++) {
    if (*fmt == '%') {
      fmt++;
      switch (*fmt) {
        case 'c':
          putc(va_arg(args, int));
          break;
        case 'd':
          putd(va_arg(args, int));
          break;
        case 'b':
          putb(va_arg(args, int));
          break;
        case 'p':
          putp((uint32_t)va_arg(args, void *));
          break;
        case 's':
          puts(va_arg(args, const char *));
          break;
        default:
          puts("???");
      }
    } else {
      putc(*fmt);
    }
  }
}

void TinyIO::printf(const char *fmt, ...) {
  va_list args;
  va_start(args, fmt);
  vprintf(fmt, args);
  va_end(args);
}

void TinyIO::etx() { putc(0x03); }

//-----------------------------------------------------------------------------
