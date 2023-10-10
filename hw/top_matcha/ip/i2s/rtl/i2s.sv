// Copyright 2023 Google LLC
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

// Description: I2S top level wrapper file

`include "prim_assert.sv"

module i2s
    import i2s_reg_pkg::*;
    import i2s_pkg::*;

(
  input           clk_i,
  input           rst_ni,

  input           clk_audio_i,

  // Bus Interface
  input  tlul_pkg::tl_h2d_t tl_i,
  output tlul_pkg::tl_d2h_t tl_o,

  // Generic IO
  input           cio_rx_sd_i,
  output logic    cio_rx_ws_o,
  output logic    cio_rx_ws_en_o,
  output logic    cio_rx_sclk_o,
  output logic    cio_rx_sclk_en_o,

  output logic    cio_tx_sd_o,
  output logic    cio_tx_sd_en_o,
  output logic    cio_tx_ws_o,
  output logic    cio_tx_ws_en_o,
  output logic    cio_tx_sclk_o,
  output logic    cio_tx_sclk_en_o,

  // Interrupts
  output logic    intr_tx_watermark_o ,
  output logic    intr_rx_watermark_o ,
  output logic    intr_tx_empty_o  ,
  output logic    intr_rx_overflow_o
);

  i2s_reg2hw_t reg2hw;
  i2s_hw2reg_t hw2reg;

  i2s_reg_top u_reg (
    .clk_i,
    .rst_ni,
    .tl_i,
    .tl_o,
    .reg2hw,
    .hw2reg,
    .devmode_i  (1'b1)
  );

  i2s_core i2s_core (
    .clk_i,
    .clk_audio_i,
    .rst_ni,
    .reg2hw,
    .hw2reg,

    //RX Path
    .rx_sclk_o  (cio_rx_sclk_o ),
    .rx_sd_i    (cio_rx_sd_i   ),
    .rx_ws_o    (cio_rx_ws_o   ),

    //TX Path
    .tx_sd_o    (cio_tx_sd_o),
    .tx_ws_o    (cio_tx_ws_o),
    .tx_sclk_o  (cio_tx_sclk_o),


    .intr_tx_watermark_o,
    .intr_rx_watermark_o,
    .intr_tx_empty_o,
    .intr_rx_overflow_o
  );

  // always enable the driving sclk, ws, and tx serial data
  assign cio_rx_ws_en_o      = 1'b1;
  assign cio_rx_sclk_en_o    = 1'b1;
  assign cio_tx_sd_en_o      = 1'b1;
  assign cio_tx_ws_en_o      = 1'b1;
  assign cio_tx_sclk_en_o    = 1'b1;

  // Assert Known for outputs  TODO: set up asserts (see uart.sv in opentitan)
  `ASSERT(RxWsIsOne_A,   cio_rx_ws_en_o   === 1'b1)
  `ASSERT(RxSclkIsOne_A, cio_rx_sclk_en_o === 1'b1)
  `ASSERT(TxSdIsOne_A,   cio_tx_sd_en_o   === 1'b1)
  `ASSERT(TxWsIsOne_A,   cio_tx_ws_en_o   === 1'b1)
  `ASSERT(TxSclkIsOne_A, cio_tx_sclk_en_o === 1'b1)

  // Assert Known for alerts -- No alerts

  // Assert Known for interrupts
  `ASSERT_KNOWN(TxWatermarkKnown_A, intr_tx_watermark_o)
  `ASSERT_KNOWN(RxWatermarkKnown_A, intr_rx_watermark_o)
  `ASSERT_KNOWN(TxEmptyKnown_A,     intr_tx_empty_o)
  `ASSERT_KNOWN(RxOverflowKnown_A,  intr_rx_overflow_o)


endmodule
