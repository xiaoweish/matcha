// Copyright 2023 Google LLC
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//

package i2s_pkg;
  import i2s_reg_pkg::*;

  //I2S Data Word Width and associated sample size for sizing registers
  parameter  int unsigned WORD_WIDTH = 16;
  parameter  int unsigned SAMPLE_REG_WIDTH = WORD_WIDTH * 2;

  //RX and TX FIFO depth
  parameter  int unsigned FIFO_DEPTH = 32;


  //RX Specific Prameters. Sets microphone oversample rate
  parameter  int unsigned OVERSAMPLE_RATE = 64;
endpackage : i2s_pkg
