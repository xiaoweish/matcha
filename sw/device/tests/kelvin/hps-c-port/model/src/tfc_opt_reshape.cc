#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_reshape.h"
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_opt_util.h"

namespace opt {

void Reshape(const ReshapeOptions& options, const int8_t *in, int8_t *out) {
  const int len = options.output_shape[1];
  opt::memcpy(out, in, len);
}

}  // namespace opt
