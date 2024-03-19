#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_fullyconnected.h"
#include <algorithm>

namespace ref {

void FullyConnected(const FullyConnectedOptions& options, const int8_t *in, int8_t *out) {
  const int32_t input_offset = options.input_offset;
  const int32_t filter_offset = options.filter_offset;
  const int32_t output_offset = options.output_offset;
  const int32_t output_multiplier = options.output_multiplier;
  const int output_shift = options.output_shift;
  const int32_t output_activation_min = options.output_activation_min;
  const int32_t output_activation_max = options.output_activation_max;
  const int batches = 1;
  const int output_depth = options.output_shape[1];
  const int accum_depth = options.filter_shape[1];
  const int32_t *bias_data = options.bias_data;
  const int8_t *input_data = in;
  const int8_t *filter_data = options.filter_data;
  int8_t *output_data = out;

  for (int b = 0; b < batches; ++b) {
    for (int out_c = 0; out_c < output_depth; ++out_c) {
      int32_t acc = 0;
      for (int d = 0; d < accum_depth; ++d) {
        int32_t input_val = input_data[b * accum_depth + d];
        int32_t filter_val = filter_data[out_c * accum_depth + d];
        acc += (filter_val + filter_offset) * (input_val + input_offset);
      }
      if (bias_data) {
        acc += bias_data[out_c];
      }
      acc = MultiplyByQuantizedMultiplier(acc, output_multiplier, output_shift);
      acc += output_offset;
      acc = std::max(acc, output_activation_min);
      acc = std::min(acc, output_activation_max);
      output_data[out_c + output_depth * b] = static_cast<int8_t>(acc);
    }
  }
}

}  // namespace ref
