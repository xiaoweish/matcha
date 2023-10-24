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

module tlul2axi #(
  parameter  TlulDataWidth    = 32,
  parameter  AxiDataWidth     = 32,
  parameter  IdWidth          = 8,
  parameter  TimeoutLimit     = 16'hffff 
) (
    clk,
    rstn,
  //TL-UL interface
    a_opcode,
    a_size,
    a_source,
    a_address,
    a_mask,
    a_data,
    a_valid,
    a_ready,

    d_ready,
    d_error,
    d_source,
    d_opcode,
    d_size,
    d_valid,
    d_data,

  //AXI signals
    awready,
    awvalid,
    awid,
    awaddr,
    awlen,
    awsize,
    awburst,
    wready,
    wvalid,
    wdata,
    wstrb,
    wlast,
    bready,
    bvalid,
    bid,
    bresp,
    arready,
    arvalid,
    arid,
    araddr,
    arlen,
    arsize,
    arburst,
    rid,
    rdata,
    rresp,
    rlast,
    rready,
    rvalid 
);

localparam TlulStrbWidth    = TlulDataWidth>>3;
localparam AxiStrbWidth     = AxiDataWidth>>3;
localparam TlulDBWidth      = TlulDataWidth>>3;
localparam AxiDBWidth       = AxiDataWidth>>3;
localparam TlulSizeWidth    = $clog2($clog2(TlulDBWidth))+1;
localparam AxiSizeWidth     = $clog2($clog2(AxiDBWidth))+1;
localparam CounterWidth     = $bits(TimeoutLimit);

input                       clk;
input                       rstn;
//TL-UL interface
input  [2:0]                a_opcode;
input  [TlulSizeWidth-1:0]  a_size;
input  [IdWidth-1:0]        a_source;
input  [31:0]               a_address;
input  [TlulStrbWidth-1:0]  a_mask;
input  [TlulDataWidth-1:0]  a_data;
input                       a_valid;
output                      a_ready;

input                       d_ready;
output                      d_error;
output [IdWidth-1:0]        d_source;
output [2:0]                d_opcode;
output [TlulSizeWidth-1:0]  d_size;
output                      d_valid;
output [TlulDataWidth-1:0]  d_data;

//AXI signals
input                        awready;
output                       awvalid;
output [IdWidth-1:0]         awid;
output [31:0]                awaddr;
output [7:0]                 awlen;
output [AxiSizeWidth-1:0]    awsize;
output [1:0]                 awburst;
input                        wready;
output                       wvalid;
output [AxiDataWidth-1:0]    wdata;
output [AxiStrbWidth-1:0]    wstrb;
output                       wlast;
output                       bready;
input                        bvalid;
input  [IdWidth-1:0]         bid;
input  [1:0]                 bresp;
input                        arready;
output                       arvalid;
output [IdWidth-1:0]         arid;
output [31:0]                araddr;
output [7:0]                 arlen;
output [AxiSizeWidth-1:0]    arsize;
output [1:0]                 arburst;
input  [IdWidth-1:0]         rid;
input  [AxiDataWidth-1:0]    rdata;
input  [1:0]                 rresp;
input                        rlast;
output                       rready;
input                        rvalid;

