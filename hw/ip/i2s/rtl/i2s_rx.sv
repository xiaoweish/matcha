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
// Description: I2S Receive Module
//
// Module was written based on I2S spec and SPH0645LM4H datasheet. SPH0645LM4H will be referred to as reference mic.
// The module may not perform well for all microphones.
//
// Per spec I2S data is clocked in on leading clock edge.
// Per spec I2S data may be placed on line by mic on rising or falling edge.
// Per spec ws changes 1x cycle before data next channel data is starts clocking in.
// Reference mic required I2S ws to change on falling edge, and begins outputting on following rising edge.
//
// Reference mic supports 2.048 to 4.096MHz clock. Data format of mic is 24bit. Current design drops 8x LSBs.
// Oversample rate is 64 clock per sample, so 64 clock cycles are required before each WS edge.
// Sample frequency is: 2.048M / 64Cycles per sample = 32ksps.

module i2s_rx
  import i2s_pkg::*;
#(
    parameter  int unsigned WordWidth = 16,
    parameter  int unsigned RxDataRegWidth = 32
) (
    input                               clk_i,
    input                               rst_ni,
    input                               en_i,
    output logic [RxDataRegWidth-1:0]   data_o,
    output logic                        write_rx_fifo_o,
    output logic                        sclk_o,
    output logic                        word_select_o,
    input                               serial_data_i
);

  localparam  int unsigned RxCyclesPerChannel = OVERSAMPLE_RATE / 2;
  localparam  int unsigned RxCyclesResetVal = RxCyclesPerChannel - 1;

  // Total sclk_o Cycles Per Transaction Counter
  logic [$clog2(RxCyclesPerChannel):0] cycles_counter;

  logic word_sel, word_sel_lag;
  logic [WordWidth-1:0] shift_reg;
  logic [RxDataRegWidth-1:0] i2s_both_channels;

  assign sclk_o          = clk_i && en_i;
  assign word_select_o   = word_sel_lag;  //Our mic likes a 1/2 cycle lagging ws
  assign write_rx_fifo_o = (cycles_counter == (RxCyclesResetVal - 1)) && (word_sel == 1);
  assign data_o          = i2s_both_channels;

  // Fill up 32 bit registers with two 16 bit i2s transactions (left TOP + right BOT)
  always_ff @(posedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      i2s_both_channels <= '0;
    end else if (cycles_counter == (RxCyclesResetVal - WordWidth)) begin
      if (word_sel == 0) i2s_both_channels[RxDataRegWidth-1:WordWidth] <= shift_reg;
      if (word_sel == 1) i2s_both_channels[WordWidth-1:0] <= shift_reg;
    end
  end

  // Count down all cycles in a channel (including bits for oversampling)
  always_ff @(posedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      cycles_counter <= RxCyclesResetVal;
    end else begin
      cycles_counter <= (cycles_counter == 0) ? (RxCyclesResetVal) : (cycles_counter - 1);
    end
  end

  // Start data on left channel on reset
  // Note word_select changes 1x clock period before MSB is transmitted
  always_ff @(posedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      word_sel <= 1'b0;
    end else begin
      if (cycles_counter == 1) begin
        word_sel <= ~word_sel;
      end
    end
  end

  // Our mic wants a negedge ws 1/2 cycle before it outputs data on the posedge
  always_ff @(negedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      word_sel_lag <= 1'b0;
    end else begin
      word_sel_lag <= word_sel;
    end
  end

  // Clock in data in on rising edge.
  always_ff @(posedge sclk_o or negedge rst_ni) begin
    if (!rst_ni) begin
      shift_reg <= '0;
    end else begin
      shift_reg <= {shift_reg[WordWidth-2:0], serial_data_i};
    end
  end

endmodule
