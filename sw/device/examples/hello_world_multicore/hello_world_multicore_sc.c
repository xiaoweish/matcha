#include "hw/top_matcha/ip/ml_top/data/ml_top_regs.h" // Generated.
#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/examples/hello_world_multicore/hello_world_multicore_smc_fpga_nexus_bin.h" // Generated.
#include "sw/device/examples/hello_world_multicore/kelvin_sim_verilator_bin.h" // Generated.
#include "sw/device/lib/arch/device.h"
#include "sw/device/lib/dif/dif_smc_ctrl.h"
#include "sw/device/lib/dif/dif_uart.h"
#include "sw/device/lib/runtime/print.h"
#include "sw/device/lib/testing/test_framework/check.h"
#include "sw/device/lib/testing/test_framework/ottf_test_config.h"

/*
 * Sample program to run some code on all cores in the system.
 * SC - Orchestrate the other cores, print status to UART.
 * SMC - Print to UART.
 * Kelvin - Add 1 to all words in a fixed block of memory.
 */

OTTF_DEFINE_TEST_CONFIG();

static dif_smc_ctrl_t smc_ctrl;
static dif_uart_t uart;

void _ottf_main(void) {
  CHECK_DIF_OK(
      dif_uart_init(mmio_region_from_addr(TOP_MATCHA_UART0_BASE_ADDR), &uart));
  CHECK_DIF_OK(
      dif_uart_configure(&uart, (dif_uart_config_t){
                                    .baudrate = kUartBaudrate,
                                    .clk_freq_hz = kClockFreqPeripheralHz,
                                    .parity_enable = kDifToggleDisabled,
                                    .parity = kDifUartParityEven,
                                }));
  base_uart_stdout(&uart);

  LOG_INFO("hello_world_multicore_sc");

  // Copy embedded binary to SMC RAM.
  memcpy((void *)TOP_MATCHA_RAM_SMC_BASE_ADDR,
         hello_world_multicore_smc_fpga_nexus_bin,
         hello_world_multicore_smc_fpga_nexus_bin_len);

  // Load Kelvin's memory space.
  uint32_t kelvin_data_offset = 0x100000; // 1MB
  uint32_t kelvin_data_size = 0x1000;     // 1024 32-bit words
  mmio_region_t ml_dmem =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  for (int i = 0; i < TOP_MATCHA_ML_TOP_DMEM_SIZE_BYTES / sizeof(uint32_t);
       ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t), 0);
  }
  uint32_t *kelvin_sim_verilator_bin_uint32 =
      (uint32_t *)kelvin_sim_verilator_bin;
  for (int i = 0; i < kelvin_sim_verilator_bin_len / sizeof(uint32_t); ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t),
                        kelvin_sim_verilator_bin_uint32[i]);
  }

  for (uint32_t i = kelvin_data_offset; i < kelvin_data_offset + kelvin_data_size;
       i += sizeof(uint32_t)) {
    mmio_region_write32(ml_dmem, i, i);
  }

  LOG_INFO("Kelvin data before execution:");
  for (uint32_t i = kelvin_data_offset; i < kelvin_data_offset + kelvin_data_size;
       i += sizeof(uint32_t)) {
    uint32_t val = mmio_region_read32(ml_dmem, i);
    if (i % 64 == 0) {
      base_printf("\r\n0x%08x:", i);
    }
    base_printf(" 0x%08x", val);
  }
  base_printf("\r\n");

  // Enable SMC.
  CHECK_DIF_OK(dif_smc_ctrl_init(
      mmio_region_from_addr(TOP_MATCHA_SMC_CTRL_BASE_ADDR), &smc_ctrl));
  CHECK_DIF_OK(dif_smc_ctrl_set_en(&smc_ctrl));

  // Start up Kelvin.
  mmio_region_t base_addr =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_CORE_BASE_ADDR);
  mmio_region_write32(base_addr, ML_TOP_CTRL_REG_OFFSET, ML_TOP_CTRL_REG_RESVAL);
  mmio_region_write32(base_addr, ML_TOP_CTRL_REG_OFFSET, ~(1 << ML_TOP_CTRL_ML_RESET_BIT));
  uint32_t intr_state = mmio_region_read32(base_addr, ML_TOP_INTR_STATE_REG_OFFSET);
  while (intr_state == 0x0) {
    intr_state = mmio_region_read32(base_addr, ML_TOP_INTR_STATE_REG_OFFSET);
    busy_spin_micros(10 * 1000); // Wait for 10ms.
  }

  LOG_INFO("Kelvin finished executing.");

  LOG_INFO("Kelvin data after execution:");
  for (uint32_t i = kelvin_data_offset; i < kelvin_data_offset + kelvin_data_size;
       i += sizeof(uint32_t)) {
    uint32_t val = mmio_region_read32(ml_dmem, i);
    if (i % 64 == 0) {
      base_printf("\r\n0x%08x:", i);
    }
    base_printf(" 0x%08x", val);
  }
  base_printf("\r\n");

  asm volatile("wfi");
}
