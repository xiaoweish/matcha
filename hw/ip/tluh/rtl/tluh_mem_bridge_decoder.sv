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

/* verilator lint_off IMPORTSTAR */
import tl_package::*;
/* verilator lint_on IMPORTSTAR */

/**
 * Tile-Link Uncached Heavyweight adapter access decoder and burst generator
 * This module decodes memory opcodes to generate target memory address bursts. Inputs, once
 * presented, are expected to remain constant for the duration of a transaction. Transactions with
 * a single input beat but multiple output beats will only signal in_ready for the final beat.
 *
 * Outputs are not unregistered.
 */
module tluh_mem_bridge_decoder #(
    parameter BusAddressWidth = -1,
    parameter DataWidth       = -1,
    parameter SizeWidth       = -1,

    localparam int MemSubwordAddressWidth = $clog2(DataWidth / 8),
    localparam int MemAddressWidth = BusAddressWidth - MemSubwordAddressWidth,
    localparam int BurstCounterWidth = ((2 ** SizeWidth) - 1) - MemSubwordAddressWidth
) (
    input logic clk,
    input logic arst,

    input  opcode_t                         r_in_opcode,
    input  logic    [BusAddressWidth-1 : 0] r_in_address,
    input  logic    [      SizeWidth-1 : 0] r_in_size,
    input  logic                            n_in_valid,
    output logic                            n_in_ready,

    output logic [MemAddressWidth - 1 : 0] n_out_address,
    output logic                           n_out_read,
    output logic                           n_out_write,
    output logic                           n_out_rmw,
    output logic                           n_out_hint,
    output logic                           n_out_last,
    input  logic                           n_out_ready
);

  logic [BurstCounterWidth-1 : 0] r_burst_counter, n_burst_counter, c_burst_term;

  wire c_read = n_out_ready && n_in_valid && (r_in_opcode == AGet);
  wire c_write = n_out_ready && n_in_valid &&
       ((r_in_opcode == APutFullData) || (r_in_opcode == APutPartialData));
  wire c_rmw   = n_out_ready && n_in_valid &&
       ((r_in_opcode == AArithmeticData) || (r_in_opcode == ALogicalData));
  wire c_hint = n_in_valid && (r_in_opcode == AIntent);

  wire c_burstablein = c_rmw || c_write;
  wire c_skipburst = c_hint;
  assign c_burst_term = (BurstCounterWidth)'(({((2**SizeWidth)-1){1'd1}} >> (~r_in_size)) >>
                                             MemSubwordAddressWidth);
  wire c_count_enable = n_in_valid & n_out_ready;
  wire c_last = c_skipburst || (c_burst_term == r_burst_counter);

  assign n_burst_counter = (c_last)? ((BurstCounterWidth)'(0)) :
                           (r_burst_counter + (BurstCounterWidth)'(1));

  assign n_in_ready = (c_last | c_burstablein) & n_out_ready;
  assign n_out_address = (MemAddressWidth'(r_in_address >> MemSubwordAddressWidth)) |
                         (MemAddressWidth'(r_burst_counter));
  assign n_out_read = c_read;
  assign n_out_write = c_write;
  assign n_out_rmw = c_rmw;
  assign n_out_hint = c_hint;
  assign n_out_last = c_last;

  dff_ar_ce #(BurstCounterWidth) counter (
      .clk(clk),
      .arst(arst),
      .clken(c_count_enable),
      .d(n_burst_counter),
      .q(r_burst_counter)
  );

endmodule
