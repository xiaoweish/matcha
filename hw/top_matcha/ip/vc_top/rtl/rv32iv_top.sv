// toplevel of rv32iv core

module rv32iv_top import rv32iv::*; (
  input  logic         clk, rst,

  input vc_top_reg_pkg::vc_top_reg2hw_ctrl_reg_t ctrl,

  // I-MEM interface
  output logic [31:0]  imem_addr,
  input  logic [31:0]  imem,
  // D-MEM interface
  output logic         dmem_en,
  output logic         dmem_sca_en,
  output logic         dmem_rden,
  output logic [31:0]  dmem_addr,
  output logic [63:0]  dmem_wen,
  output logic [511:0] dmem_wdata,
  input  logic [511:0] dmem_rdata
);

logic  clk_int;    // Internal clock
logic  rst_int;    // Internal reset

// vtype and vl CSR
vtype_t                     vtype;
logic [$clog2(VLMAX+1)-1:0] vl;

assign clk_int = clk && !ctrl.freeze;
assign rst_int = rst || ctrl.vc_reset;  // TODO: Currently Not Used

// I-MEM is 64 KiB. D-MEM is only 64 KiB. Memory map is as follows:
//
//  address range         | map
// ------------------------------------
//  0        ... 0x0_ffff | I-MEM (64 KiB)
//  0x1_0000 ... 0x1_ffff | D-MEM (64 KiB)

//-------------------------------------------------------------------------
// ID (instruction decoder)
//-------------------------------------------------------------------------
op_t op;

rv32iv_id rv32iv_id (
  // input
  .imem,
  // decoder output
  .op
);

//-------------------------------------------------------------------------
// PC
//-------------------------------------------------------------------------
logic [XLEN-1:0] alu;  // driven by ALU
u_word_t pc, pc_nxt, pc_plus4;
logic    jump;  // driven by ALU

rv32iv_pc rv32iv_pc (
  .clk (clk_int),
  .rst (rst_int),
  .pc_start ({15'h0, ctrl.pc_start}),

  // inputs
  .alu,
  .jump,
  // outputs
  .pc,
  .pc_nxt,
  .pc_plus4
);

assign imem_addr = {pc_nxt[31:2], 2'h0};

//-------------------------------------------------------------------------
// Scalar Regfile
//-------------------------------------------------------------------------
logic [XLEN-1:0] rs1_data, rs2_data, dmem;

rv32iv_rf rv32iv_rf (
  .clk (clk_int),
  .rst (rst_int),    // TODO(this can be reset or clear)
  .op,
  // write inputs
  .alu,
  .pc_plus4,
  .dmem,
  .valid (1'b1),    // TODO(use for bubbles)
  .vtype,
  .vl,
  // read outputs
  .rs1_data,
  .rs2_data
);

//-------------------------------------------------------------------------
// Scalar ALU
//-------------------------------------------------------------------------
rv32iv_alu rv32iv_alu (
  // inputs
  .op,
  .rs1_data,
  .rs2_data,
  .pc,
  // outputs
  .alu,
  .jump
);

//-------------------------------------------------------------------------
// Vector Regfile: comment out for now due to incompleted design.
//-------------------------------------------------------------------------

/*
logic [511:0] vs1_data, vs2_data, vec_arith0, vec_arith1, vec_arith2, vec_arith3,
              vec_perm, vd_data0, vd_data1, vd_data2, vd_data3;

rv32iv_vec_rf rv32iv_vec_rf (
  .clk (clk_int),
  .rst (rst_int),
  .op,
  .rs1_data,
  .rs2_data,
  // write inputs
  .vec_arith0,
  .vec_arith1,
  .vec_arith2,
  .vec_arith3,
  .vec_perm,
  .vec_dmem  (dmem_rdata),
  // read outputs
  .vs1_data,
  .vs2_data,
  .vd_data0,
  .vd_data1,
  .vd_data2,
  .vd_data3
);


//-------------------------------------------------------------------------
// Vector Arithmetic Unit
//-------------------------------------------------------------------------
rv32iv_vec_arith rv32iv_vec_arith (
  // inputs
  .instr    (op.instr),
  .imm5     (op.src1), // note that the immediate value equals the 'rs1' field
  .vs1_data,
  .vs2_data,
  .rs1_data,
  .vd_data0,
  .vd_data1,
  .vd_data2,
  .vd_data3,

  .vtype,
  .vl,

  // outputs
  .vec_perm,
  .vec_arith0,
  .vec_arith1,
  .vec_arith2,
  .vec_arith3
);
*/

//-------------------------------------------------------------------------
// LSU (load store unit), the LSU contains the D-MEM (data memory)
//-------------------------------------------------------------------------
rv32iv_lsu rv32iv_lsu (
  .clk (clk_int),
  .instr     (op.instr),
  // address inputs (byte address)
  .rs1_data  (rs1_data[15:0]),
  .alu,
  // write port
  .sca_wdata (rs2_data),
  .vec_wdata (vd_data0),  // for vector-store instr, 'vd' defines the source (TODO: check it)
  // read port
  .sca_rdata (dmem),
  // D-MEM interface
  .dmem_en,
  .dmem_sca_en,
  .dmem_rden,
  .dmem_addr,
  .dmem_wen,
  .dmem_wdata,
  .dmem_rdata
);

endmodule
