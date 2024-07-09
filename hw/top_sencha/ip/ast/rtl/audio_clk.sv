// Copyright 2024 Google LLC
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

//############################################################################
// *Name: audio_clk
// *Module Description: AUDIO Clock
//############################################################################

module audio_clk (
  input vcore_pok_h_i,               // VCORE POK @3.3V (for OSC)
  input clk_audio_pd_ni,                // IO Clock Power-down
  input rst_audio_clk_ni,               // IO Clock Logic reset
  input clk_src_audio_en_i,             // IO Source Clock Enable
  input scan_mode_i,                 // Scan Mode
  input audio_osc_cal_i,                // IO Oscillator Calibrated
`ifdef AST_BYPASS_CLK
  input clk_audio_ext_i,                // FPGA/VERILATOR Clock input
`endif
  output logic clk_src_audio_o,         // IO Source Clock
  output logic clk_src_audio_val_o      // IO Source Clock Valid
);

logic clk, osc_en, audio_clk_en;

assign osc_en = (clk_src_audio_en_i && clk_audio_pd_ni && rst_audio_clk_ni);
assign audio_clk_en = scan_mode_i || osc_en;

// Clock Oscilator
///////////////////////////////////////
audio_osc u_audio_osc (
  .vcore_pok_h_i ( vcore_pok_h_i ),
  .audio_en_i ( audio_clk_en ),
  .audio_osc_cal_i ( audio_osc_cal_i ),
`ifdef AST_BYPASS_CLK
  .clk_audio_ext_i ( clk_audio_ext_i ),
`endif
  .audio_clk_o ( clk )
);  // of u_audio_osc

// Clock & Valid
///////////////////////////////////////
prim_clock_buf #(
  .NoFpgaBuf ( 1'b1 )
) u_clk_audio_buf(
  .clk_i ( clk ),
  .clk_o ( clk_src_audio_o )
);

// 2-stage de-assertion
logic rst_val_n;
assign rst_val_n = audio_clk_en;

prim_flop_2sync #(
  .Width ( 1 ),
  .ResetValue ( 1'b0 )
) u_no_scan_val_sync (
  .clk_i ( clk_src_audio_o ),
  .rst_ni ( rst_val_n ),
  .d_i ( 1'b1 ),
  .q_o ( clk_src_audio_val_o )
);

endmodule : audio_clk
