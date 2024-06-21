// Copyright 2023 Google LLC
// Copyright lowRISC contributors
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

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
