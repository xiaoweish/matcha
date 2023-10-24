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
  import tl_agent_pkg::*;
  import i2s_env_pkg::*;
  import i2s_test_pkg::*;

  // macro includes
  `include "uvm_macros.svh"
  `include "dv_macros.svh"

  wire clk, rst_n;
  wire devmode;
  wire intr_tx_watermark;
  wire intr_rx_watermark;
  wire intr_tx_empty;
  wire intr_rx_overflow;
  wire intr_rx_timeout;
  wire i2s_rx, i2s_tx, i2s_tx_en;
  wire [NUM_MAX_INTERRUPTS-1:0] interrupts;

  // interfaces
  clk_rst_if clk_rst_if(.clk, .rst_n);
  pins_if #(NUM_MAX_INTERRUPTS) intr_if(interrupts);
  pins_if #(1) devmode_if(devmode);
  tl_if tl_if(.clk, .rst_n);
  i2s_if i2s_if();


  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    // // //MY TEST
    // // localparam STIMULUS_BYTES = 200;
    // // reg stim_storage [STIMULUS_BYTES-1:0];

    // // parameter  RST_DURATION = 50; //ns
    // // parameter  CLK_PERIOD = 20; //ns

    // parameter  STIMULUS_DATA_COUNT = 10;
    // parameter  DATA_WIDTH = 16;

    // // Inputs
    // reg rst_i;
    // reg sdat_i;

    // // Outputs
    // wire [15:0] data_o;
    // wire lr_chnl_o;
    // wire write_o;
    wire sclk_o;
    wire wsel_o;

    // // Received data
    // reg [15:0] data_rx [0:1];

    // // Transmitted data
    // reg [15:0] data_tx [0:STIMULUS_DATA_COUNT-1];
    // integer indx_tx;
    // integer indx_bit_tx;

    // //IP should operate at SCLK frequency. Pass in as clock.
    // //SCLK frequency = 16bits * 16ks/s
    // //SCLK divider = base_clk / SCLK frequency
    // //SCLK divider = 10M/(16*16*10e3) = 3.90   (approx=4)
    // reg [1:0] sclk_divider;
    // sclk_tick = clk;

  ///////////////////////////////////////////////////////////////////////////////////////////////////////////////////

 `DV_ALERT_IF_CONNECT

  // dut
  i2s dut (
    .clk_i                (clk        ),
    .rst_ni               (rst_n      ),

    .tl_i                 (tl_if.h2d  ),
    .tl_o                 (tl_if.d2h  ),

    .alert_rx_i           (alert_rx   ),
    .alert_tx_o           (alert_tx   ),

    .cio_sd_i             (clk     ),
    .cio_sclk_o           (sclk_o   ),
    .cio_sclk_en_o        (           ),
    .cio_ws_o             (wsel_o     ),
    .cio_ws_en_o          (           ),

    .intr_tx_watermark_o  (intr_tx_watermark ),
    .intr_rx_watermark_o  (intr_rx_watermark ),
    .intr_tx_empty_o      (intr_tx_empty     ),
    .intr_rx_overflow_o   (intr_rx_overflow  ),
    .intr_rx_timeout_o    (intr_rx_timeout   ),
  );

  assign interrupts[TxWatermark] = intr_tx_watermark;
  assign interrupts[RxWatermark] = intr_rx_watermark;
  assign interrupts[TxEmpty]     = intr_tx_empty;
  assign interrupts[RxOverflow]  = intr_rx_overflow;
  assign interrupts[RxTimeout]   = intr_rx_timeout;

  assign i2s_rx = i2s_if.i2s_rx;
  assign i2s_if.i2s_tx = i2s_tx;

  initial begin
    // drive clk and rst_n from clk_if
    clk_rst_if.set_active();
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// `timescale 1ns / 100ps
// // `include "i2s_top_rx.v"



//     // // Instantiate the Unit Under Test (UUT)
//     // i2s_top_rx uut
//     // (
//     //     .clk_i(clk_i),
//     //     .rst_i(rst_i),
//     //     .data_o(data_o),
//     //     .lr_chnl_o(lr_chnl_o),
//     //     .write_o(write_o),
//     //     .sclk_o(sclk_o),
//     //     .wsel_o(wsel_o),
//     //     .sdat_i(sdat_i)
//     // );

//     // // Main oscillator
//     // initial begin : clk_generator
//     //     clk_i = 1'b0;
//     //     #(RST_DURATION);
//     //     forever begin
//     //         clk_i = #(CLK_PERIOD/2) ~clk_i;
//     //     end
//     // end

//     // I2S transmitter
//     initial begin : transmitter
//     // $dumpfile("i2s_top_rx_tb.vcd");
//     // $dumpvars(0, i2s_top_rx_tb);
//         read_from_file;
//         // for (int i = 0; i < STIMULUS_DATA_COUNT; i=i+1)
//         // begin
//         //     [15:0] data_tx [i] = i;
//         // end
//         indx_tx = 0;
//         indx_bit_tx = 15;
//         sdat_i = 1'b0;
//         sclk_divider = 2'b0;
//         #(RST_DURATION);
//         forever begin
//             @(negedge(clk)) begin
//                 if (indx_tx < STIMULUS_DATA_COUNT) begin
//                     sdat_i = data_tx[indx_tx][indx_bit_tx];
//                     if (indx_bit_tx > 0) begin
//                         indx_bit_tx = indx_bit_tx - 1;
//                     end
//                     else begin
//                         $display("tx: %h", data_tx[indx_tx]);
//                         indx_tx = indx_tx + 1;
//                         indx_bit_tx = 15;
//                     end
//                 end
//                 else begin
//                     $stop;
//                 end
//             end
//         end
//     end

//     task read_from_file;
//         integer stimulus_file;
//         integer i;
//     begin
//         for (i=0; ; i=i+1)
//           if (i<16)
//             data_tx[i] = i;
//           else
//             data_tx[i] = 0;
//         // $readmemh("stimulus/stimulus_file.txt", data_tx);
//     end
//     endtask


// endmodule
/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
    // uvm_config_db#(virtual clk_rst_if)::set(null, "*.env", "clk_rst_vif", clk_rst_if);
    // uvm_config_db#(intr_vif)::set(null, "*.env", "intr_vif", intr_if);
    // uvm_config_db#(devmode_vif)::set(null, "*.env", "devmode_vif", devmode_if);
    // uvm_config_db#(virtual tl_if)::set(null, "*.env.m_tl_agent*", "vif", tl_if);
    // uvm_config_db#(virtual i2s_if)::set(null, "*.env.m_i2s_agent*", "vif", i2s_if);
    // $timeformat(-12, 0, " ps", 12);
    run_test();
  end

  // we expect the output enable to be always 1
  `ASSERT(UartTxEnTiedTo1_A, i2s_tx_en, clk, !rst_n)

endmodule
