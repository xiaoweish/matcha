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


#ifndef SW_DEVICE_LIB_TESTING_TEST_FRAMEWORK_TEST_UTIL_H_
#define SW_DEVICE_LIB_TESTING_TEST_FRAMEWORK_TEST_UTIL_H_

#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_uart.h"

void init_uart(uintptr_t address, dif_uart_t *uart);

#endif  // SW_DEVICE_LIB_TESTING_TEST_FRAMEWORK_TEST_UTIL_H_
