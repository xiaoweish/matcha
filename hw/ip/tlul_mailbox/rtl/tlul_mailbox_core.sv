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
// Description: Mailbox core module
//

module tlul_mailbox_core  #(
  parameter int unsigned MailboxDepth = 32'd8,
  parameter type         addr_t       = logic [31:0],
  parameter type         data_t       = logic [31:0],
  parameter type         usage_t      = logic                     // fill pointer from MBOX FIFO
)(
  input                  clk_i,
  input                  rst_ni,

  input  tlul_mailbox_reg_pkg::tlul_mailbox_reg2hw_t reg2hw,
  output tlul_mailbox_reg_pkg::tlul_mailbox_hw2reg_t hw2reg,

  input                  rx,
  output logic           tx,

  // write FIFO port
  output data_t          mbox_w_data_o,
  input  logic           mbox_w_full_i,
  output logic           mbox_w_push_o,
  output logic           mbox_w_flush_o,
  input  usage_t         mbox_w_usage_i,
  // read FIFO port
  input  data_t          mbox_r_data_i,
  input  logic           mbox_r_empty_i,
  output logic           mbox_r_pop_o,
  output logic           mbox_r_flush_o,
  input  usage_t         mbox_r_usage_i,

  output logic           intr_wtirq_o,
  output logic           intr_rtirq_o,
  output logic           intr_eirq_o
);

  import tlul_mailbox_reg_pkg::*;
  logic           event_wtirq, event_rtirq, event_eirq;
  logic           wtirq_d, wtirq_prev_q;
  logic           rtirq_d, rtirq_prev_q;
  logic           eirq_d, eirq_prev_q;
  data_t          wfifo_th; // write interrupt request threshold register
  data_t          rfifo_th; // read interrupt request threshold register
  logic           wr_err_d, wr_err_q;
  logic           rd_err_d, rd_err_q;

  assign mbox_w_data_o        = reg2hw.mboxw.q;
  assign mbox_w_push_o        = reg2hw.mboxw.qe && ~mbox_w_full_i;
  assign mbox_w_flush_o       = reg2hw.ctrl.flush_wfifo.q;

  assign mbox_r_pop_o         = reg2hw.mboxr.re && ~mbox_r_empty_i;
  assign mbox_r_flush_o       = reg2hw.ctrl.flush_rfifo.q;

  // Write fifo threshould:  the `-1` is to have the interrupt fireing when the FIFO is comletely full
  assign wfifo_th                = (reg2hw.wirqt.q >= data_t'(MailboxDepth))?  (data_t'(MailboxDepth) - data_t'(32'd1)): reg2hw.wirqt.q;

  // Threshold to maximal value, minus two to prevent overflow in usage
  assign rfifo_th                = (reg2hw.rirqt.q >= data_t'(MailboxDepth))?  (data_t'(MailboxDepth) - data_t'(32'd1)): reg2hw.rirqt.q;


  // Interrupt status, event
  assign wtirq_d                 = (mbox_w_usage_i > usage_t'(wfifo_th));
  assign rtirq_d                 = (mbox_r_usage_i > usage_t'(rfifo_th));
  // error when trying to write to a full tlul_mailbox or read from an empty tlul_mailbox
  assign wr_err_d                = reg2hw.mboxw.qe && mbox_w_full_i;  // write to a full fifo
  assign rd_err_d                = reg2hw.mboxr.re && mbox_r_empty_i; // read from an empty fifo
  assign eirq_d                  = wr_err_d || rd_err_d;

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      wtirq_prev_q         <= 1'b0; // default 0
      rtirq_prev_q         <= 1'b0; // default 0
      eirq_prev_q          <= 1'b0; // default 0
      wr_err_q             <= 1'b0;
      rd_err_q             <= 1'b0;
    end else begin
      wtirq_prev_q         <= wtirq_d;
      rtirq_prev_q         <= rtirq_d;
      eirq_prev_q          <= eirq_d;
      wr_err_q             <= wr_err_d;
      rd_err_q             <= rd_err_d;
    end
  end

  assign event_wtirq =  wtirq_d & ~wtirq_prev_q;  //rise edge
  assign event_rtirq =  rtirq_d & ~rtirq_prev_q;  //rise edge
  assign event_eirq  =  eirq_d  & ~eirq_prev_q;   //rise edge

  // rfifo_data
  assign hw2reg.mboxr.d          = mbox_r_data_i; // Read-only
  // Status register
  assign hw2reg.status.empty.d   = mbox_r_empty_i;// bit0
  assign hw2reg.status.full.d    = mbox_w_full_i; // bit1
  assign hw2reg.status.wfifol.d  = wtirq_prev_q;  // bit2
  assign hw2reg.status.rfifol.d  = rtirq_prev_q;  // bit3
  // Error register
  assign hw2reg.error.read_error.d    = rd_err_q; // bit0
  assign hw2reg.error.write_error.d   = wr_err_q; // bit1


  // instantiate interrupt hardware primitives

  prim_intr_hw #(.Width(1)) intr_hw_wtirq (
    .clk_i,
    .rst_ni,
    .event_intr_i           (event_wtirq),
    .reg2hw_intr_enable_q_i (reg2hw.intr_enable.wtirq.q),
    .reg2hw_intr_test_q_i   (reg2hw.intr_test.wtirq.q),
    .reg2hw_intr_test_qe_i  (reg2hw.intr_test.wtirq.qe),
    .reg2hw_intr_state_q_i  (reg2hw.intr_state.wtirq.q),
    .hw2reg_intr_state_de_o (hw2reg.intr_state.wtirq.de),
    .hw2reg_intr_state_d_o  (hw2reg.intr_state.wtirq.d),
    .intr_o                 (intr_wtirq_o)
  );

  prim_intr_hw #(.Width(1)) intr_hw_rtirq (
    .clk_i,
    .rst_ni,
    .event_intr_i           (event_rtirq),
    .reg2hw_intr_enable_q_i (reg2hw.intr_enable.rtirq.q),
    .reg2hw_intr_test_q_i   (reg2hw.intr_test.rtirq.q),
    .reg2hw_intr_test_qe_i  (reg2hw.intr_test.rtirq.qe),
    .reg2hw_intr_state_q_i  (reg2hw.intr_state.rtirq.q),
    .hw2reg_intr_state_de_o (hw2reg.intr_state.rtirq.de),
    .hw2reg_intr_state_d_o  (hw2reg.intr_state.rtirq.d),
    .intr_o                 (intr_rtirq_o)
  );

  prim_intr_hw #(.Width(1)) intr_hw_eirq (
    .clk_i,
    .rst_ni,
    .event_intr_i           (event_eirq),
    .reg2hw_intr_enable_q_i (reg2hw.intr_enable.eirq.q),
    .reg2hw_intr_test_q_i   (reg2hw.intr_test.eirq.q),
    .reg2hw_intr_test_qe_i  (reg2hw.intr_test.eirq.qe),
    .reg2hw_intr_state_q_i  (reg2hw.intr_state.eirq.q),
    .hw2reg_intr_state_de_o (hw2reg.intr_state.eirq.de),
    .hw2reg_intr_state_d_o  (hw2reg.intr_state.eirq.d),
    .intr_o                 (intr_eirq_o)
  );

endmodule
