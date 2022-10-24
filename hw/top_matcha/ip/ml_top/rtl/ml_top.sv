// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//
// This file is the top level for the AI/ML Core. It instantiates the
// following units:
//   TLUL:      2 independent TLUL target ports to access core_crtl and D-Mem
//   AXI4:      AXI2_SRAM_Adapter for ISP interface
//   XBAR_SRAM: SRAM Corssbar (To-be-added)
//   Kelvin :   RISC-V Vector Core Implementation (To-be-added)
//   D-Mem:     Data memory
//   CORE_CTRL: Control/Status registers for controlling this design. This is not the same
//              as CSR implemented inside RV32IV as part of the RISC-V
//              definitions
//
module ml_top #(
  parameter bit                   ml_test_param = 1'b0  // Place holder
) (
  input logic       rst_ni,
  input logic       clk_i,

  // TLUL Interfaces

  // DMEM
  input  tlul_pkg::tl_h2d_t  dmem_tl_i,
  output tlul_pkg::tl_d2h_t  dmem_tl_o,

  // CSR
  input  tlul_pkg::tl_h2d_t  core_tl_i,
  output tlul_pkg::tl_d2h_t  core_tl_o,

  // Interrupts
  output logic  intr_host_req_o,
  output logic  intr_finish_o,
  output logic  intr_instruction_fault_o,
  output logic  intr_data_fault_o

);

import ml_pkg::*;

// Signal declaration

logic [31:0]       dmem_addr;
logic [511:0]      dmem_wdata, dmem_rdata;
logic [VcDb-1:0]   dmem_wen;
logic              dmem_en;
logic              dmem_sca_en;
logic              dmem_rden;

// CSR Registers
ml_top_reg_pkg::ml_top_core_reg2hw_t                      reg2hw;
ml_top_reg_pkg::ml_top_core_hw2reg_t                      hw2reg;
ml_top_reg_pkg::ml_top_reg2hw_ctrl_reg_t             ctrl;
ml_top_reg_pkg::ml_top_reg2hw_memory_bank_ctrl_reg_t memory_bank_ctrl;
ml_top_reg_pkg::ml_top_hw2reg_init_status_reg_t      dmem_init_status;
// Interrupt event, to be wired to correct source
logic event_host_req;
logic event_finish;
logic event_instruction_fault;
logic event_data_fault;

logic [DMemRows-1:0] dmem_access_error;

assign ctrl             = reg2hw.ctrl;
assign memory_bank_ctrl = reg2hw.memory_bank_ctrl;

always_comb begin
  hw2reg = '0;
  hw2reg.error_status.d_mem_out_of_range.d = 1'b1;
  hw2reg.error_status.d_mem_out_of_range.de = dmem_en && (dmem_addr >= DMemSize);

  hw2reg.error_status.d_mem_disable_access.d = reg2hw.error_status.d_mem_disable_access |
                                               dmem_access_error;
  hw2reg.error_status.d_mem_disable_access.de = |dmem_access_error;

  hw2reg.init_status = dmem_init_status;
end

ml_top_core_reg_top u_reg (
  .clk_i      ( clk_i ),
  .rst_ni     ( !rst_ni ),

  .tl_i       ( core_tl_i ),
  .tl_o       ( core_tl_o ),

  .reg2hw,
  .hw2reg,
  .devmode_i  ( 1'b0 )
);

// Data Memory
ml_dmem  u_ml_dmem (
  .rst_ni        ( rst_ni ),
  .clk_i        ( clk_i ),

  .bank_enable     ( memory_bank_ctrl.d_mem_enable ),
  .access_error    ( dmem_access_error ),

  // TLUL Interface
  .tl_mem_i   ( dmem_tl_i ),
  .tl_mem_o   ( dmem_tl_o ),

  // CSR Signals
  .start_reg  ( reg2hw.init_start ),
  .end_reg    ( reg2hw.init_end ),
  .status_reg ( dmem_init_status )
);


  ///////////////
  // Interrupt //
  ///////////////

 // TODO: hardwired to low as placeholder for now. Will wire them to correct source late.
assign event_host_req = 1'b0;
assign event_finish = 1'b0;
assign event_instruction_fault = 1'b0;
assign event_data_fault = 1'b0;

// Host Request interrupt
prim_intr_hw #(.Width(1)) intr_host_req (
  .clk_i,
  .rst_ni,
  .event_intr_i           (event_host_req),
  .reg2hw_intr_enable_q_i (reg2hw.intr_enable.host_req.q),
  .reg2hw_intr_test_q_i   (reg2hw.intr_test.host_req.q),
  .reg2hw_intr_test_qe_i  (reg2hw.intr_test.host_req.qe),
  .reg2hw_intr_state_q_i  (reg2hw.intr_state.host_req.q),
  .hw2reg_intr_state_de_o (hw2reg.intr_state.host_req.de),
  .hw2reg_intr_state_d_o  (hw2reg.intr_state.host_req.d),
  .intr_o                 (intr_host_req_o)
);


// Finish interrupt
prim_intr_hw #(.Width(1)) intr_finish (
  .clk_i,
  .rst_ni,
  .event_intr_i           (event_finish),
  .reg2hw_intr_enable_q_i (reg2hw.intr_enable.finish.q),
  .reg2hw_intr_test_q_i   (reg2hw.intr_test.finish.q),
  .reg2hw_intr_test_qe_i  (reg2hw.intr_test.finish.qe),
  .reg2hw_intr_state_q_i  (reg2hw.intr_state.finish.q),
  .hw2reg_intr_state_de_o (hw2reg.intr_state.finish.de),
  .hw2reg_intr_state_d_o  (hw2reg.intr_state.finish.d),
  .intr_o                 (intr_host_req_o)
);

  // Instruction fault interrupt
prim_intr_hw #(.Width(1)) intr_instruction_fault (
  .clk_i,
  .rst_ni,
  .event_intr_i           (event_instruction_fault),
  .reg2hw_intr_enable_q_i (reg2hw.intr_enable.instruction_fault.q),
  .reg2hw_intr_test_q_i   (reg2hw.intr_test.instruction_fault.q),
  .reg2hw_intr_test_qe_i  (reg2hw.intr_test.instruction_fault.qe),
  .reg2hw_intr_state_q_i  (reg2hw.intr_state.instruction_fault.q),
  .hw2reg_intr_state_de_o (hw2reg.intr_state.instruction_fault.de),
  .hw2reg_intr_state_d_o  (hw2reg.intr_state.instruction_fault.d),
  .intr_o                 (intr_instruction_fault_o)
);

  // Data fault interrupt
prim_intr_hw #(.Width(1)) intr_data_fault (
  .clk_i,
  .rst_ni,
  .event_intr_i           (event_data_fault),
  .reg2hw_intr_enable_q_i (reg2hw.intr_enable.data_fault.q),
  .reg2hw_intr_test_q_i   (reg2hw.intr_test.data_fault.q),
  .reg2hw_intr_test_qe_i  (reg2hw.intr_test.data_fault.qe),
  .reg2hw_intr_state_q_i  (reg2hw.intr_state.data_fault.q),
  .hw2reg_intr_state_de_o (hw2reg.intr_state.data_fault.de),
  .hw2reg_intr_state_d_o  (hw2reg.intr_state.data_fault.d),
  .intr_o                 (intr_data_fault_o)
);

endmodule

