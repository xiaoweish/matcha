#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_fullyconnected.h"
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_opt_util.h"

namespace opt {

void Filter(const int zo_lim, const int zi_lim, const int8_t *input,
            int8_t *output) {
  // Convert: input  [zo][zi] (3360,32)
  //          output [zo.hi=4][zi_hi=840][zo.lo=8][zi_lo=4]
  const int8_t(&in)[zo_lim][zi_lim] = *(int8_t(*)[zo_lim][zi_lim])input;
  int8_t(&out)[zo_lim / 8][zi_lim / 4][8][4] =
      *(int8_t(*)[zo_lim / 8][zi_lim / 4][8][4]) output;

  for (int zo = 0; zo < zo_lim; ++zo) {
    for (int zi = 0; zi < zi_lim; ++zi) {
      const int zo_hi = zo >> 3;  // div8
      const int zo_lo = zo & 7;   // rem8
      const int zi_hi = zi >> 2;  // div4
      const int zi_lo = zi & 3;   // rem4
      out[zo_hi][zi_hi][zo_lo][zi_lo] = in[zo][zi];
    }
  }
}

void Swizzle(const int zo_lim, const int32_t *in /*[zo_lim]*/,
             int32_t *out /*[zo_lim * 4]*/) {
  // Convert to accumulator swizzle pattern.
  for (int i = 0; i < zo_lim / 8; ++i) {
    int32_t *out0 = out + i * 32 + 0;
    int32_t *out1 = out + i * 32 + 16;
    int32_t *out2 = out + i * 32 + 8;
    int32_t *out3 = out + i * 32 + 24;
    for (int j = 0; j < 4; ++j) {
      const int32_t *p_in = in + i * 8;
      for (int k = 0; k < 2; ++k) {
        *out0++ = *p_in++;
        *out1++ = *p_in++;
        *out2++ = *p_in++;
        *out3++ = *p_in++;
      }
    }
  }
}

#define INA0    v0
#define INA1    v1
#define INA2    v2
#define INA3    v3
#define INA4    v4
#define INA5    v5
#define INA6    v6
#define INA7    v7
#define INB0    v16
#define INB1    v17
#define INB2    v18
#define INB3    v19
#define INB4    v20
#define INB5    v21
#define INB6    v22
#define INB7    v23
#define FLTA0   v8
#define FLTA1   v12
#define FLTB0   v24
#define FLTB1   v28
#define BIAS    v32
#define ACC     v48
#define ACC0    v48
#define ACC1    v52
#define OUT0    v56
#define OUT1    v57

void FullyConnected_zo32(const FullyConnectedOptions &options, const int8_t *in,
                         int8_t *out) {
  const int32_t input_offset = options.input_offset;
  const int32_t filter_offset = options.filter_offset;
  const int32_t output_offset = options.output_offset;
  const int32_t output_multiplier = options.output_multiplier;
  const int output_shift = options.output_shift;
  const int32_t output_activation_min = options.output_activation_min;
  const int32_t output_activation_max = options.output_activation_max;
  const int batches = 1;
  const int output_depth = options.output_shape[1];
  const int accum_depth = options.filter_shape[1];
  const int32_t *bias_data = options.bias_data;
  const int8_t *input_data = in;
  int8_t *output_data = out;

  const int zo_lim = output_depth;
  const int zi_lim = accum_depth;

  int32_t bias[zo_lim * 4] __aligned__;
  Swizzle(zo_lim, options.bias_data, bias);

  int8_t filter_data[zo_lim / 8][zi_lim / 4][8][4] __aligned__;
  Filter(zo_lim, zi_lim, options.filter_data,
         mmap_uncached(filter_data[0][0][0]));

  uint32_t cmd;
  union {
    vconv_u8_t conv;
    uint32_t raw;
  } cmds;
  cmds.conv.mode = 0;
  cmds.conv.start = 0;
  cmds.conv.stop = 7;
  cmds.conv.sbias1 = input_offset;
  cmds.conv.sdata1 = true;
  cmds.conv.sbias2 = filter_offset;
  cmds.conv.sdata2 = true;

  int8_t *p_out = output_data;

  for (int zo_hi = 0; zo_hi < zo_lim; zo_hi += 8) {
    const int8_t *p_in = input_data;
    const int8_t *p_flt = mmap_uncached(filter_data[zo_hi / 8][0][0]);

    vld_w_x_m(BIAS, bias + zo_hi * 4);  // TODO

    for (int zi_hi = 0; zi_hi < zi_lim; zi_hi += 32) {
      vld_b_p_x(INA0, p_in);
      vld_b_p_x_m(FLTA0, p_flt);
      vld_b_p_x_m(FLTA1, p_flt);
      aconv_vxv(ACC, INA0, cmds, FLTA0);
    }

    vcget(ACC);

    vadd_w_vv_m(ACC0, ACC0, BIAS);
    vdmulh_w_r_vx_m(ACC0, ACC0, output_multiplier);
    vsha_w_r_vx_m(ACC0, ACC0, -output_shift);
    vadd_w_vx_m(ACC0, ACC0, output_offset);
    vsraqs_b_vx(OUT0, ACC0, 0);
    vst_b_lp_xx(OUT0, p_out, 8);
  }
}

void FullyConnected(const FullyConnectedOptions& options, const int8_t *in, int8_t *out) {
  if (options.output_shape[1] == 32) {
    FullyConnected_zo32(options, in, out);
    return;
  }
  ref::FullyConnected(options, in, out);
}

}  // namespace opt