/*AUTOWIRE*/
// Beginning of automatic wires (for undeclared instantiated-module outputs)
wire [31:0]             addr;                   // From u_tlul_dec of tlul_dec.v
wire                    busy;                   // From u_axi_enc of axi_enc.v
wire [TlulDataWidth-1:0] rdata_internal;        // From u_axi_enc of axi_enc.v
wire                    ren;                    // From u_tlul_dec of tlul_dec.v
wire [IdWidth-1:0]      req_id;                 // From u_tlul_dec of tlul_dec.v
wire [1:0]              resp;                   // From u_axi_enc of axi_enc.v
wire [IdWidth-1:0]      resp_id;                // From u_axi_enc of axi_enc.v
wire                    resp_ready;             // From u_tlul_dec of tlul_dec.v
wire                    resp_valid;             // From u_axi_enc of axi_enc.v
wire                    rvalid_internal;        // From u_tlul_dec of tlul_dec.v
wire [TlulSizeWidth-1:0] size;                  // From u_tlul_dec of tlul_dec.v
wire [TlulStrbWidth-1:0] strb_internal;         // From u_tlul_dec of tlul_dec.v
wire [TlulDataWidth-1:0] wdata_internal;        // From u_tlul_dec of tlul_dec.v
wire                    wen;                    // From u_tlul_dec of tlul_dec.v
wire                    wvalid_internal;        // From u_tlul_dec of tlul_dec.v
// End of automatics
tlul_dec #(   
           .TlulDataWidth  (TlulDataWidth),
           .IdWidth        (IdWidth),
           .TimeoutLimit   (TimeoutLimit)
          ) u_tlul_dec (/*AUTOINST*/
                        // Outputs
                        .a_ready        (a_ready),
                        .d_error        (d_error),
                        .d_source       (d_source[IdWidth-1:0]),
                        .d_opcode       (d_opcode[2:0]),
                        .d_size         (d_size[TlulSizeWidth-1:0]),
                        .d_valid        (d_valid),
                        .d_data         (d_data[TlulDataWidth-1:0]),
                        .size           (size[TlulSizeWidth-1:0]),
                        .req_id         (req_id[IdWidth-1:0]),
                        .strb_internal  (strb_internal[TlulStrbWidth-1:0]),
                        .rvalid_internal(rvalid_internal),
                        .wvalid_internal(wvalid_internal),
                        .ren            (ren),
                        .wen            (wen),
                        .resp_ready     (resp_ready),
                        .addr           (addr[31:0]),
                        .wdata_internal (wdata_internal[TlulDataWidth-1:0]),
                        // Inputs
                        .clk            (clk),
                        .rstn           (rstn),
                        .a_opcode       (a_opcode[2:0]),
                        .a_size         (a_size[TlulSizeWidth-1:0]),
                        .a_source       (a_source[IdWidth-1:0]),
                        .a_address      (a_address[31:0]),
                        .a_mask         (a_mask[TlulStrbWidth-1:0]),
                        .a_data         (a_data[TlulDataWidth-1:0]),
                        .a_valid        (a_valid),
                        .d_ready        (d_ready),
                        .rdata_internal (rdata_internal[TlulDataWidth-1:0]),
                        .busy           (busy),
                        .resp_valid     (resp_valid),
                        .resp_id        (resp_id[IdWidth-1:0]),
                        .resp           (resp[1:0]));

axi_enc  #(   
           .AxiDataWidth  (AxiDataWidth),
           .TlulDataWidth (TlulDataWidth),
           .IdWidth       (IdWidth)
          ) u_axi_enc  (/*AUTOINST*/
                        // Outputs
                        .awvalid        (awvalid),
                        .awid           (awid[IdWidth-1:0]),
                        .awaddr         (awaddr[31:0]),
                        .awlen          (awlen[7:0]),
                        .awsize         (awsize[AxiSizeWidth-1:0]),
                        .awburst        (awburst[1:0]),
                        .wvalid         (wvalid),
                        .wdata          (wdata[AxiDataWidth-1:0]),
                        .wstrb          (wstrb[AxiStrbWidth-1:0]),
                        .wlast          (wlast),
                        .bready         (bready),
                        .arvalid        (arvalid),
                        .arid           (arid[IdWidth-1:0]),
                        .araddr         (araddr[31:0]),
                        .arlen          (arlen[7:0]),
                        .arsize         (arsize[AxiSizeWidth-1:0]),
                        .arburst        (arburst[1:0]),
                        .rready         (rready),
                        .rdata_internal (rdata_internal[TlulDataWidth-1:0]),
                        .busy           (busy),
                        .resp_valid     (resp_valid),
                        .resp_id        (resp_id[IdWidth-1:0]),
                        .resp           (resp[1:0]),
                        // Inputs
                        .clk            (clk),
                        .rstn           (rstn),
                        .awready        (awready),
                        .wready         (wready),
                        .bvalid         (bvalid),
                        .bid            (bid[IdWidth-1:0]),
                        .bresp          (bresp[1:0]),
                        .arready        (arready),
                        .rid            (rid[IdWidth-1:0]),
                        .rdata          (rdata[AxiDataWidth-1:0]),
                        .rresp          (rresp[1:0]),
                        .rlast          (rlast),
                        .rvalid         (rvalid),
                        .size           (size[TlulSizeWidth-1:0]),
                        .req_id         (req_id[IdWidth-1:0]),
                        .strb_internal  (strb_internal[TlulStrbWidth-1:0]),
                        .rvalid_internal(rvalid_internal),
                        .wvalid_internal(wvalid_internal),
                        .ren            (ren),
                        .wen            (wen),
                        .resp_ready     (resp_ready),
                        .addr           (addr[31:0]),
                        .wdata_internal (wdata_internal[TlulDataWidth-1:0]));

endmodule
