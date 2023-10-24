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


#include "sw/device/lib/testing/test_rom/puppeteer_utils/elf_loader.h"

#include <string.h>

// Loadable segment type.
#define PT_LOAD 1

int load_elf_segments(Elf32_Header *elf, uint32_t dst_offset) {
  if (elf == NULL) return -1;
  if (*(uint32_t *)elf != ELF_MAGIC) return -1;

  uint8_t *base = (uint8_t *)elf;
  Elf32_Phdr *segments = (Elf32_Phdr *)(base + elf->e_phoff);

  for (int i = 0; i < elf->e_phnum; i++) {
    if (segments[i].p_type != PT_LOAD) continue;
    if (segments[i].p_filesz == 0) continue;

    uint8_t *dst = (uint8_t *)(segments[i].p_paddr + dst_offset);
    uint8_t *src = base + segments[i].p_offset;
    memcpy(dst, src, segments[i].p_filesz);

    uint32_t end = segments[i].p_paddr + dst_offset + segments[i].p_filesz;
    uint8_t *bss_start = (uint8_t *)(end);
    int bss_size = segments[i].p_memsz - segments[i].p_filesz;
    memset(bss_start, 0, bss_size);
  }

  return 0;
}
