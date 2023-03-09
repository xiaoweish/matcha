// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0
//----------------------------------------------
// Description: SRAM Crossbar
// Files: xbar_sram.v
//   --4 way
//   --Address Width =22
//   --Data Width    =256
//   --ID Width      = 8
//   --Maintain selection if no activitiy

`define STOP_COND 0
`define PRINTF_COND 0

module xbar_sram(
  input          clock,
  input          reset,
  input          io_in_0_cvalid,
  output         io_in_0_cready,
  input          io_in_0_cwrite,
  input  [21:0]  io_in_0_caddr,
  input  [7:0]   io_in_0_cid,
  input  [255:0] io_in_0_wdata,
  input  [31:0]  io_in_0_wmask,
  output         io_in_0_rvalid,
  output [7:0]   io_in_0_rid,
  output [255:0] io_in_0_rdata,
  input          io_in_1_cvalid,
  output         io_in_1_cready,
  input          io_in_1_cwrite,
  input  [21:0]  io_in_1_caddr,
  input  [7:0]   io_in_1_cid,
  input  [255:0] io_in_1_wdata,
  input  [31:0]  io_in_1_wmask,
  output         io_in_1_rvalid,
  output [7:0]   io_in_1_rid,
  output [255:0] io_in_1_rdata,
  input          io_in_2_cvalid,
  output         io_in_2_cready,
  input          io_in_2_cwrite,
  input  [21:0]  io_in_2_caddr,
  input  [7:0]   io_in_2_cid,
  input  [255:0] io_in_2_wdata,
  input  [31:0]  io_in_2_wmask,
  output         io_in_2_rvalid,
  output [7:0]   io_in_2_rid,
  output [255:0] io_in_2_rdata,
  input          io_in_3_cvalid,
  output         io_in_3_cready,
  input          io_in_3_cwrite,
  input  [21:0]  io_in_3_caddr,
  input  [7:0]   io_in_3_cid,
  input  [255:0] io_in_3_wdata,
  input  [31:0]  io_in_3_wmask,
  output         io_in_3_rvalid,
  output [7:0]   io_in_3_rid,
  output [255:0] io_in_3_rdata,
  output         io_out_valid,
  output         io_out_write,
  output [21:0]  io_out_addr,
  output [255:0] io_out_wdata,
  output [31:0]  io_out_wmask,
  input  [255:0] io_out_rdata
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [255:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_8;
  reg [31:0] _RAND_9;
  reg [31:0] _RAND_10;
  reg [31:0] _RAND_11;
  reg [31:0] _RAND_12;
  reg [31:0] _RAND_13;
  reg [255:0] _RAND_14;
`endif // RANDOMIZE_REG_INIT
  reg [3:0] csel0; // @[Crossbar.scala 60:22]
  wire [1:0] _T_4 = csel0[0] + csel0[1]; // @[Bitwise.scala 48:55]
  wire [1:0] _T_6 = csel0[2] + csel0[3]; // @[Bitwise.scala 48:55]
  wire [2:0] _T_8 = _T_4 + _T_6; // @[Bitwise.scala 48:55]
  wire  _T_12 = ~reset; // @[Crossbar.scala 61:9]
  wire [3:0] _T_14 = {io_in_3_cvalid,io_in_2_cvalid,io_in_1_cvalid,io_in_0_cvalid}; // @[Crossbar.scala 87:16]
  wire  _csel0_T = io_in_0_cvalid | io_in_1_cvalid; // @[Crossbar.scala 73:16]
  wire  _csel0_T_2 = io_in_1_cvalid & ~io_in_0_cvalid; // @[Crossbar.scala 74:29]
  wire  _csel0_T_5 = io_in_0_cvalid | io_in_1_cvalid | io_in_2_cvalid; // @[Crossbar.scala 73:16]
  wire  _csel0_T_7 = io_in_2_cvalid & ~_csel0_T; // @[Crossbar.scala 74:29]
  wire  _csel0_T_12 = io_in_3_cvalid & ~_csel0_T_5; // @[Crossbar.scala 74:29]
  wire [3:0] _csel0_T_14 = {_csel0_T_12,_csel0_T_7,_csel0_T_2,io_in_0_cvalid}; // @[Cat.scala 31:58]
  wire  cen0 = io_in_0_cvalid & csel0[0] | io_in_1_cvalid & csel0[1] | io_in_2_cvalid & csel0[2] | io_in_3_cvalid &
    csel0[3]; // @[Crossbar.scala 101:16]
  reg  cvalid1; // @[Crossbar.scala 112:24]
  reg  cwrite1; // @[Crossbar.scala 113:24]
  reg [16:0] cindex1; // @[Crossbar.scala 114:20]
  reg [9:0] cid1; // @[Crossbar.scala 115:20]
  reg [255:0] wdata1; // @[Crossbar.scala 116:20]
  reg [31:0] wmask1; // @[Crossbar.scala 117:20]
  wire [16:0] _T_21 = csel0[0] ? io_in_0_caddr[21:5] : 17'h0; // @[Crossbar.scala 127:22]
  wire [8:0] _T_24 = {1'h0,io_in_0_cid}; // @[Cat.scala 31:58]
  wire [8:0] _T_25 = csel0[0] ? _T_24 : 9'h0; // @[Crossbar.scala 128:22]
  wire [9:0] _T_26 = {{1'd0}, _T_25}; // @[Crossbar.scala 128:17]
  wire [255:0] _T_28 = csel0[0] ? io_in_0_wdata : 256'h0; // @[Crossbar.scala 129:22]
  wire [31:0] _T_31 = csel0[0] ? io_in_0_wmask : 32'h0; // @[Crossbar.scala 130:22]
  wire [16:0] _T_38 = csel0[1] ? io_in_1_caddr[21:5] : 17'h0; // @[Crossbar.scala 127:22]
  wire [16:0] _T_39 = _T_21 | _T_38; // @[Crossbar.scala 127:17]
  wire [8:0] _T_41 = {1'h1,io_in_1_cid}; // @[Cat.scala 31:58]
  wire [8:0] _T_42 = csel0[1] ? _T_41 : 9'h0; // @[Crossbar.scala 128:22]
  wire [9:0] _GEN_10 = {{1'd0}, _T_42}; // @[Crossbar.scala 128:17]
  wire [9:0] _T_43 = _T_26 | _GEN_10; // @[Crossbar.scala 128:17]
  wire [255:0] _T_45 = csel0[1] ? io_in_1_wdata : 256'h0; // @[Crossbar.scala 129:22]
  wire [255:0] _T_46 = _T_28 | _T_45; // @[Crossbar.scala 129:17]
  wire [31:0] _T_48 = csel0[1] ? io_in_1_wmask : 32'h0; // @[Crossbar.scala 130:22]
  wire [31:0] _T_49 = _T_31 | _T_48; // @[Crossbar.scala 130:17]
  wire [16:0] _T_55 = csel0[2] ? io_in_2_caddr[21:5] : 17'h0; // @[Crossbar.scala 127:22]
  wire [16:0] _T_56 = _T_39 | _T_55; // @[Crossbar.scala 127:17]
  wire [9:0] _T_58 = {2'h2,io_in_2_cid}; // @[Cat.scala 31:58]
  wire [9:0] _T_59 = csel0[2] ? _T_58 : 10'h0; // @[Crossbar.scala 128:22]
  wire [9:0] _T_60 = _T_43 | _T_59; // @[Crossbar.scala 128:17]
  wire [255:0] _T_62 = csel0[2] ? io_in_2_wdata : 256'h0; // @[Crossbar.scala 129:22]
  wire [255:0] _T_63 = _T_46 | _T_62; // @[Crossbar.scala 129:17]
  wire [31:0] _T_65 = csel0[2] ? io_in_2_wmask : 32'h0; // @[Crossbar.scala 130:22]
  wire [31:0] _T_66 = _T_49 | _T_65; // @[Crossbar.scala 130:17]
  wire  cwriteNxt = csel0[0] & io_in_0_cwrite | csel0[1] & io_in_1_cwrite | csel0[2] & io_in_2_cwrite | csel0[3] &
    io_in_3_cwrite; // @[Crossbar.scala 126:16]
  wire [16:0] _T_71 = csel0[3] ? io_in_3_caddr[21:5] : 17'h0; // @[Crossbar.scala 127:22]
  wire [16:0] cindexNxt = _T_56 | _T_71; // @[Crossbar.scala 127:17]
  wire [9:0] _T_73 = {2'h3,io_in_3_cid}; // @[Cat.scala 31:58]
  wire [9:0] _T_74 = csel0[3] ? _T_73 : 10'h0; // @[Crossbar.scala 128:22]
  wire [9:0] cidNxt = _T_60 | _T_74; // @[Crossbar.scala 128:17]
  wire [255:0] _T_76 = csel0[3] ? io_in_3_wdata : 256'h0; // @[Crossbar.scala 129:22]
  wire [255:0] wdataNxt = _T_63 | _T_76; // @[Crossbar.scala 129:17]
  wire [31:0] _T_78 = csel0[3] ? io_in_3_wmask : 32'h0; // @[Crossbar.scala 130:22]
  wire [31:0] wmaskNxt = _T_66 | _T_78; // @[Crossbar.scala 130:17]
  reg  rvalid2; // @[Crossbar.scala 160:24]
  reg [9:0] rid2; // @[Crossbar.scala 161:20]
  reg  rvalid3_0; // @[Crossbar.scala 168:24]
  reg  rvalid3_1; // @[Crossbar.scala 168:24]
  reg  rvalid3_2; // @[Crossbar.scala 168:24]
  reg  rvalid3_3; // @[Crossbar.scala 168:24]
  reg [7:0] rid3; // @[Crossbar.scala 169:20]
  reg [255:0] rdata3; // @[Crossbar.scala 170:20]
  assign io_in_0_cready = csel0[0]; // @[Crossbar.scala 92:29]
  assign io_in_0_rvalid = rvalid3_0; // @[Crossbar.scala 186:21]
  assign io_in_0_rid = rvalid3_0 ? rid3 : 8'h0; // @[Crossbar.scala 188:27]
  assign io_in_0_rdata = rvalid3_0 ? rdata3 : 256'h0; // @[Crossbar.scala 187:27]
  assign io_in_1_cready = csel0[1]; // @[Crossbar.scala 92:29]
  assign io_in_1_rvalid = rvalid3_1; // @[Crossbar.scala 186:21]
  assign io_in_1_rid = rvalid3_1 ? rid3 : 8'h0; // @[Crossbar.scala 188:27]
  assign io_in_1_rdata = rvalid3_1 ? rdata3 : 256'h0; // @[Crossbar.scala 187:27]
  assign io_in_2_cready = csel0[2]; // @[Crossbar.scala 92:29]
  assign io_in_2_rvalid = rvalid3_2; // @[Crossbar.scala 186:21]
  assign io_in_2_rid = rvalid3_2 ? rid3 : 8'h0; // @[Crossbar.scala 188:27]
  assign io_in_2_rdata = rvalid3_2 ? rdata3 : 256'h0; // @[Crossbar.scala 187:27]
  assign io_in_3_cready = csel0[3]; // @[Crossbar.scala 92:29]
  assign io_in_3_rvalid = rvalid3_3; // @[Crossbar.scala 186:21]
  assign io_in_3_rid = rvalid3_3 ? rid3 : 8'h0; // @[Crossbar.scala 188:27]
  assign io_in_3_rdata = rvalid3_3 ? rdata3 : 256'h0; // @[Crossbar.scala 187:27]
  assign io_out_valid = cvalid1; // @[Crossbar.scala 150:16]
  assign io_out_write = cwrite1; // @[Crossbar.scala 151:16]
  assign io_out_addr = {cindex1,5'h0}; // @[Cat.scala 31:58]
  assign io_out_wdata = wdata1; // @[Crossbar.scala 153:16]
  assign io_out_wmask = wmask1; // @[Crossbar.scala 154:16]
  always @(posedge clock) begin
    if (reset) begin // @[Crossbar.scala 60:22]
      csel0 <= 4'h1; // @[Crossbar.scala 60:22]
    end else if (_T_14 != 4'h0) begin // @[Crossbar.scala 87:32]
      csel0 <= _csel0_T_14; // @[Crossbar.scala 88:11]
    end
    if (reset) begin // @[Crossbar.scala 112:24]
      cvalid1 <= 1'h0; // @[Crossbar.scala 112:24]
    end else begin
      cvalid1 <= cen0; // @[Crossbar.scala 137:11]
    end
    if (reset) begin // @[Crossbar.scala 113:24]
      cwrite1 <= 1'h0; // @[Crossbar.scala 113:24]
    end else if (cen0) begin // @[Crossbar.scala 139:15]
      cwrite1 <= cwriteNxt; // @[Crossbar.scala 141:13]
    end
    if (cen0) begin // @[Crossbar.scala 139:15]
      cindex1 <= cindexNxt; // @[Crossbar.scala 142:13]
    end
    if (cen0) begin // @[Crossbar.scala 139:15]
      cid1 <= cidNxt; // @[Crossbar.scala 143:13]
    end
    if (cen0) begin // @[Crossbar.scala 139:15]
      if (cwriteNxt) begin // @[Crossbar.scala 144:22]
        wdata1 <= wdataNxt; // @[Crossbar.scala 145:15]
      end
    end
    if (cen0) begin // @[Crossbar.scala 139:15]
      if (cwriteNxt) begin // @[Crossbar.scala 144:22]
        wmask1 <= wmaskNxt; // @[Crossbar.scala 146:15]
      end
    end
    if (reset) begin // @[Crossbar.scala 160:24]
      rvalid2 <= 1'h0; // @[Crossbar.scala 160:24]
    end else begin
      rvalid2 <= cvalid1 & ~cwrite1; // @[Crossbar.scala 163:11]
    end
    rid2 <= cid1; // @[Crossbar.scala 164:11]
    if (reset) begin // @[Crossbar.scala 168:24]
      rvalid3_0 <= 1'h0; // @[Crossbar.scala 168:24]
    end else begin
      rvalid3_0 <= rvalid2 & rid2[9:8] == 2'h0; // @[Crossbar.scala 174:18]
    end
    if (reset) begin // @[Crossbar.scala 168:24]
      rvalid3_1 <= 1'h0; // @[Crossbar.scala 168:24]
    end else begin
      rvalid3_1 <= rvalid2 & rid2[9:8] == 2'h1; // @[Crossbar.scala 174:18]
    end
    if (reset) begin // @[Crossbar.scala 168:24]
      rvalid3_2 <= 1'h0; // @[Crossbar.scala 168:24]
    end else begin
      rvalid3_2 <= rvalid2 & rid2[9:8] == 2'h2; // @[Crossbar.scala 174:18]
    end
    if (reset) begin // @[Crossbar.scala 168:24]
      rvalid3_3 <= 1'h0; // @[Crossbar.scala 168:24]
    end else begin
      rvalid3_3 <= rvalid2 & rid2[9:8] == 2'h3; // @[Crossbar.scala 174:18]
    end
    if (rvalid2) begin // @[Crossbar.scala 180:18]
      rid3 <= rid2[7:0]; // @[Crossbar.scala 182:12]
    end
    if (rvalid2) begin // @[Crossbar.scala 180:18]
      rdata3 <= io_out_rdata; // @[Crossbar.scala 181:12]
    end
    `ifndef SYNTHESIS
    `ifdef STOP_COND
      if (`STOP_COND) begin
    `endif
        if (~reset & ~(_T_8 == 3'h1)) begin
          $fatal; // @[Crossbar.scala 61:9]
        end
    `ifdef STOP_COND
      end
    `endif
    `endif // SYNTHESIS
    `ifndef SYNTHESIS
    `ifdef PRINTF_COND
      if (`PRINTF_COND) begin
    `endif
        if (~reset & ~(_T_8 == 3'h1)) begin
          $fwrite(32'h80000002,"Assertion failed\n    at Crossbar.scala:61 assert(PopCount(csel0) === 1.U)\n"); // @[Crossbar.scala 61:9]
        end
    `ifdef PRINTF_COND
      end
    `endif
    `endif // SYNTHESIS
    `ifndef SYNTHESIS
    `ifdef STOP_COND
      if (`STOP_COND) begin
    `endif
        if (_T_12 & ~(~(io_out_valid & io_out_addr[4:0] != 5'h0))) begin
          $fatal; // @[Crossbar.scala 156:9]
        end
    `ifdef STOP_COND
      end
    `endif
    `endif // SYNTHESIS
    `ifndef SYNTHESIS
    `ifdef PRINTF_COND
      if (`PRINTF_COND) begin
    `endif
        if (_T_12 & ~(~(io_out_valid & io_out_addr[4:0] != 5'h0))) begin
          $fwrite(32'h80000002,
            "Assertion failed\n    at Crossbar.scala:156 assert(!(io.out.valid && io.out.addr(alsb - 1, 0) =/= 0.U))\n"
            ); // @[Crossbar.scala 156:9]
        end
    `ifdef PRINTF_COND
      end
    `endif
    `endif // SYNTHESIS
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  csel0 = _RAND_0[3:0];
  _RAND_1 = {1{`RANDOM}};
  cvalid1 = _RAND_1[0:0];
  _RAND_2 = {1{`RANDOM}};
  cwrite1 = _RAND_2[0:0];
  _RAND_3 = {1{`RANDOM}};
  cindex1 = _RAND_3[16:0];
  _RAND_4 = {1{`RANDOM}};
  cid1 = _RAND_4[9:0];
  _RAND_5 = {8{`RANDOM}};
  wdata1 = _RAND_5[255:0];
  _RAND_6 = {1{`RANDOM}};
  wmask1 = _RAND_6[31:0];
  _RAND_7 = {1{`RANDOM}};
  rvalid2 = _RAND_7[0:0];
  _RAND_8 = {1{`RANDOM}};
  rid2 = _RAND_8[9:0];
  _RAND_9 = {1{`RANDOM}};
  rvalid3_0 = _RAND_9[0:0];
  _RAND_10 = {1{`RANDOM}};
  rvalid3_1 = _RAND_10[0:0];
  _RAND_11 = {1{`RANDOM}};
  rvalid3_2 = _RAND_11[0:0];
  _RAND_12 = {1{`RANDOM}};
  rvalid3_3 = _RAND_12[0:0];
  _RAND_13 = {1{`RANDOM}};
  rid3 = _RAND_13[7:0];
  _RAND_14 = {8{`RANDOM}};
  rdata3 = _RAND_14[255:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
