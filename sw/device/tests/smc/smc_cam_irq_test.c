// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/irq.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"

#include "sw/device/lib/dif/dif_cam_ctrl.h"
#include "sw/device/lib/dif/dif_mailbox.h"
#include "sw/device/lib/dif/dif_rv_plic.h"

#include "hw/top_matcha/sw/autogen/top_matcha.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t uart;
static dif_cam_ctrl_t cam_ctrl;
// TODO(ykwang): Remove mailbox once we could terminate simulation.
static dif_mailbox_t mailbox;
static dif_rv_plic_t plic_smc;

// These flags are used in the test routine to verify that a corresponding
// interrupt has elapsed, and has been serviced. These are declared as volatile
// since they are referenced in the ISR routine as well as in the main program
// flow.
static volatile bool cam_ctrl_motion_detect_handled;

/**
 * CAM_CTRL ISR.
 *
 * Services CAM_CTRL interrupts, sets the appropriate flags that are used to
 * determine success or failure of the test.
 */
static void handle_cam_ctrl_isr(const dif_rv_plic_irq_id_t interrupt_id) {
  // NOTE: This initialization is superfluous, since the `default` case below
  // is effectively noreturn, but the compiler is unable to prove this.
  dif_cam_ctrl_irq_t cam_ctrl_irq = 0;

  switch (interrupt_id) {
    case kTopMatchaPlicIrqIdCamCtrlCamMotionDetect:
      CHECK(!cam_ctrl_motion_detect_handled,
            "CAM_CTRL motion detect IRQ asserted more than once");
      cam_ctrl_irq = kDifCamCtrlIrqCamMotionDetect;
      cam_ctrl_motion_detect_handled = true;
      break;
    default:
      LOG_FATAL("ISR is not implemented!");
  }

  CHECK_DIF_OK(dif_cam_ctrl_irq_acknowledge(&cam_ctrl, cam_ctrl_irq));
}

/**
 * External ISR.
 *
 * Handles all peripheral interrupts on Ibex. PLIC asserts an external interrupt
 * line to the CPU, which results in a call to this OTTF ISR. This ISR
 * overrides the default OTTF implementation.
 */
void ottf_external_isr(void) {
  //// Claim the IRQ by reading the Ibex specific CC register.
  dif_rv_plic_irq_id_t interrupt_id;
  CHECK_DIF_OK(dif_rv_plic_irq_claim(&plic_smc, kTopMatchaPlicTargetIbex0Smc, &interrupt_id));

  // Check if the interrupted peripheral is UART.
  top_matcha_plic_peripheral_smc_t peripheral_id =
      top_matcha_plic_interrupt_for_peripheral_smc[interrupt_id];
  CHECK(peripheral_id == kTopMatchaPlicPeripheralCamCtrl
        || peripheral_id == kTopMatchaPlicPeripheralIspWrapper,
        "ISR interrupted peripheral is not CAM_CTRL or ISP_WRAPPER!");
  switch (peripheral_id) {
    case kTopMatchaPlicPeripheralCamCtrl:
      handle_cam_ctrl_isr(interrupt_id);
      break;
    default:
      LOG_FATAL("Peripheral is not implemented!");
  }

  // Complete the IRQ by writing the IRQ source to the Ibex specific CC
  // register.
  CHECK_DIF_OK(dif_rv_plic_irq_complete(&plic_smc, kTopMatchaPlicTargetIbex0Smc, interrupt_id));
}

static void uart_initialise(mmio_region_t base_addr, dif_uart_t *uart) {
  CHECK_DIF_OK(dif_uart_init(base_addr, uart));
  CHECK_DIF_OK(
      dif_uart_configure(uart, (dif_uart_config_t){
                                   .baudrate = kUartBaudrate,
                                   .clk_freq_hz = kClockFreqPeripheralHz,
                                   .parity_enable = kDifToggleDisabled,
                                   .parity = kDifUartParityEven,
                               }));
}

