// Copyright 2023 Google LLC
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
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

  // always enable the driving oc sclk and ws TODO: add transmit data
  assign cio_rx_ws_en_o      = 1'b1;
  assign cio_rx_sclk_en_o    = 1'b1;
  assign cio_tx_sd_en_o      = 1'b1;
  assign cio_tx_ws_en_o      = 1'b1;
  assign cio_tx_sclk_en_o    = 1'b1;

  // Assert Known for outputs  TODO: set up asserts (see uart.sv in opentitan)
endmodule
