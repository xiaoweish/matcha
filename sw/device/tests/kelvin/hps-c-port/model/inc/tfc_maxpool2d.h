#ifndef TFC_MAXPOOL2D_H_
#define TFC_MAXPOOL2D_H_

#include "tfc.h"

struct MaxPool2DOptions {
  int32_t input_shape[4];
  int32_t output_shape[4];

  int32_t padding_w;
  int32_t padding_h;

  int32_t filter_w;
  int32_t filter_h;

  int32_t stride_w;
  int32_t stride_h;

  int8_t quantized_activation_min;
  int8_t quantized_activation_max;
};

namespace ref {

void MaxPool2D(const MaxPool2DOptions& options, const int8_t *in, int8_t *out);

}  // namespace ref

namespace opt {

void MaxPool2D(const MaxPool2DOptions& options, const int8_t *in, int8_t *out);

}  // namespace opt

#endif  // TFC_MAXPOOL2D_H_
