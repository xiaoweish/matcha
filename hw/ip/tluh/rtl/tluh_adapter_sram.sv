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
// Wrapper for TLUH SRAM Memory Controller that translates tluh req/rsp
// into a controller compatible format.

module tluh_adapter_sram
  import tlul_pkg::*;
  import tl_package::*;
  import smc_pkg::*;
#(
  parameter int unsigned MemLatency = 1,
  parameter int unsigned MaxBurstSize = 1
) (

  input                               clk_i,
  input                               rst_ni,

  // TL-UH Interface
  input  tl_h2d_t                     tl_i,
  output tl_d2h_t                     tl_o,

  // Memory Interface
  output logic                        req_o,
  input logic                         gnt_i,

  output  logic [top_pkg::TL_AW-1:0]  addr_o,
  output  logic                       we_o,
  output  logic [top_pkg::TL_DW-1:0]  wdata_o,

  output  logic [top_pkg::TL_DW-1:0]  wmask_o,

  input logic                         rvalid_i,
  input logic [top_pkg::TL_DW-1:0]    rdata_i,
  input logic                         err_i

);

  logic [top_pkg::TL_DBW-1:0] mem_ble_int;
  logic                       mem_re_int;
  tl_d2h_t                    tl_out;

  tlu_interface #(
      .TLAddressWidth(top_pkg::TL_AW),
      .TLDataWidth   (top_pkg::TL_DW),
      .TLIDWidth     (top_pkg::TL_AIW)
  ) tluh_if();


  always_comb begin
    for (int unsigned i=0; i < top_pkg::TL_DBW; i++) begin
      wmask_o[8*i+:8] = {8{mem_ble_int[i]}};
    end
  end


  // XBAR -> SRAM Controller
  assign tluh_if.ac.opcode  = a_opcode_e'(tl_i.a_opcode);
  assign tluh_if.ac.param   = tl_i.a_param;
  assign tluh_if.ac.size    = tl_i.a_size;
  assign tluh_if.ac.source  = tl_i.a_source;
  assign tluh_if.ac.address = tl_i.a_address;

  assign tluh_if.ad.mask    = tl_i.a_mask;
  assign tluh_if.ad.data    = tl_i.a_data;
  assign tluh_if.ad.corrupt = 1'b0;

  assign tluh_if.av         = tl_i.a_valid;
  assign tluh_if.dr         = tl_i.d_ready;


  // SRAM Controller -> XBAR
  assign tl_out.d_opcode    = tlul_pkg::tl_d_op_e'(tluh_if.dc.opcode);
  assign tl_out.d_size      = tluh_if.dc.size;
  assign tl_out.d_source    = tluh_if.dc.source;

  assign tl_out.d_data      = tluh_if.dd.data;
  assign tl_out.d_error     = tluh_if.dd.corrupt || err_i;

  assign tl_out.d_valid     = tluh_if.dv;
  assign tl_out.a_ready     = tluh_if.ar;


  assign req_o              = mem_re_int || we_o;

  tlul_rsp_intg_gen #(
  ) u_rsp_gen (
    .tl_i(tl_out),
    .tl_o
  );

  localparam int DataWidth = top_pkg::TL_DW;
  localparam int BusAddrWidth = top_pkg::TL_AW;
  localparam int MemAddrWidth = BusAddrWidth - $clog2(DataWidth / 8);

  logic [MemAddrWidth-1 : 0] addr_o_pre;
  assign addr_o = (top_pkg::TL_AW)'(addr_o_pre);

  tluh_mem_bridge #(
  ) mem_bridge (
      .clk  (clk_i),
      .arst (~rst_ni),

      .tlu_port  (tluh_if.target),

      .mem_address(addr_o_pre),
      .mem_we(we_o),
      .mem_wdata(wdata_o),
      .mem_ble(mem_ble_int),
      .mem_re(mem_re_int),

      .mem_rdata(rdata_i)
);

  // Tie off unused signals
  logic unused_rvalid;
  logic unused_gnt;
  tl_a_user_t unused_a_user;
  tl_d_user_t unused_d_user;

  assign unused_rvalid = rvalid_i;
  assign unused_gnt    = gnt_i;  // SRAM controller has a fixed latency stall
  assign unused_a_user = tl_i.a_user;
  assign unused_d_user = tl_o.d_user;

endmodule
