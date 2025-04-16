// Copyright 2023 Google LLC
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

module isp_wrapper #(
  parameter  int AhbLiteDataWidth = 32,
  parameter  int TimeoutLimit     = 65535
) (
  input  clk_i,      //tlul/ahb clk
  input  clk_core_i, //isp core clk
  input  clk_axi_i,  //axi clk
  input  rst_ni,
  //tlul bus
  input  tlul_pkg::tl_h2d_t tl_i,
  output tlul_pkg::tl_d2h_t tl_o,
  //axi_mp->SRAM port
  output isp_cvalid_o,
  input  isp_cready_i,
  output isp_cwrite_o,
  output [21:0]  isp_caddr_o,
  output [255:0] isp_wdata_o,
  output [31:0]  isp_wmask_o,

  //axi_sp->SRAM port
  output isp_sp_cvalid_o,
  input  isp_sp_cready_i,
  output isp_sp_cwrite_o,
  output [21:0]  isp_sp_caddr_o,
  output [255:0] isp_sp_wdata_o,
  output [31:0]  isp_sp_wmask_o,

  //sensor signal
  input  cio_s_pclk_i, //sensor clk
  input  [7:0] cio_s_data_i,
  input  cio_s_hsync_i,
  input  cio_s_vsync_i,
  //interrupt signal
  output intr_mi_o,
  output intr_isp_o,
  //debug signals
  output out_y_r_frame_start_o,
  output out_y_r_frame_end_o,
  output out_y_r_line_start_o,
  output out_y_r_line_end_o,
  output out_cb_g_frame_start_o,
  output out_cb_g_frame_end_o,
  output out_cb_g_line_start_o,
  output out_cb_g_line_end_o,
  output out_cr_b_frame_start_o,
  output out_cr_b_frame_end_o,
  output out_cr_b_line_start_o,
  output out_cr_b_line_end_o,
  output out_y_r_val_stream_o,
  output out_cb_g_val_stream_o,
  output out_cr_b_val_stream_o,
  output [7:0] out_y_r_data_stream_o,
  output [7:0] out_cb_g_data_stream_o,
  output [7:0] out_cr_b_data_stream_o,
  //the others
  input  disable_isp_i,
  input  scanmode_i
);

  ahb_pkg::ahb_h2d_t ahb_h2d;
  ahb_pkg::ahb_d2h_t ahb_d2h;
  tlul_pkg::tl_d2h_t tl_out;

  axi_pkg::axi_rsp_t axi_i;
  axi_pkg::axi_req_t axi_o;

  axi_pkg::axi_rsp_t axi_sp_i;
  axi_pkg::axi_req_t axi_sp_o;

  wire [2:0] tl_d_opcode;
  wire [31:0] isp_caddr_full;
  assign isp_caddr_o = {isp_caddr_full[21:5],5'b0};
  wire [31:0] isp_sp_caddr_full;
  assign isp_sp_caddr_o = {isp_sp_caddr_full[21:5],5'b0};

  tlul_rsp_intg_gen #(
  ) u_rsp_gen (
    .tl_i(tl_out),
    .tl_o
  );

  assign tl_out.d_opcode = tlul_pkg::tl_d_op_e'(tl_d_opcode);

  tlul2ahblite #(
    .TlulDataWidth(top_pkg::TL_DW),
    .AhbLiteDataWidth(AhbLiteDataWidth),
    .IdWidth(top_pkg::TL_AIW),
    .SizeWidth(top_pkg::TL_SZW),
    .TimeoutLimit(TimeoutLimit)
  ) u_tlul2ahblite (
    // Outputs
    .a_ready           (tl_out.a_ready),
    .d_error           (tl_out.d_error),
    .d_source          (tl_out.d_source),
    .d_opcode          (tl_d_opcode),
    .d_size            (tl_out.d_size),
    .d_valid           (tl_out.d_valid),
    .d_data            (tl_out.d_data),
    .haddr             (ahb_h2d.haddr),
    .hburst            (ahb_h2d.hburst),
    .hready            (ahb_h2d.hready),
    .hsel              (ahb_h2d.hsel),
    .hsize             (ahb_h2d.hsize),
    .htrans            (ahb_h2d.htrans),
    .hwdata            (ahb_h2d.hwdata),
    .hwrite            (ahb_h2d.hwrite),
     // Inputs
    .clk               (clk_i),
    .rstn              (rst_ni),
    .a_opcode          (tl_i.a_opcode),
    .a_size            (tl_i.a_size),
    .a_source          (tl_i.a_source),
    .a_address         (tl_i.a_address),
    .a_mask            (tl_i.a_mask),
    .a_data            (tl_i.a_data),
    .a_valid           (tl_i.a_valid),
    .d_ready           (tl_i.d_ready),
    .hrdata            (ahb_d2h.hrdata),
    .hreadyout         (ahb_d2h.hready),
    .hresp             (ahb_d2h.hresp)
  );

  logic [1:0] hresp_marvin_out_pre;
  assign ahb_d2h.hresp = hresp_marvin_out_pre[0];

  VSISP_MARVIN_TOP_X u_isp
  (/*AUTOINST*/
    //MP Outputs
    .axi_m1_marvin_awvalid              (axi_o.awvalid),
    .axi_m1_marvin_awaddr               (axi_o.awaddr[31:3]),
    .axi_m1_marvin_awlen                (axi_o.awlen[3:0]),
    .axi_m1_marvin_awsize               (axi_o.awsize[2:0]),
    .axi_m1_marvin_awburst              (axi_o.awburst[1:0]),
    .axi_m1_marvin_awlock               (axi_o.awlock[1:0]),
    .axi_m1_marvin_awcache              (axi_o.awcache[3:0]),
    .axi_m1_marvin_awprot               (axi_o.awprot[2:0]),
    .axi_m1_marvin_awid                 (axi_o.awid[3:0]),
    .axi_m1_marvin_wvalid               (axi_o.wvalid),
    .axi_m1_marvin_wlast                (axi_o.wlast),
    .axi_m1_marvin_wdata                (axi_o.wdata[63:0]),
    .axi_m1_marvin_wstrb                (axi_o.wstrb[7:0]),
    .axi_m1_marvin_wid                  (axi_o.wid[3:0]),
    .axi_m1_marvin_bready               (axi_o.bready),
    // SP Outputs
    .axi_m2_marvin_awvalid              (axi_sp_o.awvalid),
    .axi_m2_marvin_awaddr               (axi_sp_o.awaddr[31:3]),
    .axi_m2_marvin_awlen                (axi_sp_o.awlen[3:0]),
    .axi_m2_marvin_awsize               (axi_sp_o.awsize[2:0]),
    .axi_m2_marvin_awburst              (axi_sp_o.awburst[1:0]),
    .axi_m2_marvin_awlock               (axi_sp_o.awlock[1:0]),
    .axi_m2_marvin_awcache              (axi_sp_o.awcache[3:0]),
    .axi_m2_marvin_awprot               (axi_sp_o.awprot[2:0]),
    .axi_m2_marvin_awid                 (axi_sp_o.awid[3:0]),
    .axi_m2_marvin_wvalid               (axi_sp_o.wvalid),
    .axi_m2_marvin_wlast                (axi_sp_o.wlast),
    .axi_m2_marvin_wdata                (axi_sp_o.wdata[63:0]),
    .axi_m2_marvin_wstrb                (axi_sp_o.wstrb[7:0]),
    .axi_m2_marvin_wid                  (axi_sp_o.wid[3:0]),
    .axi_m2_marvin_bready               (axi_sp_o.bready),
    .hrdata_s                           (ahb_d2h.hrdata),
    .hresp_s                            (hresp_marvin_out_pre), // Widen single bit to 2 bits for port compatibility vsisp_marvin
    .hready_s                           (ahb_d2h.hready),
    .mi_irq                             (intr_mi_o),
    .isp_irq                            (intr_isp_o),
    .out_y_r_frame_start                (out_y_r_frame_start_o),
    .out_y_r_frame_end                  (out_y_r_frame_end_o),
    .out_y_r_line_start                 (out_y_r_line_start_o),
    .out_y_r_line_end                   (out_y_r_line_end_o),
    .out_cb_g_frame_start               (out_cb_g_frame_start_o),
    .out_cb_g_frame_end                 (out_cb_g_frame_end_o),
    .out_cb_g_line_start                (out_cb_g_line_start_o),
    .out_cb_g_line_end                  (out_cb_g_line_end_o),
    .out_cr_b_frame_start               (out_cr_b_frame_start_o),
    .out_cr_b_frame_end                 (out_cr_b_frame_end_o),
    .out_cr_b_line_start                (out_cr_b_line_start_o),
    .out_cr_b_line_end                  (out_cr_b_line_end_o),
    .out_y_r_val_stream                 (out_y_r_val_stream_o),
    .out_y_r_data_stream                (out_y_r_data_stream_o),
    .out_cb_g_val_stream                (out_cb_g_val_stream_o),
    .out_cb_g_data_stream               (out_cb_g_data_stream_o),
    .out_cr_b_val_stream                (out_cr_b_val_stream_o),
    .out_cr_b_data_stream               (out_cr_b_data_stream_o),
    // Inputs
    .clk                                (clk_core_i),
    .reset_n                            (rst_ni),
    .sclk                               (cio_s_pclk_i),
    .s_hclk                             (clk_i),
    .m_hclk                             (clk_axi_i),
    .axi_m1_marvin_awready              (axi_i.awready),
    .axi_m1_marvin_wready               (axi_i.wready),
    .axi_m1_marvin_bvalid               (axi_i.bvalid),
    .axi_m1_marvin_bresp                (axi_i.bresp[1:0]),
    .axi_m1_marvin_bid                  (axi_i.bid[3:0]),
    //SP
    .axi_m2_marvin_awready              (axi_sp_i.awready),
    .axi_m2_marvin_wready               (axi_sp_i.wready),
    .axi_m2_marvin_bvalid               (axi_sp_i.bvalid),
    .axi_m2_marvin_bresp                (axi_sp_i.bresp[1:0]),
    .axi_m2_marvin_bid                  (axi_sp_i.bid[3:0]),
    .hsel_s                             (ahb_h2d.hsel),
    .haddr_s                            (ahb_h2d.haddr),
    .htrans_s                           (ahb_h2d.htrans),
    .hwrite_s                           (ahb_h2d.hwrite),
    .hwdata_s                           (ahb_h2d.hwdata),
    .s_data                             ({4'h0,cio_s_data_i}),
    .s_hsync                            (cio_s_hsync_i),
    .s_vsync                            (cio_s_vsync_i),
    .s_valid                            (cio_s_hsync_i),
    .disable_isp                        (disable_isp_i),
    .scan_mode                          (scanmode_i),
    .out_y_r_ack_stream                 (1'b1),
    .out_cb_g_ack_stream                (1'b1),
    .out_cr_b_ack_stream                (1'b1));


axi2sramcrs #() u_axi2sramcrs (
    .aclk                               (clk_i),
    .aresetn                            (rst_ni),
    .awid_s                             (axi_o.awid),
    .awaddr_s                           ({axi_o.awaddr[31:3],3'b0}),
    .awlen_s                            (axi_o.awlen[3:0]),  // 4 wide for axi3 used in axi2sramcrs
    .awsize_s                           (axi_o.awsize),
    .awburst_s                          (axi_o.awburst),
    .awlock_s                           (axi_o.awlock),
    .awcache_s                          (axi_o.awcache),
    .awprot_s                           (axi_o.awprot),
    .awvalid_s                          (axi_o.awvalid),
    .awready_s                          (axi_i.awready),
    .awuser_s                           (16'b0),
    .awregion_s                         (4'b0),
    .wdata_s                            (axi_o.wdata),
    .wstrb_s                            (axi_o.wstrb),
    .wlast_s                            (axi_o.wlast),
    .wvalid_s                           (axi_o.wvalid),
    .wready_s                           (axi_i.wready),
    .wid_s                              (axi_o.wid),
    .wuser_s                            (16'b0),
    .bid_s                              (axi_i.bid),
    .bresp_s                            (axi_i.bresp),
    .bvalid_s                           (axi_i.bvalid),
    .bready_s                           (axi_o.bready),
    .buser_s                            (),
    .awqos_s                            (4'b0),
    .sram_cvalid                        (isp_cvalid_o),
    .sram_cready                        (isp_cready_i),
    .sram_cwrite                        (isp_cwrite_o),
    .sram_caddr                         (isp_caddr_full),
    .sram_cid                           (),
    .sram_wdata                         (isp_wdata_o),
    .sram_wmask                         (isp_wmask_o)
);

axi2sramcrs #(
        .AWID_WIDTH($bits(axi_sp_o.awid)),
        .ARID_WIDTH($bits(axi_sp_o.awid)),
        .ADDR_WIDTH($bits(axi_sp_o.awaddr))
)u_axi2sramcrs_sp (
    .aclk                               (clk_i),
    .aresetn                            (rst_ni),
    .awid_s                             (axi_sp_o.awid),
    .awaddr_s                           ({axi_sp_o.awaddr[31:3],3'b0}),
    .awlen_s                            (axi_o.awlen[3:0]), // 4 wide for axi3 used in axi2sramcrs
    .awsize_s                           (axi_sp_o.awsize),
    .awburst_s                          (axi_sp_o.awburst),
    .awlock_s                           (axi_sp_o.awlock),
    .awcache_s                          (axi_sp_o.awcache),
    .awprot_s                           (axi_sp_o.awprot),
    .awvalid_s                          (axi_sp_o.awvalid),
    .awready_s                          (axi_sp_i.awready),
    .awuser_s                           (16'b0),
    .awregion_s                         (4'b0),
    .wdata_s                            (axi_sp_o.wdata),
    .wstrb_s                            (axi_sp_o.wstrb),
    .wlast_s                            (axi_sp_o.wlast),
    .wvalid_s                           (axi_sp_o.wvalid),
    .wready_s                           (axi_sp_i.wready),
    .wid_s                              (axi_sp_o.wid),
    .wuser_s                            (16'b0),
    .bid_s                              (axi_sp_i.bid),
    .bresp_s                            (axi_sp_i.bresp),
    .bvalid_s                           (axi_sp_i.bvalid),
    .bready_s                           (axi_sp_o.bready),
    .buser_s                            (),
    .awqos_s                            (4'b0),
    .sram_cvalid                        (isp_sp_cvalid_o),
    .sram_cready                        (isp_sp_cready_i),
    .sram_cwrite                        (isp_sp_cwrite_o),
    .sram_caddr                         (isp_sp_caddr_full),
    .sram_cid                           (),
    .sram_wdata                         (isp_sp_wdata_o),
    .sram_wmask                         (isp_sp_wmask_o)
);

endmodule
