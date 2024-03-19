#ifndef TFC_LOGISTIC_H_
#define TFC_LOGISTIC_H_

#include "tfc.h"

struct LogisticOptions {
  int32_t input_shape[2];
  int32_t output_shape[2];
  const uint8_t *table;
};

namespace ref {

void Logistic(const LogisticOptions& options, const int8_t *in, int8_t *out);

}  // namespace ref

#endif  // TFC_LOGISTIC_H_
