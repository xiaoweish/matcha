//------------------------------------------------
// Open source headers should come here
//------------------------------------------------
//
// This module implements the D-Mem inside the Vector Core Top Level
//
// This memory can be accessed either by the TL-UL Device port or by the VC
// itself

module vc_dmem
  import vc_pkg::*;
  import vc_top_reg_pkg::*;
  (
    input logic                   rst,
    input logic                   clk,

    // TLUL Interfaces
    input  tlul_pkg::tl_h2d_t     tl_mem_i,
    output tlul_pkg::tl_d2h_t     tl_mem_o,

    // CSR Interface to initialize the memory
    input vc_top_reg2hw_init_start_reg_t   start_reg,
    input vc_top_reg2hw_init_end_reg_t     end_reg,
    output vc_top_reg2hw_init_status_reg_t status_reg,

    // CSR Signals
    input logic [DMemRows-1:0]    bank_enable,
    output logic [DMemRows-1:0]   access_error,

    // VC Core Read
    input logic                   r_a_valid,
    input logic [DMemAw-1:0]      r_addr,
    input logic                   r_size,  // 0: 32b, 1: 512b

    output logic                  r_d_valid,
    output logic [VcDw-1:0]       r_data,

    // VC Core Write
    input logic                   w_valid,
    input logic [DMemAw-1:0]      w_addr,
    input logic                   w_size,  // 0: 32b, 1: 512b
    input logic [VcDw-1:0]        w_data,
    input logic [VcDb-1:0]        w_wen,
    output logic                  w_ready
  );

  // TL-UL A Channel
  logic                   a_valid;
  logic [DMemAw-1:0]      a_address;
  tlul_pkg::tl_a_op_e     a_opcode;
  logic [TlSizeWd-1:0]    a_size;
  logic [TlDw-1:0]        a_data;

  logic                   a_ready;

    // TL-UL D Channel
  logic                   d_valid;
  tlul_pkg::tl_d_op_e     d_opcode;
  logic [TlDw-1:0]        d_data;

  logic                   d_ready;  // Ignored for now

  // Data buses to the physical macros
  logic [DMemRows-1:0][DMemCols-1:0][DMemMacroWidth-1:0] wdata, rdata;

  // Address bus to the macros
  logic [DMemRows-1:0][DMemCols-1:0][DMemMacroAw-1:0] addr;

  // Enable and Rd/Wr Signal to the macro
  logic [DMemRows-1:0][DMemCols-1:0] enable, rd0wr1;

  logic [$clog2(DMemRows)-1:0] vc_r_row, vc_w_row, a_row;
  logic [$clog2(DMemCols)-1:0] vc_r_col, vc_w_col, a_col;

  // Flop the row and col info to select read data
  logic [$clog2(DMemRows)-1:0] vc_row_r, a_row_r;
  logic [$clog2(DMemCols)-1:0] vc_col_r, a_col_r;
  logic                        vc_size_r;

  // Module to arbitrate TLUL and CSR based initialization operations
  vc_mem_init #(.MemAw(DMemAw)) mem_init (
    .rst,
    .clk,

    .tl_mem_i,
    .tl_mem_o,

    .start_addr  (start_reg.address),
    .end_addr    (end_reg.address),
    .valid       (end_reg.valid && start_reg.imem_dmem_sel),

    .init_pending(status_reg.init_pending),
    .init_done   (status_reg.init_done),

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

    // Get the row, col numbers for the 3 requests
    vc_r_row = r_addr[21:19];
    vc_w_row = w_addr[21:19];
    a_row    = a_address[21:19];

    vc_r_col = r_addr[5:2];
    vc_w_col = w_addr[5:2];
    a_col    = a_address[5:2];

    // VC Read have highest priority
    if ( r_a_valid && !r_size ) begin
      enable[vc_r_row][vc_r_col] = 1'b1;
      addr[vc_r_row][vc_r_col] = r_addr[18:6];
    end
    else if ( r_a_valid && r_size ) begin
      enable[vc_r_row] = '1;      // Enable entire row
      addr[vc_r_row] = {DMemCols{r_addr[18:6]}};
    end

    // VC Writes can be issued if there is no read to this bank
    if ( w_valid && !w_size && !enable[vc_w_row][vc_w_col] ) begin
      w_ready = 1'b1;
      enable[vc_w_row][vc_w_col] = 1'b1;
      rd0wr1[vc_w_row][vc_w_col] = 1'b1;
      addr[vc_r_row][vc_r_col] = w_addr[18:6];
      wdata[vc_r_row][vc_r_col] = w_data[31:0];  // TODO(visanand): Is the data lower 32bit?
    end
    else if ( w_valid && w_size && ~|enable[vc_w_row] ) begin
      w_ready = 1'b1;
      enable[vc_w_row] = '1;
      rd0wr1[vc_w_row] = '1;
      addr[vc_w_row] = {DMemCols{w_addr[18:6]}};
      wdata[vc_w_row] = w_data;
    end

    // TL-UL Operation
    if ( a_valid && !enable[a_row][a_col] ) begin
      a_ready = 1'b1;
      enable[a_row][a_col] = 1'b1;
      rd0wr1[a_row][a_col] = (a_opcode == Get) ? 1'b0 : 1'b1;
      addr[a_row][a_col] = a_address[18:6];
      wdata[a_row][a_col] = w_data;  // can do this even for a read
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
    vc_col_r <= vc_r_col;
    vc_size_r <= r_size;

    // Flop the TLUL read info
    a_row_r <= a_row;
    a_col_r <= a_col;

  end

  // Drive the r_data, d_data based on floped size, row, col
  always_comb begin
    r_data = rdata[vc_row_r];

    d_data = rdata[a_row_r][a_col_r];
  end

  // Instantiate the physical memory macros
  for (genvar row=0; row < DMemRows; row++) begin : gen_rows
    wire row_clock = clk && bank_enable[row];
    assign access_error[row] = !bank_enable[row] && |enable[row];
    for (genvar col=0; col < DMemCols; col++) begin : gen_cols
      ram_1rw # (
                .DEPTH ( DMemMacroDepth ),
                .WIDTH ( DMemMacroWidth )
              ) mem_inst (
                .clock  ( row_clock ),       // Add clock gating later
                .addr   ( addr[row][col] ),
                .enable ( enable[row][col] ),
                .wr     ( rd0wr1[row][col] ),
                .wen    ( w_wen[col*DMemMacroBytes +: DMemMacroBytes] ),
                .wdata  ( wdata[row][col] ),

                .rdata  ( rdata[row][col] )
              );
    end
  end

endmodule

