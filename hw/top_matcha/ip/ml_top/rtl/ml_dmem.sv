// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//----------------------------------------------

// This module implements the D-Mem inside the Vector Core Top Level
//
// This memory can be accessed either by TLUL or ML cores through xbar_sram

module ml_dmem
  import ml_pkg::*;
  import ml_top_reg_pkg::*;
  (
    input logic                   rst_ni,
    input logic                   clk_i,


    // CSR Interface to initialize the memory
    input ml_top_reg2hw_init_start_reg_t   start_reg,
    input ml_top_reg2hw_init_end_reg_t     end_reg,
    output ml_top_reg2hw_init_status_reg_t status_reg,

    // TLUL Interfaces
    input  tlul_pkg::tl_h2d_t     tl_mem_i,
    output tlul_pkg::tl_d2h_t     tl_mem_o,

    // CSR Signals
    input logic [DMemRows-1:0]    bank_enable,
    output logic [DMemRows-1:0]   access_error
  );

  // TO-DO (pbf): Placeholder for now, add logic late
  assign access_error = 1'b0;
  assign status_reg = 2'b0;

  // outgoing integrity generation
  tlul_pkg::tl_d2h_t tl_o_pre;
  tlul_rsp_intg_gen #(
    ) u_ml_dmem_rsp_gen (
      .tl_i(tl_o_pre),
      .tl_o(tl_mem_o)
    );

  // sram device
  logic        dmem_req;
  logic        dmem_we;
  logic [21:0] dmem_addr;
  logic [31:0] dmem_wdata;
  logic [31:0] dmem_wmask;
  logic [31:0] dmem_rdata;
  logic        dmem_rvalid;
  logic  [1:0] dmem_rerror;

  tlul_adapter_sram #(
    .SramAw          (22),  // TO-DO(pbf): 4MB size, use DMemAw late
    .SramDw          (32),
    .Outstanding     (1),
    .ByteAccess      (0),
    .ErrOnRead       (0),
    .EnableDataIntgPt(1)
  ) u_tlul_adapter_sram_dmem (
    .clk_i   (clk_i),
    .rst_ni  (rst_ni),
    .tl_i       (tl_mem_i),
    .tl_o       (tl_o_pre),
    .en_ifetch_i (prim_mubi_pkg::MuBi4False),
    .req_o      (dmem_req),
    .req_type_o  (),
    .gnt_i      (dmem_req),  // Grant when requests occur
    .we_o       (dmem_we),
    .addr_o     (dmem_addr),
    .wdata_o    (dmem_wdata),
    .wmask_o    (dmem_wmask),
    .intg_error_o(),
    .rdata_i    (dmem_rdata),
    .rvalid_i   (dmem_rvalid),
    .rerror_i   (dmem_rerror)
  );

  // TODO(pbf): Currently is just for FPGA utilization exercise, will change
  // the Width/Depth after adding xbar_sram.
  prim_ram_1p_adv #(
    .Width(32),
    .Depth(1048576),
    .DataBitsPerMask(8),
    // TODO: enable parity once supported by the simulation infrastructure
    .EnableParity(0)
  ) u_ram1p_dmem (
    .clk_i   (clk_i),
    .rst_ni  (rst_ni),
    .req_i    (dmem_req),
    .write_i  (dmem_we),
    .addr_i   (dmem_addr),
    .wdata_i  (dmem_wdata),
    .wmask_i  (dmem_wmask),
    .rdata_o  (dmem_rdata),
    .rvalid_o (dmem_rvalid),
    .rerror_o (dmem_rerror),
    .cfg_i    ('0)
  );

endmodule

