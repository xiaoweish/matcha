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


#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/examples/i2s_record_playback/i2s_record_playback.h"
#include "sw/device/examples/i2s_record_playback/i2s_record_playback_smc_bin.h"  // Generated.
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_gpio.h"
#include "sw/device/lib/dif/dif_pinmux.h"
#include "sw/device/lib/dif/dif_rv_plic.h"
#include "sw/device/lib/dif/dif_smc_ctrl.h"
#include "sw/device/lib/dif/dif_tlul_mailbox.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/hart.h"
#include "sw/device/lib/runtime/irq.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/test_util.h"

static dif_gpio_t gpio;
static dif_pinmux_t pinmux;
static dif_rv_plic_t plic;
static dif_tlul_mailbox_t mailbox;
static dif_smc_ctrl_t smc_ctrl;
static dif_uart_t uart;

OTTF_DEFINE_TEST_CONFIG();

void ottf_external_isr(void) {
  dif_rv_plic_irq_id_t interrupt_id;
  CHECK_DIF_OK(
      dif_rv_plic_irq_claim(&plic, kTopMatchaPlicTargetIbex0, &interrupt_id));

  top_matcha_plic_peripheral_t peripheral_id =
      top_matcha_plic_interrupt_for_peripheral[interrupt_id];
  CHECK(peripheral_id == kTopMatchaPlicPeripheralGpio ||
            peripheral_id == kTopMatchaPlicPeripheralTlulMailboxSec,
        "ISR got an interrupt from a non-GPIO");

  if (peripheral_id == kTopMatchaPlicPeripheralGpio) {
    dif_gpio_irq_t gpio_num = interrupt_id - kTopMatchaPlicIrqIdGpioGpio0;
    CHECK(gpio_num == 0);
    CHECK_DIF_OK(dif_gpio_irq_acknowledge(&gpio, gpio_num));
    bool gpio_state;
    CHECK_DIF_OK(dif_gpio_read(&gpio, gpio_num, &gpio_state));
    // The GPIO will be high when the button is not pressed.
    uint32_t msg = gpio_state ? kMessageGpioReleased : kMessageGpioPressed;
    CHECK_DIF_OK(dif_tlul_mailbox_send_message(&mailbox, &msg));
  }
  if (peripheral_id == kTopMatchaPlicPeripheralTlulMailboxSec) {
    CHECK_DIF_OK(
        dif_tlul_mailbox_irq_acknowledge(&mailbox, kDifTlulMailboxIrqRtirq));
    uint32_t msg;
    CHECK_DIF_OK(dif_tlul_mailbox_read_message(&mailbox, &msg));
    if (msg == kMessageEnableLed) {
      CHECK_DIF_OK(dif_gpio_write(&gpio, 1, true));
    }
    if (msg == kMessageDisableLed) {
      CHECK_DIF_OK(dif_gpio_write(&gpio, 1, false));
    }
  }
  CHECK_DIF_OK(
      dif_rv_plic_irq_complete(&plic, kTopMatchaPlicTargetIbex0, interrupt_id));
}

void _ottf_main(void) {
  // Initialize the UART to enable logging for non-DV simulation platforms.
  if (kDeviceType != kDeviceSimDV) {
    init_uart(TOP_MATCHA_UART0_BASE_ADDR, &uart);
  }
  CHECK_DIF_OK(
      dif_gpio_init(mmio_region_from_addr(TOP_MATCHA_GPIO_BASE_ADDR), &gpio));
  CHECK_DIF_OK(dif_pinmux_init(
      mmio_region_from_addr(TOP_MATCHA_PINMUX_AON_BASE_ADDR), &pinmux));
  CHECK_DIF_OK(dif_smc_ctrl_init(
      mmio_region_from_addr(TOP_MATCHA_SMC_CTRL_BASE_ADDR), &smc_ctrl));
  CHECK_DIF_OK(dif_tlul_mailbox_init(
      mmio_region_from_addr(TOP_MATCHA_TLUL_MAILBOX_SEC_BASE_ADDR), &mailbox));

  if (kDeviceType == kDeviceFpgaNexus) {
    memcpy((void*)TOP_MATCHA_RAM_SMC_BASE_ADDR, smc_bin, smc_bin_len);
  }
  CHECK_DIF_OK(dif_smc_ctrl_set_en(&smc_ctrl));

  // Mux I2S to IOD ports
  CHECK_DIF_OK(dif_pinmux_output_select(&pinmux, kTopMatchaPinmuxMioOutIod0,
        kTopMatchaPinmuxOutselI2s0RxSclk));
  CHECK_DIF_OK(dif_pinmux_output_select(&pinmux, kTopMatchaPinmuxMioOutIod1,
        kTopMatchaPinmuxOutselI2s0RxWs));
  CHECK_DIF_OK(dif_pinmux_input_select(&pinmux, kTopMatchaPinmuxPeripheralInI2s0RxSd,
        kTopMatchaPinmuxInselIod2));
  CHECK_DIF_OK(dif_pinmux_output_select(&pinmux, kTopMatchaPinmuxMioOutIod3,
        kTopMatchaPinmuxOutselI2s0TxSclk));
  CHECK_DIF_OK(dif_pinmux_output_select(&pinmux, kTopMatchaPinmuxMioOutIod4,
        kTopMatchaPinmuxOutselI2s0TxWs));
  CHECK_DIF_OK(dif_pinmux_output_select(&pinmux, kTopMatchaPinmuxMioOutIod5,
        kTopMatchaPinmuxOutselI2s0TxSd));
  // Bind switch on IOR5 to GPIO0 and configure interrupts.
  CHECK_DIF_OK(dif_rv_plic_init(
      mmio_region_from_addr(TOP_MATCHA_RV_PLIC_BASE_ADDR), &plic));
  CHECK_DIF_OK(dif_pinmux_output_select(&pinmux, kTopMatchaPinmuxMioOutIoa8,
                                        kTopMatchaPinmuxOutselGpioGpio1));
  CHECK_DIF_OK(dif_gpio_output_set_enabled(&gpio, 1, kDifToggleEnabled));
  CHECK_DIF_OK(dif_pinmux_input_select(&pinmux,
                                       kTopMatchaPinmuxPeripheralInGpioGpio0,
                                       kTopMatchaPinmuxInselIor5));
  CHECK_DIF_OK(dif_gpio_output_set_enabled(&gpio, 0, kDifToggleDisabled));
  CHECK_DIF_OK(dif_gpio_irq_set_trigger(&gpio, (1 << 0) /* GPIO 0*/,
                                        kDifGpioIrqTriggerEdgeRisingFalling));
  CHECK_DIF_OK(
      dif_gpio_irq_set_enabled(&gpio, kDifGpioIrqGpio0, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(&plic, kTopMatchaPlicIrqIdGpioGpio0,
                                            kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(&plic, kTopMatchaPlicIrqIdGpioGpio0,
                                           kTopMatchaPlicTargetIbex0,
                                           kDifToggleEnabled));
  CHECK_DIF_OK(dif_tlul_mailbox_irq_set_enabled(
      &mailbox, kDifTlulMailboxIrqRtirq, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      &plic, kTopMatchaPlicIrqIdTlulMailboxSecRtirq, kTopMatchaPlicTargetIbex0,
      kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      &plic, kTopMatchaPlicIrqIdTlulMailboxSecRtirq, kDifRvPlicMaxPriority));
  irq_global_ctrl(true);
  irq_external_ctrl(true);

  while (true) {
    wait_for_interrupt();
  }
  __builtin_unreachable();
}