/**
 * Configures all the relevant interrupts in CAM_CTRL.
 */
static void cam_ctrl_configure_irqs(dif_cam_ctrl_t *cam_ctrl) {
  CHECK_DIF_OK(
    dif_cam_ctrl_irq_set_enabled(cam_ctrl, kDifCamCtrlIrqCamMotionDetect,
                                 kDifToggleEnabled));
}

/**
 * Configures all the relevant interrupts in PLIC_SEC.
 */
static void plic_smc_configure_irqs(dif_rv_plic_t *plic) {
  // Set IRQ priorities to MAX
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      plic, kTopMatchaPlicIrqIdCamCtrlCamMotionDetect,
      kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      plic, kTopMatchaPlicIrqIdIspWrapperIsp, kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      plic, kTopMatchaPlicIrqIdIspWrapperMi, kDifRvPlicMaxPriority));

  // Set Ibex IRQ priority threshold level
  CHECK_DIF_OK(dif_rv_plic_target_set_threshold(
      plic, kTopMatchaPlicTargetIbex0Smc, kDifRvPlicMinPriority));

  // Enable IRQs in PLIC
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      plic, kTopMatchaPlicIrqIdCamCtrlCamMotionDetect,
      kTopMatchaPlicTargetIbex0Smc, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      plic, kTopMatchaPlicIrqIdIspWrapperIsp, kTopMatchaPlicTargetIbex0Smc,
      kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      plic, kTopMatchaPlicIrqIdIspWrapperMi, kTopMatchaPlicTargetIbex0Smc,
      kDifToggleEnabled));
}

/**
 * Configures all the relevant interrupts in MAILBOX.
 */
static void mailbox_configure_irqs(dif_mailbox_t *plic) {
  CHECK_DIF_OK(
    dif_mailbox_irq_set_enabled(&mailbox, kDifMailboxIrqRtirq, kDifToggleEnabled));
  CHECK_DIF_OK(
    dif_mailbox_irq_set_enabled(&mailbox, kDifMailboxIrqWtirq, kDifToggleEnabled));
  CHECK_DIF_OK(
    dif_mailbox_irq_set_enabled(&mailbox, kDifMailboxIrqEirq, kDifToggleEnabled));
}

static void execute_test() {
  // Force CAM_CTRL motion detect interrupt.
  cam_ctrl_motion_detect_handled = false;
  CHECK_DIF_OK(dif_cam_ctrl_irq_force(&cam_ctrl, kDifCamCtrlIrqCamMotionDetect));
  // Check if the IRQ has occured and has been handled appropriately.
  if (!cam_ctrl_motion_detect_handled) {
    busy_spin_micros(10);
  }
  CHECK(cam_ctrl_motion_detect_handled, "CAM_CTRL motion detect IRQ has not been handled!");

  // TODO(ykwang): revise this with test status check.
  uint32_t tx = 0xEDEDEDED;
  CHECK_DIF_OK(dif_mailbox_send_message(&mailbox, &tx));
}

void _ottf_main(void) {
  irq_global_ctrl(true);
  irq_external_ctrl(true);

  // Initialize each dif device.
  CHECK_DIF_OK(
    dif_rv_plic_init(mmio_region_from_addr(TOP_MATCHA_RV_PLIC_SMC_BASE_ADDR),
                     &plic_smc));
  CHECK_DIF_OK(
    dif_cam_ctrl_init(mmio_region_from_addr(TOP_MATCHA_CAM_CTRL_BASE_ADDR),
                      &cam_ctrl));
  CHECK_DIF_OK(
    dif_mailbox_init(mmio_region_from_addr(TOP_MATCHA_MAILBOX_SMC_BASE_ADDR),
                     &mailbox));

  // Configure irqs for cam, isp and plic.
  cam_ctrl_configure_irqs(&cam_ctrl);
  plic_smc_configure_irqs(&plic_smc);
  mailbox_configure_irqs(&mailbox);

  execute_test();
}
