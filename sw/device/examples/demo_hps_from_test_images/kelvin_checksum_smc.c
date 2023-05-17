#include "hw/top_matcha/ip/ml_top/data/ml_top_regs.h"  // Generated.
#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/examples/demo_hps_from_test_images/kelvin_checksum_bin.h"  // Generated.
#include "sw/device/examples/testdata/hps_images/hps_images.h"  //Generated.
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"

#define TOP_MATCHA_RAM_ML_DMEM_IMG_OFFSET_ADDR  0x00300000
#define TOP_MATCHA_RAM_ML_DMEM_OUT_OFFSET_ADDR  0x00380000

OTTF_DEFINE_TEST_CONFIG();

static dif_uart_t smc_uart;

void _ottf_main(void) {
  CHECK_DIF_OK(dif_uart_init(
      mmio_region_from_addr(TOP_MATCHA_SMC_UART_BASE_ADDR), &smc_uart));
  CHECK_DIF_OK(
      dif_uart_configure(&smc_uart, (dif_uart_config_t){
                                        .baudrate = kUartBaudrate,
                                        .clk_freq_hz = kClockFreqPeripheralHz,
                                        .parity_enable = kDifToggleDisabled,
                                        .parity = kDifUartParityEven,
                                        .tx_enable = kDifToggleEnabled,
                                        .rx_enable = kDifToggleDisabled,
                                    }));
  base_uart_stdout(&smc_uart);
  LOG_INFO("[SMC] Demo app start from SMC!");

  // Create an array with the pointers to the image frame
  // Cast the type from unsigned char into uint32_t
  const uint32_t * const hps_image_frame[] = {(const uint32_t *) hps_0,
                                              (const uint32_t *) hps_1,
                                              (const uint32_t *) hps_2,
                                              (const uint32_t *) hps_3,
                                              (const uint32_t *) hps_4,
                                              (const uint32_t *) hps_5,
                                              (const uint32_t *) hps_6};
  const unsigned int hps_image_frame_byte_len[] = {hps_0_len, hps_1_len,
                                                   hps_2_len, hps_3_len,
                                                   hps_4_len, hps_5_len,
                                                   hps_6_len};
  const uint32_t golden_checksum[] = {0x0d42e16c, 0x687bc994, 0x7d6ff262,
                                      0xd852fbab, 0x1b119323, 0xc911c378,
                                      0x7725c13a};

  const int num_of_frames = 7;

  // Fill the memory with zeroes.
  mmio_region_t ml_dmem =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  for (int i = 0; i < TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES / sizeof(uint32_t);
       ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t), 0);
  }
  LOG_INFO("[SMC] Finished initializing ML DMEM");

  // Load Kelvin binary.
  uint32_t *kelvin_bin_uint32 =
      (uint32_t *)kelvin_bin;
  for (int i = 0; i < kelvin_bin_len / sizeof(uint32_t); ++i) {
    mmio_region_write32(
        ml_dmem, i * sizeof(uint32_t), kelvin_bin_uint32[i]);
  }
  LOG_INFO("[SMC] Finished loading Kelvin binary");

  mmio_region_t ml_hps_base =
      mmio_region_from_addr(TOP_MATCHA_RAM_ML_DMEM_BASE_ADDR +
                            TOP_MATCHA_RAM_ML_DMEM_IMG_OFFSET_ADDR);
  mmio_region_t ml_core =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR);
  mmio_region_write32(ml_core, ML_TOP_CTRL_REG_OFFSET, ML_TOP_CTRL_REG_RESVAL);

  // Run ML models and verify HPS images.
  for (int frame_idx = 0; frame_idx < num_of_frames; ++frame_idx) {
    // Load HPS images 0-6 into ML DMEM.
    // Read HPS images 0-6 from ML DMEM and compute checksum.
    LOG_INFO("[SMC] Start frame [%d]", frame_idx);
    CHECK(hps_image_frame_byte_len[frame_idx] % sizeof(uint32_t) == 0,
          "The frame is not word align");
    for (uintptr_t word_idx = 0;
         word_idx < hps_image_frame_byte_len[frame_idx] / sizeof(uint32_t);
         ++word_idx) {
      uintptr_t offset = word_idx * sizeof(uint32_t);
      mmio_region_write32(ml_hps_base, offset,
                         hps_image_frame[frame_idx][word_idx]);
    }

    // Start up Kelvin.
    mmio_region_write32(ml_core, ML_TOP_CTRL_REG_OFFSET, 0x0);
    LOG_INFO("[SMC] Kelvin starts computing checksum.");
    uint32_t intr_state =
        mmio_region_read32(ml_core, ML_TOP_INTR_STATE_REG_OFFSET);
    while (intr_state == 0x0) {
      intr_state = mmio_region_read32(ml_core, ML_TOP_INTR_STATE_REG_OFFSET);
      busy_spin_micros(10); // Wait for 10ms.
    }
    mmio_region_write32(ml_core, ML_TOP_CTRL_REG_OFFSET,
                        ML_TOP_CTRL_REG_RESVAL);
    mmio_region_write32(ml_core, ML_TOP_INTR_STATE_REG_OFFSET, intr_state);
    LOG_INFO("[SMC] Kelvin finished computing checksum.");

    // Verify checksum
    mmio_region_t ml_checksum_base =
        mmio_region_from_addr(TOP_MATCHA_RAM_ML_DMEM_BASE_ADDR +
                              TOP_MATCHA_RAM_ML_DMEM_OUT_OFFSET_ADDR);
    const uint32_t checksum_val = mmio_region_read32(
                              ml_checksum_base, 0);
    mmio_region_write32(ml_checksum_base, 0, 0x0);
    CHECK(checksum_val == golden_checksum[frame_idx],
          "[Frame %d] Checksum is wrong - Expected: 0x%08x | Actual: 0x%08x",
          frame_idx, golden_checksum[frame_idx], checksum_val);
    LOG_INFO("[SMC] Frame [%d] passed checksum!", frame_idx);
  }

  LOG_INFO("[SMC] Demo 1.2 is done.");
  asm volatile("wfi");
}
