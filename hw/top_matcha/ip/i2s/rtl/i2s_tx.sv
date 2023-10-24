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

//
// Description: I2S Transmit Module
//
// Module was written based on I2S spec and MAX98357A datasheet. MAX98357A will be referred to as reference amp
//
// Per spec I2S data is clocked in on leading clock edge in the RX module
// TX module places data on the line on the trailing edge. Spec does permit leading edge data output as well but not all amps support this.
//
// Reference amp accepts 0.2432 to 25.804 MHz SCLK/BCLK.

module i2s_tx
#(
    parameter  int unsigned WordWidth = 16,
    parameter  int unsigned TxDataRegWidth = 32
) (
    input                      clk_i,
    input                      rst_ni,
    input                      en_i,
    input  [TxDataRegWidth-1:0] tx_fifo_data_i,
    output logic               tx_i2s_load_o,
    output logic               word_select_o,
    output logic               sclk_o,
    output logic               serial_data_o
);


  localparam int unsigned TxCyclesPerChannel = TxDataRegWidth / 2;
  localparam int unsigned TxCyclesResetVal = TxCyclesPerChannel - 1;
  localparam int unsigned WordMaxIdx = WordWidth - 1;
  localparam int unsigned TxFifoWidthMaxIdx = TxDataRegWidth -1;

  // Total sclk_o Cycles Per Transaction Counter
  logic [$clog2(TxCyclesPerChannel):0] cycles_counter;

  logic word_sel, word_sel_lag;
  logic serial_data;

  logic [WordMaxIdx:0]     l_data;
  logic [WordMaxIdx:0]     r_data;

  assign sclk_o          = clk_i && en_i;
  assign word_select_o   = word_sel_lag;
  assign tx_i2s_load_o   = (cycles_counter == (0)) && (word_sel == 1);
  assign serial_data_o = serial_data;
  // Split TX data into left and right
  assign l_data[WordMaxIdx:0] = tx_fifo_data_i[TxFifoWidthMaxIdx:WordMaxIdx+1];
  assign r_data[WordMaxIdx:0] = tx_fifo_data_i[WordMaxIdx:0];

  // Count down all cycles in a channel (including bits for oversampling)
  always_ff @(posedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      cycles_counter <= TxCyclesResetVal;
    end else begin
      cycles_counter <= (cycles_counter == 0) ? (TxCyclesResetVal) : (cycles_counter - 1);
    end
  end

  // Start data on left channel on reset
  // word_sel used for selecting channel for output data and is clocked on leading edge
  always_ff @(posedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      word_sel <= 1'b0;
    end else begin
      if (cycles_counter == 1) begin
        word_sel <= ~word_sel;
      end
    end
  end

  // word_sel_lag is output on the physical i2s lines and is clocked on trailing edge 1/2 cycle behind word_sel
  // Bits clocked on the line negedge of sclk
  always_ff @(negedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      word_sel_lag <= 1'b0;
      serial_data <= 'b0;
    end else begin
      word_sel_lag <= word_sel;
      if   (word_sel == 0) serial_data <= l_data[cycles_counter];
      else                 serial_data <= r_data[cycles_counter];
    end
  end


endmodule
