// Copyright 2023 Google LLC
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// Description: I2S Transmit Module
//
// Module Notes
// Module was written based on I2S spec and MAX98357A datasheet. MAX98357A will be referred to as reference amp
//
// Per spec I2S data is clocked in on leading clock edge in the RX module
// TX module places data on the line on the leading edge. Spec does permit trailing edge data output as well.
//
// Reference amp accepts 0.2432 to 25.804 MHz SCLK/BCLK.

module i2s_tx
#(
    parameter  int unsigned WordWidth = 16
) (
    input                      clk_i,
    input                      rst_ni,
    input                      en_i,
    input  [TX_FIFO_WIDTH-1:0] tx_fifo_data_i,
    output logic               tx_i2s_load_o,
    output logic               word_select_o,
    output logic               sclk_o,
    output logic               serial_data_o
);

parameter  int unsigned TX_FIFO_WIDTH = WordWidth * 2;


assign tx_i2s_load = 0;
assign ws = 0;
assign sclk = 0;
assign sd = 0;

endmodule
