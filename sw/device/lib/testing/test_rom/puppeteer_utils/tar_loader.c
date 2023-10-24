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


#include "sw/device/lib/testing/test_rom/puppeteer_utils/tar_loader.h"

#include <string.h>

//-----------------------------------------------------------------------------

int parse_octal(uint8_t *cursor) {
  int size = 0;
  while (*cursor) size = (size << 3) | ((*cursor++) - '0');
  return size;
}

int contains(const void *src, const char *str2) {
  const char *str1 = (const char *)src;
  const char *cursor = str2;
  while (*str1 && *cursor) {
    cursor = (*str1 == *cursor) ? cursor + 1 : str2;
    str1++;
  }
  return *cursor ? 0 : 1;
}

void *find_file_in_tar(const char *name, tar_read_data read_data,
                       size_t *size_out) {
  tar_header tar;
  size_t cursor = 0;
  int read = read_data(&tar, cursor);
  while (read > 0) {
    int size = parse_octal((uint8_t *)&tar.size);
    cursor += 512;

    if (contains(&tar.name, name)) {
      if (size_out) {
        *size_out = size;
      }
      return (void *)cursor;
    }

    cursor += (size + 511) & ~511;
    read = read_data(&tar, cursor);
  }

  return 0;
}

//-----------------------------------------------------------------------------
