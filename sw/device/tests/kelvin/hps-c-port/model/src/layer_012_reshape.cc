#include "sw/device/tests/kelvin/hps-c-port/model/inc/layers.h"
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_reshape.h"

static const ReshapeOptions options = {
  .input_shape  = {1, 7, 10, 48},
  .output_shape = {1, 3360},
  .input_dims   = 4,
  .output_dims  = 2,
};

void layer_012_reshape(const int8_t in[(7+1/*pad for overwriting*/) * 10 * 48], int8_t out[3360]) {
  opt::Reshape(options, in, out);
}
