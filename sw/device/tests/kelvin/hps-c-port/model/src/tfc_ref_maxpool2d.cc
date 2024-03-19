#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_maxpool2d.h"
#include <algorithm>
#include <limits>

namespace ref {

void MaxPool2D(const MaxPool2DOptions& options, const int8_t *in, int8_t *out) {
  const int batch = 0;
  const int depth = options.output_shape[3];
  const int input_height = options.input_shape[1];
  const int input_width = options.input_shape[2];
  const int output_height = options.output_shape[1];
  const int output_width = options.output_shape[2];
  const int stride_height = options.stride_h;
  const int stride_width = options.stride_w;
  const int8_t *input_data = in;
  int8_t *output_data = out;

  for (int out_y = 0; out_y < output_height; ++out_y) {
    for (int out_x = 0; out_x < output_width; ++out_x) {
      for (int channel = 0; channel < depth; ++channel) {
        const int in_x_origin =
            (out_x * stride_width) - options.padding_w;
        const int in_y_origin =
            (out_y * stride_height) - options.padding_h;
        // Compute the boundaries of the filter region clamped so as to
        // ensure that the filter window fits in the input array.
        const int filter_x_start = std::max(0, -in_x_origin);
        const int filter_x_end =
            std::min(options.filter_w, int32_t(input_width - in_x_origin));
        const int filter_y_start = std::max(0, -in_y_origin);
        const int filter_y_end =
            std::min(options.filter_h, int32_t(input_height - in_y_origin));
        int8_t max = std::numeric_limits<int8_t>::lowest();
        for (int filter_y = filter_y_start; filter_y < filter_y_end;
             ++filter_y) {
          for (int filter_x = filter_x_start; filter_x < filter_x_end;
               ++filter_x) {
            const int in_x = in_x_origin + filter_x;
            const int in_y = in_y_origin + filter_y;
            max = std::max(max, input_data[Offset(options.input_shape, batch, in_y, in_x, channel)]);
          }
        }
        max = std::max<int8_t>(max, options.quantized_activation_min);
        max = std::min<int8_t>(max, options.quantized_activation_max);
        output_data[Offset(options.output_shape, batch, out_y, out_x, channel)] =
            static_cast<int8_t>(max);
      }
    }
  }
}

}  // namespace ref
