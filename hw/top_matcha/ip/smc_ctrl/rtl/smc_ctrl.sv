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


  ////////////////////////////////////////////////////
  // Software controls external reg                 //
  ////////////////////////////////////////////////////
  logic [NumCoreBootEn-1:0] smc_boot_en;

  // TODO(hoangm): Re-enable once system sw is ready to write to smc_ctrl.
  for (genvar i=0; i < NumCoreBootEn; i++) begin : gen_smc_boot_en_ext_regs
    prim_subreg #(
      .DW(1),
      .SwAccess(prim_subreg_pkg::SwAccessRW),
      .RESVAL(0)
    ) u_smc_boot_ctrl_reg (
      .clk_i,
      .rst_ni,
      //.we(reg2hw.smc_boot_en_ctrl[i].qe & reg2hw.smc_boot_en_regwen[i]),
      .we(reg2hw.smc_boot_en_regwen[i]),
      .wd(reg2hw.smc_boot_en_ctrl[i].q),
      .de('0),
      .d('0),
      //.qe(),
      .q(smc_boot_en[i]),
      .qs(hw2reg.smc_boot_en_ctrl[i].d)
    );
  end

assign smc_boot_en_o = smc_boot_en[0];

endmodule
