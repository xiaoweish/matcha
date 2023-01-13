module TLULCSRTL_TL_TL( // @[:@3.2]
  input         clock, // @[:@4.4]
  input         reset, // @[:@5.4]
  input  [2:0]  io_ctl_a_opcode, // @[:@6.4]
  input  [31:0] io_ctl_a_address, // @[:@6.4]
  input  [31:0] io_ctl_a_data, // @[:@6.4]
  input         io_ctl_a_valid, // @[:@6.4]
  output        io_ctl_a_ready, // @[:@6.4]
  output [2:0]  io_ctl_d_opcode, // @[:@6.4]
  output [31:0] io_ctl_d_data, // @[:@6.4]
  output        io_ctl_d_valid, // @[:@6.4]
  output [3:0]  io_bus_addr, // @[:@6.4]
  output [31:0] io_bus_dataOut, // @[:@6.4]
  input  [31:0] io_bus_dataIn, // @[:@6.4]
  output        io_bus_write, // @[:@6.4]
  output        io_bus_read // @[:@6.4]
);
  reg [1:0] state; // @[TLULCSR.scala 32:22:@8.4]
  reg [31:0] _RAND_0;
  reg [31:0] addr; // @[TLULCSR.scala 37:21:@13.4]
  reg [31:0] _RAND_1;
  wire  _T_126; // @[Conditional.scala 37:30:@51.4]
  wire [3:0] _T_130; // @[TLULCSR.scala 71:31:@56.6]
  wire  _T_134; // @[TLULCSR.scala 73:30:@59.8]
  wire  _T_136; // @[TLULCSR.scala 77:36:@66.10]
  wire  _T_137; // @[TLULCSR.scala 78:36:@67.10]
  wire  _T_138; // @[TLULCSR.scala 77:53:@68.10]
  wire [31:0] _GEN_0; // @[TLULCSR.scala 78:57:@69.10]
  wire [1:0] _GEN_1; // @[TLULCSR.scala 78:57:@69.10]
  wire [1:0] _GEN_3; // @[TLULCSR.scala 73:44:@60.8]
  wire [3:0] _GEN_4; // @[TLULCSR.scala 73:44:@60.8]
  wire [31:0] _GEN_5; // @[TLULCSR.scala 73:44:@60.8]
  wire  _GEN_6; // @[TLULCSR.scala 73:44:@60.8]
  wire [1:0] _GEN_7; // @[TLULCSR.scala 72:28:@58.6]
  wire [3:0] _GEN_8; // @[TLULCSR.scala 72:28:@58.6]
  wire [31:0] _GEN_9; // @[TLULCSR.scala 72:28:@58.6]
  wire  _GEN_10; // @[TLULCSR.scala 72:28:@58.6]
  wire  _T_141; // @[Conditional.scala 37:30:@78.6]
  wire  _T_143; // @[Conditional.scala 37:30:@85.8]
  wire [1:0] _GEN_11; // @[Conditional.scala 39:67:@86.8]
  wire [1:0] _GEN_14; // @[Conditional.scala 39:67:@79.6]
  wire  _GEN_16; // @[Conditional.scala 39:67:@79.6]
  wire [31:0] _GEN_20; // @[Conditional.scala 40:58:@52.4]
  wire [1:0] _GEN_21; // @[Conditional.scala 40:58:@52.4]
  wire [31:0] _GEN_22; // @[Conditional.scala 40:58:@52.4]
  wire  rsp; // @[Conditional.scala 40:58:@52.4]
  assign _T_126 = 2'h0 == state; // @[Conditional.scala 37:30:@51.4]
  assign _T_130 = io_ctl_a_address[5:2]; // @[TLULCSR.scala 71:31:@56.6]
  assign _T_134 = io_ctl_a_opcode == 3'h4; // @[TLULCSR.scala 73:30:@59.8]
  assign _T_136 = io_ctl_a_opcode == 3'h0; // @[TLULCSR.scala 77:36:@66.10]
  assign _T_137 = io_ctl_a_opcode == 3'h1; // @[TLULCSR.scala 78:36:@67.10]
  assign _T_138 = _T_136 | _T_137; // @[TLULCSR.scala 77:53:@68.10]
  assign _GEN_0 = _T_138 ? {{28'd0}, _T_130} : addr; // @[TLULCSR.scala 78:57:@69.10]
  assign _GEN_1 = _T_138 ? 2'h2 : state; // @[TLULCSR.scala 78:57:@69.10]
  assign _GEN_3 = _T_134 ? 2'h1 : _GEN_1; // @[TLULCSR.scala 73:44:@60.8]
  assign _GEN_4 = _T_134 ? _T_130 : _T_130; // @[TLULCSR.scala 73:44:@60.8]
  assign _GEN_5 = _T_134 ? addr : _GEN_0; // @[TLULCSR.scala 73:44:@60.8]
  assign _GEN_6 = _T_134 ? 1'h0 : _T_138; // @[TLULCSR.scala 73:44:@60.8]
  assign _GEN_7 = io_ctl_a_valid ? _GEN_3 : state; // @[TLULCSR.scala 72:28:@58.6]
  assign _GEN_8 = io_ctl_a_valid ? _GEN_4 : _T_130; // @[TLULCSR.scala 72:28:@58.6]
  assign _GEN_9 = io_ctl_a_valid ? _GEN_5 : addr; // @[TLULCSR.scala 72:28:@58.6]
  assign _GEN_10 = io_ctl_a_valid ? _GEN_6 : 1'h0; // @[TLULCSR.scala 72:28:@58.6]
  assign _T_141 = 2'h1 == state; // @[Conditional.scala 37:30:@78.6]
  assign _T_143 = 2'h2 == state; // @[Conditional.scala 37:30:@85.8]
  assign _GEN_11 = _T_143 ? 2'h0 : state; // @[Conditional.scala 39:67:@86.8]
  assign _GEN_14 = _T_141 ? 2'h0 : _GEN_11; // @[Conditional.scala 39:67:@79.6]
  assign _GEN_16 = _T_141 ? 1'h1 : _T_143; // @[Conditional.scala 39:67:@79.6]
  assign _GEN_20 = _T_126 ? {{28'd0}, _GEN_8} : addr; // @[Conditional.scala 40:58:@52.4]
  assign _GEN_21 = _T_126 ? _GEN_7 : _GEN_14; // @[Conditional.scala 40:58:@52.4]
  assign _GEN_22 = _T_126 ? _GEN_9 : addr; // @[Conditional.scala 40:58:@52.4]
  assign rsp = _T_126 ? 1'h0 : _T_141; // @[Conditional.scala 40:58:@52.4]
  assign io_ctl_a_ready = 2'h0 == state; // @[TLULCSR.scala 43:12:@27.4 TLULCSR.scala 67:22:@53.6]
  assign io_ctl_d_opcode = {{2'd0}, rsp}; // @[TLULCSR.scala 47:19:@38.4]
  assign io_ctl_d_data = io_bus_dataIn; // @[TLULCSR.scala 46:17:@37.4]
  assign io_ctl_d_valid = _T_126 ? 1'h0 : _GEN_16; // @[TLULCSR.scala 48:18:@39.4]
  assign io_bus_addr = _GEN_22[3:0]; // @[TLULCSR.scala 57:15:@46.4 TLULCSR.scala 81:23:@71.12]
  assign io_bus_dataOut = io_ctl_a_data; // @[TLULCSR.scala 59:18:@47.4]
  assign io_bus_write = _T_126 ? _GEN_10 : 1'h0; // @[TLULCSR.scala 61:16:@48.4]
  assign io_bus_read = state == 2'h1; // @[TLULCSR.scala 62:15:@50.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  state = _RAND_0[1:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  addr = _RAND_1[31:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      state <= 2'h0;
    end else begin
      if (_T_126) begin
        if (io_ctl_a_valid) begin
          if (_T_134) begin
            state <= 2'h1;
          end else begin
            if (_T_138) begin
              state <= 2'h2;
            end
          end
        end
      end else begin
        if (_T_141) begin
          state <= 2'h0;
        end else begin
          if (_T_143) begin
            state <= 2'h0;
          end
        end
      end
    end
    if (reset) begin
      addr <= 32'h0;
    end else begin
      if (_T_126) begin
        addr <= {{28'd0}, _GEN_8};
      end
    end
  end
endmodule
module TLULReaderTL_TL_TL( // @[:@92.2]
  input         clock, // @[:@93.4]
  input         reset, // @[:@94.4]
  output [31:0] io_bus_a_address, // @[:@95.4]
  output        io_bus_a_valid, // @[:@95.4]
  input  [31:0] io_bus_d_data, // @[:@95.4]
  input         io_bus_d_valid, // @[:@95.4]
  output        io_bus_d_ready, // @[:@95.4]
  input         io_dataIO_ready, // @[:@95.4]
  output        io_dataIO_valid, // @[:@95.4]
  output [31:0] io_dataIO_bits, // @[:@95.4]
  output        io_xfer_done, // @[:@95.4]
  input  [31:0] io_xfer_address, // @[:@95.4]
  input  [31:0] io_xfer_length, // @[:@95.4]
  input         io_xfer_valid // @[:@95.4]
);
  reg  state; // @[TLULReader.scala 32:22:@97.4]
  reg [31:0] _RAND_0;
  reg [31:0] xferCnt; // @[TLULReader.scala 34:24:@98.4]
  reg [31:0] _RAND_1;
  reg [31:0] addr; // @[TLULReader.scala 35:21:@99.4]
  reg [31:0] _RAND_2;
  reg  done; // @[TLULReader.scala 36:21:@100.4]
  reg [31:0] _RAND_3;
  wire  _T_103; // @[TLULReader.scala 38:31:@101.4]
  wire  xfer; // @[TLULReader.scala 38:39:@102.4]
  wire  ready; // @[TLULReader.scala 40:29:@105.4]
  wire  _T_148; // @[Conditional.scala 37:30:@143.4]
  wire  _GEN_0; // @[TLULReader.scala 75:27:@148.6]
  wire [31:0] _GEN_1; // @[TLULReader.scala 75:27:@148.6]
  wire [31:0] _GEN_2; // @[TLULReader.scala 75:27:@148.6]
  wire  _T_154; // @[TLULReader.scala 82:20:@157.8]
  wire  _GEN_3; // @[TLULReader.scala 82:28:@158.8]
  wire  _GEN_4; // @[TLULReader.scala 82:28:@158.8]
  wire  _GEN_5; // @[TLULReader.scala 82:28:@158.8]
  wire  _GEN_6; // @[Conditional.scala 39:67:@156.6]
  wire  _GEN_7; // @[Conditional.scala 39:67:@156.6]
  wire  _GEN_8; // @[Conditional.scala 39:67:@156.6]
  wire  _GEN_9; // @[Conditional.scala 40:58:@144.4]
  wire  _GEN_12; // @[Conditional.scala 40:58:@144.4]
  wire [31:0] _GEN_13; // @[Conditional.scala 40:58:@144.4]
  wire [31:0] _GEN_14; // @[Conditional.scala 40:58:@144.4]
  wire  _T_159; // @[TLULReader.scala 91:24:@167.4]
  wire [32:0] _T_161; // @[TLULReader.scala 92:18:@169.6]
  wire [31:0] _T_162; // @[TLULReader.scala 92:18:@170.6]
  wire [32:0] _T_164; // @[TLULReader.scala 93:24:@172.6]
  wire [32:0] _T_165; // @[TLULReader.scala 93:24:@173.6]
  wire [31:0] _T_166; // @[TLULReader.scala 93:24:@174.6]
  wire [31:0] _GEN_15; // @[TLULReader.scala 91:33:@168.4]
  wire [31:0] _GEN_16; // @[TLULReader.scala 91:33:@168.4]
  assign _T_103 = xferCnt != 32'h0; // @[TLULReader.scala 38:31:@101.4]
  assign xfer = _T_103 & io_dataIO_ready; // @[TLULReader.scala 38:39:@102.4]
  assign ready = xfer & io_bus_d_valid; // @[TLULReader.scala 40:29:@105.4]
  assign _T_148 = 1'h0 == state; // @[Conditional.scala 37:30:@143.4]
  assign _GEN_0 = io_xfer_valid ? 1'h1 : state; // @[TLULReader.scala 75:27:@148.6]
  assign _GEN_1 = io_xfer_valid ? io_xfer_length : xferCnt; // @[TLULReader.scala 75:27:@148.6]
  assign _GEN_2 = io_xfer_valid ? io_xfer_address : addr; // @[TLULReader.scala 75:27:@148.6]
  assign _T_154 = xferCnt == 32'h0; // @[TLULReader.scala 82:20:@157.8]
  assign _GEN_3 = _T_154 ? 1'h0 : state; // @[TLULReader.scala 82:28:@158.8]
  assign _GEN_4 = _T_154 ? 1'h1 : done; // @[TLULReader.scala 82:28:@158.8]
  assign _GEN_5 = _T_154 ? 1'h0 : 1'h1; // @[TLULReader.scala 82:28:@158.8]
  assign _GEN_6 = state ? _GEN_3 : state; // @[Conditional.scala 39:67:@156.6]
  assign _GEN_7 = state ? _GEN_4 : done; // @[Conditional.scala 39:67:@156.6]
  assign _GEN_8 = state ? _GEN_5 : 1'h0; // @[Conditional.scala 39:67:@156.6]
  assign _GEN_9 = _T_148 ? 1'h0 : _GEN_7; // @[Conditional.scala 40:58:@144.4]
  assign _GEN_12 = _T_148 ? _GEN_0 : _GEN_6; // @[Conditional.scala 40:58:@144.4]
  assign _GEN_13 = _T_148 ? _GEN_1 : xferCnt; // @[Conditional.scala 40:58:@144.4]
  assign _GEN_14 = _T_148 ? _GEN_2 : addr; // @[Conditional.scala 40:58:@144.4]
  assign _T_159 = _T_103 & ready; // @[TLULReader.scala 91:24:@167.4]
  assign _T_161 = addr + 32'h4; // @[TLULReader.scala 92:18:@169.6]
  assign _T_162 = addr + 32'h4; // @[TLULReader.scala 92:18:@170.6]
  assign _T_164 = xferCnt - 32'h1; // @[TLULReader.scala 93:24:@172.6]
  assign _T_165 = $unsigned(_T_164); // @[TLULReader.scala 93:24:@173.6]
  assign _T_166 = _T_165[31:0]; // @[TLULReader.scala 93:24:@174.6]
  assign _GEN_15 = _T_159 ? _T_162 : _GEN_14; // @[TLULReader.scala 91:33:@168.4]
  assign _GEN_16 = _T_159 ? _T_166 : _GEN_13; // @[TLULReader.scala 91:33:@168.4]
  assign io_bus_a_address = addr; // @[TLULReader.scala 64:20:@139.4]
  assign io_bus_a_valid = _T_148 ? 1'h0 : _GEN_8; // @[TLULReader.scala 56:18:@133.4]
  assign io_bus_d_ready = 1'h0 == state; // @[TLULReader.scala 44:12:@121.4 TLULReader.scala 73:22:@146.6]
  assign io_dataIO_valid = xfer & io_bus_d_valid; // @[TLULReader.scala 54:19:@132.4]
  assign io_dataIO_bits = io_bus_d_data; // @[TLULReader.scala 47:18:@131.4]
  assign io_xfer_done = done; // @[TLULReader.scala 68:16:@142.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  state = _RAND_0[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  xferCnt = _RAND_1[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  addr = _RAND_2[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  done = _RAND_3[0:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      state <= 1'h0;
    end else begin
      if (_T_148) begin
        if (io_xfer_valid) begin
          state <= 1'h1;
        end
      end else begin
        if (state) begin
          if (_T_154) begin
            state <= 1'h0;
          end
        end
      end
    end
    if (reset) begin
      xferCnt <= 32'h0;
    end else begin
      if (_T_159) begin
        xferCnt <= _T_166;
      end else begin
        if (_T_148) begin
          if (io_xfer_valid) begin
            xferCnt <= io_xfer_length;
          end
        end
      end
    end
    if (reset) begin
      addr <= 32'h0;
    end else begin
      if (_T_159) begin
        addr <= _T_162;
      end else begin
        if (_T_148) begin
          if (io_xfer_valid) begin
            addr <= io_xfer_address;
          end
        end
      end
    end
    if (reset) begin
      done <= 1'h0;
    end else begin
      if (_T_148) begin
        done <= 1'h0;
      end else begin
        if (state) begin
          if (_T_154) begin
            done <= 1'h1;
          end
        end
      end
    end
  end
endmodule
module TLULWriterTL_TL_TL( // @[:@178.2]
  input         clock, // @[:@179.4]
  input         reset, // @[:@180.4]
  output [31:0] io_bus_a_address, // @[:@181.4]
  output [31:0] io_bus_a_data, // @[:@181.4]
  output        io_bus_a_valid, // @[:@181.4]
  input         io_bus_d_valid, // @[:@181.4]
  output        io_bus_d_ready, // @[:@181.4]
  output        io_dataIO_ready, // @[:@181.4]
  input         io_dataIO_valid, // @[:@181.4]
  input  [31:0] io_dataIO_bits, // @[:@181.4]
  output        io_xfer_done, // @[:@181.4]
  input  [31:0] io_xfer_address, // @[:@181.4]
  input  [31:0] io_xfer_length, // @[:@181.4]
  input         io_xfer_valid // @[:@181.4]
);
  reg  state; // @[TLULWriter.scala 32:22:@183.4]
  reg [31:0] _RAND_0;
  reg [31:0] xferCnt; // @[TLULWriter.scala 34:24:@184.4]
  reg [31:0] _RAND_1;
  reg [31:0] addr; // @[TLULWriter.scala 35:21:@185.4]
  reg [31:0] _RAND_2;
  reg  done; // @[TLULWriter.scala 36:21:@186.4]
  reg [31:0] _RAND_3;
  wire  _T_109; // @[TLULWriter.scala 38:31:@187.4]
  wire  xfer; // @[TLULWriter.scala 38:39:@188.4]
  wire  ready; // @[TLULWriter.scala 40:29:@191.4]
  wire  _T_153; // @[Conditional.scala 37:30:@228.4]
  wire  _GEN_0; // @[TLULWriter.scala 72:27:@233.6]
  wire [31:0] _GEN_1; // @[TLULWriter.scala 72:27:@233.6]
  wire [31:0] _GEN_2; // @[TLULWriter.scala 72:27:@233.6]
  wire  _T_159; // @[TLULWriter.scala 79:20:@242.8]
  wire  _GEN_3; // @[TLULWriter.scala 79:28:@243.8]
  wire  _GEN_4; // @[TLULWriter.scala 79:28:@243.8]
  wire  _GEN_5; // @[TLULWriter.scala 79:28:@243.8]
  wire  _GEN_6; // @[Conditional.scala 39:67:@241.6]
  wire  _GEN_7; // @[Conditional.scala 39:67:@241.6]
  wire  _GEN_8; // @[Conditional.scala 39:67:@241.6]
  wire  _GEN_9; // @[Conditional.scala 40:58:@229.4]
  wire  _GEN_12; // @[Conditional.scala 40:58:@229.4]
  wire [31:0] _GEN_13; // @[Conditional.scala 40:58:@229.4]
  wire [31:0] _GEN_14; // @[Conditional.scala 40:58:@229.4]
  wire  _T_164; // @[TLULWriter.scala 88:24:@252.4]
  wire [32:0] _T_166; // @[TLULWriter.scala 89:18:@254.6]
  wire [31:0] _T_167; // @[TLULWriter.scala 89:18:@255.6]
  wire [32:0] _T_169; // @[TLULWriter.scala 90:24:@257.6]
  wire [32:0] _T_170; // @[TLULWriter.scala 90:24:@258.6]
  wire [31:0] _T_171; // @[TLULWriter.scala 90:24:@259.6]
  wire [31:0] _GEN_15; // @[TLULWriter.scala 88:33:@253.4]
  wire [31:0] _GEN_16; // @[TLULWriter.scala 88:33:@253.4]
  assign _T_109 = xferCnt != 32'h0; // @[TLULWriter.scala 38:31:@187.4]
  assign xfer = _T_109 & io_dataIO_valid; // @[TLULWriter.scala 38:39:@188.4]
  assign ready = xfer & io_bus_d_valid; // @[TLULWriter.scala 40:29:@191.4]
  assign _T_153 = 1'h0 == state; // @[Conditional.scala 37:30:@228.4]
  assign _GEN_0 = io_xfer_valid ? 1'h1 : state; // @[TLULWriter.scala 72:27:@233.6]
  assign _GEN_1 = io_xfer_valid ? io_xfer_length : xferCnt; // @[TLULWriter.scala 72:27:@233.6]
  assign _GEN_2 = io_xfer_valid ? io_xfer_address : addr; // @[TLULWriter.scala 72:27:@233.6]
  assign _T_159 = xferCnt == 32'h0; // @[TLULWriter.scala 79:20:@242.8]
  assign _GEN_3 = _T_159 ? 1'h0 : state; // @[TLULWriter.scala 79:28:@243.8]
  assign _GEN_4 = _T_159 ? 1'h1 : done; // @[TLULWriter.scala 79:28:@243.8]
  assign _GEN_5 = _T_159 ? 1'h0 : 1'h1; // @[TLULWriter.scala 79:28:@243.8]
  assign _GEN_6 = state ? _GEN_3 : state; // @[Conditional.scala 39:67:@241.6]
  assign _GEN_7 = state ? _GEN_4 : done; // @[Conditional.scala 39:67:@241.6]
  assign _GEN_8 = state ? _GEN_5 : 1'h0; // @[Conditional.scala 39:67:@241.6]
  assign _GEN_9 = _T_153 ? 1'h0 : _GEN_7; // @[Conditional.scala 40:58:@229.4]
  assign _GEN_12 = _T_153 ? _GEN_0 : _GEN_6; // @[Conditional.scala 40:58:@229.4]
  assign _GEN_13 = _T_153 ? _GEN_1 : xferCnt; // @[Conditional.scala 40:58:@229.4]
  assign _GEN_14 = _T_153 ? _GEN_2 : addr; // @[Conditional.scala 40:58:@229.4]
  assign _T_164 = _T_109 & ready; // @[TLULWriter.scala 88:24:@252.4]
  assign _T_166 = addr + 32'h4; // @[TLULWriter.scala 89:18:@254.6]
  assign _T_167 = addr + 32'h4; // @[TLULWriter.scala 89:18:@255.6]
  assign _T_169 = xferCnt - 32'h1; // @[TLULWriter.scala 90:24:@257.6]
  assign _T_170 = $unsigned(_T_169); // @[TLULWriter.scala 90:24:@258.6]
  assign _T_171 = _T_170[31:0]; // @[TLULWriter.scala 90:24:@259.6]
  assign _GEN_15 = _T_164 ? _T_167 : _GEN_14; // @[TLULWriter.scala 88:33:@253.4]
  assign _GEN_16 = _T_164 ? _T_171 : _GEN_13; // @[TLULWriter.scala 88:33:@253.4]
  assign io_bus_a_address = addr; // @[TLULWriter.scala 61:20:@224.4]
  assign io_bus_a_data = io_dataIO_bits; // @[TLULWriter.scala 53:17:@219.4]
  assign io_bus_a_valid = _T_153 ? 1'h0 : _GEN_8; // @[TLULWriter.scala 52:18:@218.4]
  assign io_bus_d_ready = 1'h0 == state; // @[TLULWriter.scala 44:12:@207.4 TLULWriter.scala 70:22:@231.6]
  assign io_dataIO_ready = xfer & io_bus_d_valid; // @[TLULWriter.scala 47:19:@217.4]
  assign io_xfer_done = done; // @[TLULWriter.scala 65:16:@227.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  state = _RAND_0[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  xferCnt = _RAND_1[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  addr = _RAND_2[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  done = _RAND_3[0:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      state <= 1'h0;
    end else begin
      if (_T_153) begin
        if (io_xfer_valid) begin
          state <= 1'h1;
        end
      end else begin
        if (state) begin
          if (_T_159) begin
            state <= 1'h0;
          end
        end
      end
    end
    if (reset) begin
      xferCnt <= 32'h0;
    end else begin
      if (_T_164) begin
        xferCnt <= _T_171;
      end else begin
        if (_T_153) begin
          if (io_xfer_valid) begin
            xferCnt <= io_xfer_length;
          end
        end
      end
    end
    if (reset) begin
      addr <= 32'h0;
    end else begin
      if (_T_164) begin
        addr <= _T_167;
      end else begin
        if (_T_153) begin
          if (io_xfer_valid) begin
            addr <= io_xfer_address;
          end
        end
      end
    end
    if (reset) begin
      done <= 1'h0;
    end else begin
      if (_T_153) begin
        done <= 1'h0;
      end else begin
        if (state) begin
          if (_T_159) begin
            done <= 1'h1;
          end
        end
      end
    end
  end
endmodule
module CSRTL_TL_TL( // @[:@263.2]
  output [31:0] io_csr_0_dataOut, // @[:@266.4]
  output        io_csr_0_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_0_dataIn, // @[:@266.4]
  input  [31:0] io_csr_1_dataIn, // @[:@266.4]
  output [31:0] io_csr_2_dataOut, // @[:@266.4]
  output        io_csr_2_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_2_dataIn, // @[:@266.4]
  output [31:0] io_csr_3_dataOut, // @[:@266.4]
  output        io_csr_3_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_3_dataIn, // @[:@266.4]
  output [31:0] io_csr_4_dataOut, // @[:@266.4]
  output        io_csr_4_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_4_dataIn, // @[:@266.4]
  output [31:0] io_csr_5_dataOut, // @[:@266.4]
  output        io_csr_5_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_5_dataIn, // @[:@266.4]
  output [31:0] io_csr_6_dataOut, // @[:@266.4]
  output        io_csr_6_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_6_dataIn, // @[:@266.4]
  output [31:0] io_csr_7_dataOut, // @[:@266.4]
  output        io_csr_7_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_7_dataIn, // @[:@266.4]
  output [31:0] io_csr_8_dataOut, // @[:@266.4]
  output        io_csr_8_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_8_dataIn, // @[:@266.4]
  output [31:0] io_csr_9_dataOut, // @[:@266.4]
  output        io_csr_9_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_9_dataIn, // @[:@266.4]
  output [31:0] io_csr_10_dataOut, // @[:@266.4]
  output        io_csr_10_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_10_dataIn, // @[:@266.4]
  output [31:0] io_csr_11_dataOut, // @[:@266.4]
  output        io_csr_11_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_11_dataIn, // @[:@266.4]
  input  [31:0] io_csr_12_dataIn, // @[:@266.4]
  input  [31:0] io_csr_13_dataIn, // @[:@266.4]
  output [31:0] io_csr_14_dataOut, // @[:@266.4]
  output        io_csr_14_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_14_dataIn, // @[:@266.4]
  output [31:0] io_csr_15_dataOut, // @[:@266.4]
  output        io_csr_15_dataWrite, // @[:@266.4]
  input  [31:0] io_csr_15_dataIn, // @[:@266.4]
  input  [3:0]  io_bus_addr, // @[:@266.4]
  input  [31:0] io_bus_dataOut, // @[:@266.4]
  output [31:0] io_bus_dataIn, // @[:@266.4]
  input         io_bus_write, // @[:@266.4]
  input         io_bus_read // @[:@266.4]
);
  wire  _T_178; // @[CSR.scala 32:22:@271.4]
  wire  _T_179; // @[CSR.scala 32:30:@272.4]
  wire [31:0] _GEN_0; // @[CSR.scala 32:45:@273.4]
  wire  _T_184; // @[CSR.scala 39:30:@281.4]
  wire  _T_189; // @[CSR.scala 32:22:@290.4]
  wire  _T_190; // @[CSR.scala 32:30:@291.4]
  wire [31:0] _GEN_4; // @[CSR.scala 32:45:@292.4]
  wire  _T_200; // @[CSR.scala 32:22:@309.4]
  wire  _T_201; // @[CSR.scala 32:30:@310.4]
  wire [31:0] _GEN_8; // @[CSR.scala 32:45:@311.4]
  wire  _T_206; // @[CSR.scala 39:30:@319.4]
  wire  _T_211; // @[CSR.scala 32:22:@328.4]
  wire  _T_212; // @[CSR.scala 32:30:@329.4]
  wire [31:0] _GEN_12; // @[CSR.scala 32:45:@330.4]
  wire  _T_217; // @[CSR.scala 39:30:@338.4]
  wire  _T_222; // @[CSR.scala 32:22:@347.4]
  wire  _T_223; // @[CSR.scala 32:30:@348.4]
  wire [31:0] _GEN_16; // @[CSR.scala 32:45:@349.4]
  wire  _T_228; // @[CSR.scala 39:30:@357.4]
  wire  _T_233; // @[CSR.scala 32:22:@366.4]
  wire  _T_234; // @[CSR.scala 32:30:@367.4]
  wire [31:0] _GEN_20; // @[CSR.scala 32:45:@368.4]
  wire  _T_239; // @[CSR.scala 39:30:@376.4]
  wire  _T_244; // @[CSR.scala 32:22:@385.4]
  wire  _T_245; // @[CSR.scala 32:30:@386.4]
  wire [31:0] _GEN_24; // @[CSR.scala 32:45:@387.4]
  wire  _T_250; // @[CSR.scala 39:30:@395.4]
  wire  _T_255; // @[CSR.scala 32:22:@404.4]
  wire  _T_256; // @[CSR.scala 32:30:@405.4]
  wire [31:0] _GEN_28; // @[CSR.scala 32:45:@406.4]
  wire  _T_261; // @[CSR.scala 39:30:@414.4]
  wire  _T_266; // @[CSR.scala 32:22:@423.4]
  wire  _T_267; // @[CSR.scala 32:30:@424.4]
  wire [31:0] _GEN_32; // @[CSR.scala 32:45:@425.4]
  wire  _T_272; // @[CSR.scala 39:30:@433.4]
  wire  _T_277; // @[CSR.scala 32:22:@442.4]
  wire  _T_278; // @[CSR.scala 32:30:@443.4]
  wire [31:0] _GEN_36; // @[CSR.scala 32:45:@444.4]
  wire  _T_283; // @[CSR.scala 39:30:@452.4]
  wire  _T_288; // @[CSR.scala 32:22:@461.4]
  wire  _T_289; // @[CSR.scala 32:30:@462.4]
  wire [31:0] _GEN_40; // @[CSR.scala 32:45:@463.4]
  wire  _T_294; // @[CSR.scala 39:30:@471.4]
  wire  _T_299; // @[CSR.scala 32:22:@480.4]
  wire  _T_300; // @[CSR.scala 32:30:@481.4]
  wire [31:0] _GEN_44; // @[CSR.scala 32:45:@482.4]
  wire  _T_305; // @[CSR.scala 39:30:@490.4]
  wire  _T_310; // @[CSR.scala 32:22:@499.4]
  wire  _T_311; // @[CSR.scala 32:30:@500.4]
  wire [31:0] _GEN_48; // @[CSR.scala 32:45:@501.4]
  wire  _T_321; // @[CSR.scala 32:22:@518.4]
  wire  _T_322; // @[CSR.scala 32:30:@519.4]
  wire [31:0] _GEN_52; // @[CSR.scala 32:45:@520.4]
  wire  _T_332; // @[CSR.scala 32:22:@537.4]
  wire  _T_333; // @[CSR.scala 32:30:@538.4]
  wire [31:0] _GEN_56; // @[CSR.scala 32:45:@539.4]
  wire  _T_338; // @[CSR.scala 39:30:@547.4]
  wire  _T_343; // @[CSR.scala 32:22:@556.4]
  wire  _T_344; // @[CSR.scala 32:30:@557.4]
  wire  _T_349; // @[CSR.scala 39:30:@566.4]
  assign _T_178 = io_bus_addr == 4'h0; // @[CSR.scala 32:22:@271.4]
  assign _T_179 = _T_178 & io_bus_read; // @[CSR.scala 32:30:@272.4]
  assign _GEN_0 = _T_179 ? io_csr_0_dataIn : 32'h0; // @[CSR.scala 32:45:@273.4]
  assign _T_184 = _T_178 & io_bus_write; // @[CSR.scala 39:30:@281.4]
  assign _T_189 = io_bus_addr == 4'h1; // @[CSR.scala 32:22:@290.4]
  assign _T_190 = _T_189 & io_bus_read; // @[CSR.scala 32:30:@291.4]
  assign _GEN_4 = _T_190 ? io_csr_1_dataIn : _GEN_0; // @[CSR.scala 32:45:@292.4]
  assign _T_200 = io_bus_addr == 4'h2; // @[CSR.scala 32:22:@309.4]
  assign _T_201 = _T_200 & io_bus_read; // @[CSR.scala 32:30:@310.4]
  assign _GEN_8 = _T_201 ? io_csr_2_dataIn : _GEN_4; // @[CSR.scala 32:45:@311.4]
  assign _T_206 = _T_200 & io_bus_write; // @[CSR.scala 39:30:@319.4]
  assign _T_211 = io_bus_addr == 4'h3; // @[CSR.scala 32:22:@328.4]
  assign _T_212 = _T_211 & io_bus_read; // @[CSR.scala 32:30:@329.4]
  assign _GEN_12 = _T_212 ? io_csr_3_dataIn : _GEN_8; // @[CSR.scala 32:45:@330.4]
  assign _T_217 = _T_211 & io_bus_write; // @[CSR.scala 39:30:@338.4]
  assign _T_222 = io_bus_addr == 4'h4; // @[CSR.scala 32:22:@347.4]
  assign _T_223 = _T_222 & io_bus_read; // @[CSR.scala 32:30:@348.4]
  assign _GEN_16 = _T_223 ? io_csr_4_dataIn : _GEN_12; // @[CSR.scala 32:45:@349.4]
  assign _T_228 = _T_222 & io_bus_write; // @[CSR.scala 39:30:@357.4]
  assign _T_233 = io_bus_addr == 4'h5; // @[CSR.scala 32:22:@366.4]
  assign _T_234 = _T_233 & io_bus_read; // @[CSR.scala 32:30:@367.4]
  assign _GEN_20 = _T_234 ? io_csr_5_dataIn : _GEN_16; // @[CSR.scala 32:45:@368.4]
  assign _T_239 = _T_233 & io_bus_write; // @[CSR.scala 39:30:@376.4]
  assign _T_244 = io_bus_addr == 4'h6; // @[CSR.scala 32:22:@385.4]
  assign _T_245 = _T_244 & io_bus_read; // @[CSR.scala 32:30:@386.4]
  assign _GEN_24 = _T_245 ? io_csr_6_dataIn : _GEN_20; // @[CSR.scala 32:45:@387.4]
  assign _T_250 = _T_244 & io_bus_write; // @[CSR.scala 39:30:@395.4]
  assign _T_255 = io_bus_addr == 4'h7; // @[CSR.scala 32:22:@404.4]
  assign _T_256 = _T_255 & io_bus_read; // @[CSR.scala 32:30:@405.4]
  assign _GEN_28 = _T_256 ? io_csr_7_dataIn : _GEN_24; // @[CSR.scala 32:45:@406.4]
  assign _T_261 = _T_255 & io_bus_write; // @[CSR.scala 39:30:@414.4]
  assign _T_266 = io_bus_addr == 4'h8; // @[CSR.scala 32:22:@423.4]
  assign _T_267 = _T_266 & io_bus_read; // @[CSR.scala 32:30:@424.4]
  assign _GEN_32 = _T_267 ? io_csr_8_dataIn : _GEN_28; // @[CSR.scala 32:45:@425.4]
  assign _T_272 = _T_266 & io_bus_write; // @[CSR.scala 39:30:@433.4]
  assign _T_277 = io_bus_addr == 4'h9; // @[CSR.scala 32:22:@442.4]
  assign _T_278 = _T_277 & io_bus_read; // @[CSR.scala 32:30:@443.4]
  assign _GEN_36 = _T_278 ? io_csr_9_dataIn : _GEN_32; // @[CSR.scala 32:45:@444.4]
  assign _T_283 = _T_277 & io_bus_write; // @[CSR.scala 39:30:@452.4]
  assign _T_288 = io_bus_addr == 4'ha; // @[CSR.scala 32:22:@461.4]
  assign _T_289 = _T_288 & io_bus_read; // @[CSR.scala 32:30:@462.4]
  assign _GEN_40 = _T_289 ? io_csr_10_dataIn : _GEN_36; // @[CSR.scala 32:45:@463.4]
  assign _T_294 = _T_288 & io_bus_write; // @[CSR.scala 39:30:@471.4]
  assign _T_299 = io_bus_addr == 4'hb; // @[CSR.scala 32:22:@480.4]
  assign _T_300 = _T_299 & io_bus_read; // @[CSR.scala 32:30:@481.4]
  assign _GEN_44 = _T_300 ? io_csr_11_dataIn : _GEN_40; // @[CSR.scala 32:45:@482.4]
  assign _T_305 = _T_299 & io_bus_write; // @[CSR.scala 39:30:@490.4]
  assign _T_310 = io_bus_addr == 4'hc; // @[CSR.scala 32:22:@499.4]
  assign _T_311 = _T_310 & io_bus_read; // @[CSR.scala 32:30:@500.4]
  assign _GEN_48 = _T_311 ? io_csr_12_dataIn : _GEN_44; // @[CSR.scala 32:45:@501.4]
  assign _T_321 = io_bus_addr == 4'hd; // @[CSR.scala 32:22:@518.4]
  assign _T_322 = _T_321 & io_bus_read; // @[CSR.scala 32:30:@519.4]
  assign _GEN_52 = _T_322 ? io_csr_13_dataIn : _GEN_48; // @[CSR.scala 32:45:@520.4]
  assign _T_332 = io_bus_addr == 4'he; // @[CSR.scala 32:22:@537.4]
  assign _T_333 = _T_332 & io_bus_read; // @[CSR.scala 32:30:@538.4]
  assign _GEN_56 = _T_333 ? io_csr_14_dataIn : _GEN_52; // @[CSR.scala 32:45:@539.4]
  assign _T_338 = _T_332 & io_bus_write; // @[CSR.scala 39:30:@547.4]
  assign _T_343 = io_bus_addr == 4'hf; // @[CSR.scala 32:22:@556.4]
  assign _T_344 = _T_343 & io_bus_read; // @[CSR.scala 32:30:@557.4]
  assign _T_349 = _T_343 & io_bus_write; // @[CSR.scala 39:30:@566.4]
  assign io_csr_0_dataOut = _T_184 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@283.6 CSR.scala 44:25:@288.6]
  assign io_csr_0_dataWrite = _T_178 & io_bus_write; // @[CSR.scala 41:27:@284.6 CSR.scala 43:27:@287.6]
  assign io_csr_2_dataOut = _T_206 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@321.6 CSR.scala 44:25:@326.6]
  assign io_csr_2_dataWrite = _T_200 & io_bus_write; // @[CSR.scala 41:27:@322.6 CSR.scala 43:27:@325.6]
  assign io_csr_3_dataOut = _T_217 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@340.6 CSR.scala 44:25:@345.6]
  assign io_csr_3_dataWrite = _T_211 & io_bus_write; // @[CSR.scala 41:27:@341.6 CSR.scala 43:27:@344.6]
  assign io_csr_4_dataOut = _T_228 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@359.6 CSR.scala 44:25:@364.6]
  assign io_csr_4_dataWrite = _T_222 & io_bus_write; // @[CSR.scala 41:27:@360.6 CSR.scala 43:27:@363.6]
  assign io_csr_5_dataOut = _T_239 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@378.6 CSR.scala 44:25:@383.6]
  assign io_csr_5_dataWrite = _T_233 & io_bus_write; // @[CSR.scala 41:27:@379.6 CSR.scala 43:27:@382.6]
  assign io_csr_6_dataOut = _T_250 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@397.6 CSR.scala 44:25:@402.6]
  assign io_csr_6_dataWrite = _T_244 & io_bus_write; // @[CSR.scala 41:27:@398.6 CSR.scala 43:27:@401.6]
  assign io_csr_7_dataOut = _T_261 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@416.6 CSR.scala 44:25:@421.6]
  assign io_csr_7_dataWrite = _T_255 & io_bus_write; // @[CSR.scala 41:27:@417.6 CSR.scala 43:27:@420.6]
  assign io_csr_8_dataOut = _T_272 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@435.6 CSR.scala 44:25:@440.6]
  assign io_csr_8_dataWrite = _T_266 & io_bus_write; // @[CSR.scala 41:27:@436.6 CSR.scala 43:27:@439.6]
  assign io_csr_9_dataOut = _T_283 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@454.6 CSR.scala 44:25:@459.6]
  assign io_csr_9_dataWrite = _T_277 & io_bus_write; // @[CSR.scala 41:27:@455.6 CSR.scala 43:27:@458.6]
  assign io_csr_10_dataOut = _T_294 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@473.6 CSR.scala 44:25:@478.6]
  assign io_csr_10_dataWrite = _T_288 & io_bus_write; // @[CSR.scala 41:27:@474.6 CSR.scala 43:27:@477.6]
  assign io_csr_11_dataOut = _T_305 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@492.6 CSR.scala 44:25:@497.6]
  assign io_csr_11_dataWrite = _T_299 & io_bus_write; // @[CSR.scala 41:27:@493.6 CSR.scala 43:27:@496.6]
  assign io_csr_14_dataOut = _T_338 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@549.6 CSR.scala 44:25:@554.6]
  assign io_csr_14_dataWrite = _T_332 & io_bus_write; // @[CSR.scala 41:27:@550.6 CSR.scala 43:27:@553.6]
  assign io_csr_15_dataOut = _T_349 ? io_bus_dataOut : 32'h0; // @[CSR.scala 40:25:@568.6 CSR.scala 44:25:@573.6]
  assign io_csr_15_dataWrite = _T_343 & io_bus_write; // @[CSR.scala 41:27:@569.6 CSR.scala 43:27:@572.6]
  assign io_bus_dataIn = _T_344 ? io_csr_15_dataIn : _GEN_56; // @[CSR.scala 29:17:@270.4]
