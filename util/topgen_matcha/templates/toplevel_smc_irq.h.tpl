// Copyright Google Inc.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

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
