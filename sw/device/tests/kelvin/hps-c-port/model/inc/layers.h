#include <stdint.h>

// TODO(b/331321922): Remove unused headers
#include "sw/device/tests/kelvin/hps-c-port/model/inc/tfc.h"
#include "sw/device/tests/kelvin/hps-c-port/sw/init/kelvin.h"

void layer_000_conv_2d(const int8_t in[240 * 320 * 1],
                       int8_t out[120 * 160 * 16]);
void layer_001_conv_2d(const int8_t in[120 * 160 * 16],
                       int8_t out[120 * 160 * 16]);
void layer_002_conv_2d(const int8_t in[120 * 160 * 16],
                       int8_t out[120 * 160 * 16]);
void layer_003_max_pool_2d(const int8_t in[120 * 160 * 16],
                           int8_t out[60 * 80 * 16]);
void layer_004_conv_2d(const int8_t in[60 * 80 * 16], int8_t out[60 * 80 * 48]);
void layer_005_conv_2d(const int8_t in[60 * 80 * 48], int8_t out[60 * 80 * 48]);
void layer_006_max_pool_2d(const int8_t in[60 * 80 * 48],
                           int8_t out[30 * 40 * 48]);
void layer_007_conv_2d(const int8_t in[30 * 40 * 48], int8_t out[30 * 40 * 48]);
void layer_008_max_pool_2d(
    const int8_t in[30 * 40 * 48],
    int8_t out[(15 + 1 /*pad for overwriting*/) * 20 * 48]);
void layer_009_conv_2d(
    const int8_t in[(15 + 1 /*pad for overwriting*/) * 20 * 48],
    int8_t out[(15 + 1 /*pad for overwriting*/) * 20 * 48]);
void layer_010_max_pool_2d(
    const int8_t in[(15 + 1 /*pad for overwriting*/) * 20 * 48],
    int8_t out[(7 + 1 /*pad for overwriting*/) * 10 * 48]);
void layer_011_conv_2d(
    const int8_t in[(7 + 1 /*pad for overwriting*/) * 10 * 48],
    int8_t out[(7 + 1 /*pad for overwriting*/) * 10 * 48]);
void layer_012_reshape(
    const int8_t in[(7 + 1 /*pad for overwriting*/) * 10 * 48],
    int8_t out[3360]);
void layer_013_fullyconnected(const int8_t in[3360], int8_t out[32]);
void layer_014_fullyconnected(const int8_t in[32], int8_t out[32]);
void layer_015_fullyconnected(const int8_t in[32], int8_t out[2]);
void layer_016_logistic(const int8_t in[2], int8_t out[2]);
