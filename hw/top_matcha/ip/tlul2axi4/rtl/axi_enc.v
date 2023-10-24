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

module axi_enc #(
  parameter  AxiDataWidth  = 32,
  parameter  TlulDataWidth = 32,
  parameter  IdWidth       = 8
) (
   clk,
   rstn,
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
   rvalid,
   //internal signals
   size,
   req_id,
   strb_internal,
   rvalid_internal,
   wvalid_internal,
   ren,
   wen,
   resp_ready,
   addr,
   wdata_internal,
   rdata_internal,
   busy,
   resp_valid,
   resp_id,
   resp
);

localparam AxiDBWidth    = AxiDataWidth>>3;
localparam TlulDBWidth   = TlulDataWidth>>3;
localparam TlulSizeWidth = $clog2($clog2(TlulDBWidth))+1;
localparam AxiSizeWidth  = $clog2($clog2(AxiDBWidth))+1;
localparam AxiStrbWidth  = AxiDataWidth>>3;
localparam TlulStrbWidth = TlulDataWidth>>3;

input                        clk;
input                        rstn;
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
//internal signals
input  [TlulSizeWidth-1:0]   size;
input  [IdWidth-1:0]         req_id;
input  [TlulStrbWidth-1:0]   strb_internal;
input                        rvalid_internal;
input                        wvalid_internal;
input                        ren;
input                        wen;
input                        resp_ready;
input  [31:0]                addr;
input  [TlulDataWidth-1:0]   wdata_internal;
output [TlulDataWidth-1:0]   rdata_internal;
output                       busy;
output                       resp_valid;
output [IdWidth-1:0]         resp_id;
output [1:0]                 resp;

reg                          wvalid_internal_d;
reg                          awvalid_d;
reg                          wvalid_d;
wire                         wvalid_internal_fall;
wire                         wvalid_internal_rise;
//Req Handler
assign arvalid = rvalid_internal;
assign busy    = ren ? ~arready : 
                 wen ? ( awvalid&(~awready) | wvalid&(~wready) )  : 1'b0;//during write operation, busy is low when data/cmd channels are all accepted

assign wvalid_internal_rise  = wvalid_internal & ~wvalid_internal_d;
assign wvalid_internal_fall  = ~wvalid_internal & wvalid_internal_d;

assign awvalid = wvalid_internal_rise    ? 1 : 
                    wvalid_internal_fall ? 0 : awvalid_d; //wvalid_internal_fall to deassert VALID when timeout
assign wvalid  = wvalid_internal_rise    ? 1 :
                    wvalid_internal_fall ? 0 : wvalid_d;

always @(posedge clk or negedge rstn) begin
  if (!rstn) begin
    awvalid_d      <= 1'b0;
  end
  else if (wvalid_internal_rise & ~awready)
    awvalid_d      <= 1'b1;
  else if (wvalid_internal_fall | awready) //ready to deassert valid
    awvalid_d      <= 1'b0;
end

always @(posedge clk or negedge rstn) begin
  if (!rstn) begin
    wvalid_d      <= 1'b0;
  end
  else if (wvalid_internal_rise & ~wready)
    wvalid_d      <= 1'b1;
  else if (wvalid_internal_fall | wready)
    wvalid_d      <= 1'b0;
end


always @(posedge clk or negedge rstn) begin
  if (!rstn) begin
    wvalid_internal_d   <= 1'b0;
  end
  else if(wen) begin
    wvalid_internal_d   <= wvalid_internal;
  end
end

//directly 
assign resp_id    = (ren & rvalid) ? rid : 
                    (wen & bvalid) ? bid : {IdWidth{1'b0}};
assign resp_valid = (ren & rvalid) ? rvalid : 
                    (wen & bvalid) ? bvalid : 1'b0;
assign resp       = (ren & rvalid) ? rresp :
                    (wen & bvalid) ? bresp : 2'h0;
assign rready  = resp_ready;
assign bready  = resp_ready;
assign awid    = req_id;
assign awaddr  = addr;
assign awlen   = 8'h0;
assign awsize  = size;
assign awburst = 2'b01;
assign wlast   = wvalid;
assign arid    = req_id;
assign araddr  = addr;
assign arlen   = 8'h0;
assign arsize  = size;
assign arburst = 2'b01;


//BusWidth Mux
assign wstrb = (AxiDataWidth==32) ? strb_internal:
                      addr[2]  ? {strb_internal,4'h0} : {4'h0,strb_internal};
assign wdata = (AxiDataWidth==32) ? wdata_internal:
                      addr[2]  ? {wdata_internal,32'h0} : {32'h0,wdata_internal};
assign rdata_internal = (ren & rvalid) ? ((AxiDataWidth==32) ? rdata:
                      addr[2]  ? rdata[63:32] : rdata[31:0]): 32'h0;


endmodule
