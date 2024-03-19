#ifndef TFC_RESHAPE_H_
#define TFC_RESHAPE_H_

#include "tfc.h"

struct ReshapeOptions {
  int32_t input_shape[4];
  int32_t output_shape[4];
  int32_t input_dims;
  int32_t output_dims;
};

namespace opt {

void Reshape(const ReshapeOptions& options, const int8_t *in, int8_t *out);

}  // namespace opt

#endif  // TFC_RESHAPE_H_
