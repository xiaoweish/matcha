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

/* verilator lint_off IMPORTSTAR */
import tl_package::*;
/* verilator lint_on IMPORTSTAR */

/**
 * Tile-Link Uncached Heavyweight adapter for SRAM and ROM devices
 */
module tluh_mem_bridge #(
    parameter MemLatency    = 1,
    parameter MaxBurstSize  = 12,

    localparam int DataWidth = top_pkg::TL_DW,
    localparam int IDWidth   = top_pkg::TL_AIW,
    localparam int BusAddrWidth = top_pkg::TL_AW,
    localparam int MemAddrWidth = BusAddrWidth - $clog2(DataWidth / 8)
) (
    input logic clk,
    input logic arst,

    // TileLink Uncached port
    tlu_interface tlu_port,

    // Memory port
    output logic [MemAddrWidth-1 : 0] mem_address,
    output logic                      mem_we,
    output logic [   DataWidth-1 : 0] mem_wdata,
    output logic [ DataWidth/8-1 : 0] mem_ble,
    output logic                      mem_re,
    input  logic [   DataWidth-1 : 0] mem_rdata
);

  typedef struct packed {
    logic [MemAddrWidth-1:0] addr;
    logic                    read;
    logic                    write;
    logic                    hint;
    logic                    rmw;
    combined_atomic_param_t  rmwtype;
    logic                    last;
    logic                    corrupt;
    logic                    denied;
    logic [IDWidth-1:0]      source;
    logic [3:0]              size;
    logic [DataWidth/8-1:0]  mask;
    logic [DataWidth-1:0]    datain;
  } outstanding_access_t;

  localparam MaskWidth = DataWidth / 8;
  typedef logic [IDWidth-1:0] id_t1;
  typedef logic [BusAddrWidth-1:0] address_t1;
  typedef logic [DataWidth-1:0] data_t1;
  typedef logic [MaskWidth-1:0] mask_t1;

  typedef struct packed {
    a_opcode_e opcode;
    param_t    param;
    size_t     size;
    id_t1       source;
    address_t1  address;
  }  r_inputac_t;
  typedef struct packed {
    mask_t1 mask;
    data_t1 data;
    logic  corrupt;
  } r_inputad_t;
  typedef struct packed {
    d_opcode_e opcode;
    /* param_t    param; */  // Unused in TL-UH
    size_t     size;
    id_t1       source;
    /* id_t       sink; */  // Unused in TL-UH
    logic      denied;
  } n_outputdc_t;
  typedef struct packed {
    data_t1 data;
    logic  corrupt;
  } n_outputdd_t;

  r_inputad_t r_inputad;
  r_inputac_t r_inputac;
  n_outputdc_t n_outputdc;
  n_outputdd_t n_outputdd;

  logic                                     r_inputav;
  logic                                     c_inputar;
  //type (tlu_port.ac)                        r_inputac;
  /* verilator lint_off UNUSED */
  //type (tlu_port.ad)                        r_inputad;
  /* verilator lint_on UNUSED */

  logic                [MemAddrWidth-1 : 0] c_beataddress;
  outstanding_access_t                      r_accesses_in_flight [MemLatency+1];
  outstanding_access_t                      r_accesses_finishing;
  outstanding_access_t                      n_accesses;

  logic                                     c_rmw_stall;
  logic                                     c_beatready;
  logic                [   DataWidth-1 : 0] r_rdata;
  logic                [   DataWidth-1 : 0] c_aludata;

  logic                                     c_outputdv;
  logic                                     r_outputdr;
  //type (tlu_port.dc)                        n_outputdc;
  //type (tlu_port.dd)                        n_outputdd;

  // Input registration queue
  fifo_ar #(
      .Width(tlu_port.ac_size + tlu_port.ad_size),
      .Depth(2),
      .FeedThrough(0)
  ) input_fifo (
      .clk(clk),
      .arst(arst),
      .dv(tlu_port.av),
      .dr(tlu_port.ar),
      .d({tlu_port.ac, tlu_port.ad}),
      .qv(r_inputav),
      .qr(c_inputar),
      .q({r_inputac, r_inputad}),
      /* verilator lint_off PINCONNECTEMPTY */
      .f()
      /* verilator lint_on PINCONNECTEMPTY */
  );

  assign n_accesses.addr    = c_beataddress;
  assign n_accesses.datain  = r_inputad.data;
  assign n_accesses.mask    = r_inputad.mask;
  assign n_accesses.source  = r_inputac.source;
  assign n_accesses.size    = r_inputac.size;
  assign n_accesses.corrupt = 0;
  assign n_accesses.denied  = r_inputac.size > MaxBurstSize;
  assign n_accesses.rmwtype = {r_inputac.opcode[0], r_inputac.param};

  tluh_mem_bridge_decoder #(
      .BusAddressWidth(BusAddrWidth),
      .DataWidth(DataWidth),
      .SizeWidth(4)
  ) addr_gen (
      .clk(clk),
      .arst(arst),
      .r_in_opcode(r_inputac.opcode),
      .r_in_address(r_inputac.address),
      .r_in_size(r_inputac.size),
      .n_in_valid(r_inputav),
      .n_in_ready(c_inputar),
      .n_out_address(c_beataddress),
      .n_out_read(n_accesses.read),
      .n_out_write(n_accesses.write),
      .n_out_rmw(n_accesses.rmw),
      .n_out_hint(n_accesses.hint),
      .n_out_last(n_accesses.last),
      .n_out_ready(c_beatready)
  );

  shiftreg_ar_ce #(
      .Width($size(outstanding_access_t)),
      .Depth(MemLatency + 1)
  ) access_sr (
      .clk(clk),
      .arst(arst),
      .clken(r_outputdr),
      .d(n_accesses),
      .r(r_accesses_in_flight),
      .q(r_accesses_finishing)
  );

  always_comb begin
    c_rmw_stall = r_accesses_finishing.rmw;
    for (int i = 0; i < MemLatency; i++) begin
      if (r_accesses_in_flight[i].rmw && (c_beataddress == r_accesses_in_flight[i].addr)) begin
        c_rmw_stall = 1;
      end
    end
  end
  assign c_beatready = !c_rmw_stall && r_outputdr;

  fixed_latency_stall_adapter #(
      .Width  (DataWidth),
      .Latency(MemLatency)
  ) stall_adapter (
      .clk(clk),
      .arst(arst),
      .s(!r_outputdr),
      .d(mem_rdata),
      .q(r_rdata)
  );

  assign mem_address = r_accesses_finishing.rmw ? r_accesses_finishing.addr : c_beataddress;
  assign mem_wdata   = r_accesses_finishing.rmw ? c_aludata : r_inputad.data;
  assign mem_ble     = r_accesses_finishing.rmw ? r_accesses_finishing.mask : r_inputad.mask;
  assign mem_we      = r_accesses_finishing.rmw ? 1'd1 : n_accesses.write;
  assign mem_re      = r_accesses_finishing.rmw ? 1'd0 : n_accesses.read || n_accesses.rmw;

  tluh_mem_bridge_alu #(
      .Width(DataWidth)
  ) rmw_alu (
      .a(r_rdata),
      .b(r_accesses_finishing.datain),
      .mode(r_accesses_finishing.rmwtype),
      .size(r_accesses_finishing.size),
      .out(c_aludata)
  );

  assign c_outputdv         = r_accesses_finishing.read ||
                              (r_accesses_finishing.write && r_accesses_finishing.last) ||
                              r_accesses_finishing.rmw ||
                              r_accesses_finishing.hint;
  assign n_outputdc.source = r_accesses_finishing.source;
  assign n_outputdc.size = r_accesses_finishing.size;
  assign n_outputdc.opcode  = (r_accesses_finishing.write)? d_opcode_e'(DAccessAck) :
                              (r_accesses_finishing.read ||
                               r_accesses_finishing.rmw)? d_opcode_e'(DAccessAckData) :
                              (r_accesses_finishing.hint)? d_opcode_e'(DHintAck) :
                              d_opcode_e'(0);
  assign n_outputdc.denied = r_accesses_finishing.denied;
  assign n_outputdd.corrupt = r_accesses_finishing.corrupt;

  for (genvar b = 0; b < DataWidth / 8; b++) begin
    assign n_outputdd.data[b*8+:8] = {8{r_accesses_finishing.mask[b] &&
                                        !r_accesses_finishing.denied &&
                                        !r_accesses_finishing.corrupt &&
                                        (r_accesses_finishing.read ||
                                         r_accesses_finishing.rmw)}} & r_rdata[b*8+:8];
  end

  // Output queue
  fifo_ar #(
      .Width(tlu_port.dc_size + tlu_port.dd_size),
      .Depth(2),
      .FeedThrough(0),
      .ClearInvalid(1)
  ) output_fifo_opcode (
      .clk(clk),
      .arst(arst),
      .dv(c_outputdv),
      .dr(r_outputdr),
      .d({n_outputdc, n_outputdd}),
      .qv(tlu_port.dv),
      .qr(tlu_port.dr),
      .q({tlu_port.dc, tlu_port.dd}),
      /* verilator lint_off PINCONNECTEMPTY */
      .f()
      /* verilator lint_on PINCONNECTEMPTY */
  );

endmodule
