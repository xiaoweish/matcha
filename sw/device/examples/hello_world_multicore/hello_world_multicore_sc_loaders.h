// Copyright 2023 Google LLC

#ifndef SW_DEVICE_EXAMPLES_HELLO_WORLD_MULTICORE_HELLO_WORLD_MULTICORE_SC_LOADERS_H_
#define SW_DEVICE_EXAMPLES_HELLO_WORLD_MULTICORE_HELLO_WORLD_MULTICORE_SC_LOADERS_H_

#if defined(__cplusplus)
extern "C" {
#endif

void load_init(void);
void load_smc(void);
void load_kelvin(void);

#if defined(__cplusplus)
}
#endif

#endif  // SW_DEVICE_EXAMPLES_HELLO_WORLD_MULTICORE_HELLO_WORLD_MULTICORE_SC_LOADERS_H_
