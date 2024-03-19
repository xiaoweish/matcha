#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_logistic.h"

namespace ref {

void Logistic(const LogisticOptions& options, const int8_t *in, int8_t *out) {
  for (int i = 0; i < options.output_shape[1]; ++i) {
    out[i] = int8_t(options.table[uint8_t(in[i])]);
  }
}

}  // namespace ref
