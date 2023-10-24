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
  import dma_env_pkg::*;
  import dma_test_pkg::*;

  // macro includes
  `include "uvm_macros.svh"
  `include "dv_macros.svh"

  wire clk, rst_n;
  wire devmode;

  // interfaces
  clk_rst_if clk_rst_if(.clk(clk), .rst_n(rst_n));
  pins_if #(1) devmode_if(devmode);
  tl_if tl_if(.clk(clk), .rst_n(rst_n));
  tl_if reader_tl_if(.clk(clk), .rst_n(rst_n));
  tl_if writer_tl_if(.clk(clk), .rst_n(rst_n));

  logic intr_reader_done;
  logic intr_writer_done;

  // dut
  dma dut (
    .clk_i                (clk      ),
    .rst_ni               (rst_n    ),

    .reader_tl_h_o	  (reader_tl_if.h2d),
    .reader_tl_h_i	  (reader_tl_if.d2h),

    .writer_tl_h_o	  (writer_tl_if.h2d),
    .writer_tl_h_i	  (writer_tl_if.d2h),

    .tl_d_i               (tl_if.h2d),
    .tl_d_o               (tl_if.d2h),

    .intr_reader_done_o   (intr_reader_done),
    .intr_writer_done_o   (intr_writer_done)
    );

  initial begin
    // drive clk and rst_n from clk_if
    clk_rst_if.set_active();
    uvm_config_db#(virtual clk_rst_if)::set(null, "*.env", "clk_rst_vif", clk_rst_if);
    uvm_config_db#(devmode_vif)::set(null, "*.env", "devmode_vif", devmode_if);
    uvm_config_db#(virtual tl_if)::set(null, "*.env.m_tl_agent*", "vif", tl_if);
    uvm_config_db#(virtual tl_if)::set(null, "*.env.m_reader_tl_agent*", "vif", reader_tl_if);
    uvm_config_db#(virtual tl_if)::set(null, "*.env.m_writer_tl_agent*", "vif", writer_tl_if);
    $timeformat(-12, 0, " ps", 12);
    run_test();
  end

  initial
  begin
    $assertoff(0, tb.dut);
  end

endmodule
