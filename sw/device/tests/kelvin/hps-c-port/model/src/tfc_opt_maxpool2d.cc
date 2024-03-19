#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_maxpool2d.h"
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_opt_util.h"

namespace opt {

void MaxPool2D_FW2_FH2_SW2_SH2_PW0_PH0(const MaxPool2DOptions& options,
    const int8_t *in, int8_t *out) {
  assert(options.filter_h == 2);
  assert(options.filter_w == 2);
  assert(options.stride_h == 2);
  assert(options.stride_w == 2);
  assert(options.padding_h == 0);
  assert(options.padding_w == 0);
  assert(options.quantized_activation_min == -128);
  assert(options.quantized_activation_max == 127);

  const int depth = options.output_shape[3];
  const int input_height = options.input_shape[1];
  const int input_width = options.input_shape[2];
  const int output_height = options.output_shape[1];
  const int output_width = options.output_shape[2];
  const int stride_height = options.stride_h;
  const int stride_width = options.stride_w;
  const int8_t *input_data = in;
  int8_t *output_data = out;

  int remain = depth;
  int channel = 0;
  int vl;
  while (remain > 0) {
    getvl_b_x(vl, remain);
    remain -= vl;
    for (int out_y = 0; out_y < output_height; ++out_y) {
      const int in_y = (out_y * stride_height);

      const int8_t *in0 = input_data + Offset(options.input_shape, 0, in_y + 0, 0, channel);
      const int8_t *in1 = input_data + Offset(options.input_shape, 0, in_y + 0, 1, channel);
      const int8_t *in2 = input_data + Offset(options.input_shape, 0, in_y + 1, 0, channel);
      const int8_t *in3 = input_data + Offset(options.input_shape, 0, in_y + 1, 1, channel);
      int8_t *out = output_data + Offset(options.output_shape, 0, out_y, 0, channel);

      for (int out_x = 0; out_x < output_width; ++out_x) {
        const int in_x = (out_x * stride_width);

        vld_b_l_xx(v0, in0, vl);
        vld_b_l_xx(v1, in1, vl);
        vld_b_l_xx(v2, in2, vl);
        vld_b_l_xx(v3, in3, vl);

        vmax_b_vv(v4, v0, v1);
        vmax_b_vv(v5, v2, v3);
        vmax_b_vv(v6, v4, v5);

        vst_b_l_xx(v6, out, vl);

        in0 += depth * stride_width;
        in1 += depth * stride_width;
        in2 += depth * stride_width;
        in3 += depth * stride_width;
        out += depth;
      }
    }
    channel += vl;
  }
}

void MaxPool2D(const MaxPool2DOptions& options, const int8_t *in, int8_t *out) {
  if (options.quantized_activation_min == -128 &&
      options.quantized_activation_max == 127 &&
      options.filter_h == 2 && options.filter_w == 2 &&
      options.stride_h == 2 && options.stride_w == 2 &&
      options.padding_h == 0 && options.padding_w == 0) {
    MaxPool2D_FW2_FH2_SW2_SH2_PW0_PH0(options, in, out);
    return;
  }

  ref::MaxPool2D(options, in, out);
}

}  // namespace opt
