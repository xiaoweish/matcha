// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0



#ifndef MATCHA_SW_DEVICE_LIB_DIF_DIF_MAILBOX_H_
#define MATCHA_SW_DEVICE_LIB_DIF_DIF_MAILBOX_H_

/**
 * @file
 * @brief <a href="/hw/ip/mailbox/doc/">Mailbox for SC<->SMC communication</a> Device Interface Functions
 */

#include <stdint.h>

#include "sw/device/lib/dif/autogen/dif_mailbox_autogen.h"

#ifdef __cplusplus
extern "C" {
#endif  // __cplusplus


dif_result_t dif_mailbox_send_message(const dif_mailbox_t *mailbox, uint32_t *buf);
dif_result_t dif_mailbox_read_message(const dif_mailbox_t *mailbox, uint32_t *buf);


typedef struct dif_mailbox_intr_enable_reg {
  uint32_t res   : 29;
  uint8_t  eirq  : 1;
  uint8_t  rtirq : 1;
  uint8_t  wtirq : 1;
} dif_mailbox_intr_enable_reg_t;


/**
 * Runtime configuration for Mailbox for SC<->SMC communication.
 *
 * This struct describes (SOFTWARE) runtime information for one-time
 * configuration of the hardware.
 */
typedef struct dif_mailbox_config {
  dif_mailbox_intr_enable_reg_t intr_enable_reg;
} dif_mailbox_config_t;


/**
 * Parameters for a Mailbox for SC<->SMC communication transaction.
 */
typedef struct dif_mailbox_transaction {
  // Your fields here.
} dif_mailbox_transaction_t;

/**
 * An output location for a Mailbox for SC<->SMC communication transaction.
 */
typedef struct dif_mailbox_output {
  // Your fields here.
} dif_mailbox_output_t;

/**
 * Configures Mailbox for SC<->SMC communication with runtime information.
 *
 * This function should only need to be called once for the lifetime of
 * `handle`.
 *
 * @param mailbox A Mailbox for SC<->SMC communication handle.
 * @param config Runtime configuration parameters.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_mailbox_configure(
  const dif_mailbox_t *mailbox,
  dif_mailbox_config_t config);

/**
 * Begins a Mailbox for SC<->SMC communication transaction.
 *
 * Each call to this function should be sequenced with a call to
 * `dif_mailbox_end()`.
 *
 * @param mailbox A Mailbox for SC<->SMC communication handle.
 * @param transaction Transaction configuration parameters.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_mailbox_start(
  const dif_mailbox_t *mailbox,
  dif_mailbox_transaction_t transaction);

/** Ends a Mailbox for SC<->SMC communication transaction, writing the results to the given output.
 *
 * @param mailbox A Mailbox for SC<->SMC communication handle.
 * @param output Transaction output parameters.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_mailbox_end(
  const dif_mailbox_t *mailbox,
  dif_mailbox_output_t output);

/**
 * Locks out Mailbox for SC<->SMC communication functionality.
 *
 * This function is reentrant: calling it while functionality is locked will
 * have no effect and return `kDifOk`.
 *
 * @param mailbox A Mailbox for SC<->SMC communication handle.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_mailbox_lock(
  const dif_mailbox_t *mailbox);

/**
 * Checks whether this Mailbox for SC<->SMC communication is locked.
 *
 * @param mailbox A Mailbox for SC<->SMC communication handle.
 * @param[out] is_locked Out-param for the locked state.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_mailbox_is_locked(
  const dif_mailbox_t *mailbox,
  bool *is_locked);

#ifdef __cplusplus
}  // extern "C"
#endif  // __cplusplus

#endif  // MATCHA_SW_DEVICE_LIB_DIF_DIF_MAILBOX_H_
