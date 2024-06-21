// Copyright 2023 Google LLC
// Copyright (c) 2020 ETH Zurich and University of Bologna
//
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License.  You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.
//
//
// Description: Mailbox top level wrapper file, modified from original
// AXI4-Lite to be TLUL compliant.

`include "prim_assert.sv"

module tlul_mailbox
    import tlul_mailbox_reg_pkg::*;
#(
  parameter int unsigned MailboxDepth = 32'd8,
  parameter bit unsigned IrqEdgeTrig  = 1'b0,
  parameter bit unsigned IrqActHigh   = 1'b1,
  parameter type         addr_t       = logic [31:0]
) (
  input           clk_i,
  input           rst_ni,
  input           test_i,

  // Bus Interface
  input  tlul_pkg::tl_h2d_t core0_tl_i,
  output tlul_pkg::tl_d2h_t core0_tl_o,

  input  tlul_pkg::tl_h2d_t core1_tl_i,
  output tlul_pkg::tl_d2h_t core1_tl_o,

  // Interrupts
  output logic    intr_core0_wtirq_o ,
  output logic    intr_core0_rtirq_o ,
  output logic    intr_core0_eirq_o  ,

  output logic    intr_core1_wtirq_o ,
  output logic    intr_core1_rtirq_o ,
  output logic    intr_core1_eirq_o
);

  import tlul_mailbox_reg_pkg::*;

  tlul_mailbox_reg2hw_t core0_reg2hw;
  tlul_mailbox_hw2reg_t core0_hw2reg;

  tlul_mailbox_reg2hw_t core1_reg2hw;
  tlul_mailbox_hw2reg_t core1_hw2reg;

  localparam int unsigned FifoUsageWidth = $clog2(MailboxDepth);
  typedef logic [31:0] data_t;
  // usage type of the tlul_mailbox FIFO, also the type of the threshold comparison
  // is one bit wider, MSB is the fifo_full flag of the respective fifo
  typedef logic [FifoUsageWidth:0] usage_t;

  // signal declaration for the tlul_mailbox FIFO's, signal index is the port
  logic   [1:0] mbox_full,    mbox_empty;   // index is the instantiated tlul_mailbox FIFO
  logic   [1:0] mbox_push,    mbox_pop;     // index is port
  logic   [1:0] w_mbox_flush, r_mbox_flush; // index is port
  data_t  [1:0] mbox_w_data,  mbox_r_data;  // index is port
  usage_t [1:0] mbox_usage;                 // index is the instantiated tlul_mailbox FIFO
  // interrupt request from this device port, level triggered, active high --> convert
  logic   [1:0] slv_irq;
  logic   [1:0] clear_irq;

  tlul_mailbox_reg_top u0_reg (
    .clk_i,
    .rst_ni,
    .tl_i       (core0_tl_i),
    .tl_o       (core0_tl_o) ,
    .reg2hw     (core0_reg2hw),
    .hw2reg     (core0_hw2reg),
    .intg_err_o (),
    .devmode_i  (1'b1)
  );

  tlul_mailbox_core #(
    .MailboxDepth ( MailboxDepth ),
    .addr_t       ( addr_t       ),
    .data_t       ( data_t       ),
    .usage_t      ( usage_t      )  // fill pointer from MBOX FIFO
  )tlul_mailbox_core0 (
    .clk_i,
    .rst_ni,
    .reg2hw     (core0_reg2hw),
    .hw2reg     (core0_hw2reg),

    // write FIFO port
    .mbox_w_data_o  ( mbox_w_data[0]  ),
    .mbox_w_full_i  ( mbox_full[0]    ),
    .mbox_w_push_o  ( mbox_push[0]    ),
    .mbox_w_flush_o ( w_mbox_flush[0] ),
    .mbox_w_usage_i ( mbox_usage[0]   ),
    // read FIFO port
    .mbox_r_data_i  ( mbox_r_data[0]  ),
    .mbox_r_empty_i ( mbox_empty[1]   ),
    .mbox_r_pop_o   ( mbox_pop[0]     ),
    .mbox_r_flush_o ( r_mbox_flush[0] ),
    .mbox_r_usage_i ( mbox_usage[1]   ),
    // interrupt output, level triggered, active high
    .intr_wtirq_o (intr_core0_wtirq_o),
    .intr_rtirq_o (intr_core0_rtirq_o),
    .intr_eirq_o  (intr_core0_eirq_o)
  );

tlul_mailbox_reg_top u1_reg (
    .clk_i,
    .rst_ni,
    .tl_i       (core1_tl_i),
    .tl_o       (core1_tl_o) ,
    .reg2hw     (core1_reg2hw),
    .hw2reg     (core1_hw2reg),
    .intg_err_o (),
    .devmode_i  (1'b1)
  );

  tlul_mailbox_core  #(
    .MailboxDepth ( MailboxDepth ),
    .addr_t       ( addr_t       ),
    .data_t       ( data_t       ),
    .usage_t      ( usage_t      )  // fill pointer from MBOX FIFO
  )tlul_mailbox_core1 (
    .clk_i,
    .rst_ni,
    .reg2hw     (core1_reg2hw),
    .hw2reg     (core1_hw2reg),

    // write FIFO port
    .mbox_w_data_o  ( mbox_w_data[1]  ),
    .mbox_w_full_i  ( mbox_full[1]    ),
    .mbox_w_push_o  ( mbox_push[1]    ),
    .mbox_w_flush_o ( w_mbox_flush[1] ),
    .mbox_w_usage_i ( mbox_usage[1]   ),
    // read FIFO port
    .mbox_r_data_i  ( mbox_r_data[1]  ),
    .mbox_r_empty_i ( mbox_empty[0]   ),
    .mbox_r_pop_o   ( mbox_pop[1]     ),
    .mbox_r_flush_o ( r_mbox_flush[1] ),
    .mbox_r_usage_i ( mbox_usage[0]   ),
    // interrupt output, level triggered, active high
    .intr_wtirq_o (intr_core1_wtirq_o),
    .intr_rtirq_o (intr_core1_rtirq_o),
    .intr_eirq_o  (intr_core1_eirq_o)
  );


  // the usage gets concatinated with the full flag to have consistent threshold detection
  logic [FifoUsageWidth-1:0] mbox_0_to_1_usage, mbox_1_to_0_usage;
  fifo_v3 #(
    .FALL_THROUGH ( 1'b0         ),
    .DEPTH        ( MailboxDepth ),
    .dtype        ( data_t       )
  ) i_mbox_0_to_1 (
    .clk_i,
    .rst_ni,
    .testmode_i( test_i                            ),
    .flush_i   ( w_mbox_flush[0] | r_mbox_flush[1] ),
    .full_o    ( mbox_full[0]                      ),
    .empty_o   ( mbox_empty[0]                     ),
    .usage_o   ( mbox_0_to_1_usage                 ),
    .data_i    ( mbox_w_data[0]                    ),
    .push_i    ( mbox_push[0]                      ),
    .data_o    ( mbox_r_data[1]                    ),
    .pop_i     ( mbox_pop[1]                       )
  );
  // assign the MSB of the FIFO to the correct usage signal
  assign mbox_usage[0] = {mbox_full[0], mbox_0_to_1_usage};

  fifo_v3 #(
    .FALL_THROUGH ( 1'b0         ),
    .DEPTH        ( MailboxDepth ),
    .dtype        ( data_t       )
  ) i_mbox_1_to_0 (
    .clk_i,
    .rst_ni,
    .testmode_i( test_i                            ),
    .flush_i   ( w_mbox_flush[1] | r_mbox_flush[0] ),
    .full_o    ( mbox_full[1]                      ),
    .empty_o   ( mbox_empty[1]                     ),
    .usage_o   ( mbox_1_to_0_usage                 ),
    .data_i    ( mbox_w_data[1]                    ),
    .push_i    ( mbox_push[1]                      ),
    .data_o    ( mbox_r_data[0]                    ),
    .pop_i     ( mbox_pop[0]                       )
  );
  assign mbox_usage[1] = {mbox_full[1], mbox_1_to_0_usage};


  // Assert Known for interrupts
  `ASSERT_KNOWN(core0wtitrqKnown, intr_core0_wtirq_o)
  `ASSERT_KNOWN(core0rtirqKnown,  intr_core0_rtirq_o)
  `ASSERT_KNOWN(core0eirqKnown,   intr_core0_eirq_o)
  `ASSERT_KNOWN(core1wtitrqKnown, intr_core1_wtirq_o)
  `ASSERT_KNOWN(core1rtirqKnown,  intr_core1_rtirq_o)
  `ASSERT_KNOWN(core1eirqKnown,   intr_core1_eirq_o)
endmodule
