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


#ifndef SW_DEVICE_EXAMPLES_HELLO_WORLD_MULTICORE_HELLO_WORLD_MULTICORE_SC_LOADERS_H_
#define SW_DEVICE_EXAMPLES_HELLO_WORLD_MULTICORE_HELLO_WORLD_MULTICORE_SC_LOADERS_H_

#if defined(__cplusplus)
extern "C" {
#endif

void load_init(void);
void load_smc(void);
void load_kelvin(void);

#if defined(__cplusplus)
}
#endif

#endif  // SW_DEVICE_EXAMPLES_HELLO_WORLD_MULTICORE_HELLO_WORLD_MULTICORE_SC_LOADERS_H_
