//------------------------------------------------
// Open source headers should come here
//------------------------------------------------
//
// This module implements the I-Mem inside the Vector Core Top Level
//
// This memory can be accessed either by the TL-UL Device port or by the VC
// itself

module vc_imem
  import vc_pkg::*;
  import vc_top_reg_pkg::*;
  (
    input logic                 rst,
    input logic                 clk,

    // TLUL Interfaces
    input  tlul_pkg::tl_h2d_t   tl_mem_i,
    output tlul_pkg::tl_d2h_t   tl_mem_o,

    // CSR Interface to initialize the memory
    input vc_top_reg2hw_init_start_reg_t   start_reg,
    input vc_top_reg2hw_init_end_reg_t     end_reg,
    output vc_top_reg2hw_init_status_reg_t status_reg,

    // CSR Signals
    input logic [IMemRows-1:0]  bank_enable,
    output logic [IMemRows-1:0] access_error,

    // VC Core Read
    input logic                   r_a_valid,
    input logic [IMemAw-1:0]      r_addr,

    output logic                  r_d_valid,
    output logic [31:0]           r_data,

    // VC Core Write
    input logic                   w_valid,
    input logic [IMemAw-1:0]      w_addr,
    input logic [31:0]            w_data,
    output logic                  w_ready
  );

  logic                   a_valid;
  logic [IMemAw-1:0]      a_address;
  tlul_pkg::tl_a_op_e     a_opcode;
  logic [TlSizeWd-1:0]    a_size;
  logic [TlDw-1:0]        a_data;

  logic                   a_ready;

  // TL-UL D Channel
  logic                   d_valid;
  tlul_pkg::tl_d_op_e     d_opcode;
  logic [TlDw-1:0]        d_data;

  logic                   d_ready;  // Ignored for now

  logic                   init_pending;
  logic                   init_done;

  // Data buses to the physical macros
  logic [IMemRows-1:0][IMemMacroWidth-1:0] wdata, rdata;

  // Address bus to the macros
  logic [IMemRows-1:0][IMemMacroAw-1:0] addr;

  // Enable and Rd/Wr Signal to the macro
  logic [IMemRows-1:0] enable, rd0wr1;

  logic [$clog2(IMemRows)-1:0] vc_r_row, vc_w_row, a_row;

  // Flop the row info to select read data
  logic [$clog2(IMemRows)-1:0] vc_row_r, a_row_r;

  // Module to arbitrate TLUL and CSR based initialization operations
  vc_mem_init #(.MemAw(IMemAw)) mem_init (
    .rst,
    .clk,

    .tl_mem_i,
    .tl_mem_o,

    .start_addr (start_reg.address),
    .end_addr   (end_reg.address),
    .valid      (end_reg.valid && !start_reg.imem_dmem_sel),

    .init_pending(),
    .init_done(),

    .a_valid,
    .a_address,
    .a_opcode,
    .a_size,
    .a_data,
    .a_ready,
    .d_valid,
    .d_opcode,
    .d_data,
    .d_ready
  );

  // Logic to arbitrate for each physical memory bank
  always_comb begin
    enable = '0;
    rd0wr1 = '0;
    addr   = '0;
    wdata  = '0;

    w_ready = 1'b0;
    a_ready = 1'b0;

    // Get the row numbers for the 3 requests
    vc_r_row = r_addr[16:15];
    vc_w_row = w_addr[16:15];
    a_row    = a_address[16:15];

    // VC Read have highest priority
    if ( r_a_valid ) begin
      enable[vc_r_row] = 1'b1;
      addr[vc_r_row] = r_addr[14:2];
    end

    // VC Writes can be issued if there is no read to this bank
    if ( w_valid && !enable[vc_w_row] ) begin
      w_ready = 1'b1;
      enable[vc_w_row] = 1'b1;
      rd0wr1[vc_w_row] = 1'b1;
      addr[vc_r_row] = w_addr[14:2];
      wdata[vc_r_row] = w_data[31:0];  // TODO(visanand): Is the data lower 32bit?
    end

    // TL-UL Operation
    if ( a_valid && !enable[a_row] ) begin
      a_ready = 1'b1;
      enable[a_row] = 1'b1;
      rd0wr1[a_row] = (a_opcode == tlul_pkg::Get) ? 1'b0 : 1'b1;
      addr[a_row] = a_address[14:2];
      wdata[a_row] = w_data;  // can do this even for a read
    end
  end

  // Logic to drive the d_valid and d_opcode
  always_ff @ (posedge clk) begin
    if ( rst ) begin
      d_valid <= 1'b0;
      d_opcode <= tlul_pkg::AccessAck;
      r_d_valid <= 1'b0;
    end
    else begin
      d_valid <= 1'b0;
      if ( a_valid && a_ready ) begin
        d_valid <= 1'b1;
        d_opcode <= (a_opcode == tlul_pkg::Get) ? tlul_pkg::AccessAckData : tlul_pkg::AccessAck;
      end

      r_d_valid <= r_a_valid;
    end

    // Flop the VC read info
    vc_row_r <= vc_r_row;

    // Flop the TLUL read info
    a_row_r <= a_row;
  end

  // Drive the r_data, d_data based on floped size, row
  always_comb begin
    r_data = rdata[vc_row_r];
    d_data = rdata[a_row_r];
  end

  // Instantiate the physical memory macros
  for (genvar row=0; row < IMemRows; row++) begin : gen_rows
      wire row_clock = clk && bank_enable[row];
      assign access_error[row] = !bank_enable[row] && enable[row];

      ram_1rw # (
                .DEPTH ( IMemMacroDepth ),
                .WIDTH ( IMemMacroWidth )
              ) mem_inst (
                .clock  ( row_clock ),
                .addr   ( addr[row]),
                .enable ( enable[row]),
                .wr     ( rd0wr1[row]),
                .wen    ( '1 ),
                .wdata  ( wdata[row]),

                .rdata  ( rdata[row])
              );
  end

endmodule

