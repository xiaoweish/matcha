// Copyright 2023 Google LLC

#ifndef SW_DEVICE_TESTS_KELVIN_FPGA_TESTS_KELVIN_TEST_SC_LOADERS_H_
#define SW_DEVICE_TESTS_KELVIN_FPGA_TESTS_KELVIN_TEST_SC_LOADERS_H_

#if defined(__cplusplus)
extern "C" {
#endif

void load_init(void);
void load_smc(void);
void load_kelvin(void);

#if defined(__cplusplus)
}
#endif

#endif  // SW_DEVICE_TESTS_KELVIN_FPGA_TESTS_KELVIN_TEST_SC_LOADERS_H_
