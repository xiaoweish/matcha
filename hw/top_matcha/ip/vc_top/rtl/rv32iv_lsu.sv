// LSU (load/store unit). It contains the DMEM (data-memory).

module rv32iv_lsu import rv32iv::*; (
  input  logic         clk,
  input  instr_t       instr,
  // address inputs (byte address)
  input  logic [31:0]  rs1_data,
  input  logic [31:0]  alu,
  // write port
  input  logic [31:0]  sca_wdata,  // sca = 'scalar'; vec = 'vector'
  input  logic [511:0] vec_wdata,
  // read port
  output logic [31:0]  sca_rdata,
  // D-MEM interface
  output logic         dmem_en,
  output logic         dmem_sca_en,
  output logic         dmem_rden,
  output logic [31:0]  dmem_addr,
  output logic [63:0]  dmem_wen,  // byte-wise write enable
  output logic [511:0] dmem_wdata,
  input  logic [511:0] dmem_rdata
);

// address = rs1_data for vector load/store; and ALU output for scalar load/store
logic [31:0] addr, addr_d;
assign addr = (instr inside {VSB_V, VLBU_V}) ? rs1_data : alu;

// conversions for scalar loads and stores
logic sca_wr_en;

// TODO: need to sync this up with rv32i_lsu for scalar load/store instructions
always_comb begin
  // write (aka store)
  unique case (instr)
    SB:      dmem_wen = 1'b1 << addr[5:0];
    SH:      dmem_wen = 2'b11 << {addr[5:1], 1'b0};
    SW:      dmem_wen = 4'b1111 << {addr[5:2], 2'b00};
    VSB_V:   dmem_wen = {64{1'b1}};
    default: dmem_wen = '0;
  endcase
  // TODO: note, per standard, we need to support misaligned accesses, such as
  // non-4B-aligned Word accesses, and non-2B aligned Half-word accesses
  // TODO: change word_en to dmem_wen to support SB and SH
  sca_wr_en = instr inside {SB, SH, SW};  // store instructions
  dmem_wdata = sca_wr_en ? {16{sca_wdata}} : vec_wdata; // TODO: double-check this

  // read (aka load)
  //sca_rdata = dmem_rdata[ addr[5:0] * 32 +: 32 ];  // TODO: byte, word, etc.
  sca_rdata = dmem_rdata[ addr_d[5:2] * 32 +: 32 ];  // TODO: byte, word, etc.

  // drive address output
  dmem_addr = addr;

  // Enable for D-Mem access
  dmem_en = instr inside {SB, SH, SW,            // Scalar Store
                          VSB_V,                 // Vecrot Store
                          LB, LH, LW, LBU, LHU,  // Scalar Load
                          VLBU_V};               // Vector Load

  dmem_sca_en = instr inside {SB, SH, SW,            // Scalar Store
                              LB, LH, LW, LBU, LHU}; // Scalar Load

  dmem_rden = instr inside {LB, LH, LW, LBU, LHU,  // Scalar Load
                            VLBU_V};               // Vector Load

end

// Flop the address
always_ff @(posedge clk) begin
  addr_d <= addr;
end


endmodule
