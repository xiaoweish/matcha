#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc.h"
#include <assert.h>
#include <stdio.h>
#include <algorithm>
#include <limits>

#define OPT

static int count = 0;

namespace ref {

template<typename T>
T RoundingDivideByPOT(T a, int s) {
#ifdef OPT
  return (a + (1 << (s-1))) >> s;
#else
  if (a < 0)
    return (a - (1 << (s - 1))) / (1 << s);
  else
    return (a + (1 << (s - 1))) / (1 << s);
#endif
}

static int32_t SaturatingRoundingDoublingHighMul(int32_t a, int32_t b) {
  bool overflow = a == b && a == std::numeric_limits<int32_t>::min();
  int64_t a_64(a);
  int64_t b_64(b);
  int64_t ab_64 = a_64 * b_64;
#ifdef OPT
  int64_t nudge = (1ll << 30);
#else
  int64_t nudge = ab_64 >= 0 ? (1ll << 30) : (1ll - (1ll << 30));
#endif
#ifdef OPT
  int32_t ab_x2_high32 =
      static_cast<int32_t>((ab_64 + nudge) >> 31);
#else
  int32_t ab_x2_high32 =
      static_cast<int32_t>((ab_64 + nudge) / (1ll << 31));
#endif
  return overflow ? std::numeric_limits<int32_t>::max() : ab_x2_high32;
}

int32_t MultiplyByQuantizedMultiplier(int32_t x, int32_t quantized_multiplier, int shift) {
  assert(shift <= 0);
  int right_shift = -shift;
  return RoundingDivideByPOT(
    SaturatingRoundingDoublingHighMul(x, quantized_multiplier), right_shift);
}

}  // namespace ref
