// Copyright ${helper.date} Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.


#ifndef ${helper.header_macro_prefix}_TOP_${top["name"].upper()}_IRQ_H_
#define ${helper.header_macro_prefix}_TOP_${top["name"].upper()}_IRQ_H_

/**
 * @file
 * @brief Assembler-only Top-specific Definitions
 *
 * This file contains preprocessor definitions for use within assembly code.
 */

#ifdef __ASSEMBLER__

/**
 * SMC PLIC Interrupt Source.
 *
 * Enumeration of all SMC PLIC interrupt sources. The interrupt sources belonging to
 * the same peripheral are guaranteed to be consecutive.
 */
${helper.smc_helper.smc_plic_interrupts_define_render()}

#endif  // __ASSEMBLER__

#endif  // ${helper.header_macro_prefix}_TOP_${top["name"].upper()}_IRQ_H_
