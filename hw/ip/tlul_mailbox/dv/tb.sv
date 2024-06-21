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
module tb;
  // dep packages
  import uvm_pkg::*;
  import dv_utils_pkg::*;
  import tlul_mailbox_env_pkg::*;
  import tlul_mailbox_test_pkg::*;

  // macro includes
  `include "uvm_macros.svh"
  `include "dv_macros.svh"

  wire clk, rst_n;
  wire devmode;
  wire [NUM_MAX_INTERRUPTS-1:0] interrupts;
  wire intr_core0_wtirq;
  wire intr_core0_rtirq;
  wire intr_core0_eirq;
  wire intr_core1_wtirq;
  wire intr_core1_rtirq;
  wire intr_core1_eirq;

  // interfaces
  clk_rst_if clk_rst_if(.clk(clk), .rst_n(rst_n));
  pins_if #(NUM_MAX_INTERRUPTS) intr_if(interrupts);
  pins_if #(1) devmode_if(devmode);
  tl_if tl_if(.clk(clk), .rst_n(rst_n));


  // dut
  tlul_mailbox dut (
    .clk_i                (clk      ),
    .rst_ni               (rst_n    ),

    .tl_core0_i                 (tl_if.h2d),
    .tl_core0_o                 (tl_if.d2h),

    .tl_core1_i            ('0),
    .tl_core1_o            (),

    .intr_core0_wtirq_o    (),
    .intr_core0_rtirq_o    (),
    .intr_core0_eirq_o     (),

    .intr_core1_wtirq_o    (intr_core1_wtirq),
    .intr_core1_rtirq_o    (intr_core1_rtirq),
    .intr_core1_eirq_o     (intr_core1_eirq)
  );

 // interrupt
  assign interrupts[wtirq]    = intr_core1_wtirq;
  assign interrupts[rtirq]    = intr_core1_rtirq;
  assign interrupts[eirq]     = intr_core1_eirq;

  initial begin
    // drive clk and rst_n from clk_if
    clk_rst_if.set_active();
    uvm_config_db#(virtual clk_rst_if)::set(null, "*.env", "clk_rst_vif", clk_rst_if);
    uvm_config_db#(intr_vif)::set(null, "*.env", "intr_vif", intr_if);
    uvm_config_db#(devmode_vif)::set(null, "*.env", "devmode_vif", devmode_if);
    uvm_config_db#(virtual tl_if)::set(null, "*.env.m_tl_agent*", "vif", tl_if);
    $timeformat(-12, 0, " ps", 12);
    run_test();
  end

endmodule
