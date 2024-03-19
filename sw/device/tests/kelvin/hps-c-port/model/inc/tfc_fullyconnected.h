#ifndef TFC_FULLYCONNECTED_H_
#define TFC_FULLYCONNECTED_H_

#include "tfc.h"

struct FullyConnectedOptions {
  int32_t input_shape[4];
  int32_t input_offset;

  int32_t output_shape[4];
  int32_t output_offset;
  int32_t output_activation_min;
  int32_t output_activation_max;
  int32_t output_multiplier;
  int32_t output_shift;

  int32_t filter_shape[4];
  int32_t filter_offset;
  const int8_t *filter_data;

  const int32_t *bias_data;
};

namespace ref {

void FullyConnected(const FullyConnectedOptions& options, const int8_t *in, int8_t *out);

}  // namespace ref

namespace opt {

void FullyConnected(const FullyConnectedOptions& options, const int8_t *in, int8_t *out);

}  // namespace opt

#endif  // TFC_FULLYCONNECTED_H_
