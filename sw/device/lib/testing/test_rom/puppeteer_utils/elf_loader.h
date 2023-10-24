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


#ifndef SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_ELF_LOADER_H_
#define SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_ELF_LOADER_H_
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif  // __cplusplus

typedef struct Elf32_Header {
  unsigned char e_ident[16];
  uint16_t e_type;       // Relocatable=1, Executable=2 (+ some more ..)
  uint16_t e_machine;    // Target architecture: MIPS=8
  uint32_t e_version;    // Elf version (should be 1)
  uint32_t e_entry;      // Code entry point
  uint32_t e_phoff;      // Program header table
  uint32_t e_shoff;      // Section header table
  uint32_t e_flags;      // Flags
  uint16_t e_ehsize;     // ELF header size
  uint16_t e_phentsize;  // Size of one program segment header
  uint16_t e_phnum;      // Number of program segment headers
  uint16_t e_shentsize;  // Size of one section header
  uint16_t e_shnum;      // Number of section headers
  uint16_t e_shstrndx;   // Section header index of the string table for section
                         // header names
} Elf32_Header;

typedef struct Elf32_Phdr {
  uint32_t p_type;    // Segment type: Loadable segment = 1
  uint32_t p_offset;  // Offset of segment in file
  uint32_t p_vaddr;   // Reqd virtual address of segment when loading
  uint32_t p_paddr;   // Reqd physical address of segment (ignore)
  uint32_t p_filesz;  // How many bytes this segment occupies in file
  uint32_t p_memsz;   // How many bytes this segment should occupy in memory
  uint32_t p_flags;   // Flags: logical "or" of PF_ constants below
  uint32_t p_align;   // Reqd alignment of segment in memory
} Elf32_Phdr;

#define ELF_MAGIC 0x464c457f

// Trivial elf segment loader, just copies segments straight from the in-memory
// blob to the physical addresses specified in the program header.
int load_elf_segments(Elf32_Header *elf, uint32_t dst_offset);

// Generic function call typedef for packing boot-time arguments into call
// argument registers when launching an ELF binary.
typedef void (*generic_call)(uint32_t a0, uint32_t a1, uint32_t a2, uint32_t a3,
                             uint32_t a4, uint32_t a5, uint32_t a6,
                             uint32_t a7);

#ifdef __cplusplus
}  // extern "C"
#endif  // __cplusplus

#endif  // SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_ELF_LOADER_H_
