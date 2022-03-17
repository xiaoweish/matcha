// vector permute unit with 64 lanes
// TODO: use operand gating (or "operand latching") to reduce unnecessary
// switching activity whenever this unit is not used.

module rv32iv_vec_perm import rv32iv::*; (
  // inputs
  input  instr_t       instr,
  input  logic [511:0] vs1_data, vs2_data,
  input  logic [7:0]   rs1_data,  // TODO: only the lower 8 bits are used right now
  input  logic [4:0]   imm5,  // note that the immediate value equals the rs1 field
  // outputs
  output logic [511:0] vec_perm
);

always_comb
  for (int i = 0; i < 64; i++)
    unique case (instr)
      // spec: vrgather.vv vd, vs2, vs1, vm # vd[i] = (vs1[i] >= VLMAX) ? 0 : vs2[vs1[i]];
      VRGATHER_VV: vec_perm[`LANE] = (vs1_data[`LANE] >= 8'd64) ? '0 :
                                      vs2_data[8 * vs1_data[`LANE] +: 8];

      // spec: vrgather.vx vd, vs2, rs1, vm # vd[i] = (x[rs1] >= VLMAX) ? 0 : vs2[x[rs1]]
      VRGATHER_VX: vec_perm[`LANE] = (rs1_data >= 8'd64) ? '0 :
                                     vs2_data[8 * rs1_data +: 8];

      // spec: vrgather.vi vd, vs2, uimm, vm # vd[i] = (uimm >= VLMAX) ? 0 : vs2[uimm]
      // note that imm5 is only 5 bits, but VLMAX is 64, so we would need 6 bits to address
      // all 64 elements. TODO: this instruction might be actually useless because it only
      // can address 32 of the 64 elements
      default: vec_perm[`LANE] = vs2_data[8 * imm5 +: 8];
    endcase

// TODO: add slide1up and slide1down instructions here!

endmodule
