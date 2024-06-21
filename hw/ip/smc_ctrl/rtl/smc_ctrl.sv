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
// General Purpose Input/Output module

`include "prim_assert.sv"

module smc_ctrl
  import smc_ctrl_reg_pkg::*;
(
  input logic clk_i,
  input logic rst_ni,

  // Bus interface
  input  tlul_pkg::tl_h2d_t tl_i,
  output tlul_pkg::tl_d2h_t tl_o,

  output logic smc_boot_en_o
);

  smc_ctrl_reg2hw_t reg2hw;

  // Register module
  smc_ctrl_reg_top u_reg (
    .clk_i,
    .rst_ni,

    .tl_i,
    .tl_o,

    .reg2hw,

    .intg_err_o (),
    .devmode_i  (1'b1)
  );

assign smc_boot_en_o = reg2hw.smc_boot_en_ctrl.q;

endmodule
