// vector arithmetic unit with 64 lanes
// TODO: use operand gating (or "operand latching") to reduce unnecessary
// switching activity whenever this unit is not used.

module rv32iv_vec_arith import rv32iv::*; (
  // inputs
  input  instr_t       instr,
  input  vlen_t        vs1_data, vs2_data,
  input  vlen_t        vd_data0, vd_data1, vd_data2, vd_data3,
  input  logic [XLEN-1:0]   rs1_data,  // TODO: only the lower 8 bits are used right now
  input  logic [4:0]   imm5,  // note that the immediate value equals the rs1 field

  // vtype and vl CSR
  input vtype_t           vtype,
  input logic [VL_WD-1:0] vl,

  // outputs
  output vlen_t        vec_perm,
  output vlen_t [1:0]  vd_data,
  output vlen_t        vec_arith0, vec_arith1, vec_arith2, vec_arith3
);

// shorthands
`define VEC_ARITH3TO0 {vec_arith3[`LANE], vec_arith2[`LANE], vec_arith1[`LANE], vec_arith0[`LANE]}
`define VD_DATA3TO0 {vd_data3[`LANE], vd_data2[`LANE], vd_data1[`LANE], vd_data0[`LANE]}
// note: each lane (MAC-unit) has a 32-bit output. Byte 0 of each lane is mapped onto
// vec_arith0, byte 1 is mapped onto vec_arith1, ... This mapping would be like SLEN = 8 in
// the RVV standard, but that might not be supported (TODO: review this)

logic  first;   // Bit to identify first vs second operation in a WV instruction
assign first = 1'b1;  // TODO(visanand): Need to identify first vs second round

logic sum_16b;  // TODO (pbf) : added as placeholder

always_comb begin
  unique case (instr)
    VADD_VV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e32) begin
            vec_arith0.data_32b[i] = vs1_data.data_32b[i] + vs2_data.data_32b[i];
          end
          else if (vtype.vsew == e16) begin
            vec_arith0.data_16b[i] = vs1_data.data_16b[i] + vs2_data.data_16b[i];
          end
          else begin
            vec_arith0.data_8b[i] = vs1_data.data_8b[i] + vs2_data.data_8b[i];
          end
        end
      end
    end

    VADD_VX: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e32) begin
            vec_arith0.data_32b[i] = rs1_data + vs2_data.data_32b[i];
          end
          else if (vtype.vsew == e16) begin
            vec_arith0.data_16b[i] = rs1_data[15:0] + vs2_data.data_16b[i];
          end
          else begin
            vec_arith0.data_8b[i] = rs1_data[7:0] + vs2_data.data_8b[i];
          end
        end
      end
    end

    VADD_VI: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e32) begin
            vec_arith0.data_32b[i] = imm5 + vs2_data.data_32b[i];
          end
          else if (vtype.vsew == e16) begin
            vec_arith0.data_16b[i] = imm5 + vs2_data.data_16b[i];
          end
          else begin
            vec_arith0.data_8b[i] = imm5 + vs2_data.data_8b[i];
          end
        end
      end
    end

    VMAX_VX: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew]) )begin
          if (vtype.vsew == e32) begin
            vec_arith0.data_32b[i] = $signed(rs1_data) > $signed(vs2_data.data_32b[i]) ?
                                                 rs1_data : vs2_data.data_32b[i];
          end
          else if (vtype.vsew == e16) begin
            vec_arith0.data_16b[i] = $signed(rs1_data[15:0]) > $signed(vs2_data.data_16b[i]) ?
                                                 rs1_data[15:0] : vs2_data.data_16b[i];
          end
          else begin
            vec_arith0.data_8b[i] = ($signed(rs1_data[7:0]) > $signed(vs2_data.data_8b[i])) ?
                                                 rs1_data[7:0]  : vs2_data.data_8b[i];
          end
        end
      end
    end

    VMAX_VV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e32) begin
            vec_arith0.data_32b[i] = ($signed(vs1_data.data_32b[i]) >
                                                 $signed(vs2_data.data_32b[i])) ?
                                                 vs1_data.data_32b[i] : vs2_data.data_32b[i];
          end
          else if (vtype.vsew == e16) begin
            vec_arith0.data_16b[i] = ($signed(vs1_data.data_16b[i]) >
                                                 $signed(vs2_data.data_16b[i])) ?
                                                 vs1_data.data_16b[i] : vs2_data.data_16b[i];
          end
          else begin
            vec_arith0.data_8b[i] = ($signed(rs1_data[7:0]) > $signed(vs2_data.data_8b[i])) ?
                                                 rs1_data[7:0]  : vs2_data.data_8b[i];
          end
        end
      end
    end

    VWADDU_VV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[i/16].data_32b[i%16] = vs2_data.data_16b[i] + vs1_data.data_16b[i];
          end
          else if (vtype.vsew == e8) begin
            vd_data[i/32].data_16b[i%32] = vs2_data.data_8b[i] + vs1_data.data_8b[i];
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    VWADD_VV: begin
      // TODO(visanand): Check if LHS needs to be declared as signed for
      // this instruction
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[i/16].data_32b[i%16] = signed'(vs2_data.data_16b[i]) +
                                              signed'(vs1_data.data_16b[i]);
          end
          else if (vtype.vsew == e8) begin
            vd_data[i/32].data_16b[i%32] = signed'(vs2_data.data_8b[i]) +
                                              signed'(vs1_data.data_8b[i]);
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    VWMULU_VV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[i/16].data_32b[i%16] = vs2_data.data_16b[i] * vs1_data.data_16b[i];
          end
          else if (vtype.vsew == e8) begin
            vd_data[i/32].data_16b[i%32] = vs2_data.data_8b[i] * vs1_data.data_8b[i];
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    VWMULU_VX: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[i/16].data_32b[i%16] = vs2_data.data_16b[i] * rs1_data[15:0];
          end
          else if (vtype.vsew == e8) begin
            vd_data[i/32].data_16b[i%32] = vs2_data.data_8b[i] * rs1_data[7:0];
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    VWMUL_VV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[i/16].data_32b[i%16] = signed'(vs2_data.data_16b[i]) *
                                              signed'(vs1_data.data_16b[i]);
          end
          else if (vtype.vsew == e8) begin
            vd_data[i/32].data_16b[i%32] = signed'(vs2_data.data_8b[i]) *
                                              signed'(vs1_data.data_8b[i]);
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    VWMUL_VX: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[i/16].data_32b[i%16] = signed'(vs2_data.data_16b[i]) *
                                              signed'(rs1_data[15:0]);
          end
          else if (vtype.vsew == e8) begin
            vd_data[i/32].data_16b[i%32] = signed'(vs2_data.data_8b[i]) *
                                              signed'(rs1_data[7:0]);
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    //---------------------------------------------------------------------------------
    // These two instructions will take 2 clocks to complete
    // For first round, vs2_data is from op.src2, vd_data goes to op.dst
    // For second round vs2_data is from 1+op.src2, vd_data goes to 1+op.dst
    VWADDU_WV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / 2*SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[0].data_32b[i%16] = vs2_data.data_32b[i%16] +
                                               vs1_data.data_16b[first ? i : 16+i];
          end
          else if (vtype.vsew == e8) begin
            vd_data[0].data_16b[i%32] = vs2_data.data_16b[i%32] +
                                               vs1_data.data_8b[first ? i : 32+i];
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end

    end

    VWADD_WV: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / 2*SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            vd_data[0].data_32b[i%16] = signed'(vs2_data.data_32b[i%16]) +
                                       (first ? signed'(vs1_data.data_16b[i]) :
                                                signed'(vs1_data.data_16b[i+16]));
          end
          else if (vtype.vsew == e8) begin
            vd_data[0].data_16b[i%32] = signed'(vs2_data.data_8b[i]) +
                                       (first ? signed'(vs1_data.data_8b[i]) :
                                                signed'(vs1_data.data_8b[32+i]));
          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

    //---------------------------------------------------------------------------------

    VWREDSUM_VS: begin
      for (int i=0; i < VLEN/8; i++) begin
        if (i < (VLEN / 2*SEW[vtype.vsew])) begin
          if (vtype.vsew == e16) begin
            sum_16b = '1;  // TODO: Added by pbf so it can compile through.
          end
          else if (vtype.vsew == e8) begin
            sum_16b = '0;


          end
          //else begin  // TODO(visanand): Add assertion and error flag
          //`ASSERT(0)
          //end
        end
      end
    end

  endcase

  for (int i = 0; i < 64; i++) begin
    unique case (instr)
      // TODO: we don't need full VEC_ARITH3TO0 output for all instructions, but only vec_arithhh0

      // TODO: double-check the signed/unsigned, below vmax is for signed only

      VMACC_VV: `VEC_ARITH3TO0 = vs1_data[`LANE] * vs2_data[`LANE] + `VD_DATA3TO0;

      default : `VEC_ARITH3TO0 = vs1_data[`LANE] + vs2_data[`LANE];
    endcase
  end
end

// Code copied over from rv32iv_vec_perm
always_comb begin
  for (int i = 0; i < 64; i++) begin
    unique case (instr)
      // spec: vrgather.vv vd, vs2, vs1, vm # vd[i] = (vs1[i] >= VLMAX) ? 0 : vs2[vs1[i]];
      VRGATHER_VV: vec_perm.data_8b[i] = (vs1_data.data_8b[i] >= 8'd64) ? '0 :
                                           vs2_data.data_8b[ vs1_data.data_8b[i] ];

      // spec: vrgather.vx vd, vs2, rs1, vm # vd[i] = (x[rs1] >= VLMAX) ? 0 : vs2[x[rs1]]
      VRGATHER_VX: vec_perm.data_8b[i] = (rs1_data[7:0] >= 8'd64) ? '0 :
                                     vs2_data.data_8b[rs1_data[7:0]];

      // spec: vrgather.vi vd, vs2, uimm, vm # vd[i] = (uimm >= VLMAX) ? 0 : vs2[uimm]
      // note that imm5 is only 5 bits, but VLMAX is 64, so we would need 6 bits to address
      // all 64 elements. TODO: this instruction might be actually useless because it only
      // can address 32 of the 64 elements
      default: vec_perm.data_8b[i] = vs2_data.data_8b[imm5];
    endcase
  end
end

endmodule