endmodule
module AddressGeneratorTL_TL_TL( // @[:@576.2]
  input         clock, // @[:@577.4]
  input         reset, // @[:@578.4]
  input         io_ctl_start, // @[:@579.4]
  output        io_ctl_busy, // @[:@579.4]
  input  [31:0] io_ctl_startAddress, // @[:@579.4]
  input  [31:0] io_ctl_lineLength, // @[:@579.4]
  input  [31:0] io_ctl_lineCount, // @[:@579.4]
  input  [31:0] io_ctl_lineGap, // @[:@579.4]
  input         io_xfer_done, // @[:@579.4]
  output [31:0] io_xfer_address, // @[:@579.4]
  output [31:0] io_xfer_length, // @[:@579.4]
  output        io_xfer_valid // @[:@579.4]
);
  reg [1:0] state; // @[AddressGenerator.scala 29:22:@581.4]
  reg [31:0] _RAND_0;
  reg [31:0] lineCount; // @[AddressGenerator.scala 31:26:@582.4]
  reg [31:0] _RAND_1;
  reg [31:0] lineGap; // @[AddressGenerator.scala 32:24:@583.4]
  reg [31:0] _RAND_2;
  reg [31:0] address_o; // @[AddressGenerator.scala 34:26:@584.4]
  reg [31:0] _RAND_3;
  reg [31:0] address_i; // @[AddressGenerator.scala 35:26:@585.4]
  reg [31:0] _RAND_4;
  reg [31:0] length_o; // @[AddressGenerator.scala 36:25:@586.4]
  reg [31:0] _RAND_5;
  reg [31:0] length_i; // @[AddressGenerator.scala 37:25:@587.4]
  reg [31:0] _RAND_6;
  reg  valid; // @[AddressGenerator.scala 38:22:@588.4]
  reg [31:0] _RAND_7;
  reg  busy; // @[AddressGenerator.scala 40:21:@590.4]
  reg [31:0] _RAND_8;
  wire  _T_46; // @[AddressGenerator.scala 48:14:@596.4]
  wire  _GEN_0; // @[AddressGenerator.scala 48:24:@597.4]
  wire  _T_49; // @[Conditional.scala 37:30:@603.4]
  wire [1:0] _GEN_1; // @[AddressGenerator.scala 56:25:@605.6]
  wire [31:0] _GEN_2; // @[AddressGenerator.scala 56:25:@605.6]
  wire [31:0] _GEN_3; // @[AddressGenerator.scala 56:25:@605.6]
  wire [31:0] _GEN_4; // @[AddressGenerator.scala 56:25:@605.6]
  wire [31:0] _GEN_5; // @[AddressGenerator.scala 56:25:@605.6]
  wire  _T_51; // @[Conditional.scala 37:30:@615.6]
  wire [34:0] _T_54; // @[AddressGenerator.scala 71:42:@620.8]
  wire [34:0] _GEN_28; // @[AddressGenerator.scala 71:30:@621.8]
  wire [35:0] _T_55; // @[AddressGenerator.scala 71:30:@621.8]
  wire [34:0] _T_56; // @[AddressGenerator.scala 71:30:@622.8]
  wire [34:0] _T_58; // @[AddressGenerator.scala 71:74:@623.8]
  wire [35:0] _T_59; // @[AddressGenerator.scala 71:63:@624.8]
  wire [34:0] _T_60; // @[AddressGenerator.scala 71:63:@625.8]
  wire [32:0] _T_62; // @[AddressGenerator.scala 73:30:@627.8]
  wire [32:0] _T_63; // @[AddressGenerator.scala 73:30:@628.8]
  wire [31:0] _T_64; // @[AddressGenerator.scala 73:30:@629.8]
  wire  _T_65; // @[Conditional.scala 37:30:@634.8]
  wire  _T_69; // @[AddressGenerator.scala 80:24:@639.12]
  wire [1:0] _GEN_7; // @[AddressGenerator.scala 80:30:@640.12]
  wire [1:0] _GEN_8; // @[AddressGenerator.scala 79:25:@638.10]
  wire  _GEN_9; // @[Conditional.scala 39:67:@635.8]
  wire [1:0] _GEN_11; // @[Conditional.scala 39:67:@635.8]
  wire  _GEN_12; // @[Conditional.scala 39:67:@616.6]
  wire [31:0] _GEN_13; // @[Conditional.scala 39:67:@616.6]
  wire [31:0] _GEN_14; // @[Conditional.scala 39:67:@616.6]
  wire [34:0] _GEN_15; // @[Conditional.scala 39:67:@616.6]
  wire [31:0] _GEN_16; // @[Conditional.scala 39:67:@616.6]
  wire [1:0] _GEN_17; // @[Conditional.scala 39:67:@616.6]
  wire [1:0] _GEN_19; // @[Conditional.scala 40:58:@604.4]
  wire [34:0] _GEN_20; // @[Conditional.scala 40:58:@604.4]
  wire [31:0] _GEN_21; // @[Conditional.scala 40:58:@604.4]
  wire [31:0] _GEN_22; // @[Conditional.scala 40:58:@604.4]
  wire [31:0] _GEN_23; // @[Conditional.scala 40:58:@604.4]
  wire  _GEN_25; // @[Conditional.scala 40:58:@604.4]
  wire [31:0] _GEN_26; // @[Conditional.scala 40:58:@604.4]
  wire [31:0] _GEN_27; // @[Conditional.scala 40:58:@604.4]
  assign _T_46 = state == 2'h0; // @[AddressGenerator.scala 48:14:@596.4]
  assign _GEN_0 = _T_46 ? 1'h0 : 1'h1; // @[AddressGenerator.scala 48:24:@597.4]
  assign _T_49 = 2'h0 == state; // @[Conditional.scala 37:30:@603.4]
  assign _GEN_1 = io_ctl_start ? 2'h1 : state; // @[AddressGenerator.scala 56:25:@605.6]
  assign _GEN_2 = io_ctl_start ? io_ctl_startAddress : address_i; // @[AddressGenerator.scala 56:25:@605.6]
  assign _GEN_3 = io_ctl_start ? io_ctl_lineLength : length_i; // @[AddressGenerator.scala 56:25:@605.6]
  assign _GEN_4 = io_ctl_start ? io_ctl_lineCount : lineCount; // @[AddressGenerator.scala 56:25:@605.6]
  assign _GEN_5 = io_ctl_start ? io_ctl_lineGap : lineGap; // @[AddressGenerator.scala 56:25:@605.6]
  assign _T_51 = 2'h1 == state; // @[Conditional.scala 37:30:@615.6]
  assign _T_54 = length_i * 32'h4; // @[AddressGenerator.scala 71:42:@620.8]
  assign _GEN_28 = {{3'd0}, address_i}; // @[AddressGenerator.scala 71:30:@621.8]
  assign _T_55 = _GEN_28 + _T_54; // @[AddressGenerator.scala 71:30:@621.8]
  assign _T_56 = _GEN_28 + _T_54; // @[AddressGenerator.scala 71:30:@622.8]
  assign _T_58 = lineGap * 32'h4; // @[AddressGenerator.scala 71:74:@623.8]
  assign _T_59 = _T_56 + _T_58; // @[AddressGenerator.scala 71:63:@624.8]
  assign _T_60 = _T_56 + _T_58; // @[AddressGenerator.scala 71:63:@625.8]
  assign _T_62 = lineCount - 32'h1; // @[AddressGenerator.scala 73:30:@627.8]
  assign _T_63 = $unsigned(_T_62); // @[AddressGenerator.scala 73:30:@628.8]
  assign _T_64 = _T_63[31:0]; // @[AddressGenerator.scala 73:30:@629.8]
  assign _T_65 = 2'h2 == state; // @[Conditional.scala 37:30:@634.8]
  assign _T_69 = lineCount > 32'h0; // @[AddressGenerator.scala 80:24:@639.12]
  assign _GEN_7 = _T_69 ? 2'h1 : 2'h0; // @[AddressGenerator.scala 80:30:@640.12]
  assign _GEN_8 = io_xfer_done ? _GEN_7 : state; // @[AddressGenerator.scala 79:25:@638.10]
  assign _GEN_9 = _T_65 ? 1'h0 : valid; // @[Conditional.scala 39:67:@635.8]
  assign _GEN_11 = _T_65 ? _GEN_8 : state; // @[Conditional.scala 39:67:@635.8]
  assign _GEN_12 = _T_51 ? 1'h1 : _GEN_9; // @[Conditional.scala 39:67:@616.6]
  assign _GEN_13 = _T_51 ? address_i : address_o; // @[Conditional.scala 39:67:@616.6]
  assign _GEN_14 = _T_51 ? length_i : length_o; // @[Conditional.scala 39:67:@616.6]
  assign _GEN_15 = _T_51 ? _T_60 : {{3'd0}, address_i}; // @[Conditional.scala 39:67:@616.6]
  assign _GEN_16 = _T_51 ? _T_64 : lineCount; // @[Conditional.scala 39:67:@616.6]
  assign _GEN_17 = _T_51 ? 2'h2 : _GEN_11; // @[Conditional.scala 39:67:@616.6]
  assign _GEN_19 = _T_49 ? _GEN_1 : _GEN_17; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_20 = _T_49 ? {{3'd0}, _GEN_2} : _GEN_15; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_21 = _T_49 ? _GEN_3 : length_i; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_22 = _T_49 ? _GEN_4 : _GEN_16; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_23 = _T_49 ? _GEN_5 : lineGap; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_25 = _T_49 ? valid : _GEN_12; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_26 = _T_49 ? address_o : _GEN_13; // @[Conditional.scala 40:58:@604.4]
  assign _GEN_27 = _T_49 ? length_o : _GEN_14; // @[Conditional.scala 40:58:@604.4]
  assign io_ctl_busy = busy; // @[AddressGenerator.scala 46:15:@595.4]
  assign io_xfer_address = address_o; // @[AddressGenerator.scala 42:19:@591.4]
  assign io_xfer_length = length_o; // @[AddressGenerator.scala 43:18:@592.4]
  assign io_xfer_valid = valid; // @[AddressGenerator.scala 44:17:@593.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  state = _RAND_0[1:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  lineCount = _RAND_1[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  lineGap = _RAND_2[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  address_o = _RAND_3[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_4 = {1{`RANDOM}};
  address_i = _RAND_4[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_5 = {1{`RANDOM}};
  length_o = _RAND_5[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_6 = {1{`RANDOM}};
  length_i = _RAND_6[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_7 = {1{`RANDOM}};
  valid = _RAND_7[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_8 = {1{`RANDOM}};
  busy = _RAND_8[0:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      state <= 2'h0;
    end else begin
      if (_T_49) begin
        if (io_ctl_start) begin
          state <= 2'h1;
        end
      end else begin
        if (_T_51) begin
          state <= 2'h2;
        end else begin
          if (_T_65) begin
            if (io_xfer_done) begin
              if (_T_69) begin
                state <= 2'h1;
              end else begin
                state <= 2'h0;
              end
            end
          end
        end
      end
    end
    if (reset) begin
      lineCount <= 32'h0;
    end else begin
      if (_T_49) begin
        if (io_ctl_start) begin
          lineCount <= io_ctl_lineCount;
        end
      end else begin
        if (_T_51) begin
          lineCount <= _T_64;
        end
      end
    end
    if (reset) begin
      lineGap <= 32'h0;
    end else begin
      if (_T_49) begin
        if (io_ctl_start) begin
          lineGap <= io_ctl_lineGap;
        end
      end
    end
    if (reset) begin
      address_o <= 32'h0;
    end else begin
      if (!(_T_49)) begin
        if (_T_51) begin
          address_o <= address_i;
        end
      end
    end
    if (reset) begin
      address_i <= 32'h0;
    end else begin
      address_i <= _GEN_20[31:0];
    end
    if (reset) begin
      length_o <= 32'h0;
    end else begin
      if (!(_T_49)) begin
        if (_T_51) begin
          length_o <= length_i;
        end
      end
    end
    if (reset) begin
      length_i <= 32'h0;
    end else begin
      if (_T_49) begin
        if (io_ctl_start) begin
          length_i <= io_ctl_lineLength;
        end
      end
    end
    if (reset) begin
      valid <= 1'h0;
    end else begin
      if (!(_T_49)) begin
        if (_T_51) begin
          valid <= 1'h1;
        end else begin
          if (_T_65) begin
            valid <= 1'h0;
          end
        end
      end
    end
    if (reset) begin
      busy <= 1'h0;
    end else begin
      if (_T_46) begin
        busy <= 1'h0;
      end else begin
        busy <= 1'h1;
      end
    end
  end
endmodule
module TransferSplitterTL_TL_TL( // @[:@649.2]
  output        io_xferIn_done, // @[:@652.4]
  input  [31:0] io_xferIn_address, // @[:@652.4]
  input  [31:0] io_xferIn_length, // @[:@652.4]
  input         io_xferIn_valid, // @[:@652.4]
  input         io_xferOut_done, // @[:@652.4]
  output [31:0] io_xferOut_address, // @[:@652.4]
  output [31:0] io_xferOut_length, // @[:@652.4]
  output        io_xferOut_valid // @[:@652.4]
);
  assign io_xferIn_done = io_xferOut_done; // @[TransferSplitter.scala 124:16:@658.4]
  assign io_xferOut_address = io_xferIn_address; // @[TransferSplitter.scala 124:16:@657.4]
  assign io_xferOut_length = io_xferIn_length; // @[TransferSplitter.scala 124:16:@656.4]
  assign io_xferOut_valid = io_xferIn_valid; // @[TransferSplitter.scala 124:16:@655.4]
endmodule
module TransferSplitterTL_TL_TL_1( // @[:@733.2]
  input         clock, // @[:@734.4]
  input         reset, // @[:@735.4]
  output        io_xferIn_done, // @[:@736.4]
  input  [31:0] io_xferIn_address, // @[:@736.4]
  input  [31:0] io_xferIn_length, // @[:@736.4]
  input         io_xferIn_valid, // @[:@736.4]
  input         io_xferOut_done, // @[:@736.4]
  output [31:0] io_xferOut_address, // @[:@736.4]
  output [31:0] io_xferOut_length, // @[:@736.4]
  output        io_xferOut_valid // @[:@736.4]
);
  reg [31:0] _T_42; // @[TransferSplitter.scala 35:28:@738.4]
  reg [31:0] _RAND_0;
  reg [31:0] _T_45; // @[TransferSplitter.scala 36:27:@739.4]
  reg [31:0] _RAND_1;
  reg [31:0] _T_48; // @[TransferSplitter.scala 38:28:@740.4]
  reg [31:0] _RAND_2;
  reg [31:0] _T_51; // @[TransferSplitter.scala 39:27:@741.4]
  reg [31:0] _RAND_3;
  reg  _T_60; // @[TransferSplitter.scala 44:23:@744.4]
  reg [31:0] _RAND_4;
  reg  _T_63; // @[TransferSplitter.scala 45:24:@745.4]
  reg [31:0] _RAND_5;
  reg [1:0] _T_65; // @[TransferSplitter.scala 47:24:@746.4]
  reg [31:0] _RAND_6;
  wire  _T_66; // @[Conditional.scala 37:30:@752.4]
  wire [31:0] _GEN_0; // @[TransferSplitter.scala 60:31:@755.6]
  wire [31:0] _GEN_1; // @[TransferSplitter.scala 60:31:@755.6]
  wire [1:0] _GEN_3; // @[TransferSplitter.scala 60:31:@755.6]
  wire  _T_68; // @[Conditional.scala 37:30:@763.6]
  wire  _T_71; // @[TransferSplitter.scala 73:23:@769.8]
  wire [32:0] _T_74; // @[TransferSplitter.scala 76:34:@772.10]
  wire [32:0] _T_75; // @[TransferSplitter.scala 76:34:@773.10]
  wire [31:0] _T_76; // @[TransferSplitter.scala 76:34:@774.10]
  wire [11:0] _T_79; // @[TransferSplitter.scala 77:50:@776.10]
  wire [31:0] _GEN_33; // @[TransferSplitter.scala 77:36:@777.10]
  wire [32:0] _T_80; // @[TransferSplitter.scala 77:36:@777.10]
  wire [31:0] _T_81; // @[TransferSplitter.scala 77:36:@778.10]
  wire [34:0] _T_84; // @[TransferSplitter.scala 95:47:@784.10]
  wire [34:0] _GEN_34; // @[TransferSplitter.scala 95:36:@785.10]
  wire [35:0] _T_85; // @[TransferSplitter.scala 95:36:@785.10]
  wire [34:0] _T_86; // @[TransferSplitter.scala 95:36:@786.10]
  wire [31:0] _GEN_4; // @[TransferSplitter.scala 73:38:@770.8]
  wire [31:0] _GEN_5; // @[TransferSplitter.scala 73:38:@770.8]
  wire [34:0] _GEN_6; // @[TransferSplitter.scala 73:38:@770.8]
  wire  _T_87; // @[Conditional.scala 37:30:@791.8]
  wire  _T_91; // @[TransferSplitter.scala 114:25:@796.12]
  wire [1:0] _GEN_7; // @[TransferSplitter.scala 114:32:@797.12]
  wire  _GEN_8; // @[TransferSplitter.scala 114:32:@797.12]
  wire [1:0] _GEN_9; // @[TransferSplitter.scala 113:31:@795.10]
  wire  _GEN_10; // @[TransferSplitter.scala 113:31:@795.10]
  wire  _GEN_11; // @[Conditional.scala 39:67:@792.8]
  wire [1:0] _GEN_13; // @[Conditional.scala 39:67:@792.8]
  wire  _GEN_14; // @[Conditional.scala 39:67:@792.8]
  wire [31:0] _GEN_15; // @[Conditional.scala 39:67:@764.6]
  wire  _GEN_17; // @[Conditional.scala 39:67:@764.6]
  wire [1:0] _GEN_18; // @[Conditional.scala 39:67:@764.6]
  wire [31:0] _GEN_19; // @[Conditional.scala 39:67:@764.6]
  wire [31:0] _GEN_20; // @[Conditional.scala 39:67:@764.6]
  wire [34:0] _GEN_21; // @[Conditional.scala 39:67:@764.6]
  wire  _GEN_23; // @[Conditional.scala 39:67:@764.6]
  wire  _GEN_24; // @[Conditional.scala 40:58:@753.4]
  wire [34:0] _GEN_25; // @[Conditional.scala 40:58:@753.4]
  wire [31:0] _GEN_26; // @[Conditional.scala 40:58:@753.4]
  wire [1:0] _GEN_28; // @[Conditional.scala 40:58:@753.4]
  wire [31:0] _GEN_29; // @[Conditional.scala 40:58:@753.4]
  wire  _GEN_31; // @[Conditional.scala 40:58:@753.4]
  wire [31:0] _GEN_32; // @[Conditional.scala 40:58:@753.4]
  assign _T_66 = 2'h0 == _T_65; // @[Conditional.scala 37:30:@752.4]
  assign _GEN_0 = io_xferIn_valid ? io_xferIn_address : _T_42; // @[TransferSplitter.scala 60:31:@755.6]
  assign _GEN_1 = io_xferIn_valid ? io_xferIn_length : _T_45; // @[TransferSplitter.scala 60:31:@755.6]
  assign _GEN_3 = io_xferIn_valid ? 2'h1 : _T_65; // @[TransferSplitter.scala 60:31:@755.6]
  assign _T_68 = 2'h1 == _T_65; // @[Conditional.scala 37:30:@763.6]
  assign _T_71 = _T_45 > 32'h100; // @[TransferSplitter.scala 73:23:@769.8]
  assign _T_74 = _T_45 - 32'h100; // @[TransferSplitter.scala 76:34:@772.10]
  assign _T_75 = $unsigned(_T_74); // @[TransferSplitter.scala 76:34:@773.10]
  assign _T_76 = _T_75[31:0]; // @[TransferSplitter.scala 76:34:@774.10]
  assign _T_79 = 9'h100 * 9'h4; // @[TransferSplitter.scala 77:50:@776.10]
  assign _GEN_33 = {{20'd0}, _T_79}; // @[TransferSplitter.scala 77:36:@777.10]
  assign _T_80 = _T_42 + _GEN_33; // @[TransferSplitter.scala 77:36:@777.10]
  assign _T_81 = _T_42 + _GEN_33; // @[TransferSplitter.scala 77:36:@778.10]
  assign _T_84 = _T_45 * 32'h4; // @[TransferSplitter.scala 95:47:@784.10]
  assign _GEN_34 = {{3'd0}, _T_42}; // @[TransferSplitter.scala 95:36:@785.10]
  assign _T_85 = _GEN_34 + _T_84; // @[TransferSplitter.scala 95:36:@785.10]
  assign _T_86 = _GEN_34 + _T_84; // @[TransferSplitter.scala 95:36:@786.10]
  assign _GEN_4 = _T_71 ? 32'h100 : _T_45; // @[TransferSplitter.scala 73:38:@770.8]
  assign _GEN_5 = _T_71 ? _T_76 : 32'h0; // @[TransferSplitter.scala 73:38:@770.8]
  assign _GEN_6 = _T_71 ? {{3'd0}, _T_81} : _T_86; // @[TransferSplitter.scala 73:38:@770.8]
  assign _T_87 = 2'h2 == _T_65; // @[Conditional.scala 37:30:@791.8]
  assign _T_91 = _T_45 > 32'h0; // @[TransferSplitter.scala 114:25:@796.12]
  assign _GEN_7 = _T_91 ? 2'h1 : 2'h0; // @[TransferSplitter.scala 114:32:@797.12]
  assign _GEN_8 = _T_91 ? _T_60 : 1'h1; // @[TransferSplitter.scala 114:32:@797.12]
  assign _GEN_9 = io_xferOut_done ? _GEN_7 : _T_65; // @[TransferSplitter.scala 113:31:@795.10]
  assign _GEN_10 = io_xferOut_done ? _GEN_8 : _T_60; // @[TransferSplitter.scala 113:31:@795.10]
  assign _GEN_11 = _T_87 ? 1'h0 : _T_63; // @[Conditional.scala 39:67:@792.8]
  assign _GEN_13 = _T_87 ? _GEN_9 : _T_65; // @[Conditional.scala 39:67:@792.8]
  assign _GEN_14 = _T_87 ? _GEN_10 : _T_60; // @[Conditional.scala 39:67:@792.8]
  assign _GEN_15 = _T_68 ? _T_42 : _T_48; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_17 = _T_68 ? 1'h1 : _GEN_11; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_18 = _T_68 ? 2'h2 : _GEN_13; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_19 = _T_68 ? _GEN_4 : _T_51; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_20 = _T_68 ? _GEN_5 : _T_45; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_21 = _T_68 ? _GEN_6 : {{3'd0}, _T_42}; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_23 = _T_68 ? _T_60 : _GEN_14; // @[Conditional.scala 39:67:@764.6]
  assign _GEN_24 = _T_66 ? 1'h0 : _GEN_23; // @[Conditional.scala 40:58:@753.4]
  assign _GEN_25 = _T_66 ? {{3'd0}, _GEN_0} : _GEN_21; // @[Conditional.scala 40:58:@753.4]
  assign _GEN_26 = _T_66 ? _GEN_1 : _GEN_20; // @[Conditional.scala 40:58:@753.4]
  assign _GEN_28 = _T_66 ? _GEN_3 : _GEN_18; // @[Conditional.scala 40:58:@753.4]
  assign _GEN_29 = _T_66 ? _T_48 : _GEN_15; // @[Conditional.scala 40:58:@753.4]
  assign _GEN_31 = _T_66 ? _T_63 : _GEN_17; // @[Conditional.scala 40:58:@753.4]
  assign _GEN_32 = _T_66 ? _T_51 : _GEN_19; // @[Conditional.scala 40:58:@753.4]
  assign io_xferIn_done = _T_60; // @[TransferSplitter.scala 49:20:@747.4]
  assign io_xferOut_address = _T_48; // @[TransferSplitter.scala 53:24:@750.4]
  assign io_xferOut_length = _T_51; // @[TransferSplitter.scala 54:23:@751.4]
  assign io_xferOut_valid = _T_63; // @[TransferSplitter.scala 50:22:@748.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  _T_42 = _RAND_0[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  _T_45 = _RAND_1[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  _T_48 = _RAND_2[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  _T_51 = _RAND_3[31:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_4 = {1{`RANDOM}};
  _T_60 = _RAND_4[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_5 = {1{`RANDOM}};
  _T_63 = _RAND_5[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_6 = {1{`RANDOM}};
  _T_65 = _RAND_6[1:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      _T_42 <= 32'h0;
    end else begin
      _T_42 <= _GEN_25[31:0];
    end
    if (reset) begin
      _T_45 <= 32'h0;
    end else begin
      if (_T_66) begin
        if (io_xferIn_valid) begin
          _T_45 <= io_xferIn_length;
        end
      end else begin
        if (_T_68) begin
          if (_T_71) begin
            _T_45 <= _T_76;
          end else begin
            _T_45 <= 32'h0;
          end
        end
      end
    end
    if (reset) begin
      _T_48 <= 32'h0;
    end else begin
      if (!(_T_66)) begin
        if (_T_68) begin
          _T_48 <= _T_42;
        end
      end
    end
    if (reset) begin
      _T_51 <= 32'h0;
    end else begin
      if (!(_T_66)) begin
        if (_T_68) begin
          if (_T_71) begin
            _T_51 <= 32'h100;
          end else begin
            _T_51 <= _T_45;
          end
        end
      end
    end
    if (reset) begin
      _T_60 <= 1'h0;
    end else begin
      if (_T_66) begin
        _T_60 <= 1'h0;
      end else begin
        if (!(_T_68)) begin
          if (_T_87) begin
            if (io_xferOut_done) begin
              if (!(_T_91)) begin
                _T_60 <= 1'h1;
              end
            end
          end
        end
      end
    end
    if (reset) begin
      _T_63 <= 1'h0;
    end else begin
      if (!(_T_66)) begin
        if (_T_68) begin
          _T_63 <= 1'h1;
        end else begin
          if (_T_87) begin
            _T_63 <= 1'h0;
          end
        end
      end
    end
    if (reset) begin
      _T_65 <= 2'h0;
    end else begin
      if (_T_66) begin
        if (io_xferIn_valid) begin
          _T_65 <= 2'h1;
        end
      end else begin
        if (_T_68) begin
          _T_65 <= 2'h2;
        end else begin
          if (_T_87) begin
            if (io_xferOut_done) begin
              if (_T_91) begin
                _T_65 <= 2'h1;
              end else begin
                _T_65 <= 2'h0;
              end
            end
          end
        end
      end
    end
  end
endmodule
module ClearCSRTL_TL_TL( // @[:@807.2]
  input         clock, // @[:@808.4]
  input         reset, // @[:@809.4]
  input  [31:0] io_csr_dataOut, // @[:@810.4]
  input         io_csr_dataWrite, // @[:@810.4]
  output [31:0] io_csr_dataIn, // @[:@810.4]
  output [31:0] io_value, // @[:@810.4]
  input  [31:0] io_clear // @[:@810.4]
);
  reg [31:0] reg$; // @[ClearCSR.scala 28:20:@812.4]
  reg [31:0] _RAND_0;
  wire [31:0] _T_29; // @[ClearCSR.scala 36:19:@819.6]
  wire [31:0] _T_30; // @[ClearCSR.scala 36:16:@820.6]
  wire [31:0] _GEN_0; // @[ClearCSR.scala 33:25:@815.4]
  assign _T_29 = ~ io_clear; // @[ClearCSR.scala 36:19:@819.6]
  assign _T_30 = reg$ & _T_29; // @[ClearCSR.scala 36:16:@820.6]
  assign _GEN_0 = io_csr_dataWrite ? io_csr_dataOut : _T_30; // @[ClearCSR.scala 33:25:@815.4]
  assign io_csr_dataIn = reg$; // @[ClearCSR.scala 30:17:@813.4]
  assign io_value = reg$; // @[ClearCSR.scala 31:12:@814.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  reg$ = _RAND_0[31:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      reg$ <= 32'h0;
    end else begin
      if (io_csr_dataWrite) begin
        reg$ <= io_csr_dataOut;
      end else begin
        reg$ <= _T_30;
      end
    end
  end
endmodule
module StatusCSRTL_TL_TL( // @[:@824.2]
  input         clock, // @[:@825.4]
  output [31:0] io_csr_dataIn, // @[:@827.4]
  input  [31:0] io_value // @[:@827.4]
);
  reg [31:0] reg$; // @[StatusCSR.scala 27:20:@829.4]
  reg [31:0] _RAND_0;
  assign io_csr_dataIn = reg$; // @[StatusCSR.scala 29:17:@831.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  reg$ = _RAND_0[31:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    reg$ <= io_value;
  end
endmodule
module SimpleCSRTL_TL_TL( // @[:@833.2]
  input         clock, // @[:@834.4]
  input         reset, // @[:@835.4]
  input  [31:0] io_csr_dataOut, // @[:@836.4]
  input         io_csr_dataWrite, // @[:@836.4]
  output [31:0] io_csr_dataIn, // @[:@836.4]
  output [31:0] io_value // @[:@836.4]
);
  reg [31:0] reg$; // @[SimpleCSR.scala 27:20:@838.4]
  reg [31:0] _RAND_0;
  wire [31:0] _GEN_0; // @[SimpleCSR.scala 32:25:@841.4]
  assign _GEN_0 = io_csr_dataWrite ? io_csr_dataOut : reg$; // @[SimpleCSR.scala 32:25:@841.4]
  assign io_csr_dataIn = reg$; // @[SimpleCSR.scala 29:17:@839.4]
  assign io_value = reg$; // @[SimpleCSR.scala 30:12:@840.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  reg$ = _RAND_0[31:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      reg$ <= 32'h0;
    end else begin
      if (io_csr_dataWrite) begin
        reg$ <= io_csr_dataOut;
      end
    end
  end
endmodule
module SetCSRTL_TL_TL( // @[:@845.2]
  input         clock, // @[:@846.4]
  input         reset, // @[:@847.4]
  input  [31:0] io_csr_dataOut, // @[:@848.4]
  input         io_csr_dataWrite, // @[:@848.4]
  output [31:0] io_csr_dataIn, // @[:@848.4]
  output [31:0] io_value, // @[:@848.4]
  input  [31:0] io_set // @[:@848.4]
);
  reg [31:0] reg$; // @[SetCSR.scala 28:20:@850.4]
  reg [31:0] _RAND_0;
  wire [31:0] _T_29; // @[SetCSR.scala 34:20:@854.6]
  wire [31:0] _T_30; // @[SetCSR.scala 34:17:@855.6]
  wire [31:0] _T_31; // @[SetCSR.scala 34:45:@856.6]
  wire [31:0] _T_32; // @[SetCSR.scala 36:16:@860.6]
  wire [31:0] _GEN_0; // @[SetCSR.scala 33:25:@853.4]
  assign _T_29 = ~ io_csr_dataOut; // @[SetCSR.scala 34:20:@854.6]
  assign _T_30 = reg$ & _T_29; // @[SetCSR.scala 34:17:@855.6]
  assign _T_31 = _T_30 | io_set; // @[SetCSR.scala 34:45:@856.6]
  assign _T_32 = reg$ | io_set; // @[SetCSR.scala 36:16:@860.6]
  assign _GEN_0 = io_csr_dataWrite ? _T_31 : _T_32; // @[SetCSR.scala 33:25:@853.4]
  assign io_csr_dataIn = reg$; // @[SetCSR.scala 30:17:@851.4]
  assign io_value = reg$; // @[SetCSR.scala 31:12:@852.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  reg$ = _RAND_0[31:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if (reset) begin
      reg$ <= 32'h0;
    end else begin
      if (io_csr_dataWrite) begin
        reg$ <= _T_31;
      end else begin
        reg$ <= _T_32;
      end
    end
  end
endmodule
module InterruptControllerTL_TL_TL( // @[:@864.2]
  input         clock, // @[:@865.4]
  input         reset, // @[:@866.4]
  output        io_irq_readerDone, // @[:@867.4]
  output        io_irq_writerDone, // @[:@867.4]
  input         io_readBusy, // @[:@867.4]
  input         io_writeBusy, // @[:@867.4]
  input  [31:0] io_imr_dataOut, // @[:@867.4]
  input         io_imr_dataWrite, // @[:@867.4]
  output [31:0] io_imr_dataIn, // @[:@867.4]
  input  [31:0] io_isr_dataOut, // @[:@867.4]
  input         io_isr_dataWrite, // @[:@867.4]
  output [31:0] io_isr_dataIn // @[:@867.4]
);
  wire  SimpleCSRTL_TL_TL_clock; // @[SimpleCSR.scala 40:21:@869.4]
  wire  SimpleCSRTL_TL_TL_reset; // @[SimpleCSR.scala 40:21:@869.4]
  wire [31:0] SimpleCSRTL_TL_TL_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@869.4]
  wire  SimpleCSRTL_TL_TL_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@869.4]
  wire [31:0] SimpleCSRTL_TL_TL_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@869.4]
  wire [31:0] SimpleCSRTL_TL_TL_io_value; // @[SimpleCSR.scala 40:21:@869.4]
  wire  SetCSRTL_TL_TL_clock; // @[SetCSR.scala 43:21:@901.4]
  wire  SetCSRTL_TL_TL_reset; // @[SetCSR.scala 43:21:@901.4]
  wire [31:0] SetCSRTL_TL_TL_io_csr_dataOut; // @[SetCSR.scala 43:21:@901.4]
  wire  SetCSRTL_TL_TL_io_csr_dataWrite; // @[SetCSR.scala 43:21:@901.4]
  wire [31:0] SetCSRTL_TL_TL_io_csr_dataIn; // @[SetCSR.scala 43:21:@901.4]
  wire [31:0] SetCSRTL_TL_TL_io_value; // @[SetCSR.scala 43:21:@901.4]
  wire [31:0] SetCSRTL_TL_TL_io_set; // @[SetCSR.scala 43:21:@901.4]
  reg  readBusy; // @[InterruptController.scala 33:25:@878.4]
  reg [31:0] _RAND_0;
  reg  readBusyOld; // @[InterruptController.scala 34:28:@880.4]
  reg [31:0] _RAND_1;
  reg  writeBusy; // @[InterruptController.scala 36:26:@882.4]
  reg [31:0] _RAND_2;
  reg  writeBusyOld; // @[InterruptController.scala 37:29:@884.4]
  reg [31:0] _RAND_3;
  reg  writeBusyIrq; // @[InterruptController.scala 39:29:@886.4]
  reg [31:0] _RAND_4;
  reg  readBusyIrq; // @[InterruptController.scala 40:28:@887.4]
  reg [31:0] _RAND_5;
  wire  _T_59; // @[InterruptController.scala 42:35:@888.4]
  wire  _T_60; // @[InterruptController.scala 42:32:@889.4]
  wire [31:0] mask; // @[:@876.4 :@877.4]
  wire  _T_61; // @[InterruptController.scala 42:53:@890.4]
  wire  _T_62; // @[InterruptController.scala 42:46:@891.4]
  wire  _T_64; // @[InterruptController.scala 43:33:@893.4]
  wire  _T_65; // @[InterruptController.scala 43:30:@894.4]
  wire  _T_66; // @[InterruptController.scala 43:50:@895.4]
  wire  _T_67; // @[InterruptController.scala 43:43:@896.4]
  wire [1:0] irq; // @[Cat.scala 30:58:@898.4]
  wire [31:0] isr; // @[:@909.4 :@910.4]
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL ( // @[SimpleCSR.scala 40:21:@869.4]
    .clock(SimpleCSRTL_TL_TL_clock),
    .reset(SimpleCSRTL_TL_TL_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_io_value)
  );
  SetCSRTL_TL_TL SetCSRTL_TL_TL ( // @[SetCSR.scala 43:21:@901.4]
    .clock(SetCSRTL_TL_TL_clock),
    .reset(SetCSRTL_TL_TL_reset),
    .io_csr_dataOut(SetCSRTL_TL_TL_io_csr_dataOut),
    .io_csr_dataWrite(SetCSRTL_TL_TL_io_csr_dataWrite),
    .io_csr_dataIn(SetCSRTL_TL_TL_io_csr_dataIn),
    .io_value(SetCSRTL_TL_TL_io_value),
    .io_set(SetCSRTL_TL_TL_io_set)
  );
  assign _T_59 = writeBusy == 1'h0; // @[InterruptController.scala 42:35:@888.4]
  assign _T_60 = writeBusyOld & _T_59; // @[InterruptController.scala 42:32:@889.4]
  assign mask = SimpleCSRTL_TL_TL_io_value; // @[:@876.4 :@877.4]
  assign _T_61 = mask[0]; // @[InterruptController.scala 42:53:@890.4]
  assign _T_62 = _T_60 & _T_61; // @[InterruptController.scala 42:46:@891.4]
  assign _T_64 = readBusy == 1'h0; // @[InterruptController.scala 43:33:@893.4]
  assign _T_65 = readBusyOld & _T_64; // @[InterruptController.scala 43:30:@894.4]
  assign _T_66 = mask[1]; // @[InterruptController.scala 43:50:@895.4]
  assign _T_67 = _T_65 & _T_66; // @[InterruptController.scala 43:43:@896.4]
  assign irq = {readBusyIrq,writeBusyIrq}; // @[Cat.scala 30:58:@898.4]
  assign isr = SetCSRTL_TL_TL_io_value; // @[:@909.4 :@910.4]
  assign io_irq_readerDone = isr[1]; // @[InterruptController.scala 50:21:@914.4]
  assign io_irq_writerDone = isr[0]; // @[InterruptController.scala 49:21:@912.4]
  assign io_imr_dataIn = SimpleCSRTL_TL_TL_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@872.4]
  assign io_isr_dataIn = SetCSRTL_TL_TL_io_csr_dataIn; // @[SetCSR.scala 47:16:@905.4]
  assign SimpleCSRTL_TL_TL_clock = clock; // @[:@870.4]
  assign SimpleCSRTL_TL_TL_reset = reset; // @[:@871.4]
  assign SimpleCSRTL_TL_TL_io_csr_dataOut = io_imr_dataOut; // @[SimpleCSR.scala 42:16:@874.4]
  assign SimpleCSRTL_TL_TL_io_csr_dataWrite = io_imr_dataWrite; // @[SimpleCSR.scala 42:16:@873.4]
  assign SetCSRTL_TL_TL_clock = clock; // @[:@902.4]
  assign SetCSRTL_TL_TL_reset = reset; // @[:@903.4]
  assign SetCSRTL_TL_TL_io_csr_dataOut = io_isr_dataOut; // @[SetCSR.scala 47:16:@907.4]
  assign SetCSRTL_TL_TL_io_csr_dataWrite = io_isr_dataWrite; // @[SetCSR.scala 47:16:@906.4]
  assign SetCSRTL_TL_TL_io_set = {{30'd0}, irq}; // @[SetCSR.scala 45:16:@904.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  readBusy = _RAND_0[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  readBusyOld = _RAND_1[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  writeBusy = _RAND_2[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  writeBusyOld = _RAND_3[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_4 = {1{`RANDOM}};
  writeBusyIrq = _RAND_4[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_5 = {1{`RANDOM}};
  readBusyIrq = _RAND_5[0:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    readBusy <= io_readBusy;
    readBusyOld <= readBusy;
    writeBusy <= io_writeBusy;
    writeBusyOld <= writeBusy;
    if (reset) begin
      writeBusyIrq <= 1'h0;
    end else begin
      writeBusyIrq <= _T_62;
    end
    if (reset) begin
      readBusyIrq <= 1'h0;
    end else begin
      readBusyIrq <= _T_67;
    end
  end
endmodule
module WorkerCSRWrapperTL_TL_TL( // @[:@1054.2]
  input         clock, // @[:@1055.4]
  input         reset, // @[:@1056.4]
  input  [31:0] io_csr_0_dataOut, // @[:@1057.4]
  input         io_csr_0_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_0_dataIn, // @[:@1057.4]
  output [31:0] io_csr_1_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_2_dataOut, // @[:@1057.4]
  input         io_csr_2_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_2_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_3_dataOut, // @[:@1057.4]
  input         io_csr_3_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_3_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_4_dataOut, // @[:@1057.4]
  input         io_csr_4_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_4_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_5_dataOut, // @[:@1057.4]
  input         io_csr_5_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_5_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_6_dataOut, // @[:@1057.4]
  input         io_csr_6_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_6_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_7_dataOut, // @[:@1057.4]
  input         io_csr_7_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_7_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_8_dataOut, // @[:@1057.4]
  input         io_csr_8_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_8_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_9_dataOut, // @[:@1057.4]
  input         io_csr_9_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_9_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_10_dataOut, // @[:@1057.4]
  input         io_csr_10_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_10_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_11_dataOut, // @[:@1057.4]
  input         io_csr_11_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_11_dataIn, // @[:@1057.4]
  output [31:0] io_csr_12_dataIn, // @[:@1057.4]
  output [31:0] io_csr_13_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_14_dataOut, // @[:@1057.4]
  input         io_csr_14_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_14_dataIn, // @[:@1057.4]
  input  [31:0] io_csr_15_dataOut, // @[:@1057.4]
  input         io_csr_15_dataWrite, // @[:@1057.4]
  output [31:0] io_csr_15_dataIn, // @[:@1057.4]
  output        io_irq_readerDone, // @[:@1057.4]
  output        io_irq_writerDone, // @[:@1057.4]
  input         io_sync_readerSync, // @[:@1057.4]
  input         io_sync_writerSync, // @[:@1057.4]
  input         io_xferRead_done, // @[:@1057.4]
  output [31:0] io_xferRead_address, // @[:@1057.4]
  output [31:0] io_xferRead_length, // @[:@1057.4]
  output        io_xferRead_valid, // @[:@1057.4]
  input         io_xferWrite_done, // @[:@1057.4]
  output [31:0] io_xferWrite_address, // @[:@1057.4]
  output [31:0] io_xferWrite_length, // @[:@1057.4]
  output        io_xferWrite_valid // @[:@1057.4]
);
  wire  addressGeneratorRead_clock; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire  addressGeneratorRead_reset; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire  addressGeneratorRead_io_ctl_start; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire  addressGeneratorRead_io_ctl_busy; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire [31:0] addressGeneratorRead_io_ctl_startAddress; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire [31:0] addressGeneratorRead_io_ctl_lineLength; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire [31:0] addressGeneratorRead_io_ctl_lineCount; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire [31:0] addressGeneratorRead_io_ctl_lineGap; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire  addressGeneratorRead_io_xfer_done; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire [31:0] addressGeneratorRead_io_xfer_address; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire [31:0] addressGeneratorRead_io_xfer_length; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire  addressGeneratorRead_io_xfer_valid; // @[WorkerCSRWrapper.scala 33:36:@1059.4]
  wire  transferSplitterRead_io_xferIn_done; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire [31:0] transferSplitterRead_io_xferIn_address; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire [31:0] transferSplitterRead_io_xferIn_length; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire  transferSplitterRead_io_xferIn_valid; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire  transferSplitterRead_io_xferOut_done; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire [31:0] transferSplitterRead_io_xferOut_address; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire [31:0] transferSplitterRead_io_xferOut_length; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire  transferSplitterRead_io_xferOut_valid; // @[WorkerCSRWrapper.scala 34:36:@1062.4]
  wire  addressGeneratorWrite_clock; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire  addressGeneratorWrite_reset; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire  addressGeneratorWrite_io_ctl_start; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire  addressGeneratorWrite_io_ctl_busy; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire [31:0] addressGeneratorWrite_io_ctl_startAddress; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire [31:0] addressGeneratorWrite_io_ctl_lineLength; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire [31:0] addressGeneratorWrite_io_ctl_lineCount; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire [31:0] addressGeneratorWrite_io_ctl_lineGap; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire  addressGeneratorWrite_io_xfer_done; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire [31:0] addressGeneratorWrite_io_xfer_address; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire [31:0] addressGeneratorWrite_io_xfer_length; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire  addressGeneratorWrite_io_xfer_valid; // @[WorkerCSRWrapper.scala 36:37:@1065.4]
  wire  transferSplitterWrite_clock; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire  transferSplitterWrite_reset; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire  transferSplitterWrite_io_xferIn_done; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire [31:0] transferSplitterWrite_io_xferIn_address; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire [31:0] transferSplitterWrite_io_xferIn_length; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire  transferSplitterWrite_io_xferIn_valid; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire  transferSplitterWrite_io_xferOut_done; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire [31:0] transferSplitterWrite_io_xferOut_address; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire [31:0] transferSplitterWrite_io_xferOut_length; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire  transferSplitterWrite_io_xferOut_valid; // @[WorkerCSRWrapper.scala 37:37:@1068.4]
  wire  ClearCSRTL_TL_TL_clock; // @[ClearCSR.scala 42:21:@1088.4]
  wire  ClearCSRTL_TL_TL_reset; // @[ClearCSR.scala 42:21:@1088.4]
  wire [31:0] ClearCSRTL_TL_TL_io_csr_dataOut; // @[ClearCSR.scala 42:21:@1088.4]
  wire  ClearCSRTL_TL_TL_io_csr_dataWrite; // @[ClearCSR.scala 42:21:@1088.4]
  wire [31:0] ClearCSRTL_TL_TL_io_csr_dataIn; // @[ClearCSR.scala 42:21:@1088.4]
  wire [31:0] ClearCSRTL_TL_TL_io_value; // @[ClearCSR.scala 42:21:@1088.4]
  wire [31:0] ClearCSRTL_TL_TL_io_clear; // @[ClearCSR.scala 42:21:@1088.4]
  wire  StatusCSRTL_TL_TL_clock; // @[StatusCSR.scala 34:21:@1097.4]
  wire [31:0] StatusCSRTL_TL_TL_io_csr_dataIn; // @[StatusCSR.scala 34:21:@1097.4]
  wire [31:0] StatusCSRTL_TL_TL_io_value; // @[StatusCSR.scala 34:21:@1097.4]
  wire  InterruptControllerTL_TL_TL_clock; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_reset; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_io_irq_readerDone; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_io_irq_writerDone; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_io_readBusy; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_io_writeBusy; // @[InterruptController.scala 55:22:@1105.4]
  wire [31:0] InterruptControllerTL_TL_TL_io_imr_dataOut; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_io_imr_dataWrite; // @[InterruptController.scala 55:22:@1105.4]
  wire [31:0] InterruptControllerTL_TL_TL_io_imr_dataIn; // @[InterruptController.scala 55:22:@1105.4]
  wire [31:0] InterruptControllerTL_TL_TL_io_isr_dataOut; // @[InterruptController.scala 55:22:@1105.4]
  wire  InterruptControllerTL_TL_TL_io_isr_dataWrite; // @[InterruptController.scala 55:22:@1105.4]
  wire [31:0] InterruptControllerTL_TL_TL_io_isr_dataIn; // @[InterruptController.scala 55:22:@1105.4]
  wire  SimpleCSRTL_TL_TL_clock; // @[SimpleCSR.scala 40:21:@1142.4]
  wire  SimpleCSRTL_TL_TL_reset; // @[SimpleCSR.scala 40:21:@1142.4]
  wire [31:0] SimpleCSRTL_TL_TL_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1142.4]
  wire  SimpleCSRTL_TL_TL_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1142.4]
  wire [31:0] SimpleCSRTL_TL_TL_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1142.4]
  wire [31:0] SimpleCSRTL_TL_TL_io_value; // @[SimpleCSR.scala 40:21:@1142.4]
  wire  SimpleCSRTL_TL_TL_1_clock; // @[SimpleCSR.scala 40:21:@1150.4]
  wire  SimpleCSRTL_TL_TL_1_reset; // @[SimpleCSR.scala 40:21:@1150.4]
  wire [31:0] SimpleCSRTL_TL_TL_1_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1150.4]
  wire  SimpleCSRTL_TL_TL_1_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1150.4]
  wire [31:0] SimpleCSRTL_TL_TL_1_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1150.4]
  wire [31:0] SimpleCSRTL_TL_TL_1_io_value; // @[SimpleCSR.scala 40:21:@1150.4]
  wire  SimpleCSRTL_TL_TL_2_clock; // @[SimpleCSR.scala 40:21:@1158.4]
  wire  SimpleCSRTL_TL_TL_2_reset; // @[SimpleCSR.scala 40:21:@1158.4]
  wire [31:0] SimpleCSRTL_TL_TL_2_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1158.4]
  wire  SimpleCSRTL_TL_TL_2_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1158.4]
  wire [31:0] SimpleCSRTL_TL_TL_2_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1158.4]
  wire [31:0] SimpleCSRTL_TL_TL_2_io_value; // @[SimpleCSR.scala 40:21:@1158.4]
  wire  SimpleCSRTL_TL_TL_3_clock; // @[SimpleCSR.scala 40:21:@1166.4]
  wire  SimpleCSRTL_TL_TL_3_reset; // @[SimpleCSR.scala 40:21:@1166.4]
  wire [31:0] SimpleCSRTL_TL_TL_3_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1166.4]
  wire  SimpleCSRTL_TL_TL_3_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1166.4]
  wire [31:0] SimpleCSRTL_TL_TL_3_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1166.4]
  wire [31:0] SimpleCSRTL_TL_TL_3_io_value; // @[SimpleCSR.scala 40:21:@1166.4]
  wire  SimpleCSRTL_TL_TL_4_clock; // @[SimpleCSR.scala 40:21:@1175.4]
  wire  SimpleCSRTL_TL_TL_4_reset; // @[SimpleCSR.scala 40:21:@1175.4]
  wire [31:0] SimpleCSRTL_TL_TL_4_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1175.4]
  wire  SimpleCSRTL_TL_TL_4_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1175.4]
  wire [31:0] SimpleCSRTL_TL_TL_4_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1175.4]
  wire [31:0] SimpleCSRTL_TL_TL_4_io_value; // @[SimpleCSR.scala 40:21:@1175.4]
  wire  SimpleCSRTL_TL_TL_5_clock; // @[SimpleCSR.scala 40:21:@1183.4]
  wire  SimpleCSRTL_TL_TL_5_reset; // @[SimpleCSR.scala 40:21:@1183.4]
  wire [31:0] SimpleCSRTL_TL_TL_5_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1183.4]
  wire  SimpleCSRTL_TL_TL_5_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1183.4]
  wire [31:0] SimpleCSRTL_TL_TL_5_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1183.4]
  wire [31:0] SimpleCSRTL_TL_TL_5_io_value; // @[SimpleCSR.scala 40:21:@1183.4]
  wire  SimpleCSRTL_TL_TL_6_clock; // @[SimpleCSR.scala 40:21:@1191.4]
  wire  SimpleCSRTL_TL_TL_6_reset; // @[SimpleCSR.scala 40:21:@1191.4]
  wire [31:0] SimpleCSRTL_TL_TL_6_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1191.4]
  wire  SimpleCSRTL_TL_TL_6_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1191.4]
  wire [31:0] SimpleCSRTL_TL_TL_6_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1191.4]
  wire [31:0] SimpleCSRTL_TL_TL_6_io_value; // @[SimpleCSR.scala 40:21:@1191.4]
  wire  SimpleCSRTL_TL_TL_7_clock; // @[SimpleCSR.scala 40:21:@1199.4]
  wire  SimpleCSRTL_TL_TL_7_reset; // @[SimpleCSR.scala 40:21:@1199.4]
  wire [31:0] SimpleCSRTL_TL_TL_7_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1199.4]
  wire  SimpleCSRTL_TL_TL_7_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1199.4]
  wire [31:0] SimpleCSRTL_TL_TL_7_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1199.4]
  wire [31:0] SimpleCSRTL_TL_TL_7_io_value; // @[SimpleCSR.scala 40:21:@1199.4]
  wire  StatusCSRTL_TL_TL_1_clock; // @[StatusCSR.scala 34:21:@1207.4]
  wire [31:0] StatusCSRTL_TL_TL_1_io_csr_dataIn; // @[StatusCSR.scala 34:21:@1207.4]
  wire [31:0] StatusCSRTL_TL_TL_1_io_value; // @[StatusCSR.scala 34:21:@1207.4]
  wire  StatusCSRTL_TL_TL_2_clock; // @[StatusCSR.scala 34:21:@1215.4]
  wire [31:0] StatusCSRTL_TL_TL_2_io_csr_dataIn; // @[StatusCSR.scala 34:21:@1215.4]
  wire [31:0] StatusCSRTL_TL_TL_2_io_value; // @[StatusCSR.scala 34:21:@1215.4]
  wire  SimpleCSRTL_TL_TL_8_clock; // @[SimpleCSR.scala 40:21:@1223.4]
  wire  SimpleCSRTL_TL_TL_8_reset; // @[SimpleCSR.scala 40:21:@1223.4]
  wire [31:0] SimpleCSRTL_TL_TL_8_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1223.4]
  wire  SimpleCSRTL_TL_TL_8_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1223.4]
  wire [31:0] SimpleCSRTL_TL_TL_8_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1223.4]
  wire [31:0] SimpleCSRTL_TL_TL_8_io_value; // @[SimpleCSR.scala 40:21:@1223.4]
  wire  SimpleCSRTL_TL_TL_9_clock; // @[SimpleCSR.scala 40:21:@1230.4]
  wire  SimpleCSRTL_TL_TL_9_reset; // @[SimpleCSR.scala 40:21:@1230.4]
  wire [31:0] SimpleCSRTL_TL_TL_9_io_csr_dataOut; // @[SimpleCSR.scala 40:21:@1230.4]
  wire  SimpleCSRTL_TL_TL_9_io_csr_dataWrite; // @[SimpleCSR.scala 40:21:@1230.4]
  wire [31:0] SimpleCSRTL_TL_TL_9_io_csr_dataIn; // @[SimpleCSR.scala 40:21:@1230.4]
  wire [31:0] SimpleCSRTL_TL_TL_9_io_value; // @[SimpleCSR.scala 40:21:@1230.4]
  reg [1:0] status; // @[WorkerCSRWrapper.scala 39:23:@1072.4]
  reg [31:0] _RAND_0;
  reg  readerSync; // @[WorkerCSRWrapper.scala 41:27:@1074.4]
  reg [31:0] _RAND_1;
  reg  readerSyncOld; // @[WorkerCSRWrapper.scala 42:30:@1076.4]
  reg [31:0] _RAND_2;
  reg  writerSync; // @[WorkerCSRWrapper.scala 44:27:@1078.4]
  reg [31:0] _RAND_3;
  reg  writerSyncOld; // @[WorkerCSRWrapper.scala 45:30:@1080.4]
  reg [31:0] _RAND_4;
  reg  readerStart; // @[WorkerCSRWrapper.scala 47:28:@1082.4]
  reg [31:0] _RAND_5;
  reg  writerStart; // @[WorkerCSRWrapper.scala 48:28:@1083.4]
  reg [31:0] _RAND_6;
  wire [1:0] _T_207; // @[Cat.scala 30:58:@1120.4]
  wire [31:0] control; // @[WorkerCSRWrapper.scala 50:21:@1084.4 WorkerCSRWrapper.scala 59:11:@1096.4]
  wire  _T_208; // @[WorkerCSRWrapper.scala 66:56:@1121.4]
  wire  _T_209; // @[WorkerCSRWrapper.scala 66:68:@1122.4]
  wire [1:0] _T_210; // @[Cat.scala 30:58:@1123.4]
  wire [1:0] _T_211; // @[WorkerCSRWrapper.scala 66:44:@1124.4]
  wire [1:0] clear; // @[WorkerCSRWrapper.scala 66:42:@1125.4]
  wire  _T_214; // @[WorkerCSRWrapper.scala 68:20:@1127.4]
  wire  _T_215; // @[WorkerCSRWrapper.scala 68:35:@1128.4]
  wire  _T_216; // @[WorkerCSRWrapper.scala 68:60:@1129.4]
  wire  _T_217; // @[WorkerCSRWrapper.scala 68:50:@1130.4]
  wire  _T_218; // @[WorkerCSRWrapper.scala 68:75:@1131.4]
  wire  _T_219; // @[WorkerCSRWrapper.scala 68:65:@1132.4]
  wire  _T_221; // @[WorkerCSRWrapper.scala 69:20:@1134.4]
  wire  _T_222; // @[WorkerCSRWrapper.scala 69:35:@1135.4]
  wire  _T_223; // @[WorkerCSRWrapper.scala 69:60:@1136.4]
  wire  _T_224; // @[WorkerCSRWrapper.scala 69:50:@1137.4]
  wire  _T_225; // @[WorkerCSRWrapper.scala 69:75:@1138.4]
  wire  _T_226; // @[WorkerCSRWrapper.scala 69:65:@1139.4]
  AddressGeneratorTL_TL_TL addressGeneratorRead ( // @[WorkerCSRWrapper.scala 33:36:@1059.4]
    .clock(addressGeneratorRead_clock),
    .reset(addressGeneratorRead_reset),
    .io_ctl_start(addressGeneratorRead_io_ctl_start),
    .io_ctl_busy(addressGeneratorRead_io_ctl_busy),
    .io_ctl_startAddress(addressGeneratorRead_io_ctl_startAddress),
    .io_ctl_lineLength(addressGeneratorRead_io_ctl_lineLength),
    .io_ctl_lineCount(addressGeneratorRead_io_ctl_lineCount),
    .io_ctl_lineGap(addressGeneratorRead_io_ctl_lineGap),
    .io_xfer_done(addressGeneratorRead_io_xfer_done),
    .io_xfer_address(addressGeneratorRead_io_xfer_address),
    .io_xfer_length(addressGeneratorRead_io_xfer_length),
    .io_xfer_valid(addressGeneratorRead_io_xfer_valid)
  );
  TransferSplitterTL_TL_TL transferSplitterRead ( // @[WorkerCSRWrapper.scala 34:36:@1062.4]
    .io_xferIn_done(transferSplitterRead_io_xferIn_done),
    .io_xferIn_address(transferSplitterRead_io_xferIn_address),
    .io_xferIn_length(transferSplitterRead_io_xferIn_length),
    .io_xferIn_valid(transferSplitterRead_io_xferIn_valid),
    .io_xferOut_done(transferSplitterRead_io_xferOut_done),
    .io_xferOut_address(transferSplitterRead_io_xferOut_address),
    .io_xferOut_length(transferSplitterRead_io_xferOut_length),
    .io_xferOut_valid(transferSplitterRead_io_xferOut_valid)
  );
  AddressGeneratorTL_TL_TL addressGeneratorWrite ( // @[WorkerCSRWrapper.scala 36:37:@1065.4]
    .clock(addressGeneratorWrite_clock),
    .reset(addressGeneratorWrite_reset),
    .io_ctl_start(addressGeneratorWrite_io_ctl_start),
    .io_ctl_busy(addressGeneratorWrite_io_ctl_busy),
    .io_ctl_startAddress(addressGeneratorWrite_io_ctl_startAddress),
    .io_ctl_lineLength(addressGeneratorWrite_io_ctl_lineLength),
    .io_ctl_lineCount(addressGeneratorWrite_io_ctl_lineCount),
    .io_ctl_lineGap(addressGeneratorWrite_io_ctl_lineGap),
    .io_xfer_done(addressGeneratorWrite_io_xfer_done),
    .io_xfer_address(addressGeneratorWrite_io_xfer_address),
    .io_xfer_length(addressGeneratorWrite_io_xfer_length),
    .io_xfer_valid(addressGeneratorWrite_io_xfer_valid)
  );
  TransferSplitterTL_TL_TL_1 transferSplitterWrite ( // @[WorkerCSRWrapper.scala 37:37:@1068.4]
    .clock(transferSplitterWrite_clock),
    .reset(transferSplitterWrite_reset),
    .io_xferIn_done(transferSplitterWrite_io_xferIn_done),
    .io_xferIn_address(transferSplitterWrite_io_xferIn_address),
    .io_xferIn_length(transferSplitterWrite_io_xferIn_length),
    .io_xferIn_valid(transferSplitterWrite_io_xferIn_valid),
    .io_xferOut_done(transferSplitterWrite_io_xferOut_done),
    .io_xferOut_address(transferSplitterWrite_io_xferOut_address),
    .io_xferOut_length(transferSplitterWrite_io_xferOut_length),
    .io_xferOut_valid(transferSplitterWrite_io_xferOut_valid)
  );
  ClearCSRTL_TL_TL ClearCSRTL_TL_TL ( // @[ClearCSR.scala 42:21:@1088.4]
    .clock(ClearCSRTL_TL_TL_clock),
    .reset(ClearCSRTL_TL_TL_reset),
    .io_csr_dataOut(ClearCSRTL_TL_TL_io_csr_dataOut),
    .io_csr_dataWrite(ClearCSRTL_TL_TL_io_csr_dataWrite),
    .io_csr_dataIn(ClearCSRTL_TL_TL_io_csr_dataIn),
    .io_value(ClearCSRTL_TL_TL_io_value),
    .io_clear(ClearCSRTL_TL_TL_io_clear)
  );
  StatusCSRTL_TL_TL StatusCSRTL_TL_TL ( // @[StatusCSR.scala 34:21:@1097.4]
    .clock(StatusCSRTL_TL_TL_clock),
    .io_csr_dataIn(StatusCSRTL_TL_TL_io_csr_dataIn),
    .io_value(StatusCSRTL_TL_TL_io_value)
  );
  InterruptControllerTL_TL_TL InterruptControllerTL_TL_TL ( // @[InterruptController.scala 55:22:@1105.4]
    .clock(InterruptControllerTL_TL_TL_clock),
    .reset(InterruptControllerTL_TL_TL_reset),
    .io_irq_readerDone(InterruptControllerTL_TL_TL_io_irq_readerDone),
    .io_irq_writerDone(InterruptControllerTL_TL_TL_io_irq_writerDone),
    .io_readBusy(InterruptControllerTL_TL_TL_io_readBusy),
    .io_writeBusy(InterruptControllerTL_TL_TL_io_writeBusy),
    .io_imr_dataOut(InterruptControllerTL_TL_TL_io_imr_dataOut),
    .io_imr_dataWrite(InterruptControllerTL_TL_TL_io_imr_dataWrite),
    .io_imr_dataIn(InterruptControllerTL_TL_TL_io_imr_dataIn),
    .io_isr_dataOut(InterruptControllerTL_TL_TL_io_isr_dataOut),
    .io_isr_dataWrite(InterruptControllerTL_TL_TL_io_isr_dataWrite),
    .io_isr_dataIn(InterruptControllerTL_TL_TL_io_isr_dataIn)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL ( // @[SimpleCSR.scala 40:21:@1142.4]
    .clock(SimpleCSRTL_TL_TL_clock),
    .reset(SimpleCSRTL_TL_TL_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_1 ( // @[SimpleCSR.scala 40:21:@1150.4]
    .clock(SimpleCSRTL_TL_TL_1_clock),
    .reset(SimpleCSRTL_TL_TL_1_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_1_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_1_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_1_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_1_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_2 ( // @[SimpleCSR.scala 40:21:@1158.4]
    .clock(SimpleCSRTL_TL_TL_2_clock),
    .reset(SimpleCSRTL_TL_TL_2_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_2_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_2_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_2_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_2_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_3 ( // @[SimpleCSR.scala 40:21:@1166.4]
    .clock(SimpleCSRTL_TL_TL_3_clock),
    .reset(SimpleCSRTL_TL_TL_3_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_3_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_3_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_3_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_3_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_4 ( // @[SimpleCSR.scala 40:21:@1175.4]
    .clock(SimpleCSRTL_TL_TL_4_clock),
    .reset(SimpleCSRTL_TL_TL_4_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_4_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_4_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_4_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_4_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_5 ( // @[SimpleCSR.scala 40:21:@1183.4]
    .clock(SimpleCSRTL_TL_TL_5_clock),
    .reset(SimpleCSRTL_TL_TL_5_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_5_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_5_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_5_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_5_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_6 ( // @[SimpleCSR.scala 40:21:@1191.4]
    .clock(SimpleCSRTL_TL_TL_6_clock),
    .reset(SimpleCSRTL_TL_TL_6_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_6_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_6_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_6_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_6_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_7 ( // @[SimpleCSR.scala 40:21:@1199.4]
    .clock(SimpleCSRTL_TL_TL_7_clock),
    .reset(SimpleCSRTL_TL_TL_7_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_7_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_7_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_7_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_7_io_value)
  );
  StatusCSRTL_TL_TL StatusCSRTL_TL_TL_1 ( // @[StatusCSR.scala 34:21:@1207.4]
    .clock(StatusCSRTL_TL_TL_1_clock),
    .io_csr_dataIn(StatusCSRTL_TL_TL_1_io_csr_dataIn),
    .io_value(StatusCSRTL_TL_TL_1_io_value)
  );
  StatusCSRTL_TL_TL StatusCSRTL_TL_TL_2 ( // @[StatusCSR.scala 34:21:@1215.4]
    .clock(StatusCSRTL_TL_TL_2_clock),
    .io_csr_dataIn(StatusCSRTL_TL_TL_2_io_csr_dataIn),
    .io_value(StatusCSRTL_TL_TL_2_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_8 ( // @[SimpleCSR.scala 40:21:@1223.4]
    .clock(SimpleCSRTL_TL_TL_8_clock),
    .reset(SimpleCSRTL_TL_TL_8_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_8_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_8_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_8_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_8_io_value)
  );
  SimpleCSRTL_TL_TL SimpleCSRTL_TL_TL_9 ( // @[SimpleCSR.scala 40:21:@1230.4]
    .clock(SimpleCSRTL_TL_TL_9_clock),
    .reset(SimpleCSRTL_TL_TL_9_reset),
    .io_csr_dataOut(SimpleCSRTL_TL_TL_9_io_csr_dataOut),
    .io_csr_dataWrite(SimpleCSRTL_TL_TL_9_io_csr_dataWrite),
    .io_csr_dataIn(SimpleCSRTL_TL_TL_9_io_csr_dataIn),
    .io_value(SimpleCSRTL_TL_TL_9_io_value)
  );
  assign _T_207 = {readerStart,writerStart}; // @[Cat.scala 30:58:@1120.4]
  assign control = ClearCSRTL_TL_TL_io_value; // @[WorkerCSRWrapper.scala 50:21:@1084.4 WorkerCSRWrapper.scala 59:11:@1096.4]
  assign _T_208 = control[5]; // @[WorkerCSRWrapper.scala 66:56:@1121.4]
  assign _T_209 = control[4]; // @[WorkerCSRWrapper.scala 66:68:@1122.4]
  assign _T_210 = {_T_208,_T_209}; // @[Cat.scala 30:58:@1123.4]
  assign _T_211 = ~ _T_210; // @[WorkerCSRWrapper.scala 66:44:@1124.4]
  assign clear = _T_207 & _T_211; // @[WorkerCSRWrapper.scala 66:42:@1125.4]
  assign _T_214 = readerSyncOld == 1'h0; // @[WorkerCSRWrapper.scala 68:20:@1127.4]
  assign _T_215 = _T_214 & readerSync; // @[WorkerCSRWrapper.scala 68:35:@1128.4]
  assign _T_216 = control[3]; // @[WorkerCSRWrapper.scala 68:60:@1129.4]
  assign _T_217 = _T_215 | _T_216; // @[WorkerCSRWrapper.scala 68:50:@1130.4]
  assign _T_218 = control[1]; // @[WorkerCSRWrapper.scala 68:75:@1131.4]
  assign _T_219 = _T_217 & _T_218; // @[WorkerCSRWrapper.scala 68:65:@1132.4]
  assign _T_221 = writerSyncOld == 1'h0; // @[WorkerCSRWrapper.scala 69:20:@1134.4]
  assign _T_222 = _T_221 & writerSync; // @[WorkerCSRWrapper.scala 69:35:@1135.4]
  assign _T_223 = control[2]; // @[WorkerCSRWrapper.scala 69:60:@1136.4]
  assign _T_224 = _T_222 | _T_223; // @[WorkerCSRWrapper.scala 69:50:@1137.4]
  assign _T_225 = control[0]; // @[WorkerCSRWrapper.scala 69:75:@1138.4]
  assign _T_226 = _T_224 & _T_225; // @[WorkerCSRWrapper.scala 69:65:@1139.4]
  assign io_csr_0_dataIn = ClearCSRTL_TL_TL_io_csr_dataIn; // @[ClearCSR.scala 46:16:@1092.4]
  assign io_csr_1_dataIn = StatusCSRTL_TL_TL_io_csr_dataIn; // @[StatusCSR.scala 36:16:@1100.4]
  assign io_csr_2_dataIn = InterruptControllerTL_TL_TL_io_imr_dataIn; // @[InterruptController.scala 60:17:@1110.4]
  assign io_csr_3_dataIn = InterruptControllerTL_TL_TL_io_isr_dataIn; // @[InterruptController.scala 61:17:@1114.4]
  assign io_csr_4_dataIn = SimpleCSRTL_TL_TL_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1145.4]
  assign io_csr_5_dataIn = SimpleCSRTL_TL_TL_1_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1153.4]
  assign io_csr_6_dataIn = SimpleCSRTL_TL_TL_2_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1161.4]
  assign io_csr_7_dataIn = SimpleCSRTL_TL_TL_3_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1169.4]
  assign io_csr_8_dataIn = SimpleCSRTL_TL_TL_4_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1178.4]
  assign io_csr_9_dataIn = SimpleCSRTL_TL_TL_5_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1186.4]
  assign io_csr_10_dataIn = SimpleCSRTL_TL_TL_6_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1194.4]
  assign io_csr_11_dataIn = SimpleCSRTL_TL_TL_7_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1202.4]
  assign io_csr_12_dataIn = StatusCSRTL_TL_TL_1_io_csr_dataIn; // @[StatusCSR.scala 36:16:@1210.4]
  assign io_csr_13_dataIn = StatusCSRTL_TL_TL_2_io_csr_dataIn; // @[StatusCSR.scala 36:16:@1218.4]
  assign io_csr_14_dataIn = SimpleCSRTL_TL_TL_8_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1226.4]
  assign io_csr_15_dataIn = SimpleCSRTL_TL_TL_9_io_csr_dataIn; // @[SimpleCSR.scala 42:16:@1233.4]
  assign io_irq_readerDone = InterruptControllerTL_TL_TL_io_irq_readerDone; // @[WorkerCSRWrapper.scala 63:10:@1119.4]
  assign io_irq_writerDone = InterruptControllerTL_TL_TL_io_irq_writerDone; // @[WorkerCSRWrapper.scala 63:10:@1118.4]
  assign io_xferRead_address = transferSplitterRead_io_xferOut_address; // @[WorkerCSRWrapper.scala 91:15:@1245.4]
  assign io_xferRead_length = transferSplitterRead_io_xferOut_length; // @[WorkerCSRWrapper.scala 91:15:@1244.4]
  assign io_xferRead_valid = transferSplitterRead_io_xferOut_valid; // @[WorkerCSRWrapper.scala 91:15:@1243.4]
  assign io_xferWrite_address = transferSplitterWrite_io_xferOut_address; // @[WorkerCSRWrapper.scala 94:16:@1255.4]
  assign io_xferWrite_length = transferSplitterWrite_io_xferOut_length; // @[WorkerCSRWrapper.scala 94:16:@1254.4]
  assign io_xferWrite_valid = transferSplitterWrite_io_xferOut_valid; // @[WorkerCSRWrapper.scala 94:16:@1253.4]
  assign addressGeneratorRead_clock = clock; // @[:@1060.4]
  assign addressGeneratorRead_reset = reset; // @[:@1061.4]
  assign addressGeneratorRead_io_ctl_start = readerStart; // @[WorkerCSRWrapper.scala 71:37:@1141.4]
  assign addressGeneratorRead_io_ctl_startAddress = SimpleCSRTL_TL_TL_io_value; // @[WorkerCSRWrapper.scala 72:44:@1149.4]
  assign addressGeneratorRead_io_ctl_lineLength = SimpleCSRTL_TL_TL_1_io_value; // @[WorkerCSRWrapper.scala 73:42:@1157.4]
  assign addressGeneratorRead_io_ctl_lineCount = SimpleCSRTL_TL_TL_2_io_value; // @[WorkerCSRWrapper.scala 74:41:@1165.4]
  assign addressGeneratorRead_io_ctl_lineGap = SimpleCSRTL_TL_TL_3_io_value; // @[WorkerCSRWrapper.scala 75:39:@1173.4]
  assign addressGeneratorRead_io_xfer_done = transferSplitterRead_io_xferIn_done; // @[WorkerCSRWrapper.scala 90:34:@1241.4]
  assign transferSplitterRead_io_xferIn_address = addressGeneratorRead_io_xfer_address; // @[WorkerCSRWrapper.scala 90:34:@1240.4]
  assign transferSplitterRead_io_xferIn_length = addressGeneratorRead_io_xfer_length; // @[WorkerCSRWrapper.scala 90:34:@1239.4]
  assign transferSplitterRead_io_xferIn_valid = addressGeneratorRead_io_xfer_valid; // @[WorkerCSRWrapper.scala 90:34:@1238.4]
  assign transferSplitterRead_io_xferOut_done = io_xferRead_done; // @[WorkerCSRWrapper.scala 91:15:@1246.4]
  assign addressGeneratorWrite_clock = clock; // @[:@1066.4]
  assign addressGeneratorWrite_reset = reset; // @[:@1067.4]
  assign addressGeneratorWrite_io_ctl_start = writerStart; // @[WorkerCSRWrapper.scala 77:38:@1174.4]
  assign addressGeneratorWrite_io_ctl_startAddress = SimpleCSRTL_TL_TL_4_io_value; // @[WorkerCSRWrapper.scala 78:45:@1182.4]
  assign addressGeneratorWrite_io_ctl_lineLength = SimpleCSRTL_TL_TL_5_io_value; // @[WorkerCSRWrapper.scala 79:43:@1190.4]
  assign addressGeneratorWrite_io_ctl_lineCount = SimpleCSRTL_TL_TL_6_io_value; // @[WorkerCSRWrapper.scala 80:42:@1198.4]
  assign addressGeneratorWrite_io_ctl_lineGap = SimpleCSRTL_TL_TL_7_io_value; // @[WorkerCSRWrapper.scala 81:40:@1206.4]
  assign addressGeneratorWrite_io_xfer_done = transferSplitterWrite_io_xferIn_done; // @[WorkerCSRWrapper.scala 93:35:@1251.4]
  assign transferSplitterWrite_clock = clock; // @[:@1069.4]
  assign transferSplitterWrite_reset = reset; // @[:@1070.4]
  assign transferSplitterWrite_io_xferIn_address = addressGeneratorWrite_io_xfer_address; // @[WorkerCSRWrapper.scala 93:35:@1250.4]
  assign transferSplitterWrite_io_xferIn_length = addressGeneratorWrite_io_xfer_length; // @[WorkerCSRWrapper.scala 93:35:@1249.4]
  assign transferSplitterWrite_io_xferIn_valid = addressGeneratorWrite_io_xfer_valid; // @[WorkerCSRWrapper.scala 93:35:@1248.4]
  assign transferSplitterWrite_io_xferOut_done = io_xferWrite_done; // @[WorkerCSRWrapper.scala 94:16:@1256.4]
  assign ClearCSRTL_TL_TL_clock = clock; // @[:@1089.4]
  assign ClearCSRTL_TL_TL_reset = reset; // @[:@1090.4]
  assign ClearCSRTL_TL_TL_io_csr_dataOut = io_csr_0_dataOut; // @[ClearCSR.scala 46:16:@1094.4]
  assign ClearCSRTL_TL_TL_io_csr_dataWrite = io_csr_0_dataWrite; // @[ClearCSR.scala 46:16:@1093.4]
  assign ClearCSRTL_TL_TL_io_clear = {{30'd0}, clear}; // @[ClearCSR.scala 44:18:@1091.4]
  assign StatusCSRTL_TL_TL_clock = clock; // @[:@1098.4]
  assign StatusCSRTL_TL_TL_io_value = {{30'd0}, status}; // @[StatusCSR.scala 38:18:@1104.4]
  assign InterruptControllerTL_TL_TL_clock = clock; // @[:@1106.4]
  assign InterruptControllerTL_TL_TL_reset = reset; // @[:@1107.4]
  assign InterruptControllerTL_TL_TL_io_readBusy = addressGeneratorRead_io_ctl_busy; // @[InterruptController.scala 57:22:@1108.4]
  assign InterruptControllerTL_TL_TL_io_writeBusy = addressGeneratorWrite_io_ctl_busy; // @[InterruptController.scala 58:23:@1109.4]
  assign InterruptControllerTL_TL_TL_io_imr_dataOut = io_csr_2_dataOut; // @[InterruptController.scala 60:17:@1112.4]
  assign InterruptControllerTL_TL_TL_io_imr_dataWrite = io_csr_2_dataWrite; // @[InterruptController.scala 60:17:@1111.4]
  assign InterruptControllerTL_TL_TL_io_isr_dataOut = io_csr_3_dataOut; // @[InterruptController.scala 61:17:@1116.4]
  assign InterruptControllerTL_TL_TL_io_isr_dataWrite = io_csr_3_dataWrite; // @[InterruptController.scala 61:17:@1115.4]
  assign SimpleCSRTL_TL_TL_clock = clock; // @[:@1143.4]
  assign SimpleCSRTL_TL_TL_reset = reset; // @[:@1144.4]
  assign SimpleCSRTL_TL_TL_io_csr_dataOut = io_csr_4_dataOut; // @[SimpleCSR.scala 42:16:@1147.4]
  assign SimpleCSRTL_TL_TL_io_csr_dataWrite = io_csr_4_dataWrite; // @[SimpleCSR.scala 42:16:@1146.4]
  assign SimpleCSRTL_TL_TL_1_clock = clock; // @[:@1151.4]
  assign SimpleCSRTL_TL_TL_1_reset = reset; // @[:@1152.4]
  assign SimpleCSRTL_TL_TL_1_io_csr_dataOut = io_csr_5_dataOut; // @[SimpleCSR.scala 42:16:@1155.4]
  assign SimpleCSRTL_TL_TL_1_io_csr_dataWrite = io_csr_5_dataWrite; // @[SimpleCSR.scala 42:16:@1154.4]
  assign SimpleCSRTL_TL_TL_2_clock = clock; // @[:@1159.4]
  assign SimpleCSRTL_TL_TL_2_reset = reset; // @[:@1160.4]
  assign SimpleCSRTL_TL_TL_2_io_csr_dataOut = io_csr_6_dataOut; // @[SimpleCSR.scala 42:16:@1163.4]
  assign SimpleCSRTL_TL_TL_2_io_csr_dataWrite = io_csr_6_dataWrite; // @[SimpleCSR.scala 42:16:@1162.4]
  assign SimpleCSRTL_TL_TL_3_clock = clock; // @[:@1167.4]
  assign SimpleCSRTL_TL_TL_3_reset = reset; // @[:@1168.4]
  assign SimpleCSRTL_TL_TL_3_io_csr_dataOut = io_csr_7_dataOut; // @[SimpleCSR.scala 42:16:@1171.4]
  assign SimpleCSRTL_TL_TL_3_io_csr_dataWrite = io_csr_7_dataWrite; // @[SimpleCSR.scala 42:16:@1170.4]
  assign SimpleCSRTL_TL_TL_4_clock = clock; // @[:@1176.4]
  assign SimpleCSRTL_TL_TL_4_reset = reset; // @[:@1177.4]
  assign SimpleCSRTL_TL_TL_4_io_csr_dataOut = io_csr_8_dataOut; // @[SimpleCSR.scala 42:16:@1180.4]
  assign SimpleCSRTL_TL_TL_4_io_csr_dataWrite = io_csr_8_dataWrite; // @[SimpleCSR.scala 42:16:@1179.4]
  assign SimpleCSRTL_TL_TL_5_clock = clock; // @[:@1184.4]
  assign SimpleCSRTL_TL_TL_5_reset = reset; // @[:@1185.4]
  assign SimpleCSRTL_TL_TL_5_io_csr_dataOut = io_csr_9_dataOut; // @[SimpleCSR.scala 42:16:@1188.4]
  assign SimpleCSRTL_TL_TL_5_io_csr_dataWrite = io_csr_9_dataWrite; // @[SimpleCSR.scala 42:16:@1187.4]
  assign SimpleCSRTL_TL_TL_6_clock = clock; // @[:@1192.4]
  assign SimpleCSRTL_TL_TL_6_reset = reset; // @[:@1193.4]
  assign SimpleCSRTL_TL_TL_6_io_csr_dataOut = io_csr_10_dataOut; // @[SimpleCSR.scala 42:16:@1196.4]
  assign SimpleCSRTL_TL_TL_6_io_csr_dataWrite = io_csr_10_dataWrite; // @[SimpleCSR.scala 42:16:@1195.4]
  assign SimpleCSRTL_TL_TL_7_clock = clock; // @[:@1200.4]
  assign SimpleCSRTL_TL_TL_7_reset = reset; // @[:@1201.4]
  assign SimpleCSRTL_TL_TL_7_io_csr_dataOut = io_csr_11_dataOut; // @[SimpleCSR.scala 42:16:@1204.4]
  assign SimpleCSRTL_TL_TL_7_io_csr_dataWrite = io_csr_11_dataWrite; // @[SimpleCSR.scala 42:16:@1203.4]
  assign StatusCSRTL_TL_TL_1_clock = clock; // @[:@1208.4]
  assign StatusCSRTL_TL_TL_1_io_value = 32'h0; // @[StatusCSR.scala 38:18:@1214.4]
  assign StatusCSRTL_TL_TL_2_clock = clock; // @[:@1216.4]
  assign StatusCSRTL_TL_TL_2_io_value = 32'h555; // @[StatusCSR.scala 38:18:@1222.4]
  assign SimpleCSRTL_TL_TL_8_clock = clock; // @[:@1224.4]
  assign SimpleCSRTL_TL_TL_8_reset = reset; // @[:@1225.4]
  assign SimpleCSRTL_TL_TL_8_io_csr_dataOut = io_csr_14_dataOut; // @[SimpleCSR.scala 42:16:@1228.4]
  assign SimpleCSRTL_TL_TL_8_io_csr_dataWrite = io_csr_14_dataWrite; // @[SimpleCSR.scala 42:16:@1227.4]
  assign SimpleCSRTL_TL_TL_9_clock = clock; // @[:@1231.4]
  assign SimpleCSRTL_TL_TL_9_reset = reset; // @[:@1232.4]
  assign SimpleCSRTL_TL_TL_9_io_csr_dataOut = io_csr_15_dataOut; // @[SimpleCSR.scala 42:16:@1235.4]
  assign SimpleCSRTL_TL_TL_9_io_csr_dataWrite = io_csr_15_dataWrite; // @[SimpleCSR.scala 42:16:@1234.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  `ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  status = _RAND_0[1:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  readerSync = _RAND_1[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  readerSyncOld = _RAND_2[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  writerSync = _RAND_3[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_4 = {1{`RANDOM}};
  writerSyncOld = _RAND_4[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_5 = {1{`RANDOM}};
  readerStart = _RAND_5[0:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_6 = {1{`RANDOM}};
  writerStart = _RAND_6[0:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    status <= {addressGeneratorRead_io_ctl_busy,addressGeneratorWrite_io_ctl_busy};
    readerSync <= io_sync_readerSync;
    readerSyncOld <= readerSync;
    writerSync <= io_sync_writerSync;
    writerSyncOld <= writerSync;
    if (reset) begin
      readerStart <= 1'h0;
    end else begin
      readerStart <= _T_219;
    end
    if (reset) begin
      writerStart <= 1'h0;
    end else begin
      writerStart <= _T_226;
    end
  end
endmodule
module Queue( // @[:@1258.2]
  input         clock, // @[:@1259.4]
  input         reset, // @[:@1260.4]
  output        io_enq_ready, // @[:@1261.4]
  input         io_enq_valid, // @[:@1261.4]
  input  [31:0] io_enq_bits, // @[:@1261.4]
  input         io_deq_ready, // @[:@1261.4]
  output        io_deq_valid, // @[:@1261.4]
  output [31:0] io_deq_bits // @[:@1261.4]
);
  reg [31:0] ram [0:511]; // @[Decoupled.scala 215:24:@1263.4]
  reg [31:0] _RAND_0;
  wire [31:0] ram__T_63_data; // @[Decoupled.scala 215:24:@1263.4]
  wire [8:0] ram__T_63_addr; // @[Decoupled.scala 215:24:@1263.4]
  wire [31:0] ram__T_49_data; // @[Decoupled.scala 215:24:@1263.4]
  wire [8:0] ram__T_49_addr; // @[Decoupled.scala 215:24:@1263.4]
  wire  ram__T_49_mask; // @[Decoupled.scala 215:24:@1263.4]
  wire  ram__T_49_en; // @[Decoupled.scala 215:24:@1263.4]
  reg [8:0] value; // @[Counter.scala 26:33:@1264.4]
  reg [31:0] _RAND_1;
  reg [8:0] value_1; // @[Counter.scala 26:33:@1265.4]
  reg [31:0] _RAND_2;
  reg  maybe_full; // @[Decoupled.scala 218:35:@1266.4]
  reg [31:0] _RAND_3;
  wire  _T_41; // @[Decoupled.scala 220:41:@1267.4]
  wire  _T_43; // @[Decoupled.scala 221:36:@1268.4]
  wire  empty; // @[Decoupled.scala 221:33:@1269.4]
  wire  _T_44; // @[Decoupled.scala 222:32:@1270.4]
  wire  do_enq; // @[Decoupled.scala 37:37:@1271.4]
  wire  do_deq; // @[Decoupled.scala 37:37:@1274.4]
  wire [9:0] _T_52; // @[Counter.scala 35:22:@1281.6]
  wire [8:0] _T_53; // @[Counter.scala 35:22:@1282.6]
  wire [8:0] _GEN_5; // @[Decoupled.scala 226:17:@1277.4]
  wire [9:0] _T_56; // @[Counter.scala 35:22:@1287.6]
  wire [8:0] _T_57; // @[Counter.scala 35:22:@1288.6]
  wire [8:0] _GEN_6; // @[Decoupled.scala 230:17:@1285.4]
  wire  _T_58; // @[Decoupled.scala 233:16:@1291.4]
  wire  _GEN_7; // @[Decoupled.scala 233:28:@1292.4]
  assign ram__T_63_addr = value_1;
  assign ram__T_63_data = ram[ram__T_63_addr]; // @[Decoupled.scala 215:24:@1263.4]
  assign ram__T_49_data = io_enq_bits;
  assign ram__T_49_addr = value;
  assign ram__T_49_mask = 1'h1;
  assign ram__T_49_en = io_enq_ready & io_enq_valid;
  assign _T_41 = value == value_1; // @[Decoupled.scala 220:41:@1267.4]
  assign _T_43 = maybe_full == 1'h0; // @[Decoupled.scala 221:36:@1268.4]
  assign empty = _T_41 & _T_43; // @[Decoupled.scala 221:33:@1269.4]
  assign _T_44 = _T_41 & maybe_full; // @[Decoupled.scala 222:32:@1270.4]
  assign do_enq = io_enq_ready & io_enq_valid; // @[Decoupled.scala 37:37:@1271.4]
  assign do_deq = io_deq_ready & io_deq_valid; // @[Decoupled.scala 37:37:@1274.4]
  assign _T_52 = value + 9'h1; // @[Counter.scala 35:22:@1281.6]
  assign _T_53 = value + 9'h1; // @[Counter.scala 35:22:@1282.6]
  assign _GEN_5 = do_enq ? _T_53 : value; // @[Decoupled.scala 226:17:@1277.4]
  assign _T_56 = value_1 + 9'h1; // @[Counter.scala 35:22:@1287.6]
  assign _T_57 = value_1 + 9'h1; // @[Counter.scala 35:22:@1288.6]
  assign _GEN_6 = do_deq ? _T_57 : value_1; // @[Decoupled.scala 230:17:@1285.4]
  assign _T_58 = do_enq != do_deq; // @[Decoupled.scala 233:16:@1291.4]
  assign _GEN_7 = _T_58 ? do_enq : maybe_full; // @[Decoupled.scala 233:28:@1292.4]
  assign io_enq_ready = _T_44 == 1'h0; // @[Decoupled.scala 238:16:@1298.4]
  assign io_deq_valid = empty == 1'h0; // @[Decoupled.scala 237:16:@1296.4]
  assign io_deq_bits = ram__T_63_data; // @[Decoupled.scala 239:15:@1300.4]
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
`ifdef RANDOMIZE
  integer initvar;
  initial begin
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      #0.002 begin end
    `endif
  _RAND_0 = {1{`RANDOM}};
  `ifdef RANDOMIZE_MEM_INIT
  for (initvar = 0; initvar < 512; initvar = initvar+1)
    ram[initvar] = _RAND_0[31:0];
  `endif // RANDOMIZE_MEM_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  value = _RAND_1[8:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_2 = {1{`RANDOM}};
  value_1 = _RAND_2[8:0];
  `endif // RANDOMIZE_REG_INIT
  `ifdef RANDOMIZE_REG_INIT
  _RAND_3 = {1{`RANDOM}};
  maybe_full = _RAND_3[0:0];
  `endif // RANDOMIZE_REG_INIT
  end
`endif // RANDOMIZE
  always @(posedge clock) begin
    if(ram__T_49_en & ram__T_49_mask) begin
      ram[ram__T_49_addr] <= ram__T_49_data; // @[Decoupled.scala 215:24:@1263.4]
    end
    if (reset) begin
      value <= 9'h0;
    end else begin
      if (do_enq) begin
        value <= _T_53;
      end
    end
    if (reset) begin
      value_1 <= 9'h0;
    end else begin
      if (do_deq) begin
        value_1 <= _T_57;
      end
    end
    if (reset) begin
      maybe_full <= 1'h0;
    end else begin
      if (_T_58) begin
        maybe_full <= do_enq;
      end
    end
  end
endmodule
module DMATopTL_TL_TL( // @[:@1309.2]
  input         clock, // @[:@1310.4]
  input         reset, // @[:@1311.4]
  input  [2:0]  io_control_a_opcode, // @[:@1312.4]
  input  [2:0]  io_control_a_param, // @[:@1312.4]
  input  [1:0]  io_control_a_size, // @[:@1312.4]
  input  [3:0]  io_control_a_source, // @[:@1312.4]
  input  [31:0] io_control_a_address, // @[:@1312.4]
  input  [3:0]  io_control_a_mask, // @[:@1312.4]
  input  [31:0] io_control_a_data, // @[:@1312.4]
  input         io_control_a_corrupt, // @[:@1312.4]
  input         io_control_a_valid, // @[:@1312.4]
  output        io_control_a_ready, // @[:@1312.4]
  output [2:0]  io_control_d_opcode, // @[:@1312.4]
  output [2:0]  io_control_d_param, // @[:@1312.4]
  output [1:0]  io_control_d_size, // @[:@1312.4]
  output [3:0]  io_control_d_source, // @[:@1312.4]
  output        io_control_d_sink, // @[:@1312.4]
  output        io_control_d_denied, // @[:@1312.4]
  output [31:0] io_control_d_data, // @[:@1312.4]
  output        io_control_d_corrupt, // @[:@1312.4]
  output        io_control_d_valid, // @[:@1312.4]
  input         io_control_d_ready, // @[:@1312.4]
  output [2:0]  io_read_a_opcode, // @[:@1312.4]
  output [2:0]  io_read_a_param, // @[:@1312.4]
  output [1:0]  io_read_a_size, // @[:@1312.4]
  output [3:0]  io_read_a_source, // @[:@1312.4]
  output [31:0] io_read_a_address, // @[:@1312.4]
  output [3:0]  io_read_a_mask, // @[:@1312.4]
  output [31:0] io_read_a_data, // @[:@1312.4]
  output        io_read_a_corrupt, // @[:@1312.4]
  output        io_read_a_valid, // @[:@1312.4]
  input         io_read_a_ready, // @[:@1312.4]
  input  [2:0]  io_read_d_opcode, // @[:@1312.4]
  input  [2:0]  io_read_d_param, // @[:@1312.4]
  input  [1:0]  io_read_d_size, // @[:@1312.4]
  input  [3:0]  io_read_d_source, // @[:@1312.4]
  input         io_read_d_sink, // @[:@1312.4]
  input         io_read_d_denied, // @[:@1312.4]
  input  [31:0] io_read_d_data, // @[:@1312.4]
  input         io_read_d_corrupt, // @[:@1312.4]
  input         io_read_d_valid, // @[:@1312.4]
  output        io_read_d_ready, // @[:@1312.4]
  output [2:0]  io_write_a_opcode, // @[:@1312.4]
  output [2:0]  io_write_a_param, // @[:@1312.4]
  output [1:0]  io_write_a_size, // @[:@1312.4]
  output [3:0]  io_write_a_source, // @[:@1312.4]
  output [31:0] io_write_a_address, // @[:@1312.4]
  output [3:0]  io_write_a_mask, // @[:@1312.4]
  output [31:0] io_write_a_data, // @[:@1312.4]
  output        io_write_a_corrupt, // @[:@1312.4]
  output        io_write_a_valid, // @[:@1312.4]
  input         io_write_a_ready, // @[:@1312.4]
  input  [2:0]  io_write_d_opcode, // @[:@1312.4]
  input  [2:0]  io_write_d_param, // @[:@1312.4]
  input  [1:0]  io_write_d_size, // @[:@1312.4]
  input  [3:0]  io_write_d_source, // @[:@1312.4]
  input         io_write_d_sink, // @[:@1312.4]
  input         io_write_d_denied, // @[:@1312.4]
  input  [31:0] io_write_d_data, // @[:@1312.4]
  input         io_write_d_corrupt, // @[:@1312.4]
  input         io_write_d_valid, // @[:@1312.4]
  output        io_write_d_ready, // @[:@1312.4]
  output        io_irq_readerDone, // @[:@1312.4]
  output        io_irq_writerDone, // @[:@1312.4]
  input         io_sync_readerSync, // @[:@1312.4]
  input         io_sync_writerSync // @[:@1312.4]
);
  wire  csrFrontend_clock; // @[DMATop.scala 38:27:@1314.4]
  wire  csrFrontend_reset; // @[DMATop.scala 38:27:@1314.4]
  wire [2:0] csrFrontend_io_ctl_a_opcode; // @[DMATop.scala 38:27:@1314.4]
  wire [31:0] csrFrontend_io_ctl_a_address; // @[DMATop.scala 38:27:@1314.4]
  wire [31:0] csrFrontend_io_ctl_a_data; // @[DMATop.scala 38:27:@1314.4]
  wire  csrFrontend_io_ctl_a_valid; // @[DMATop.scala 38:27:@1314.4]
  wire  csrFrontend_io_ctl_a_ready; // @[DMATop.scala 38:27:@1314.4]
  wire [2:0] csrFrontend_io_ctl_d_opcode; // @[DMATop.scala 38:27:@1314.4]
  wire [31:0] csrFrontend_io_ctl_d_data; // @[DMATop.scala 38:27:@1314.4]
  wire  csrFrontend_io_ctl_d_valid; // @[DMATop.scala 38:27:@1314.4]
  wire [3:0] csrFrontend_io_bus_addr; // @[DMATop.scala 38:27:@1314.4]
  wire [31:0] csrFrontend_io_bus_dataOut; // @[DMATop.scala 38:27:@1314.4]
  wire [31:0] csrFrontend_io_bus_dataIn; // @[DMATop.scala 38:27:@1314.4]
  wire  csrFrontend_io_bus_write; // @[DMATop.scala 38:27:@1314.4]
  wire  csrFrontend_io_bus_read; // @[DMATop.scala 38:27:@1314.4]
  wire  readerFrontend_clock; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_reset; // @[DMATop.scala 40:30:@1317.4]
  wire [31:0] readerFrontend_io_bus_a_address; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_bus_a_valid; // @[DMATop.scala 40:30:@1317.4]
  wire [31:0] readerFrontend_io_bus_d_data; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_bus_d_valid; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_bus_d_ready; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_dataIO_ready; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_dataIO_valid; // @[DMATop.scala 40:30:@1317.4]
  wire [31:0] readerFrontend_io_dataIO_bits; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_xfer_done; // @[DMATop.scala 40:30:@1317.4]
  wire [31:0] readerFrontend_io_xfer_address; // @[DMATop.scala 40:30:@1317.4]
  wire [31:0] readerFrontend_io_xfer_length; // @[DMATop.scala 40:30:@1317.4]
  wire  readerFrontend_io_xfer_valid; // @[DMATop.scala 40:30:@1317.4]
  wire  writerFrontend_clock; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_reset; // @[DMATop.scala 42:30:@1320.4]
  wire [31:0] writerFrontend_io_bus_a_address; // @[DMATop.scala 42:30:@1320.4]
  wire [31:0] writerFrontend_io_bus_a_data; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_bus_a_valid; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_bus_d_valid; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_bus_d_ready; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_dataIO_ready; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_dataIO_valid; // @[DMATop.scala 42:30:@1320.4]
  wire [31:0] writerFrontend_io_dataIO_bits; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_xfer_done; // @[DMATop.scala 42:30:@1320.4]
  wire [31:0] writerFrontend_io_xfer_address; // @[DMATop.scala 42:30:@1320.4]
  wire [31:0] writerFrontend_io_xfer_length; // @[DMATop.scala 42:30:@1320.4]
  wire  writerFrontend_io_xfer_valid; // @[DMATop.scala 42:30:@1320.4]
  wire [31:0] csr_io_csr_0_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_0_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_0_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_1_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_2_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_2_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_2_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_3_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_3_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_3_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_4_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_4_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_4_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_5_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_5_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_5_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_6_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_6_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_6_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_7_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_7_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_7_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_8_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_8_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_8_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_9_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_9_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_9_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_10_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_10_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_10_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_11_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_11_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_11_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_12_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_13_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_14_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_14_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_14_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_15_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_csr_15_dataWrite; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_csr_15_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire [3:0] csr_io_bus_addr; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_bus_dataOut; // @[DMATop.scala 44:19:@1323.4]
  wire [31:0] csr_io_bus_dataIn; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_bus_write; // @[DMATop.scala 44:19:@1323.4]
  wire  csr_io_bus_read; // @[DMATop.scala 44:19:@1323.4]
  wire  ctl_clock; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_reset; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_0_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_0_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_0_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_1_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_2_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_2_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_2_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_3_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_3_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_3_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_4_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_4_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_4_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_5_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_5_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_5_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_6_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_6_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_6_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_7_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_7_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_7_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_8_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_8_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_8_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_9_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_9_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_9_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_10_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_10_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_10_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_11_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_11_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_11_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_12_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_13_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_14_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_14_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_14_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_15_dataOut; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_csr_15_dataWrite; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_csr_15_dataIn; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_irq_readerDone; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_irq_writerDone; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_sync_readerSync; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_sync_writerSync; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_xferRead_done; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_xferRead_address; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_xferRead_length; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_xferRead_valid; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_xferWrite_done; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_xferWrite_address; // @[DMATop.scala 46:19:@1326.4]
  wire [31:0] ctl_io_xferWrite_length; // @[DMATop.scala 46:19:@1326.4]
  wire  ctl_io_xferWrite_valid; // @[DMATop.scala 46:19:@1326.4]
  wire  queue_clock; // @[Decoupled.scala 294:21:@1329.4]
  wire  queue_reset; // @[Decoupled.scala 294:21:@1329.4]
  wire  queue_io_enq_ready; // @[Decoupled.scala 294:21:@1329.4]
  wire  queue_io_enq_valid; // @[Decoupled.scala 294:21:@1329.4]
  wire [31:0] queue_io_enq_bits; // @[Decoupled.scala 294:21:@1329.4]
  wire  queue_io_deq_ready; // @[Decoupled.scala 294:21:@1329.4]
  wire  queue_io_deq_valid; // @[Decoupled.scala 294:21:@1329.4]
  wire [31:0] queue_io_deq_bits; // @[Decoupled.scala 294:21:@1329.4]
  TLULCSRTL_TL_TL csrFrontend ( // @[DMATop.scala 38:27:@1314.4]
    .clock(csrFrontend_clock),
    .reset(csrFrontend_reset),
    .io_ctl_a_opcode(csrFrontend_io_ctl_a_opcode),
    .io_ctl_a_address(csrFrontend_io_ctl_a_address),
    .io_ctl_a_data(csrFrontend_io_ctl_a_data),
    .io_ctl_a_valid(csrFrontend_io_ctl_a_valid),
    .io_ctl_a_ready(csrFrontend_io_ctl_a_ready),
    .io_ctl_d_opcode(csrFrontend_io_ctl_d_opcode),
    .io_ctl_d_data(csrFrontend_io_ctl_d_data),
    .io_ctl_d_valid(csrFrontend_io_ctl_d_valid),
    .io_bus_addr(csrFrontend_io_bus_addr),
    .io_bus_dataOut(csrFrontend_io_bus_dataOut),
    .io_bus_dataIn(csrFrontend_io_bus_dataIn),
    .io_bus_write(csrFrontend_io_bus_write),
    .io_bus_read(csrFrontend_io_bus_read)
  );
  TLULReaderTL_TL_TL readerFrontend ( // @[DMATop.scala 40:30:@1317.4]
    .clock(readerFrontend_clock),
    .reset(readerFrontend_reset),
    .io_bus_a_address(readerFrontend_io_bus_a_address),
    .io_bus_a_valid(readerFrontend_io_bus_a_valid),
    .io_bus_d_data(readerFrontend_io_bus_d_data),
    .io_bus_d_valid(readerFrontend_io_bus_d_valid),
    .io_bus_d_ready(readerFrontend_io_bus_d_ready),
    .io_dataIO_ready(readerFrontend_io_dataIO_ready),
    .io_dataIO_valid(readerFrontend_io_dataIO_valid),
    .io_dataIO_bits(readerFrontend_io_dataIO_bits),
    .io_xfer_done(readerFrontend_io_xfer_done),
    .io_xfer_address(readerFrontend_io_xfer_address),
    .io_xfer_length(readerFrontend_io_xfer_length),
    .io_xfer_valid(readerFrontend_io_xfer_valid)
  );
  TLULWriterTL_TL_TL writerFrontend ( // @[DMATop.scala 42:30:@1320.4]
    .clock(writerFrontend_clock),
    .reset(writerFrontend_reset),
    .io_bus_a_address(writerFrontend_io_bus_a_address),
    .io_bus_a_data(writerFrontend_io_bus_a_data),
    .io_bus_a_valid(writerFrontend_io_bus_a_valid),
    .io_bus_d_valid(writerFrontend_io_bus_d_valid),
    .io_bus_d_ready(writerFrontend_io_bus_d_ready),
    .io_dataIO_ready(writerFrontend_io_dataIO_ready),
    .io_dataIO_valid(writerFrontend_io_dataIO_valid),
    .io_dataIO_bits(writerFrontend_io_dataIO_bits),
    .io_xfer_done(writerFrontend_io_xfer_done),
    .io_xfer_address(writerFrontend_io_xfer_address),
    .io_xfer_length(writerFrontend_io_xfer_length),
    .io_xfer_valid(writerFrontend_io_xfer_valid)
  );
  CSRTL_TL_TL csr ( // @[DMATop.scala 44:19:@1323.4]
    .io_csr_0_dataOut(csr_io_csr_0_dataOut),
    .io_csr_0_dataWrite(csr_io_csr_0_dataWrite),
    .io_csr_0_dataIn(csr_io_csr_0_dataIn),
    .io_csr_1_dataIn(csr_io_csr_1_dataIn),
    .io_csr_2_dataOut(csr_io_csr_2_dataOut),
    .io_csr_2_dataWrite(csr_io_csr_2_dataWrite),
    .io_csr_2_dataIn(csr_io_csr_2_dataIn),
    .io_csr_3_dataOut(csr_io_csr_3_dataOut),
    .io_csr_3_dataWrite(csr_io_csr_3_dataWrite),
    .io_csr_3_dataIn(csr_io_csr_3_dataIn),
    .io_csr_4_dataOut(csr_io_csr_4_dataOut),
    .io_csr_4_dataWrite(csr_io_csr_4_dataWrite),
    .io_csr_4_dataIn(csr_io_csr_4_dataIn),
    .io_csr_5_dataOut(csr_io_csr_5_dataOut),
    .io_csr_5_dataWrite(csr_io_csr_5_dataWrite),
    .io_csr_5_dataIn(csr_io_csr_5_dataIn),
    .io_csr_6_dataOut(csr_io_csr_6_dataOut),
    .io_csr_6_dataWrite(csr_io_csr_6_dataWrite),
    .io_csr_6_dataIn(csr_io_csr_6_dataIn),
    .io_csr_7_dataOut(csr_io_csr_7_dataOut),
    .io_csr_7_dataWrite(csr_io_csr_7_dataWrite),
    .io_csr_7_dataIn(csr_io_csr_7_dataIn),
    .io_csr_8_dataOut(csr_io_csr_8_dataOut),
    .io_csr_8_dataWrite(csr_io_csr_8_dataWrite),
    .io_csr_8_dataIn(csr_io_csr_8_dataIn),
    .io_csr_9_dataOut(csr_io_csr_9_dataOut),
    .io_csr_9_dataWrite(csr_io_csr_9_dataWrite),
    .io_csr_9_dataIn(csr_io_csr_9_dataIn),
    .io_csr_10_dataOut(csr_io_csr_10_dataOut),
    .io_csr_10_dataWrite(csr_io_csr_10_dataWrite),
    .io_csr_10_dataIn(csr_io_csr_10_dataIn),
    .io_csr_11_dataOut(csr_io_csr_11_dataOut),
    .io_csr_11_dataWrite(csr_io_csr_11_dataWrite),
    .io_csr_11_dataIn(csr_io_csr_11_dataIn),
    .io_csr_12_dataIn(csr_io_csr_12_dataIn),
    .io_csr_13_dataIn(csr_io_csr_13_dataIn),
    .io_csr_14_dataOut(csr_io_csr_14_dataOut),
    .io_csr_14_dataWrite(csr_io_csr_14_dataWrite),
    .io_csr_14_dataIn(csr_io_csr_14_dataIn),
    .io_csr_15_dataOut(csr_io_csr_15_dataOut),
    .io_csr_15_dataWrite(csr_io_csr_15_dataWrite),
    .io_csr_15_dataIn(csr_io_csr_15_dataIn),
    .io_bus_addr(csr_io_bus_addr),
    .io_bus_dataOut(csr_io_bus_dataOut),
    .io_bus_dataIn(csr_io_bus_dataIn),
    .io_bus_write(csr_io_bus_write),
    .io_bus_read(csr_io_bus_read)
  );
  WorkerCSRWrapperTL_TL_TL ctl ( // @[DMATop.scala 46:19:@1326.4]
    .clock(ctl_clock),
    .reset(ctl_reset),
    .io_csr_0_dataOut(ctl_io_csr_0_dataOut),
    .io_csr_0_dataWrite(ctl_io_csr_0_dataWrite),
    .io_csr_0_dataIn(ctl_io_csr_0_dataIn),
    .io_csr_1_dataIn(ctl_io_csr_1_dataIn),
    .io_csr_2_dataOut(ctl_io_csr_2_dataOut),
    .io_csr_2_dataWrite(ctl_io_csr_2_dataWrite),
    .io_csr_2_dataIn(ctl_io_csr_2_dataIn),
    .io_csr_3_dataOut(ctl_io_csr_3_dataOut),
    .io_csr_3_dataWrite(ctl_io_csr_3_dataWrite),
    .io_csr_3_dataIn(ctl_io_csr_3_dataIn),
    .io_csr_4_dataOut(ctl_io_csr_4_dataOut),
    .io_csr_4_dataWrite(ctl_io_csr_4_dataWrite),
    .io_csr_4_dataIn(ctl_io_csr_4_dataIn),
    .io_csr_5_dataOut(ctl_io_csr_5_dataOut),
    .io_csr_5_dataWrite(ctl_io_csr_5_dataWrite),
    .io_csr_5_dataIn(ctl_io_csr_5_dataIn),
    .io_csr_6_dataOut(ctl_io_csr_6_dataOut),
    .io_csr_6_dataWrite(ctl_io_csr_6_dataWrite),
    .io_csr_6_dataIn(ctl_io_csr_6_dataIn),
    .io_csr_7_dataOut(ctl_io_csr_7_dataOut),
    .io_csr_7_dataWrite(ctl_io_csr_7_dataWrite),
    .io_csr_7_dataIn(ctl_io_csr_7_dataIn),
    .io_csr_8_dataOut(ctl_io_csr_8_dataOut),
    .io_csr_8_dataWrite(ctl_io_csr_8_dataWrite),
    .io_csr_8_dataIn(ctl_io_csr_8_dataIn),
    .io_csr_9_dataOut(ctl_io_csr_9_dataOut),
    .io_csr_9_dataWrite(ctl_io_csr_9_dataWrite),
    .io_csr_9_dataIn(ctl_io_csr_9_dataIn),
    .io_csr_10_dataOut(ctl_io_csr_10_dataOut),
    .io_csr_10_dataWrite(ctl_io_csr_10_dataWrite),
    .io_csr_10_dataIn(ctl_io_csr_10_dataIn),
    .io_csr_11_dataOut(ctl_io_csr_11_dataOut),
    .io_csr_11_dataWrite(ctl_io_csr_11_dataWrite),
    .io_csr_11_dataIn(ctl_io_csr_11_dataIn),
    .io_csr_12_dataIn(ctl_io_csr_12_dataIn),
    .io_csr_13_dataIn(ctl_io_csr_13_dataIn),
    .io_csr_14_dataOut(ctl_io_csr_14_dataOut),
    .io_csr_14_dataWrite(ctl_io_csr_14_dataWrite),
    .io_csr_14_dataIn(ctl_io_csr_14_dataIn),
    .io_csr_15_dataOut(ctl_io_csr_15_dataOut),
    .io_csr_15_dataWrite(ctl_io_csr_15_dataWrite),
    .io_csr_15_dataIn(ctl_io_csr_15_dataIn),
    .io_irq_readerDone(ctl_io_irq_readerDone),
    .io_irq_writerDone(ctl_io_irq_writerDone),
    .io_sync_readerSync(ctl_io_sync_readerSync),
    .io_sync_writerSync(ctl_io_sync_writerSync),
    .io_xferRead_done(ctl_io_xferRead_done),
    .io_xferRead_address(ctl_io_xferRead_address),
    .io_xferRead_length(ctl_io_xferRead_length),
    .io_xferRead_valid(ctl_io_xferRead_valid),
    .io_xferWrite_done(ctl_io_xferWrite_done),
    .io_xferWrite_address(ctl_io_xferWrite_address),
    .io_xferWrite_length(ctl_io_xferWrite_length),
    .io_xferWrite_valid(ctl_io_xferWrite_valid)
  );
  Queue queue ( // @[Decoupled.scala 294:21:@1329.4]
    .clock(queue_clock),
    .reset(queue_reset),
    .io_enq_ready(queue_io_enq_ready),
    .io_enq_valid(queue_io_enq_valid),
    .io_enq_bits(queue_io_enq_bits),
    .io_deq_ready(queue_io_deq_ready),
    .io_deq_valid(queue_io_deq_valid),
    .io_deq_bits(queue_io_deq_bits)
  );
  assign io_control_a_ready = csrFrontend_io_ctl_a_ready; // @[DMATop.scala 52:22:@1348.4]
  assign io_control_d_opcode = csrFrontend_io_ctl_d_opcode; // @[DMATop.scala 52:22:@1347.4]
  assign io_control_d_param = 3'h0; // @[DMATop.scala 52:22:@1346.4]
  assign io_control_d_size = 2'h2; // @[DMATop.scala 52:22:@1345.4]
  assign io_control_d_source = 4'h0; // @[DMATop.scala 52:22:@1344.4]
  assign io_control_d_sink = 1'h0; // @[DMATop.scala 52:22:@1343.4]
  assign io_control_d_denied = 1'h0; // @[DMATop.scala 52:22:@1342.4]
  assign io_control_d_data = csrFrontend_io_ctl_d_data; // @[DMATop.scala 52:22:@1341.4]
  assign io_control_d_corrupt = 1'h0; // @[DMATop.scala 52:22:@1340.4]
  assign io_control_d_valid = csrFrontend_io_ctl_d_valid; // @[DMATop.scala 52:22:@1339.4]
  assign io_read_a_opcode = 3'h4; // @[DMATop.scala 58:11:@1456.4]
  assign io_read_a_param = 3'h0; // @[DMATop.scala 58:11:@1455.4]
  assign io_read_a_size = 2'h2; // @[DMATop.scala 58:11:@1454.4]
  assign io_read_a_source = 4'h0; // @[DMATop.scala 58:11:@1453.4]
  assign io_read_a_address = readerFrontend_io_bus_a_address; // @[DMATop.scala 58:11:@1452.4]
  assign io_read_a_mask = 4'hf; // @[DMATop.scala 58:11:@1451.4]
  assign io_read_a_data = 32'h0; // @[DMATop.scala 58:11:@1450.4]
  assign io_read_a_corrupt = 1'h0; // @[DMATop.scala 58:11:@1449.4]
  assign io_read_a_valid = readerFrontend_io_bus_a_valid; // @[DMATop.scala 58:11:@1448.4]
  assign io_read_d_ready = readerFrontend_io_bus_d_ready; // @[DMATop.scala 58:11:@1437.4]
  assign io_write_a_opcode = 3'h0; // @[DMATop.scala 59:12:@1476.4]
  assign io_write_a_param = 3'h0; // @[DMATop.scala 59:12:@1475.4]
  assign io_write_a_size = 2'h2; // @[DMATop.scala 59:12:@1474.4]
  assign io_write_a_source = 4'h0; // @[DMATop.scala 59:12:@1473.4]
  assign io_write_a_address = writerFrontend_io_bus_a_address; // @[DMATop.scala 59:12:@1472.4]
  assign io_write_a_mask = 4'hf; // @[DMATop.scala 59:12:@1471.4]
  assign io_write_a_data = writerFrontend_io_bus_a_data; // @[DMATop.scala 59:12:@1470.4]
  assign io_write_a_corrupt = 1'h0; // @[DMATop.scala 59:12:@1469.4]
  assign io_write_a_valid = writerFrontend_io_bus_a_valid; // @[DMATop.scala 59:12:@1468.4]
  assign io_write_d_ready = writerFrontend_io_bus_d_ready; // @[DMATop.scala 59:12:@1457.4]
  assign io_irq_readerDone = ctl_io_irq_readerDone; // @[DMATop.scala 61:10:@1478.4]
  assign io_irq_writerDone = ctl_io_irq_writerDone; // @[DMATop.scala 61:10:@1477.4]
  assign csrFrontend_clock = clock; // @[:@1315.4]
  assign csrFrontend_reset = reset; // @[:@1316.4]
  assign csrFrontend_io_ctl_a_opcode = io_control_a_opcode; // @[DMATop.scala 52:22:@1357.4]
  assign csrFrontend_io_ctl_a_address = io_control_a_address; // @[DMATop.scala 52:22:@1353.4]
  assign csrFrontend_io_ctl_a_data = io_control_a_data; // @[DMATop.scala 52:22:@1351.4]
  assign csrFrontend_io_ctl_a_valid = io_control_a_valid; // @[DMATop.scala 52:22:@1349.4]
  assign csrFrontend_io_bus_dataIn = csr_io_bus_dataIn; // @[DMATop.scala 53:14:@1360.4]
  assign readerFrontend_clock = clock; // @[:@1318.4]
  assign readerFrontend_reset = reset; // @[:@1319.4]
  assign readerFrontend_io_bus_d_data = io_read_d_data; // @[DMATop.scala 58:11:@1440.4]
  assign readerFrontend_io_bus_d_valid = io_read_d_valid; // @[DMATop.scala 58:11:@1438.4]
  assign readerFrontend_io_dataIO_ready = queue_io_enq_ready; // @[Decoupled.scala 297:17:@1334.4]
  assign readerFrontend_io_xfer_address = ctl_io_xferRead_address; // @[DMATop.scala 55:26:@1430.4]
  assign readerFrontend_io_xfer_length = ctl_io_xferRead_length; // @[DMATop.scala 55:26:@1429.4]
  assign readerFrontend_io_xfer_valid = ctl_io_xferRead_valid; // @[DMATop.scala 55:26:@1428.4]
  assign writerFrontend_clock = clock; // @[:@1321.4]
  assign writerFrontend_reset = reset; // @[:@1322.4]
  assign writerFrontend_io_bus_d_valid = io_write_d_valid; // @[DMATop.scala 59:12:@1458.4]
  assign writerFrontend_io_dataIO_valid = queue_io_deq_valid; // @[DMATop.scala 50:9:@1336.4]
  assign writerFrontend_io_dataIO_bits = queue_io_deq_bits; // @[DMATop.scala 50:9:@1335.4]
  assign writerFrontend_io_xfer_address = ctl_io_xferWrite_address; // @[DMATop.scala 56:26:@1435.4]
  assign writerFrontend_io_xfer_length = ctl_io_xferWrite_length; // @[DMATop.scala 56:26:@1434.4]
  assign writerFrontend_io_xfer_valid = ctl_io_xferWrite_valid; // @[DMATop.scala 56:26:@1433.4]
  assign csr_io_csr_0_dataIn = ctl_io_csr_0_dataIn; // @[DMATop.scala 54:14:@1363.4]
  assign csr_io_csr_1_dataIn = ctl_io_csr_1_dataIn; // @[DMATop.scala 54:14:@1367.4]
  assign csr_io_csr_2_dataIn = ctl_io_csr_2_dataIn; // @[DMATop.scala 54:14:@1371.4]
  assign csr_io_csr_3_dataIn = ctl_io_csr_3_dataIn; // @[DMATop.scala 54:14:@1375.4]
  assign csr_io_csr_4_dataIn = ctl_io_csr_4_dataIn; // @[DMATop.scala 54:14:@1379.4]
  assign csr_io_csr_5_dataIn = ctl_io_csr_5_dataIn; // @[DMATop.scala 54:14:@1383.4]
  assign csr_io_csr_6_dataIn = ctl_io_csr_6_dataIn; // @[DMATop.scala 54:14:@1387.4]
  assign csr_io_csr_7_dataIn = ctl_io_csr_7_dataIn; // @[DMATop.scala 54:14:@1391.4]
  assign csr_io_csr_8_dataIn = ctl_io_csr_8_dataIn; // @[DMATop.scala 54:14:@1395.4]
  assign csr_io_csr_9_dataIn = ctl_io_csr_9_dataIn; // @[DMATop.scala 54:14:@1399.4]
  assign csr_io_csr_10_dataIn = ctl_io_csr_10_dataIn; // @[DMATop.scala 54:14:@1403.4]
  assign csr_io_csr_11_dataIn = ctl_io_csr_11_dataIn; // @[DMATop.scala 54:14:@1407.4]
  assign csr_io_csr_12_dataIn = ctl_io_csr_12_dataIn; // @[DMATop.scala 54:14:@1411.4]
  assign csr_io_csr_13_dataIn = ctl_io_csr_13_dataIn; // @[DMATop.scala 54:14:@1415.4]
  assign csr_io_csr_14_dataIn = ctl_io_csr_14_dataIn; // @[DMATop.scala 54:14:@1419.4]
  assign csr_io_csr_15_dataIn = ctl_io_csr_15_dataIn; // @[DMATop.scala 54:14:@1423.4]
  assign csr_io_bus_addr = csrFrontend_io_bus_addr; // @[DMATop.scala 53:14:@1362.4]
  assign csr_io_bus_dataOut = csrFrontend_io_bus_dataOut; // @[DMATop.scala 53:14:@1361.4]
  assign csr_io_bus_write = csrFrontend_io_bus_write; // @[DMATop.scala 53:14:@1359.4]
  assign csr_io_bus_read = csrFrontend_io_bus_read; // @[DMATop.scala 53:14:@1358.4]
  assign ctl_clock = clock; // @[:@1327.4]
  assign ctl_reset = reset; // @[:@1328.4]
  assign ctl_io_csr_0_dataOut = csr_io_csr_0_dataOut; // @[DMATop.scala 54:14:@1365.4]
  assign ctl_io_csr_0_dataWrite = csr_io_csr_0_dataWrite; // @[DMATop.scala 54:14:@1364.4]
  assign ctl_io_csr_2_dataOut = csr_io_csr_2_dataOut; // @[DMATop.scala 54:14:@1373.4]
  assign ctl_io_csr_2_dataWrite = csr_io_csr_2_dataWrite; // @[DMATop.scala 54:14:@1372.4]
  assign ctl_io_csr_3_dataOut = csr_io_csr_3_dataOut; // @[DMATop.scala 54:14:@1377.4]
  assign ctl_io_csr_3_dataWrite = csr_io_csr_3_dataWrite; // @[DMATop.scala 54:14:@1376.4]
  assign ctl_io_csr_4_dataOut = csr_io_csr_4_dataOut; // @[DMATop.scala 54:14:@1381.4]
  assign ctl_io_csr_4_dataWrite = csr_io_csr_4_dataWrite; // @[DMATop.scala 54:14:@1380.4]
  assign ctl_io_csr_5_dataOut = csr_io_csr_5_dataOut; // @[DMATop.scala 54:14:@1385.4]
  assign ctl_io_csr_5_dataWrite = csr_io_csr_5_dataWrite; // @[DMATop.scala 54:14:@1384.4]
  assign ctl_io_csr_6_dataOut = csr_io_csr_6_dataOut; // @[DMATop.scala 54:14:@1389.4]
  assign ctl_io_csr_6_dataWrite = csr_io_csr_6_dataWrite; // @[DMATop.scala 54:14:@1388.4]
  assign ctl_io_csr_7_dataOut = csr_io_csr_7_dataOut; // @[DMATop.scala 54:14:@1393.4]
  assign ctl_io_csr_7_dataWrite = csr_io_csr_7_dataWrite; // @[DMATop.scala 54:14:@1392.4]
  assign ctl_io_csr_8_dataOut = csr_io_csr_8_dataOut; // @[DMATop.scala 54:14:@1397.4]
  assign ctl_io_csr_8_dataWrite = csr_io_csr_8_dataWrite; // @[DMATop.scala 54:14:@1396.4]
  assign ctl_io_csr_9_dataOut = csr_io_csr_9_dataOut; // @[DMATop.scala 54:14:@1401.4]
  assign ctl_io_csr_9_dataWrite = csr_io_csr_9_dataWrite; // @[DMATop.scala 54:14:@1400.4]
  assign ctl_io_csr_10_dataOut = csr_io_csr_10_dataOut; // @[DMATop.scala 54:14:@1405.4]
  assign ctl_io_csr_10_dataWrite = csr_io_csr_10_dataWrite; // @[DMATop.scala 54:14:@1404.4]
  assign ctl_io_csr_11_dataOut = csr_io_csr_11_dataOut; // @[DMATop.scala 54:14:@1409.4]
  assign ctl_io_csr_11_dataWrite = csr_io_csr_11_dataWrite; // @[DMATop.scala 54:14:@1408.4]
  assign ctl_io_csr_14_dataOut = csr_io_csr_14_dataOut; // @[DMATop.scala 54:14:@1421.4]
  assign ctl_io_csr_14_dataWrite = csr_io_csr_14_dataWrite; // @[DMATop.scala 54:14:@1420.4]
  assign ctl_io_csr_15_dataOut = csr_io_csr_15_dataOut; // @[DMATop.scala 54:14:@1425.4]
  assign ctl_io_csr_15_dataWrite = csr_io_csr_15_dataWrite; // @[DMATop.scala 54:14:@1424.4]
  assign ctl_io_sync_readerSync = io_sync_readerSync; // @[DMATop.scala 62:11:@1480.4]
  assign ctl_io_sync_writerSync = io_sync_writerSync; // @[DMATop.scala 62:11:@1479.4]
  assign ctl_io_xferRead_done = readerFrontend_io_xfer_done; // @[DMATop.scala 55:26:@1431.4]
  assign ctl_io_xferWrite_done = writerFrontend_io_xfer_done; // @[DMATop.scala 56:26:@1436.4]
  assign queue_clock = clock; // @[:@1330.4]
  assign queue_reset = reset; // @[:@1331.4]
  assign queue_io_enq_valid = readerFrontend_io_dataIO_valid; // @[Decoupled.scala 295:22:@1332.4]
  assign queue_io_enq_bits = readerFrontend_io_dataIO_bits; // @[Decoupled.scala 296:21:@1333.4]
  assign queue_io_deq_ready = writerFrontend_io_dataIO_ready; // @[DMATop.scala 50:9:@1337.4]
endmodule
