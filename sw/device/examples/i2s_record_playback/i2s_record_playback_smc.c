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


#include <limits.h>

#include "hw/top_matcha/ip/i2s/data/i2s_regs.h"
#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/examples/i2s_record_playback/i2s_record_playback.h"
#include "sw/device/lib/dif/dif_i2s.h"
#include "sw/device/lib/dif/dif_rv_plic.h"
#include "sw/device/lib/dif/dif_tlul_mailbox.h"
#include "sw/device/lib/runtime/hart.h"
#include "sw/device/lib/runtime/irq.h"
#include "sw/device/lib/runtime/log.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"
#include "sw/device/lib/testing/test_framework/status.h"
#include "sw/device/lib/testing/test_framework/test_util.h"

OTTF_DEFINE_TEST_CONFIG();

static dif_i2s_t i2s;
static dif_rv_plic_t plic_smc;
static dif_uart_t smc_uart;
static dif_tlul_mailbox_t mailbox;

volatile bool i2s_rx_watermark_seen = false;
volatile bool i2s_tx_watermark_seen = false;
volatile bool i2s_tx_empty_seen = false;
volatile bool record = false;

#define ABS(x) (x > 0 ? x : -x)

#define kFilterSamples (256)
int16_t samples_left[kFilterSamples] = {0};
int16_t samples_right[kFilterSamples] = {0};
size_t index_left = 0;
size_t index_right = 0;
int32_t total_left = 0;
int32_t total_right = 0;

void ottf_external_isr(void) {
  dif_rv_plic_irq_id_t interrupt_id;
  CHECK_DIF_OK(dif_rv_plic_irq_claim(&plic_smc, kTopMatchaPlicTargetIbex0Smc,
                                     &interrupt_id));

  top_matcha_plic_peripheral_smc_t peripheral_id =
      top_matcha_plic_interrupt_for_peripheral_smc[interrupt_id];
  switch (peripheral_id) {
    case kTopMatchaPlicPeripheralTlulMailboxSmc: {
      uint32_t message;
      CHECK_DIF_OK(
          dif_tlul_mailbox_irq_acknowledge(&mailbox, kDifTlulMailboxIrqRtirq));
      CHECK_DIF_OK(dif_tlul_mailbox_read_message(&mailbox, &message));
      if (message == kMessageGpioPressed) {
        record = true;
      } else if (message == kMessageGpioReleased) {
        record = false;
      } else {
        CHECK(false, "Unknown message");
      }
      break;
    }
    case kTopMatchaPlicPeripheralI2s0: {
      switch (interrupt_id) {
        case kTopMatchaPlicIrqIdI2s0RxWatermark:
          // Acknowledge and disable the interrupt.
          // It will be re-enabled after the RX FIFO is drained.
          CHECK_DIF_OK(dif_i2s_irq_acknowledge(&i2s, kDifI2sIrqRxWatermark));
          CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqRxWatermark,
                                               kDifToggleDisabled));
          i2s_rx_watermark_seen = true;
          break;
        case kTopMatchaPlicIrqIdI2s0TxWatermark:
          // Acknowledge and disable the interrupt.
          // It will be re-enabled after the TX FIFO is reloaded.
          CHECK_DIF_OK(dif_i2s_irq_acknowledge(&i2s, kDifI2sIrqTxWatermark));
          CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqTxWatermark,
                                               kDifToggleDisabled));
          i2s_tx_watermark_seen = true;
          break;
        case kTopMatchaPlicIrqIdI2s0TxEmpty:
          CHECK_DIF_OK(dif_i2s_irq_acknowledge(&i2s, kDifI2sIrqTxEmpty));
          CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqTxEmpty,
                                               kDifToggleDisabled));
          i2s_tx_empty_seen = true;
          break;
        default:
          CHECK(false, "Unhandled I2S interrupt");
      }
      break;
    }
    default:
      CHECK(false, "Unhandled peripheral!");
  }

  CHECK_DIF_OK(dif_rv_plic_irq_complete(&plic_smc, kTopMatchaPlicTargetIbex0Smc,
                                        interrupt_id));
}

#define kSamples (5 * 16000)
uint32_t samples[kSamples];

