#include "sw/device/tests/kelvin/hps-c-port/model/inc/layers.h"
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_maxpool2d.h"

static const MaxPool2DOptions options = {
  .input_shape  = { 1, 120, 160, 16 },
  .output_shape = { 1, 60, 80, 16 },
  .padding_w = 0,
  .padding_h = 0,
  .filter_w = 2,
  .filter_h = 2,
  .stride_w = 2,
  .stride_h = 2,
  .quantized_activation_min = -128,
  .quantized_activation_max = 127,
};

void layer_003_max_pool_2d(const int8_t in[120 * 160 * 16], int8_t out[60 * 80 * 16]) {
  opt::MaxPool2D(options, in, out);
}
