#include "sw/device/tests/kelvin/hps-c-port/model/inc/layers.h"
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_fullyconnected.h"

static const int32_t bias_data[]  = {-994, -1079};
static const int8_t filter_data[] = {-40, 94, -112, 45, 42, 59, -30, 77, 41, -11, 53, -32, -45, 67, 24, 79, -46, -12, 31, 49, 26, -44, -127, -58, 56, 56, -64, 44, 25, 93, 68, -84, -61, 34, -122, -7, 55, 22, -61, -31, 62, -75, -47, -5, -45, -22, -70, -80, -83, -75, 51, 59, 57, -41, 21, -71, -36, 53, -72, -64, -68, 89, 11, -55};

static const FullyConnectedOptions options = {
  .input_shape  = { 1, 32 },
  .input_offset = 128,
  .output_shape  = { 1, 2 },
  .output_offset = 44,
  .output_activation_min = -128,
  .output_activation_max = 127,
  .output_multiplier = 1879992448,
  .output_shift = -8,
  .filter_shape  = { 2, 32 },
  .filter_offset = 0,
  .filter_data = filter_data,
  .bias_data = bias_data,
};

void layer_015_fullyconnected(const int8_t in[32], int8_t out[2]) {
  opt::FullyConnected(options, in, out);
}
