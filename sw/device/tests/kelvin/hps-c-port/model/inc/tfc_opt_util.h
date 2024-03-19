#ifndef TFC_OPT_UTIL_H_
#define TFC_OPT_UTIL_H_

#include "sw/device/tests/kelvin/hps-c-port/sw/init/kelvin.h"

namespace opt {

static void *memset(void *s, int c, size_t n) {
  uint8_t* p = (uint8_t*) s;
  vdup_b_x_m(v0, uint8_t(c));
  int vl;
  while (n > 0) {
    getvl_b_x_m(vl, n);
    n -= vl;
    vst_b_lp_xx_m(v0, p, vl);
  }
  return s;
}

static void *memcpy(void *dst, const void *src, size_t n) {
  const uint8_t* s = (uint8_t*) src;
  uint8_t* d = (uint8_t*) dst;
  int vl;
  while (true) {
    if (n <= 0) break;
    getvl_b_x_m(vl, n);
    n -= vl;
    vld_b_lp_xx_m(v0, s, vl);
    vst_b_lp_xx_m(v0, d, vl);

    if (n <= 0) break;
    getvl_b_x_m(vl, n);
    n -= vl;
    vld_b_lp_xx_m(v4, s, vl);
    vst_b_lp_xx_m(v4, d, vl);
  }
  return dst;
}

}  // namespace opt

#endif  // TFC_OPT_UTIL_H_
