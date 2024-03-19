#ifndef TFC_CONV2D_PER_CH_H_
#define TFC_CONV2D_PER_CH_H_

#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc.h"

struct Conv2DPerChannelOptions {
  int32_t input_shape[4];
  int32_t input_offset;

  int32_t output_shape[4];
  int32_t output_offset;
  int32_t output_activation_min;
  int32_t output_activation_max;
  const int32_t *output_multiplier;
  const int32_t *output_shift;

  int32_t filter_shape[4];
  const int8_t *filter_data;

  const int32_t *bias_data;

  int32_t padding_w;
  int32_t padding_h;

  int32_t stride_w;
  int32_t stride_h;

  int32_t dilation_w_factor;
  int32_t dilation_h_factor;
};

namespace opt {

void Conv2D(const Conv2DPerChannelOptions& options, const int8_t *in, int8_t *out);

}  // namespace opt

#endif  // TFC_CONV2D_PER_CH_H_
