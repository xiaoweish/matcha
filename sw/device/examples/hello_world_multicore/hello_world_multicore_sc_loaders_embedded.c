// Copyright 2023 Google LLC

#include <stdint.h>
#include <string.h>

#include "hw/top_matcha/sw/autogen/top_matcha.h"
#include "sw/device/examples/hello_world_multicore/hello_world_multicore_sc_loaders.h"
#include "sw/device/examples/hello_world_multicore/hello_world_multicore_smc_fpga_nexus_bin.h"  // Generated.
#include "sw/device/examples/hello_world_multicore/kelvin_sim_verilator_bin.h"  // Generated.
#include "sw/device/lib/base/mmio.h"

void load_smc(void) {
  memcpy((void *)TOP_MATCHA_RAM_SMC_BASE_ADDR,
         hello_world_multicore_smc_fpga_nexus_bin,
         hello_world_multicore_smc_fpga_nexus_bin_len);
}

void load_kelvin(void) {
  mmio_region_t ml_dmem =
      mmio_region_from_addr(TOP_MATCHA_ML_TOP_DMEM_BASE_ADDR);
  uint32_t *kelvin_sim_verilator_bin_uint32 =
      (uint32_t *)kelvin_sim_verilator_bin;
  for (int i = 0; i < kelvin_sim_verilator_bin_len / sizeof(uint32_t); ++i) {
    mmio_region_write32(ml_dmem, i * sizeof(uint32_t),
                        kelvin_sim_verilator_bin_uint32[i]);
  }
}

void load_init(void) {}
