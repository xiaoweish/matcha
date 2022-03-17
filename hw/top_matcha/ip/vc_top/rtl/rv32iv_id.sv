// Instruction decoder

module rv32iv_id import rv32iv::*; (
  // IMEM data
  input  u_word_t imem,  // incoming 32-bit RV32I instruction
  // decoder output
  output op_t     op
);

// use B-type to extract fields from the 32-bit instruction
logic [2:0] unused_funct3;

// below is copied from Table 24.2 of standard
// "Volume I: RISC-V Unprivileged ISA V20191214-draft"
// see also https://github.com/riscv/riscv-opcodes/blob/master/opcodes-rv32i
// and for RVV instructions, see
// https://github.com/riscv/riscv-opcodes/blob/master/opcodes-rvv
itype_t itype;
always_comb begin
  op = '0;  // Initialize
  {op.src2, op.src1, unused_funct3, op.dest} = imem[31-7 : 7];

  unique casez (imem)
    {7'd?,       5'd?, 5'd?, 3'd?,   5'd?, 7'b0110111}: {itype,op.iclass,op.instr} = {U, SC, LUI};
    {7'd?,       5'd?, 5'd?, 3'd?,   5'd?, 7'b0010111}: {itype,op.iclass,op.instr} = {U, SC, AUIPC};
    {7'd?,       5'd?, 5'd?, 3'd?,   5'd?, 7'b1101111}: {itype,op.iclass,op.instr} = {J, SC, JAL};
    {7'd?,       5'd?, 5'd?, 3'b000, 5'd?, 7'b1100111}: {itype,op.iclass,op.instr} = {I, SC, JALR};
    {7'd?,       5'd?, 5'd?, 3'b000, 5'd?, 7'b1100011}: {itype,op.iclass,op.instr} = {B, SC, BEQ};
    {7'd?,       5'd?, 5'd?, 3'b001, 5'd?, 7'b1100011}: {itype,op.iclass,op.instr} = {B, SC, BNE};
    {7'd?,       5'd?, 5'd?, 3'b100, 5'd?, 7'b1100011}: {itype,op.iclass,op.instr} = {B, SC, BLT};
    {7'd?,       5'd?, 5'd?, 3'b101, 5'd?, 7'b1100011}: {itype,op.iclass,op.instr} = {B, SC, BGE};
    {7'd?,       5'd?, 5'd?, 3'b110, 5'd?, 7'b1100011}: {itype,op.iclass,op.instr} = {B, SC, BLTU};
    {7'd?,       5'd?, 5'd?, 3'b111, 5'd?, 7'b1100011}: {itype,op.iclass,op.instr} = {B, SC, BGEU};
    {7'd?,       5'd?, 5'd?, 3'b000, 5'd?, 7'b0000011}: {itype,op.iclass,op.instr} = {I, SC, LB};
    {7'd?,       5'd?, 5'd?, 3'b001, 5'd?, 7'b0000011}: {itype,op.iclass,op.instr} = {I, SC, LH};
    {7'd?,       5'd?, 5'd?, 3'b010, 5'd?, 7'b0000011}: {itype,op.iclass,op.instr} = {I, SC, LW};
    {7'd?,       5'd?, 5'd?, 3'b100, 5'd?, 7'b0000011}: {itype,op.iclass,op.instr} = {I, SC, LBU};
    {7'd?,       5'd?, 5'd?, 3'b101, 5'd?, 7'b0000011}: {itype,op.iclass,op.instr} = {I, SC, LHU};
    {7'd?,       5'd?, 5'd?, 3'b000, 5'd?, 7'b0100011}: {itype,op.iclass,op.instr} = {S, SC, SB};
    {7'd?,       5'd?, 5'd?, 3'b001, 5'd?, 7'b0100011}: {itype,op.iclass,op.instr} = {S, SC, SH};
    {7'd?,       5'd?, 5'd?, 3'b010, 5'd?, 7'b0100011}: {itype,op.iclass,op.instr} = {S, SC, SW};
    {7'd?,       5'd?, 5'd?, 3'b000, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, ADDI};
    {7'd?,       5'd?, 5'd?, 3'b010, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, SLTI};
    {7'd?,       5'd?, 5'd?, 3'b011, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, SLTIU};
    {7'd?,       5'd?, 5'd?, 3'b100, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, XORI};
    {7'd?,       5'd?, 5'd?, 3'b110, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, ORI};
    {7'd?,       5'd?, 5'd?, 3'b111, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, ANDI};
    {7'b0000000, 5'd?, 5'd?, 3'b001, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, SLLI};
    {7'b0000000, 5'd?, 5'd?, 3'b101, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, SRLI};
    {7'b0100000, 5'd?, 5'd?, 3'b101, 5'd?, 7'b0010011}: {itype,op.iclass,op.instr} = {I, SC, SRAI};
    {7'b0000000, 5'd?, 5'd?, 3'b000, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, ADD};
    {7'b0100000, 5'd?, 5'd?, 3'b000, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, SUB};
    {7'b0000000, 5'd?, 5'd?, 3'b001, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, SLL};
    {7'b0000000, 5'd?, 5'd?, 3'b010, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, SLT};
    {7'b0000000, 5'd?, 5'd?, 3'b011, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, SLTU};
    {7'b0000000, 5'd?, 5'd?, 3'b100, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, XOR_};
    {7'b0000000, 5'd?, 5'd?, 3'b101, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, SRL};
    {7'b0100000, 5'd?, 5'd?, 3'b101, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, SRA};
    {7'b0000000, 5'd?, 5'd?, 3'b110, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, OR_};
    {7'b0000000, 5'd?, 5'd?, 3'b111, 5'd?, 7'b0110011}: {itype,op.iclass,op.instr} = {R, SC, AND_};
    {7'd?,       5'd?, 5'd?, 3'b000, 5'd?, 7'b0001111}: {itype,op.iclass,op.instr} = {I, SC, FENCE};
    {7'b0000000, 5'd0, 5'd0, 3'b000, 5'd0, 7'b1110011}: {itype,op.iclass,op.instr} = {I, SC, ECALL};
    {7'b0000000, 5'd1, 5'd0, 3'b000, 5'd0, 7'b1110011}: {itype,op.iclass,op.instr} = {I, SC, EBREAK};

    // vector extension (TODO: double-check encodings)
    // see here: https://github.com/riscv/riscv-opcodes/blob/master/opcodes-rvv
    // TODO: which type should we use here? Perhaps create a new type for vector instr?
    // for now, set itype = S so that rd_en is not enabled!
    // vadd.vv         31..26=0x00 vm vs2 vs1 14..12=0x0 vd 6..0=0x57
    {6'h00, 1'b?, 5'd?, 5'd?, 3'b000, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VA, VADD_VV};
    // vadd.vx        31..26=0x00 vm vs2 rs1 14..12=0x4 vd 6..0=0x57
    {6'h00, 1'b?, 5'd?, 5'd?, 3'b100, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VA, VADD_VX};
    // vadd.vi        31..26=0x00 vm vs2 simm5 14..12=0x3 vd 6..0=0x57
    {6'h00, 1'b?, 5'd?, 5'd?, 3'b011, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VA, VADD_VI};

    {6'b101101, 1'b?, 5'd?, 5'd?, 3'b010, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VA, VMACC_VV};

    // vmax.vx        31..26=0x07 vm vs2 rs1 14..12=0x4 vd 6..0=0x57
    {6'b000111, 1'b?, 5'd?, 5'd?, 3'b100, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VA, VMAX_VX};
    // vmax.vv         31..26=0x07 vm vs2 vs1 14..12=0x0 vd 6..0=0x57
    {6'b000111, 1'b?, 5'd?, 5'd?, 3'b000, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VA, VMAX_VV};

    // vwaddu.vv      31..26=0x30 vm vs2 vs1 14..12=0x2 vd 6..0=0x57
    {6'h30, 1'b?, 5'd?, 5'd?, 3'h2, 5'd?, 7'h57}: {itype,op.iclass,op.instr} = {S, VA, VWADDU_VV};
    // vwadd.vv       31..26=0x31 vm vs2 vs1 14..12=0x2 vd 6..0=0x57
    {6'h31, 1'b?, 5'd?, 5'd?, 3'h2, 5'd?, 7'h57}: {itype,op.iclass,op.instr} = {S, VA, VWADD_VV};
    // vwaddu.wv      31..26=0x34 vm vs2 vs1 14..12=0x2 vd 6..0=0x57
    {6'h34, 1'b?, 5'd?, 5'd?, 3'h2, 5'd?, 7'h57}: {itype,op.iclass,op.instr} = {S, VA, VWADDU_WV};
    // vwadd.wv       31..26=0x35 vm vs2 vs1 14..12=0x2 vd 6..0=0x57
    {6'h35, 1'b?, 5'd?, 5'd?, 3'h2, 5'd?, 7'h57}: {itype,op.iclass,op.instr} = {S, VA, VWADD_WV};

    // vwmul.vv       31..26=0x3b vm vs2 vs1 14..12=0x2 vd 6..0=0x57
    {6'h3b, 1'b?, 5'd?, 5'd?, 3'h2, 5'd?, 7'h57}: {itype, op.iclass, op.instr} = {S, VA, VWMUL_VV};
    // vwmulu.vv      31..26=0x38 vm vs2 vs1 14..12=0x2 vd 6..0=0x57
    {6'h38, 1'b?, 5'd?, 5'd?, 3'h2, 5'd?, 7'h57}: {itype, op.iclass, op.instr} = {S, VA, VWMULU_VV};
    // vwmulu.vx      31..26=0x38 vm vs2 rs1 14..12=0x6 vd 6..0=0x57
    {6'h38, 1'b?, 5'd?, 5'd?, 3'h6, 5'd?, 7'h57}: {itype, op.iclass, op.instr} = {S, VA, VWMULU_VX};
    // vwmul.vx       31..26=0x3b vm vs2 rs1 14..12=0x6 vd 6..0=0x57
    {6'h3b, 1'b?, 5'd?, 5'd?, 3'h6, 5'd?, 7'h57}: {itype, op.iclass, op.instr} = {S, VA, VWMUL_VX};

    // vwmulsu.vx     31..26=0x3a vm vs2 rs1 14..12=0x6 vd 6..0=0x57
    // NOT SUPPORTED
    //
    // vwredsum.vs    31..26=0x31 vm vs2 vs1 14..12=0x0 vd 6..0=0x57
    {6'h31, 1'b?, 5'd?, 5'd?, 3'h0, 5'd?, 7'h57}: {itype, op.iclass, op.instr} = {S, VA, VWREDSUM_VS};

    {7'b000000?, 5'd?, 5'd?, 3'b000, 5'd?, 7'b0000111}: {itype,op.iclass,op.instr} = {S, VM, VLBU_V};
    {7'b000000?, 5'd?, 5'd?, 3'b000, 5'd?, 7'b0100111}: {itype,op.iclass,op.instr} = {S, VM, VSB_V};
    {7'b010111?, 5'd?, 5'd?, 3'b000, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VP, VMV_V_V};
    {7'b001100?, 5'd?, 5'd?, 3'b000, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VP, VRGATHER_VV};
    {7'b001100?, 5'd?, 5'd?, 3'b100, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VP, VRGATHER_VX};
    {7'b001100?, 5'd?, 5'd?, 3'b011, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VP, VRGATHER_VI}; // TODO: immediate value
    {7'b001110?, 5'd?, 5'd?, 3'b110, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VP, VSLIDE1UP_VX};
    {7'b001111?, 5'd?, 5'd?, 3'b110, 5'd?, 7'b1010111}: {itype,op.iclass,op.instr} = {S, VP, VSLIDE1DOWN_VX};

    // Vector Conguration Instructions
    {1'b0,  11'h?, 5'h?, 3'b111, 5'h?, 7'b1010111}:     {itype,op.iclass,op.instr} = {I, VC, VSETVLI};
    {2'b11, 10'h?, 5'h?, 3'b111, 5'h?, 7'b1010111}:     {itype,op.iclass,op.instr} = {I, VC, VSETIVLI};
    {1'b1, 6'h0, 5'h?, 5'h?, 3'h7, 5'h?, 7'b1010111}:   {itype,op.iclass,op.instr} = {I, VC, VSETVL};
    default: {itype,op.iclass,op.instr} = {S, SC, ILLEGAL};  // unsupported instruction
  endcase

  // generate immediate value based on the instruction type,
  // below is copied from Figure 2.4 of standard.
  unique case (itype)
    I:       op.imm = $signed(imem[31:20]);
    S:       op.imm = $signed({imem[31:25], imem[11:7]});
    B:       op.imm = $signed({imem[31], imem[7], imem[30:25], imem[11:8], 1'd0});
    U:       op.imm = $signed({imem[31:12], 12'd0});
    default: op.imm = $signed({imem[31], imem[19:12], imem[20], imem[30:21], 1'd0});
  endcase

  // op.d_en is 1 if op.dest != 0 and itype is R, I, U, J and not FENCE, ECALL, EBREAK
  op.d_en = (op.dest != '0) && (itype inside {R, I, U, J})
            && !(op.instr inside {FENCE, ECALL, EBREAK});

  // Vector mask enable
  op.vm = imem[25];
end

// for debug only, TODO: add assertion here and raise an interrupt
logic illegal;  // ri lint_check_waive NOT_READ
assign illegal = (op.instr == ILLEGAL);

endmodule
