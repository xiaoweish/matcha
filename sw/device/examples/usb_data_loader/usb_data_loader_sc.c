/*
 * Copyright 2025 Google LLC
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

#include <stdbool.h>

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "ml_top_regs.h"
#include "sw/device/lib/dif/dif_ml_top.h"
#include "sw/device/lib/runtime/hart.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/test_util.h"
#include "sw/device/lib/usbdev/usbdev.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_ml_top_t ml_top;
static dif_uart_t uart;

void _ottf_main(void) {
  if (kDeviceType != kDeviceSimDV) {
    init_uart(TOP_MATCHA_UART0_BASE_ADDR, &uart);
  }
  LOG_INFO("usb_data_loader_sc");

  UsbdevContext ctx;
  uint8_t* ml_dmem = (uint8_t*)TOP_MATCHA_RAM_ML_DMEM_BASE_ADDR;
  ctx.verbose = true;
  ctx.dst = ml_dmem;
  CHECK_DIF_OK(UsbdevInit(&ctx, kUsbdevProfileBulk));

  while (true) {
    CHECK_DIF_OK(UsbdevPoll(&ctx));
    if (ctx.finished) {
      break;
    }
  }

  mmio_region_t ml_top_region =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR);
  CHECK_DIF_OK(dif_ml_top_init(ml_top_region, &ml_top));
  CHECK_DIF_OK(dif_ml_top_reset_ctrl_en(&ml_top));
  CHECK_DIF_OK(dif_ml_top_release_ctrl_en(&ml_top));

  bool kelvin_done = false;
  bool kelvin_fault = false;
  while (true) {
    if (!kelvin_done) {
      dif_ml_top_irq_state_snapshot_t snapshot;
      CHECK_DIF_OK(dif_ml_top_irq_get_state(&ml_top, &snapshot));
      if (snapshot & (1 << ML_TOP_INTR_STATE_FINISH_BIT)) {
        kelvin_done = true;
      }
      if (snapshot & (1 << ML_TOP_INTR_STATE_FAULT_BIT)) {
        kelvin_fault = true;
      }
      if (kelvin_done) {
        LOG_INFO("Kelvin done. Fault? %s", kelvin_fault ? "yes" : "no");
      }
    }
    CHECK_DIF_OK(UsbdevPoll(&ctx));
  }
}
