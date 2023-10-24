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


#ifndef SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TAR_LOADER_H_
#define SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TAR_LOADER_H_

#include <stddef.h>
#include <stdint.h>

#include "sw/device/lib/tar.h"
#include "sw/device/lib/testing/test_rom/puppeteer_utils/elf_loader.h"

#ifdef __cplusplus
extern "C" {
#endif  // __cplusplus

// Read a file header from the tar at `offset`, into the memory at `buf`.
// Returns the size read back from the tar, or zero.
// It is the responsibility of this helper method to know where the tar ends --
// if a read would go past the length of the tar, return zero.
typedef size_t (*tar_read_data)(tar_header *buf, size_t offset);
// Find a file named `name`, in a tar file, using the `read_data` method to
// return bytes. If `size` is non-null, it will be filled with the size of the
// file.
void *find_file_in_tar(const char *name, tar_read_data read_data, size_t *size);

#ifdef __cplusplus
}  // extern "C"
#endif  // __cplusplus

#endif  // SW_DEVICE_LIB_TESTING_TEST_ROM_PUPPETEER_UTILS_TAR_LOADER_H_
