//
// Open source header goes here
//
// This modules performs initialization of memory based on CSR programming
// It arbitrates between a TLUL interface and any pending initialization and
// presents a TLUL interface to the memory modules
//
module vc_mem_init import vc_pkg::*;
  #(parameter int MemAw=17)
  (
  input logic       rst,
  input logic       clk,

  // TLUL Interfaces
  input  tlul_pkg::tl_h2d_t  tl_mem_i,
  output tlul_pkg::tl_d2h_t  tl_mem_o,

  input logic [21:0]         start_addr,
  input logic [21:0]         end_addr,
  input logic                valid,

  output logic               init_pending,
  output logic               init_done,

  // Interface to Memory module
  output logic                a_valid,
  output logic [MemAw-1:0]    a_address,
  output tlul_pkg::tl_a_op_e  a_opcode,
  output logic [TlSizeWd-1:0] a_size,
  output logic [TlDw-1:0]     a_data,

  input logic                 a_ready,

  input logic                 d_valid,
  input tlul_pkg::tl_d_op_e   d_opcode,
  input logic [TlDw-1:0]      d_data,

  output logic                d_ready   // Ignored for now
);

logic [MemAw-1:0]      init_addr;

always_comb begin
  tl_mem_o = '0;
  tl_mem_o.d_opcode = d_opcode;
  tl_mem_o.d_param  = tl_mem_i.a_param;
  tl_mem_o.d_size   = tl_mem_i.a_size;
  tl_mem_o.d_source = tl_mem_i.a_source;
  tl_mem_o.d_sink   = '0; // TODO(visanand): What is this for?
  tl_mem_o.d_data   = d_data;
  tl_mem_o.d_user   = tl_mem_i.a_user;

  d_ready = !init_pending && tl_mem_i.d_ready;

  if ( init_pending ) begin
    a_valid = 1'b1;
    a_address = init_addr;
    a_opcode = tlul_pkg::PutFullData;
    a_size = '0; // TODO(visanand):: What is the encoding for this?
    a_data = '0;
  end
  else begin
    a_valid   = tl_mem_i.a_valid;
    a_address = tl_mem_i.a_address;
    a_opcode  = tl_mem_i.a_opcode;
    a_size    = tl_mem_i.a_size;
    a_data    = tl_mem_i.a_data;

    tl_mem_o.a_ready = a_ready;
    tl_mem_o.d_valid = d_valid;
  end
end

always_ff @(posedge clk) begin
  // Set the init pending
  if ( !init_done && !init_pending && valid ) begin
    init_pending <= 1'b1;
    init_addr    <= start_addr;
  end
  else if ( init_pending && a_ready ) begin
    if ( init_addr == end_addr ) begin
      init_pending <= 1'b0;
      init_done    <= 1'b1;
    end
    else begin
      init_addr <= init_addr + 4;
    end
  end

  // Reset the control signals
  if (rst) begin
    init_pending <= 1'b0;
    init_done    <= 1'b0;
  end
end

endmodule

