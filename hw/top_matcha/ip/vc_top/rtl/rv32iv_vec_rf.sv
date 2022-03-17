// Register File

module rv32iv_vec_rf import rv32iv::*; (
  input  logic         clk,
  input  logic         rst,
  input  op_t          op,  // ri lint_check_waive INPUT_NOT_READ HIER_BRANCH_NOT_READ
  input s_word_t       rs1_data,
  input s_word_t       rs2_data,
  // write port
  input  logic [VLEN-1:0] vec_dmem,
  input  logic [VLEN-1:0] vec_arith0, vec_arith1, vec_arith2, vec_arith3,
  input  logic [VLEN-1:0] vec_perm,
  // read ports
  output logic [VLEN-1:0] vs1_data, vs2_data,
  output logic [VLEN-1:0] vd_data0, vd_data1, vd_data2, vd_data3
);

// TODO(visanand): Need to change the code to handle vec_dmem coming one clk
// later
//-------------------------------------------------------------------------
// input MUX for write port
//-------------------------------------------------------------------------
logic         dmem_ld_nxt;
logic [VLEN-1:0] wdata;
logic [3:0]   wr_en;  // bit 0 is for 'op.dest', bits [3:1] are for vmacc instructions
always_comb begin
  dmem_ld_nxt = 1'b0;
  unique case (op.instr)
    VLBU_V : begin
      {wr_en, wdata} = {4'd1, vec_dmem};
      dmem_ld_nxt = 1'b1;
    end
    VADD_VV,
    VMAX_VX:  {wr_en, wdata} = {4'd1, vec_arith0};
    VMACC_VV: {wr_en, wdata} = {4'hf, vec_arith0};

    //VMV_V_V:  {wr_en, wdata} = {4'd1, vs1_data}; // TODO: alternatively, go through ALU for VMV
    // TODO: instead of above line, we use a non-standard impl hack for now
    // so that the upper 3 registers of the accumulators are set to 0. So specifically:
    // v[op.dest] = v[op.src1]; v[op.dest+1] = 0; v[op.dest+2] = 0; v[op.dest+3] = 0;
    VMV_V_V:  {wr_en, wdata} = {4'hf, vs1_data}; // TODO: alternatively, go through ALU for VMV

    VRGATHER_VV,
    VRGATHER_VX,
    VRGATHER_VI: {wr_en, wdata} = {4'd1, vec_perm};

    // TODO: add more instructions here
    default:  {wr_en, wdata} = {4'd0, vec_arith0};
  endcase
end

//-------------------------------------------------------------------------
// write to register file
//-------------------------------------------------------------------------

// register-file with 32 registers (each register is VLEN bits wide)
logic [31:0][VLEN-1:0] vrf;

logic         dmem_ld;
op_t          op_d;

// write to register file
always_ff @(posedge clk) begin
  op_d <= op;
  dmem_ld <= dmem_ld_nxt;

  if (wr_en[0] & !dmem_ld_nxt) begin
    vrf[op.dest] <= wdata;
  end

  if (dmem_ld) begin
    vrf[op_d.dest] <= vec_dmem;
  end

  // TODO: below is for non-standard implementation of VMV_V_V (see above comments):
  // v[op.dest] = v[op.src1]; v[op.dest+1] = 0; v[op.dest+2] = 0; v[op.dest+3] = 0;
  if (wr_en[1]) vrf[4 * op.dest[4:2] + 1] <= (op.instr == VMV_V_V) ? '0 : vec_arith1;
  if (wr_en[2]) vrf[4 * op.dest[4:2] + 2] <= (op.instr == VMV_V_V) ? '0 : vec_arith2;
  if (wr_en[3]) vrf[4 * op.dest[4:2] + 3] <= (op.instr == VMV_V_V) ? '0 : vec_arith3;

  // Reset the Vector Register file to default value
  if (rst) begin
    for (int i=0; i < 32; i++) begin
      vrf[i] <= '0;
    end
  end
end

//-------------------------------------------------------------------------
// read ports
//-------------------------------------------------------------------------

logic [31:0][VLEN-1:0] vrf_int;

// Optimize for area later
always_comb begin
  vrf_int = vrf;

  // Bypass the reg which is being written in this cycle
  if (dmem_ld)
    vrf_int[op_d.dest] = vec_dmem;

  vs1_data = vrf_int[op.src1];
  vs2_data = vrf_int[op.src2];
end
// above code is functionally equivalent to below (but above is lower area):


// one-hot MUX for vd_data0,1,2,3 (one-hot MUX is smaller than MUX-tree)
// for (bit [1:0] i = 2'h0, i <= 2'h3, i++) begin
//   vd_data[i] = rd_int[{op_dest[4:2], i}];
// end
//assign vd_data0 = vrf_int[{op_dest[4:2], 2'b00}];
//assign vd_data1 = vrf_int[{op_dest[4:2], 2'b01}];
//assign vd_data2 = vrf_int[{op_dest[4:2], 2'b10}];
//assign vd_data3 = vrf_int[{op_dest[4:2], 2'b11}];
logic [7:0] vd_onehot;
always_comb begin
  vd_onehot = 1'b1 << op.dest[4:2];
  for (int ii = 0; ii < 8; ii++) begin
    vd_data0 = ({VLEN{vd_onehot[ii]}} & vrf_int[4*ii])   | ((ii == 0) ? '0 : vd_data0);
    vd_data1 = ({VLEN{vd_onehot[ii]}} & vrf_int[4*ii+1]) | ((ii == 0) ? '0 : vd_data1);
    vd_data2 = ({VLEN{vd_onehot[ii]}} & vrf_int[4*ii+2]) | ((ii == 0) ? '0 : vd_data2);
    vd_data3 = ({VLEN{vd_onehot[ii]}} & vrf_int[4*ii+3]) | ((ii == 0) ? '0 : vd_data3);
  end
end
// above code is functionally equivalent to below (but above is lower area):
//   vd_data0 = vrf[4 * op.dest[4:2]];
//   vd_data1 = vrf[4 * op.dest[4:2] + 1];
//   vd_data2 = vrf[4 * op.dest[4:2] + 2];
//   vd_data3 = vrf[4 * op.dest[4:2] + 3];

//-------------------------------------------------------------------------
// for waveform debug only, TODO: remove it eventually
//-------------------------------------------------------------------------
logic [VLEN-1:0] v0,v1,v2,v3,v4,v5,v6,v7;  // ri lint_check_waive NOT_READ
assign {v0,v1,v2,v3,v4,v5,v6,v7} = {vrf_int[0],
                                    vrf_int[1],
                                    vrf_int[2],
                                    vrf_int[3],
                                    vrf_int[4],
                                    vrf_int[5],
                                    vrf_int[6],
                                    vrf_int[7]};

endmodule
