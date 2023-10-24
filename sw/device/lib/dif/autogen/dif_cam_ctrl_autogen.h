/*
 * Copyright 2023 Google LLC
 * Copyright lowRISC contributors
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


#ifndef OPENTITAN_SW_DEVICE_LIB_DIF_AUTOGEN_DIF_CAM_CTRL_AUTOGEN_H_
#define OPENTITAN_SW_DEVICE_LIB_DIF_AUTOGEN_DIF_CAM_CTRL_AUTOGEN_H_

// THIS FILE HAS BEEN GENERATED, DO NOT EDIT MANUALLY. COMMAND:
// util/make_new_dif.py --mode=regen --only=autogen

/**
 * @file
 * @brief <a href="/hw/ip/cam_ctrl/doc/">CAM_CTRL</a> Device Interface Functions
 */

#include <stdbool.h>
#include <stdint.h>

#include "sw/device/lib/base/macros.h"
#include "sw/device/lib/base/mmio.h"
#include "sw/device/lib/dif/dif_base.h"

#ifdef __cplusplus
extern "C" {
#endif // __cplusplus

/**
 * A handle to cam_ctrl.
 *
 * This type should be treated as opaque by users.
 */
typedef struct dif_cam_ctrl {
  /**
   * The base address for the cam_ctrl hardware registers.
   */
  mmio_region_t base_addr;
} dif_cam_ctrl_t;

/**
 * Creates a new handle for a(n) cam_ctrl peripheral.
 *
 * This function does not actuate the hardware.
 *
 * @param base_addr The MMIO base address of the cam_ctrl peripheral.
 * @param[out] cam_ctrl Out param for the initialized handle.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_init(mmio_region_t base_addr,
                               dif_cam_ctrl_t *cam_ctrl);

/**
 * A cam_ctrl interrupt request type.
 */
typedef enum dif_cam_ctrl_irq {
  /**
   * Raised if the cam detect motion through active high cam_int input signal.
   */
  kDifCamCtrlIrqCamMotionDetect = 0,
} dif_cam_ctrl_irq_t;

/**
 * A snapshot of the state of the interrupts for this IP.
 *
 * This is an opaque type, to be used with the `dif_cam_ctrl_irq_get_state()`
 * function.
 */
typedef uint32_t dif_cam_ctrl_irq_state_snapshot_t;

/**
 * Returns the state of all interrupts (i.e., pending or not) for this IP.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param[out] snapshot Out-param for interrupt state snapshot.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t
dif_cam_ctrl_irq_get_state(const dif_cam_ctrl_t *cam_ctrl,
                           dif_cam_ctrl_irq_state_snapshot_t *snapshot);

/**
 * Returns whether a particular interrupt is currently pending.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param irq An interrupt request.
 * @param[out] is_pending Out-param for whether the interrupt is pending.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_is_pending(const dif_cam_ctrl_t *cam_ctrl,
                                         dif_cam_ctrl_irq_t irq,
                                         bool *is_pending);

/**
 * Acknowledges all interrupts, indicating to the hardware that all
 * interrupts have been successfully serviced.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_acknowledge_all(const dif_cam_ctrl_t *cam_ctrl);

/**
 * Acknowledges a particular interrupt, indicating to the hardware that it has
 * been successfully serviced.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param irq An interrupt request.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_acknowledge(const dif_cam_ctrl_t *cam_ctrl,
                                          dif_cam_ctrl_irq_t irq);

/**
 * Forces a particular interrupt, causing it to be serviced as if hardware had
 * asserted it.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param irq An interrupt request.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_force(const dif_cam_ctrl_t *cam_ctrl,
                                    dif_cam_ctrl_irq_t irq);

/**
 * A snapshot of the enablement state of the interrupts for this IP.
 *
 * This is an opaque type, to be used with the
 * `dif_cam_ctrl_irq_disable_all()` and `dif_cam_ctrl_irq_restore_all()`
 * functions.
 */
typedef uint32_t dif_cam_ctrl_irq_enable_snapshot_t;

/**
 * Checks whether a particular interrupt is currently enabled or disabled.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param irq An interrupt request.
 * @param[out] state Out-param toggle state of the interrupt.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_get_enabled(const dif_cam_ctrl_t *cam_ctrl,
                                          dif_cam_ctrl_irq_t irq,
                                          dif_toggle_t *state);

/**
 * Sets whether a particular interrupt is currently enabled or disabled.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param irq An interrupt request.
 * @param state The new toggle state for the interrupt.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_set_enabled(const dif_cam_ctrl_t *cam_ctrl,
                                          dif_cam_ctrl_irq_t irq,
                                          dif_toggle_t state);

/**
 * Disables all interrupts, optionally snapshotting all enable states for later
 * restoration.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param[out] snapshot Out-param for the snapshot; may be `NULL`.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t
dif_cam_ctrl_irq_disable_all(const dif_cam_ctrl_t *cam_ctrl,
                             dif_cam_ctrl_irq_enable_snapshot_t *snapshot);

/**
 * Restores interrupts from the given (enable) snapshot.
 *
 * @param cam_ctrl A cam_ctrl handle.
 * @param snapshot A snapshot to restore from.
 * @return The result of the operation.
 */
OT_WARN_UNUSED_RESULT
dif_result_t dif_cam_ctrl_irq_restore_all(
    const dif_cam_ctrl_t *cam_ctrl,
    const dif_cam_ctrl_irq_enable_snapshot_t *snapshot);

#ifdef __cplusplus
} // extern "C"
#endif // __cplusplus

#endif // OPENTITAN_SW_DEVICE_LIB_DIF_AUTOGEN_DIF_CAM_CTRL_AUTOGEN_H_
