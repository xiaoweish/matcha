// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// General Purpose Input/Output module

`include "prim_assert.sv"

module smc_ctrl
  import smc_ctrl_reg_pkg::*;
(
  input clk_i,
  input rst_ni,

  // Bus interface
  input  tlul_pkg::tl_h2d_t tl_i,
  output tlul_pkg::tl_d2h_t tl_o,

  output  smc_boot_en_o
);

  smc_ctrl_reg2hw_t reg2hw;
  smc_ctrl_hw2reg_t hw2reg;

  // Register module
  smc_ctrl_reg_top u_reg (
    .clk_i,
    .rst_ni,

    .tl_i,
    .tl_o,

    .reg2hw,
    .hw2reg,

    .intg_err_o (),
    .devmode_i  (1'b1)
  );

assign smc_boot_en_o = reg2hw.smc_boot_en_ctrl.q;

endmodule
