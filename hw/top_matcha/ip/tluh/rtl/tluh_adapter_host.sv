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
// tlul_adapter (Host adapter) converts basic req/grant/rvalid into TL-UL interface. If
// MAX_REQS == 1 it is purely combinational logic. If MAX_REQS > 1 flops are required.
//
// The host driving the adapter is responsible for ensuring it doesn't have more requests in flight
// than the specified MAX_REQS.
//
// The outgoing address is always word aligned. The access size is always the word size (as
// specified by TL_DW). For write accesses that occupy all lanes the operation is PutFullData,
// otherwise it is PutPartialData, mask is generated from be_i. For reads all lanes are enabled as
// required by TL-UL (every bit in mask set).
//
// When MAX_REQS > 1 tlul_adapter_host does not do anything to order responses from the TL-UL
// interface which could return them out of order. It is the host's responsibility to either only
// have outstanding requests to an address space it knows will return responses in order or to not
// care about out of order responses (note that if read data is returned out of order there is no
// way to determine this).


/*
  * TLUH Adapter originally lowRISC's TLUL adapter. Stripped down without CDC fifos,
  * added opcodes, and intended to be used fully combinationally, hence recipient is
  * tasked with burst transaction management.
  *
*/
`include "prim_assert.sv"

module tluh_adapter_host
  import tlul_pkg::*;
  import smc_pkg::*;
  import prim_mubi_pkg::mubi4_t;
#(
  parameter int unsigned MAX_REQS = 1,
  parameter bit EnableDataIntgGen = 0
) (

  input clk_i,
  input rst_ni,

  input                              req_i,
  output logic                       gnt_o,
  input  logic [top_pkg::TL_AW-1:0]  addr_i,
  input  logic [4:0]                 we_i,
  input  logic [top_pkg::TL_DW-1:0]  wdata_i,
  input  logic [DataIntgWidth-1:0]   wdata_intg_i,
  input  logic [top_pkg::TL_DBW-1:0] be_i,
  input  mubi4_t                     instr_type_i,

  output logic                       valid_o,
  output logic [top_pkg::TL_DW-1:0]  rdata_o,
  output logic [DataIntgWidth-1:0]   rdata_intg_o,
  output logic                       err_o,
  output logic                       intg_err_o,

  // TLUH Interface
  output tl_h2d_t                    tl_o,
  input  tl_d2h_t                    tl_i

);
  localparam int WordSize = $clog2(top_pkg::TL_DBW);

  logic [top_pkg::TL_AIW-1:0] tl_source;
  logic [top_pkg::TL_DBW-1:0] tl_be;
  tl_h2d_t                    tl_out;
  tl_d2h_t                    tl_in;


  // TLUH support signals
  data_cmd_e   data_cmd;
  tl_a_op_e    a_opcode_int;
  logic [2:0]  a_param_int;


  // Explicitly ignore unused fields of tl_i
  logic unused_tl_i_fields;
  assign unused_tl_i_fields = ^{tl_i.d_opcode, tl_i.d_param,
                                tl_i.d_size, tl_i.d_source, tl_i.d_sink,
                                tl_i.d_user};


  if (MAX_REQS == 1) begin : g_single_req
    assign tl_source = '0;
  end else begin : g_multiple_reqs
    localparam int ReqNumW  = $clog2(MAX_REQS);
    localparam int unsigned MaxSource = MAX_REQS - 1;

    logic [ReqNumW-1:0] source_d;
    logic [ReqNumW-1:0] source_q;

    always_ff @(posedge clk_i or negedge rst_ni) begin
      if (!rst_ni) begin
        source_q <= '0;
      end else begin
        source_q <= source_d;
      end
    end

    always_comb begin
      source_d = source_q;

      if (req_i && gnt_o) begin
        if (source_q == MaxSource[ReqNumW-1:0]) begin
          source_d = '0;
        end else  begin
          source_d = source_q + 1;
        end
      end
    end

    assign tl_source = top_pkg::TL_AIW'(source_q);
  end

  assign data_cmd = data_cmd_e'({we_i});

  // For TL-UL Get opcode all active bytes must have their mask bit set, so all reads get all tl_be
  // bits set. For writes the supplied be_i is used as the mask.
  assign tl_be = (data_cmd == LOAD) ? {top_pkg::TL_DBW{1'b1}} : be_i;

  always_comb begin
    a_opcode_int = Get;
    a_param_int  = 3'h0;

    // We currently don't use Intent opcode
    unique case (data_cmd)
      LOAD: begin
        a_opcode_int = Get;
        a_param_int  = 3'h0;
      end
      STORE: begin
        a_opcode_int = (&be_i) ? PutFullData : PutPartialData;
        a_param_int  = 3'h0;
      end
      AMO_RMW_MIN: begin
        a_opcode_int = ArithmeticData;
        a_param_int  = Min;
      end
      AMO_RMW_MAX: begin
        a_opcode_int = ArithmeticData;
        a_param_int  = Max;
      end
      AMO_RMW_MINU: begin
        a_opcode_int = ArithmeticData;
        a_param_int  = MinU;
      end
      AMO_RMW_MAXU: begin
        a_opcode_int = ArithmeticData;
        a_param_int  = MaxU;
      end
      AMO_RMW_ADD: begin
        a_opcode_int = ArithmeticData;
        a_param_int  = Add;
      end
      AMO_RMW_XOR: begin
        a_opcode_int = LogicalData;
        a_param_int  = Xor;
      end
      AMO_RMW_OR: begin
        a_opcode_int = LogicalData;
        a_param_int  = Or;
      end
      AMO_RMW_AND: begin
        a_opcode_int = LogicalData;
        a_param_int  = And;
      end
      AMO_RMW_SWAP: begin
        a_opcode_int = LogicalData;
        a_param_int  = Swap;
      end
      default: begin
        a_opcode_int = Get;
        a_param_int  = 3'h0;
      end
    endcase
  end

  // Addresses are assumed to be word-aligned, and the bottom bits are ignored
  logic unused_addr_bottom_bits;
  assign unused_addr_bottom_bits = ^addr_i[WordSize-1:0];

  assign tl_out = '{
    a_valid:   req_i,
    a_opcode:  a_opcode_int,
    a_param:   a_param_int,
    a_size:    top_pkg::TL_SZW'(WordSize),
    a_mask:    tl_be,
    a_source:  tl_source,
    a_address: {addr_i[31:WordSize], {WordSize{1'b0}}},
    a_data:    wdata_i,
    a_user:    '{default: '0, data_intg: wdata_intg_i, instr_type: instr_type_i},
    d_ready:   1'b1
  };

  tlul_cmd_intg_gen #(.EnableDataIntgGen (EnableDataIntgGen)) u_cmd_intg_gen (
    .tl_i(tl_out),
    .tl_o(tl_o)
  );



  // Construct core-side signals
  assign gnt_o        = tl_i.a_ready;
  assign valid_o      = tl_i.d_valid;
  assign rdata_o      = tl_i.d_data;
  assign rdata_intg_o = tl_i.d_user.data_intg;

  // Since we connect the tluh_adapter directly to SRAM, we  use
  // a rsp intg generator which will be checked immediately after.

  // TODO(hoangm): Move SMC prim_ram_1p_adv into an sram_ctrl or instantiate
  // tlul_rsp_intg_gen in top_matcha with note to layout near SRAM.
  tlul_rsp_intg_gen #(.EnableDataIntgGen (EnableDataIntgGen)) u_rsp_intg_gen (
    .tl_i,
    .tl_o(tl_in)
  );

  logic intg_err;
  tlul_rsp_intg_chk u_rsp_chk (
    .tl_i (tl_in),
    .err_o(intg_err)
  );

  logic intg_err_q;
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      intg_err_q <= '0;
    end else if (intg_err) begin
      intg_err_q <= 1'b1;
    end
  end

  assign err_o      = tl_i.d_error | intg_err;

  assign intg_err_o = intg_err_q | intg_err;


`ifdef INC_ASSERT
  localparam int OutstandingReqCntW =
    (MAX_REQS == 2 ** $clog2(MAX_REQS)) ? $clog2(MAX_REQS) + 1 : $clog2(MAX_REQS);

  logic [OutstandingReqCntW-1:0] outstanding_reqs_q;
  logic [OutstandingReqCntW-1:0] outstanding_reqs_d;

  always_comb begin
    outstanding_reqs_d = outstanding_reqs_q;

    if ((req_i && gnt_o) && !valid_o) begin
      outstanding_reqs_d = outstanding_reqs_q + 1;
    end else if (!(req_i && gnt_o) && valid_o) begin
      outstanding_reqs_d = outstanding_reqs_q - 1;
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      outstanding_reqs_q <= '0;
    end else begin
      outstanding_reqs_q <= outstanding_reqs_d;
    end
  end

  `ASSERT(DontExceeedMaxReqs, req_i |-> outstanding_reqs_d <= MAX_REQS)
  `ASSERT(ArithmeticDataValid, (tl_o.a_opcode == ArithmeticData) |-> tl_o.a_param inside {
    Min, Max, MinU, MaxU, Add})
  `ASSERT(LogicalDataValid, (tl_o.a_opcode == LogicalData) |-> tl_o.a_param inside {
    Xor, Or, And, Swap})
`endif
endmodule
