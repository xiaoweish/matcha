#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_conv2d_per_ch.h"

#include <algorithm>

#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc_opt_util.h"

#define fence()           __asm__ __volatile_always__("fence")

namespace opt {

constexpr int kPad = 256;  // ceil_to_pow2(zi=48), last layer (16-10)*48=288
constexpr int kPad2 = kPad * 2;
static int8_t buffer_[400 * 1024] __aligned__ __noinit__;

constexpr int VL32 = 256 / 32;  // uint32x8_t

void Filter_16_4_4_1(const int8_t *input, int8_t *output) {
  // Convert: input  [zo][ky][kx][zi] (16,4,4,1)
  //          output [zo.hi][ky][zo.lo][kx{zi}]
  const int8_t (&in)[16][4][4][1] = *(int8_t (*)[16][4][4][1]) input;
  int8_t (&out)[2][4][8][4] = *(int8_t (*)[2][4][8][4]) output;
  for (int zo = 0; zo < 16; ++zo) {
    for (int ky = 0; ky < 4; ++ky) {
      for (int kx = 0; kx < 4; ++kx) {
        for (int zi = 0; zi < 1; ++zi) {
          const int zo_hi = zo >> 3;  // div8
          const int zo_lo = zo & 7;   // rem8
          out[zo_hi][ky][zo_lo][kx] = in[zo][ky][kx][zi];
        }
      }
    }
  }
}

template<int N, int M>
void Filter_N_4_4_M(const int8_t *input, int8_t *output) {
  // Convert: input  [zo][ky][kx][zi] (N,4,4,M)
  //          output [zo.hi=N/8][ky][kx][zi_hi=M/4][zo.lo=8][zi_lo=4]
  const int8_t (&in)[N][4][4][M] = *(int8_t (*)[N][4][4][M]) input;
  int8_t (&out)[N/8][4][4][M/4][8][4] = *(int8_t (*)[N/8][4][4][M/4][8][4]) output;

  assert(N >= 4 && M >= 4);

  for (int zo = 0; zo < N; ++zo) {
    for (int ky = 0; ky < 4; ++ky) {
      for (int kx = 0; kx < 4; ++kx) {
        for (int zi = 0; zi < M; ++zi) {
          const int zo_hi = zo >> 3;  // div8
          const int zo_lo = zo & 7;   // rem8
          const int zi_hi = zi >> 2;  // div4
          const int zi_lo = zi & 3;   // rem4
          out[zo_hi][ky][kx][zi_hi][zo_lo][zi_lo] = in[zo][ky][kx][zi];
        }
      }
    }
  }
}

template<int N>
static void Swizzle(const int32_t in[N], int32_t out[N * 4], bool negate = false) {
  // Convert to accumulator swizzle pattern.
  for (int i = 0; i < N / 8; ++i) {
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

  if (negate) {
    for (int i = 0; i < N * 4; ++i) {
      out[i] = -out[i];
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
#define INC0    v32
#define INC1    v33
#define INC2    v34
#define INC3    v35
#define INC4    v36
#define INC5    v37
#define INC6    v38
#define INC7    v39
#define IND0    v48
#define IND1    v49
#define IND2    v50
#define IND3    v51
#define IND4    v52
#define IND5    v53
#define IND6    v54
#define IND7    v55

#define FLTA0   v8
#define FLTA1   v12
#define FLTB0   v24
#define FLTB1   v28
#define FLTC0   v40
#define FLTC1   v44
#define FLTD0   v56
#define FLTD1   v60

#define BIAS    v36
#define MULT    v40
#define SHFT    v44

#define ACC     v48
#define ACC0    v48
#define ACC1    v52

#define OUT0    v56
#define OUT1    v57

#define L0      v48
#define L1      v49
#define L2      v50
#define L3      v51
#define L4      v52
#define L5      v53
#define L6      v54
#define L7      v55
#define L8      v56
#define L9      v57
#define LA      v58
#define LB      v59
#define LC      v60
#define LD      v61
#define LE      v62
#define LF      v63
#define LG      v48

void Conv2D_16_4_4_1(const Conv2DPerChannelOptions& options, const int8_t *in, int8_t *out) {
  const int stride_width = options.stride_w;
  const int stride_height = options.stride_h;
  const int pad_width = options.padding_w;
  const int pad_height = options.padding_h;

  const int input_height = options.input_shape[1];
  const int input_width = options.input_shape[2];
  const int input_depth = options.input_shape[3];
  const int32_t input_offset = options.input_offset;

  const int filter_height = options.filter_shape[1];
  const int filter_width = options.filter_shape[2];
  const int filter_input_depth = options.filter_shape[3];

  const int32_t *bias_data = options.bias_data;

  int32_t bias[64];
  int32_t mult[64];
  int32_t shft[64];
  int8_t filter_data[2 /*zo.hi*/][4 /*ky*/][4 * 8 /*kx*zo.lo]*/] __aligned__;

  Swizzle<16>(options.bias_data, bias);
  Swizzle<16>(options.output_multiplier, mult);
  Swizzle<16>(options.output_shift, shft, true);
  Filter_16_4_4_1(options.filter_data, filter_data[0][0]);

  const int output_height = options.output_shape[1];
  const int output_width = options.output_shape[2];
  const int output_depth = options.output_shape[3];
  const int32_t output_offset = options.output_offset;
  const int32_t output_activation_min = options.output_activation_min;
  const int32_t output_activation_max = options.output_activation_max;
  const int32_t *output_multiplier = options.output_multiplier;
  const int32_t *output_shift = options.output_shift;

  assert(input_depth == filter_input_depth);
  assert(options.dilation_w_factor == 1);
  assert(options.dilation_h_factor == 1);
  assert(pad_width == 0);
  assert(pad_height == 0);
  assert(bias_data);

  uint32_t cmd;
  union {
    vconv_u8_t conv;
    uint32_t raw;
  } cmds;
  cmds.conv.mode   = 0;
  cmds.conv.start  = 0;
  cmds.conv.stop   = 0;
  cmds.conv.sbias1 = input_offset;
  cmds.conv.sdata1 = true;
  cmds.conv.sbias2 = 0;
  cmds.conv.sdata2 = true;

  const int8_t *input_data = in;
  int8_t *output_data = mmap_uncached(out);  // uncached outputs

  for (int zo_hi = 0; zo_hi < output_depth; zo_hi += VL32) {
    vld_w_x_m(BIAS, bias + zo_hi * 4);
    vld_w_x_m(BIAS, bias + zo_hi * 4);
    vld_w_x_m(MULT, mult + zo_hi * 4);
    vld_w_x_m(MULT, mult + zo_hi * 4);
    vld_w_x_m(SHFT, shft + zo_hi * 4);
    vld_w_x_m(SHFT, shft + zo_hi * 4);

    for (int out_y = 0; out_y < output_height; ++out_y) {
      const int in_y = (out_y * stride_height);
      for (int out_x_hi = 0; out_x_hi < output_width; out_x_hi += VL32) {
        const int in_x = (out_x_hi * stride_width);
        const int out_x = out_x_hi;

        const int8_t *p_in = input_data + (in_y * input_width + in_x) * input_depth + (in_y * kPad2);
        const int8_t *p_filter_data = filter_data[zo_hi / 8][0];

        int vl, len = (input_width - in_x);
        getvl_b_x(vl, len);

        for (int filter_y = 0; filter_y < filter_height; ++filter_y) {
          vld_b_x(INA0, p_in);
          p_in += input_width + kPad2;

          vld_b_x(FLTA0, p_filter_data);
          p_filter_data += 32;

          vsliden_h_1_vv(INA1, INA0, INA0);
          vsliden_h_2_vv(INA2, INA0, INA0);
          vsliden_h_3_vv(INA3, INA0, INA0);
          vsliden_w_2_vv(INA4, INA0, INA0);
          vsliden_w_2_vv(INA5, INA1, INA1);
          vsliden_w_2_vv(INA6, INA2, INA2);
          vsliden_w_2_vv(INA7, INA3, INA3);

          aconv_vxv(ACC, INA0, cmds, FLTA0);
        }

        vcget(ACC);

        vadd_w_vv_m(ACC0, ACC0, BIAS);
        vadd_w_vv_m(ACC1, ACC1, BIAS);
        vdmulh_w_r_vv_m(ACC0, ACC0, MULT);
        vdmulh_w_r_vv_m(ACC1, ACC1, MULT);
        vsha_w_r_vv_m(ACC0, ACC0, SHFT);
        vsha_w_r_vv_m(ACC1, ACC1, SHFT);
        vadd_w_vx_m(ACC0, ACC0, -128);
        vadd_w_vx_m(ACC1, ACC1, -128);
        vsraqs_b_vx(OUT0, ACC0, 0);
        vsraqs_b_vx(OUT1, ACC1, 0);

        int8_t *p_out = output_data + Offset(options.output_shape, 0, out_y, out_x, zo_hi);
        vstq_b_sp_xx(OUT0, p_out, output_depth);
        vstq_b_sp_xx(OUT1, p_out, output_depth);
      }
    }
  }

  fence();  // uncached outputs
}

template<int N>
void Conv2D_N_4_4_16(const Conv2DPerChannelOptions& options, const int8_t *in, int8_t *out) {
  flushall();  // uncached inputs

  const int stride_width = options.stride_w;
  const int stride_height = options.stride_h;
  const int dilation_width_factor = options.dilation_w_factor;
  const int dilation_height_factor = options.dilation_h_factor;
  const int pad_width = options.padding_w;
  const int pad_height = options.padding_h;

  const int input_height = options.input_shape[1];
  const int input_width = options.input_shape[2];
  const int input_depth = options.input_shape[3];
  const int32_t input_offset = options.input_offset;

  const int filter_height = options.filter_shape[1];
  const int filter_width = options.filter_shape[2];
  const int filter_input_depth = options.filter_shape[3];

  const int32_t *bias_data = options.bias_data;

  const int output_height = options.output_shape[1];
  const int output_width = options.output_shape[2];
  const int output_depth = options.output_shape[3];
  const int32_t output_offset = options.output_offset;
  const int32_t output_activation_min = options.output_activation_min;
  const int32_t output_activation_max = options.output_activation_max;
  const int32_t *output_multiplier = options.output_multiplier;
  const int32_t *output_shift = options.output_shift;

  assert(options.stride_w == 1);
  assert(options.stride_h == 1);
  assert(options.dilation_w_factor == 1);
  assert(options.dilation_h_factor == 1);
  assert(pad_width == 0);
  assert(pad_height == 0);
  assert((output_width & 7) == 0);

  int32_t bias[N * 4] __aligned__;
  int32_t mult[N * 4] __aligned__;
  int32_t shft[N * 4] __aligned__;
  Swizzle<N>(options.bias_data, bias);
  Swizzle<N>(options.output_multiplier, mult);
  Swizzle<N>(options.output_shift, shft, true);

  int8_t filter_data[N/8][4][4][4][8][4] __aligned__;
  Filter_N_4_4_M<N,16>(options.filter_data, filter_data[0][0][0][0][0]);

  const int8_t *input_data = mmap_uncached(in);
  int8_t *output_data = mmap_uncached(out);

  uint32_t cmd;
  union {
    vconv_u8_t conv;
    uint32_t raw;
  } cmds;
  cmds.conv.mode   = 0;
  cmds.conv.start  = 0;
  cmds.conv.stop   = 7;
  cmds.conv.sbias1 = input_offset;
  cmds.conv.sdata1 = true;
  cmds.conv.sbias2 = 0;
  cmds.conv.sdata2 = true;

  const int in_off = input_width * input_depth + kPad2;  // eg. 2608 = 163 * 16
  const int flt_off = 4 * 4 * 8 * 4;  // eg. 512

  for (int zo_hi = 0; zo_hi < output_depth; zo_hi += VL32) {
    for (int out_y = 0; out_y < output_height; ++out_y) {
      for (int out_x_hi = 0; out_x_hi < output_width; out_x_hi += VL32) {
        int32_t acc[8][8] = {0};

        const int8_t *p_in = input_data + (out_y * input_width + out_x_hi) * input_depth + (out_y * kPad2);
        const int8_t *p_flt = filter_data[zo_hi/8][0][0][0][0];

        for (int filter_y = 0; filter_y < 4 /*filter_height*/; ++filter_y) {
          const int in_y = out_y + filter_y;
          const int in_x = out_x_hi;

#define CONV(X, Y) \
          vld_b_x(IN##X##0, p_in + 32 * 0); \
          vld_b_x(IN##X##2, p_in + 32 * 1); \
          vld_b_x(IN##X##4, p_in + 32 * 2); \
          vld_b_x(IN##X##6, p_in + 32 * 3); \
          vld_b_x(IN##Y##0, p_in + 32 * 4); \
          vld_b_x_m(FLT##X##0, p_flt + 128 * 0); \
          vld_b_x_m(FLT##X##1, p_flt + 128 * 1); \
          vsliden_w_4_vv(IN##X##1, IN##X##0, IN##X##2); \
          vsliden_w_4_vv(IN##X##3, IN##X##2, IN##X##4); \
          vsliden_w_4_vv(IN##X##5, IN##X##4, IN##X##6); \
          vsliden_w_4_vv(IN##X##7, IN##X##6, IN##Y##0); \
          aconv_vxv(ACC, IN##X##0, cmds, FLT##X##0); \
          vld_b_x(IN##Y##2, p_in + 32 * 5); \
          vld_b_x_m(FLT##Y##0, p_flt + 128 * 2); \
          vld_b_x_m(FLT##Y##1, p_flt + 128 * 3); \
          vsliden_w_4_vv(IN##Y##1, IN##Y##0, IN##Y##2); \
          vmvp_vv(IN##Y##6, IN##Y##0, IN##Y##1); \
          vmvp_vv(IN##Y##0, IN##X##2, IN##X##3); \
          vmvp_vv(IN##Y##2, IN##X##4, IN##X##5); \
          vmvp_vv(IN##Y##4, IN##X##6, IN##X##7); \
          aconv_vxv(ACC, IN##Y##0, cmds, FLT##Y##0);

          if (filter_y & 1) {
            CONV(A, B);
          } else {
            CONV(C, D);
          }

          p_in += in_off;
          p_flt += flt_off;
        }

        vcget(ACC);

        vld_w_x_m(BIAS, bias + zo_hi * 4);
        vld_w_x_m(MULT, mult + zo_hi * 4);
        vld_w_x_m(SHFT, shft + zo_hi * 4);

        vadd_w_vv_m(ACC0, ACC0, BIAS);
        vadd_w_vv_m(ACC1, ACC1, BIAS);
        vdmulh_w_r_vv_m(ACC0, ACC0, MULT);
        vdmulh_w_r_vv_m(ACC1, ACC1, MULT);
        vsha_w_r_vv_m(ACC0, ACC0, SHFT);
        vsha_w_r_vv_m(ACC1, ACC1, SHFT);
        vadd_w_vx_m(ACC0, ACC0, -128);
        vadd_w_vx_m(ACC1, ACC1, -128);
        vsraqs_b_vx(OUT0, ACC0, 0);
        vsraqs_b_vx(OUT1, ACC1, 0);

        int8_t *p_out = output_data + Offset(options.output_shape, 0, out_y, out_x_hi, zo_hi);
        vstq_b_sp_xx(OUT0, p_out, output_depth);
        vstq_b_sp_xx(OUT1, p_out, output_depth);
      }
    }
  }

  fence();  // uncached outputs
}

void Conv2D_48_4_4_48(const Conv2DPerChannelOptions& options, const int8_t *in, int8_t *out) {
  flushall();  // uncached inputs

  const int stride_width = options.stride_w;
  const int stride_height = options.stride_h;
  const int dilation_width_factor = options.dilation_w_factor;
  const int dilation_height_factor = options.dilation_h_factor;
  const int pad_width = options.padding_w;
  const int pad_height = options.padding_h;

  const int input_height = options.input_shape[1];
  const int input_width = options.input_shape[2];
  const int input_depth = options.input_shape[3];
  const int32_t input_offset = options.input_offset;

  const int filter_height = options.filter_shape[1];
  const int filter_width = options.filter_shape[2];
  const int filter_input_depth = options.filter_shape[3];

  const int32_t *bias_data = options.bias_data;

  const int output_height = options.output_shape[1];
  const int output_width = options.output_shape[2];
  const int output_depth = options.output_shape[3];
  const int32_t output_offset = options.output_offset;
  const int32_t output_activation_min = options.output_activation_min;
  const int32_t output_activation_max = options.output_activation_max;
  const int32_t *output_multiplier = options.output_multiplier;
  const int32_t *output_shift = options.output_shift;

  const int8_t *input_data = mmap_uncached(in);
  int8_t *output_data = mmap_uncached(out);

  assert(options.stride_w == 1);
  assert(options.stride_h == 1);
  assert(options.dilation_w_factor == 1);
  assert(options.dilation_h_factor == 1);
  assert(pad_width == 0);
  assert(pad_height == 0);

  int32_t bias[48 * 4] __aligned__;
  int32_t mult[48 * 4] __aligned__;
  int32_t shft[48 * 4] __aligned__;
  Swizzle<48>(options.bias_data, bias);
  Swizzle<48>(options.output_multiplier, mult);
  Swizzle<48>(options.output_shift, shft, true);

  int8_t filter_data[6][4][4][12][8][4] __aligned__;
  Filter_N_4_4_M<48,48>(options.filter_data, filter_data[0][0][0][0][0]);

  uint32_t cmd;
  union {
    vconv_u8_t conv;
    uint32_t raw;
  } cmds;
  cmds.conv.mode   = 0;
  cmds.conv.start  = 0;
  cmds.conv.stop   = 7;
  cmds.conv.sbias1 = input_offset;
  cmds.conv.sdata1 = true;
  cmds.conv.sbias2 = 0;
  cmds.conv.sdata2 = true;

  const int in_off = input_width * input_depth + kPad2;  // eg. 2608 = 163 * 16
  const int flt_off = 4 * 12 * 8 * 4;  // eg. 1536

  for (int zo_hi = 0; zo_hi < output_depth; zo_hi += VL32) {
    for (int out_y = 0; out_y < output_height; ++out_y) {
      for (int out_x_hi = 0; out_x_hi < output_width; out_x_hi += VL32) {
        int32_t acc[8][8] = {0};

        const int8_t *p_in = input_data + (out_y * input_width + out_x_hi) * input_depth + (out_y * kPad2);
        const int8_t *p_flt = filter_data[zo_hi/8][0][0][0][0];

        for (int filter_y = 0; filter_y < 4 /*filter_height*/; ++filter_y) {
          const int in_y = out_y + filter_y;
          const int in_x = out_x_hi;

          // L0 L1 L2 L3 L4 L5 L6 L7 L8 L9 LA LB LC LD LE LF LG
          // AA AB BB CC CD DD EE EF FF GG GH HH II IJ JJ KK K_
          vld_b_x(L0, p_in + 32 * 0);
          vld_b_x(L1, p_in + 32 * 1);
          vld_b_x(L2, p_in + 32 * 2);
          vld_b_x(L3, p_in + 32 * 3);
          vld_b_x(L4, p_in + 32 * 4);
          vld_b_x(L5, p_in + 32 * 5);
          vld_b_x(L6, p_in + 32 * 6);
          vld_b_x(L7, p_in + 32 * 7);
          vld_b_x(L8, p_in + 32 * 8);
          vld_b_x(L9, p_in + 32 * 9);
          vld_b_x(LA, p_in + 32 * 10);
          vld_b_x(LB, p_in + 32 * 11);

          // 1/6
          vmv_v(INA0, L0);              // AA
          vsliden_w_4_vv(INA1, L1, L2); // BB
          vmv_v(INA2, L3);              // CC
          vsliden_w_4_vv(INA3, L4, L5); // DD
          vmv_v(INA4, L6);              // EE
          vsliden_w_4_vv(INA5, L7, L8); // FF
          vmv_v(INA6, L9);              // GG
          vsliden_w_4_vv(INA7, LA, LB); // HH
          vld_b_x_m(FLTA0, p_flt + 128 * 0);
          vld_b_x_m(FLTA1, p_flt + 128 * 1);
          aconv_vxv(ACC, INA0, cmds, FLTA0);

          vld_b_x(LC, p_in + 32 * 12);

          // 2/6
          vmv_v(INB0, L1);              // AB
          vsliden_w_4_vv(INB1, L2, L3); // BC
          vmv_v(INB2, L4);              // CD
          vsliden_w_4_vv(INB3, L5, L6); // DE
          vmv_v(INB4, L7);              // EF
          vsliden_w_4_vv(INB5, L8, L9); // FG
          vmv_v(INB6, LA);              // GH
          vsliden_w_4_vv(INB7, LB, LC); // HI
          vld_b_x_m(FLTB0, p_flt + 128 * 2);
          vld_b_x_m(FLTB1, p_flt + 128 * 3);
          aconv_vxv(ACC, INB0, cmds, FLTB0);

          vld_b_x(LD, p_in + 32 * 13);;

          // 3/6
          vmv_v(INC0, L2);              // BB
          vsliden_w_4_vv(INC1, L3, L4); // CC
          vmv_v(INC2, L5);              // DD
          vsliden_w_4_vv(INC3, L6, L7); // EE
          vmv_v(INC4, L8);              // FF
          vsliden_w_4_vv(INC5, L9, LA); // GG
          vmv_v(INC6, LB);              // HH
          vsliden_w_4_vv(INC7, LC, LD); // II
          vld_b_x_m(FLTC0, p_flt + 128 * 4);
          vld_b_x_m(FLTC1, p_flt + 128 * 5);
          aconv_vxv(ACC, INC0, cmds, FLTC0);

          vld_b_x(LE, p_in + 32 * 14);;

          // 4/6
          vmv_v(INA0, L3);              // CC
          vsliden_w_4_vv(INA1, L4, L5); // DD
          vmv_v(INA2, L6);              // EE
          vsliden_w_4_vv(INA3, L7, L8); // FF
          vmv_v(INA4, L9);              // GG
          vsliden_w_4_vv(INA5, LA, LB); // HH
          vmv_v(INA6, LC);              // II
          vsliden_w_4_vv(INA7, LD, LE); // JJ
          vld_b_x_m(FLTA0, p_flt + 128 * 6);
          vld_b_x_m(FLTA1, p_flt + 128 * 7);
          aconv_vxv(ACC, INA0, cmds, FLTA0);

          vld_b_x(LF, p_in + 32 * 15);;

          // 5/6
          vmv_v(INB0, L4);              // CD
          vsliden_w_4_vv(INB1, L5, L6); // DE
          vmv_v(INB2, L7);              // EF
          vsliden_w_4_vv(INB3, L8, L9); // FG
          vmv_v(INB4, LA);              // GH
          vsliden_w_4_vv(INB5, LB, LC); // HI
          vmv_v(INB6, LD);              // IJ
          vsliden_w_4_vv(INB7, LE, LF); // JK
          vld_b_x_m(FLTB0, p_flt + 128 * 8);
          vld_b_x_m(FLTB1, p_flt + 128 * 9);
          aconv_vxv(ACC, INB0, cmds, FLTB0);

          vld_b_x(LG, p_in + 32 * 16);;

          // 6/6
          vmv_v(INC0, L5);              // DD
          vsliden_w_4_vv(INC1, L6, L7); // EE
          vmv_v(INC2, L8);              // FF
          vsliden_w_4_vv(INC3, L9, LA); // GG
          vmv_v(INC4, LB);              // HH
          vsliden_w_4_vv(INC5, LC, LD); // II
          vmv_v(INC6, LE);              // JJ
          vsliden_w_4_vv(INC7, LF, LG); // KK
          vld_b_x_m(FLTC0, p_flt + 128 * 10);
          vld_b_x_m(FLTC1, p_flt + 128 * 11);
          aconv_vxv(ACC, INC0, cmds, FLTC0);

          p_in += in_off;
          p_flt += flt_off;
        }

        vcget(ACC);

        vld_w_x_m(BIAS, bias + zo_hi * 4);
        vld_w_x_m(MULT, mult + zo_hi * 4);
        vld_w_x_m(SHFT, shft + zo_hi * 4);

        vadd_w_vv_m(ACC0, ACC0, BIAS);
        vadd_w_vv_m(ACC1, ACC1, BIAS);
        vdmulh_w_r_vv_m(ACC0, ACC0, MULT);
        vdmulh_w_r_vv_m(ACC1, ACC1, MULT);
        vsha_w_r_vv_m(ACC0, ACC0, SHFT);
        vsha_w_r_vv_m(ACC1, ACC1, SHFT);
        vadd_w_vx_m(ACC0, ACC0, -128);
        vadd_w_vx_m(ACC1, ACC1, -128);
        vsraqs_b_vx(OUT0, ACC0, 0);
        vsraqs_b_vx(OUT1, ACC1, 0);

        int8_t *p_out = output_data + Offset(options.output_shape, 0, out_y, out_x_hi, zo_hi);
        vstq_b_sp_xx(OUT0, p_out, output_depth);
        vstq_b_sp_xx(OUT1, p_out, output_depth);
      }
    }
  }

  fence();  // uncached outputs
}

void baseConv2D(const Conv2DPerChannelOptions& options, const int8_t *in, int8_t *out) {
  const int batches = 1;
  const int stride_width = options.stride_w;
  const int stride_height = options.stride_h;
  const int dilation_width_factor = options.dilation_w_factor;
  const int dilation_height_factor = options.dilation_h_factor;
  const int pad_width = options.padding_w;
  const int pad_height = options.padding_h;

  const int input_height = options.input_shape[1];
  const int input_width = options.input_shape[2];
  const int input_depth = options.input_shape[3];
  const int32_t input_offset = options.input_offset;
  const int8_t *input_data = in;

  const int filter_height = options.filter_shape[1];
  const int filter_width = options.filter_shape[2];
  const int filter_input_depth = options.filter_shape[3];
  const int8_t *filter_data = options.filter_data;

  const int32_t *bias_data = options.bias_data;

  const int output_height = options.output_shape[1];
  const int output_width = options.output_shape[2];
  const int output_depth = options.output_shape[3];
  const int32_t output_offset = options.output_offset;
  const int32_t output_activation_min = options.output_activation_min;
  const int32_t output_activation_max = options.output_activation_max;
  const int32_t *output_multiplier = options.output_multiplier;
  const int32_t *output_shift = options.output_shift;
  int8_t *output_data = out;

  const int groups = input_depth / filter_input_depth;
  const int filters_per_group = output_depth / groups;

  assert(groups == 1);
  assert(pad_width == 0);
  assert(pad_height == 0);

  for (int batch = 0; batch < batches; ++batch) {
    for (int out_y = 0; out_y < output_height; ++out_y) {
      const int in_y_origin = (out_y * stride_height) - pad_height;
      for (int out_x = 0; out_x < output_width; ++out_x) {
        const int in_x_origin = (out_x * stride_width) - pad_width;
        for (int out_channel = 0; out_channel < output_depth; ++out_channel) {
          int32_t acc = 0;
          for (int filter_y = 0; filter_y < filter_height; ++filter_y) {
            const int in_y = in_y_origin + dilation_height_factor * filter_y;
            for (int filter_x = 0; filter_x < filter_width; ++filter_x) {
              const int in_x = in_x_origin + dilation_width_factor * filter_x;
              for (int in_channel = 0; in_channel < filter_input_depth; ++in_channel) {
                int32_t input_val = input_data[(in_y * input_width + in_x) * input_depth + (in_y * kPad2) + in_channel];
                int32_t filter_val = filter_data[Offset(options.filter_shape, out_channel, filter_y, filter_x, in_channel)];
                acc += filter_val * (input_val + input_offset);
              }
            }
          }

          if (bias_data) {
            acc += bias_data[out_channel];
          }
          acc = ref::MultiplyByQuantizedMultiplier(acc, output_multiplier[out_channel], output_shift[out_channel]);
          acc += output_offset;
          acc = std::max(acc, output_activation_min);
          acc = std::min(acc, output_activation_max);
          output_data[Offset(options.output_shape, batch, out_y, out_x, out_channel)] = static_cast<int8_t>(acc);
        }
      }
    }
  }
}

// Having pad=1 creates problems we don't want to deal with on the left edge.
// Keep things simple and create a padded input to simplify kernels.
const int8_t* Pad(const Conv2DPerChannelOptions& options, const int8_t *in) {
  const int h = options.input_shape[1];  // height
  const int w = options.input_shape[2];  // width
  const int d = options.input_shape[3];  // depth

  // Fill with input_offset negation to make inputs zero.
  memset(buffer_, -options.input_offset, sizeof(buffer_));

  // Copy line by line.
  const int line_bytes = w * d;
  const int line_bytes2p = line_bytes + kPad2;
  const int8_t *pin = in;
  int8_t *pout = (buffer_ + kPad) + d + line_bytes2p;  // x="1" +y="1"+2pad

  for (int y = 0; y < h; ++y) {
    memcpy(pout, pin, line_bytes);
    pin  += line_bytes;
    pout += line_bytes2p;
  }

  flushall();

  return buffer_ + kPad;
}

void Conv2D(const Conv2DPerChannelOptions& options, const int8_t *in, int8_t *out) {
  const int8_t *pad_in = Pad(options, in);

  Conv2DPerChannelOptions pad_options = options;
  pad_options.padding_w = 0;
  pad_options.padding_h = 0;

  if (options.input_shape[3] == 1 && options.output_shape[3] == 16) {
    Conv2D_16_4_4_1(pad_options, pad_in, out);
    return;
  }
  if (options.input_shape[3] == 16 && options.output_shape[3] == 16) {
    Conv2D_N_4_4_16<16>(pad_options, pad_in, out);
    return;
  }
  if (options.input_shape[3] == 16 && options.output_shape[3] == 48) {
    Conv2D_N_4_4_16<48>(pad_options, pad_in, out);
    return;
  }
  if (options.input_shape[3] == 48 && options.output_shape[3] == 48) {
    Conv2D_48_4_4_48(pad_options, pad_in, out);
    return;
  }

  baseConv2D(pad_options, pad_in, out);
}

}  // namespace opt