void _ottf_main(void) {
  // Initialize the SMC UART to enable logging for non-DV simulation platforms.
  if (kDeviceType != kDeviceSimDV) {
    init_uart(TOP_MATCHA_SMC_UART_BASE_ADDR, &smc_uart);
  }
  CHECK_DIF_OK(dif_rv_plic_init(
      mmio_region_from_addr(TOP_MATCHA_RV_PLIC_SMC_BASE_ADDR), &plic_smc));
  CHECK_DIF_OK(dif_tlul_mailbox_init(
      mmio_region_from_addr(TOP_MATCHA_TLUL_MAILBOX_SMC_BASE_ADDR), &mailbox));

  CHECK_DIF_OK(dif_tlul_mailbox_irq_set_enabled(
      &mailbox, kDifTlulMailboxIrqRtirq, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      &plic_smc, kTopMatchaPlicIrqIdTlulMailboxSmcRtirq,
      kTopMatchaPlicTargetIbex0Smc, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      &plic_smc, kTopMatchaPlicIrqIdTlulMailboxSmcRtirq,
      kDifRvPlicMaxPriority));

  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      &plic_smc, kTopMatchaPlicIrqIdI2s0RxWatermark, kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      &plic_smc, kTopMatchaPlicIrqIdI2s0RxWatermark,
      kTopMatchaPlicTargetIbex0Smc, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      &plic_smc, kTopMatchaPlicIrqIdI2s0TxWatermark, kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      &plic_smc, kTopMatchaPlicIrqIdI2s0TxWatermark,
      kTopMatchaPlicTargetIbex0Smc, kDifToggleEnabled));
  CHECK_DIF_OK(dif_rv_plic_irq_set_priority(
      &plic_smc, kTopMatchaPlicIrqIdI2s0TxEmpty, kDifRvPlicMaxPriority));
  CHECK_DIF_OK(dif_rv_plic_irq_set_enabled(
      &plic_smc, kTopMatchaPlicIrqIdI2s0TxEmpty, kTopMatchaPlicTargetIbex0Smc,
      kDifToggleEnabled));
  irq_global_ctrl(true);
  irq_external_ctrl(true);

  memset(samples, 0xa5, sizeof(samples));
  CHECK_DIF_OK(
      dif_i2s_init(mmio_region_from_addr(TOP_MATCHA_I2S0_BASE_ADDR), &i2s));

  // Clear RX FIFO
  uint32_t reg_val;
  reg_val = mmio_region_read32(i2s.base_addr, I2S_FIFO_CTRL_REG_OFFSET);
  reg_val = bitfield_bit32_write(reg_val, I2S_FIFO_CTRL_RXRST_BIT, 1);
  reg_val = bitfield_field32_write(reg_val, I2S_FIFO_CTRL_TXILVL_FIELD, 3);
  mmio_region_write32(i2s.base_addr, I2S_FIFO_CTRL_REG_OFFSET, reg_val);

  CHECK_DIF_OK(dif_i2s_irq_acknowledge_all(&i2s));
  CHECK_DIF_OK(
      dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqRxWatermark, kDifToggleEnabled));

  while (true) {
    // Wait until the mailbox tells us to start
    while (true) {
      if (!record) {
        wait_for_interrupt();
      }
      if (record) {
        break;
      }
    }

    uint32_t message_enable_led = kMessageEnableLed;
    CHECK_DIF_OK(dif_tlul_mailbox_send_message(&mailbox, &message_enable_led));
    LOG_INFO("Start recording...");
    // Configure and enable recording
    reg_val = mmio_region_read32(i2s.base_addr, I2S_CTRL_REG_OFFSET);
    reg_val = bitfield_bit32_write(reg_val, I2S_CTRL_RX_BIT, 1);
    reg_val = bitfield_field32_write(reg_val, I2S_CTRL_NCO_RX_FIELD,
                                     24);  // divide by 24
    mmio_region_write32(i2s.base_addr, I2S_CTRL_REG_OFFSET, reg_val);

    // Record until our buffer is full, or the mailbox told us to stop.
    int sample = 0;
    while (sample < ARRAYSIZE(samples) && record) {
      CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqRxWatermark,
                                           kDifToggleEnabled));
      while (!i2s_rx_watermark_seen) {
        wait_for_interrupt();
      }
      i2s_rx_watermark_seen = false;

      bool empty;
      CHECK_DIF_OK(dif_i2s_rxfifo_empty(&i2s, &empty));
      while (!empty) {
        reg_val = mmio_region_read32(i2s.base_addr, I2S_RDATA_REG_OFFSET);
        // For each sample, split into left and right channel values,
        // and update the moving average.
        int16_t left = reg_val >> 16;
        int16_t right = reg_val & 0xFFFF;
        total_left -= samples_left[index_left];
        total_right -= samples_right[index_right];
        total_left += left;
        samples_left[index_left] = left;
        total_right += right;
        samples_right[index_right] = right;
        index_left = (index_left + 1) % ARRAYSIZE(samples_left);
        index_right = (index_right + 1) % ARRAYSIZE(samples_right);
        int16_t mean_left = total_left / ARRAYSIZE(samples_left);
        int16_t mean_right = total_right / ARRAYSIZE(samples_right);

        // Subtract the moving average from each channel, and repack into the
        // sample buffer.
        uint32_t offset_reg_val = (((left - mean_left) & 0xFFFF) << 16) |
                                  ((right - mean_right) & 0xFFFF);
        samples[sample++] = offset_reg_val;
        CHECK_DIF_OK(dif_i2s_rxfifo_empty(&i2s, &empty));
        if (sample == ARRAYSIZE(samples) || !record) {
          break;
        }
      }
    }

    // Disable recording
    reg_val = mmio_region_read32(i2s.base_addr, I2S_CTRL_REG_OFFSET);
    reg_val = bitfield_bit32_write(reg_val, I2S_CTRL_RX_BIT, 0);
    mmio_region_write32(i2s.base_addr, I2S_CTRL_REG_OFFSET, reg_val);
    uint32_t message_disable_led = kMessageDisableLed;
    CHECK_DIF_OK(dif_tlul_mailbox_send_message(&mailbox, &message_disable_led));

    LOG_INFO("Done recording %d samples", sample);
    int samples_captured = sample;

    // Calculate the min/max of the audio, after correcting DC offsets
    int32_t max = INT16_MIN;
    int32_t min = INT16_MAX;
    for (int i = 1; i < (samples_captured * 2); i += 2) {
      int16_t* samples_s16 = (int16_t*)samples;
      int32_t sample = samples_s16[i];
      if (sample < min) {
        min = sample;
      }
      if (sample > max) {
        max = sample;
      }
    }

    // Calculate a scaling factor, and use this to scale the waveform
    // to a peak of 75% amplitude.
    int32_t scale_max = ((int32_t)max * 100) / ((int32_t)INT16_MAX);
    int32_t scale_min = ABS(((int32_t)min * 100) / ((int32_t)INT16_MIN));
    int32_t scale = scale_max > scale_min ? scale_max : scale_min;
    for (int i = 1; i < (samples_captured * 2); i += 2) {
      int16_t* samples_s16 = (int16_t*)samples;
      int16_t sample = samples_s16[i];
      int16_t scaled_sample = (int16_t)(((int32_t)sample * 100) / scale);
      scaled_sample = (((int32_t)scaled_sample * 75) / 100);
      samples_s16[i] = scaled_sample;
    }

    LOG_INFO("Playing back recorded samples...");
    // Enable TX interrupts, disable RX interrupts
    CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqRxWatermark,
                                         kDifToggleDisabled));
    CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqTxWatermark,
                                         kDifToggleEnabled));
    CHECK_DIF_OK(
        dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqTxEmpty, kDifToggleEnabled));

    reg_val = mmio_region_read32(i2s.base_addr, I2S_CTRL_REG_OFFSET);
    reg_val = bitfield_bit32_write(reg_val, I2S_CTRL_TX_BIT, 1);
    reg_val = bitfield_field32_write(reg_val, I2S_CTRL_NCO_TX_FIELD,
                                     48);  // divide by 96
    mmio_region_write32(i2s.base_addr, I2S_CTRL_REG_OFFSET, reg_val);
    uint32_t samples_to_tx = sample;
    uint32_t tx_audio_count = 0;
    while (tx_audio_count < samples_to_tx) {
      while (!i2s_tx_watermark_seen) {
        wait_for_interrupt();
      }
      i2s_tx_watermark_seen = false;
      i2s_tx_empty_seen = false;

      // Push as many bytes into the FIFO as we can manage. If this
      // goes until we write the all, so much the better.
      bool full;
      do {
        CHECK_DIF_OK(dif_i2s_txfifo_full(&i2s, &full));
        if (full) {
          break;
        }
        uint32_t next_tx_val = samples[tx_audio_count++];
        mmio_region_write32(i2s.base_addr, I2S_WDATA_REG_OFFSET, next_tx_val);
      } while (tx_audio_count < samples_to_tx && !full);
      CHECK_DIF_OK(dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqTxWatermark,
                                           kDifToggleEnabled));
      CHECK_DIF_OK(
          dif_i2s_irq_set_enabled(&i2s, kDifI2sIrqTxEmpty, kDifToggleEnabled));
    }

    // Wait for the FIFO to drain, we should receive the empty interrupt.
    while (!i2s_tx_empty_seen) {
      wait_for_interrupt();
    }
    reg_val = mmio_region_read32(i2s.base_addr, I2S_CTRL_REG_OFFSET);
    reg_val = bitfield_bit32_write(reg_val, I2S_CTRL_TX_BIT, 0);
    mmio_region_write32(i2s.base_addr, I2S_CTRL_REG_OFFSET, reg_val);
    LOG_INFO("Done with playback.");
  }
  __builtin_unreachable();
}
