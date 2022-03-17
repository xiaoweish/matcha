// scalar ALU

module rv32iv_alu import rv32iv::*; (
  // inputs
  input  op_t     op,  // ri lint_check_waive INPUT_NOT_READ HIER_BRANCH_NOT_READ
  input  s_word_t rs1_data, rs2_data,
  input  u_word_t pc,
  // outputs
  output s_word_t alu,
  output logic    jump
);

s_word_t op2; // operand 2 of ALU

// generate "alu" output
always_comb begin
  // operand 2 equals rs2_dat or imm: it's imm if instr. ends in "I" or "IU"
  op2 = (op.instr inside {ADDI, ANDI, ORI, XORI, SLLI, SRLI, SRAI, SLTI, SLTIU}) ?
        op.imm : rs2_data;

  // generate 32-bit alu output
  unique case (op.instr)
    // arithmetic
    ADD, ADDI: alu = rs1_data + op2;
    SUB:       alu = rs1_data - rs2_data;

    // shift
    // TODO: double check math by running RV compliance test suite
    SLL, SLLI: alu = rs1_data <<  $unsigned(op2[4:0]);
    SRL, SRLI: alu = rs1_data >>  $unsigned(op2[4:0]);
    SRA, SRAI: alu = rs1_data >>> $unsigned(op2[4:0]);

    // logical
    AND_, ANDI: alu = rs1_data & op2;
    OR_,  ORI:  alu = rs1_data | op2;
    XOR_, XORI: alu = rs1_data ^ op2;

    // set-less-than instructions
    SLT,  SLTI:  alu = ($signed(rs1_data)   < $signed(op2))   ? 32'd1 : '0;
    SLTU, SLTIU: alu = ($unsigned(rs1_data) < $unsigned(op2)) ? 32'd1 : '0;
    // TODO: double-check above line, per spec it says use the sign-extended
    // immediate value as an unsigned value for comparison, which seems weird

    // jump and branch instructions (addition for PC)
    AUIPC, BEQ, BNE, BLT, BGE, BLTU, BGEU, JAL: alu = pc + op.imm;

    default: alu = rs1_data + op.imm;  // this includes JALR and all loads & stores
  endcase
end

// generate jump signal for PC
// IMPROVEME: the comparisons could be generated from the adder results, such as:
// BEQ: jump = (alu == '0); etc...  see IBEX code for more details on this. But
// it's also possible that the synthesis tool might be smart enough to do this already.
always_comb
  unique case (op.instr)
    BEQ:       jump = (rs1_data == rs2_data);
    BNE:       jump = (rs1_data != rs2_data);
    BLT:       jump = ($signed(rs1_data)   <  $signed(rs2_data));
    BGE:       jump = ($signed(rs1_data)   >= $signed(rs2_data));
    BLTU:      jump = ($unsigned(rs1_data) <  $unsigned(rs2_data));
    BGEU:      jump = ($unsigned(rs1_data) >= $unsigned(rs2_data));
    JAL, JALR: jump = '1;
    default:   jump = '0;
  endcase

endmodule
