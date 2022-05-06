// Register File
// Add reset

module rv32iv_rf import rv32iv::*; (
  input  logic                       clk,
  input  logic                       rst,
  input  op_t                        op,
  input  logic                       valid,   // for flow control
  // write port
  input  logic [XLEN-1:0]            alu, dmem,
  input  u_word_t                    pc_plus4,
  // read ports
  output logic [XLEN-1:0]            rs1_data, rs2_data,

  // vtype and vl CSR
  output vtype_t                     vtype,
  output logic [VL_WD-1:0]           vl
);

op_t                                 op_d;   // 1 clk delayed op

// input MUX for write port
logic [XLEN-1:0]                     wdata;
logic                                dmem_ld_nxt, dmem_ld;

vtype_t                              vtype_nxt;
logic [VL_WD-1:0]                    vl_nxt;
logic [VL_WD-1:0]                    vlmax_nxt;


always_comb begin
  dmem_ld_nxt = 1'b0;
  wdata = '0;

  unique case (op.instr)
    LB, LH, LW, LBU, LHU: dmem_ld_nxt = 1'b1; //wdata = dmem;
    LUI                 : wdata = op.imm;
    JAL, JALR           : wdata = pc_plus4;
    VSETVLI, VSETIVLI, VSETVL: wdata[VL_WD-1:0] = vl_nxt;
    default             : wdata = alu; // covers all ALU instructions
  endcase
end

// register-file with 31 registers (each register is 32 bits wide)
//s_word_t x [1:31];
logic [31:0][XLEN-1:0] x;

// write to register file
always_ff @(posedge clk) begin
  // On reset clear all the registers
  if (rst) begin
    x <= '0;
  end
  else begin
    // TODO(visanand): For now add a 2 write port for stores. Optimize this later
    if (dmem_ld) begin
      x[op_d.dest] <= dmem;
    end

    // Not sure if this is possible, if a load from dmem to a reg is followed
    // by a write to same reg, then the latter should win. Keep this line after
    // the delayed write from dmem
    if (op.d_en && !dmem_ld_nxt) begin
      x[op.dest] <= wdata;
    end
  end

  // constant wires tied to 0
  op_d <= op;
  dmem_ld <= dmem_ld_nxt;

  // x[0] is always '0. Force synthesis to implement as constant
  x[0] <= '0;
end

//-------------------------------------------------------------------------
// Vector CSR logic
//-------------------------------------------------------------------------
logic [XLEN-1:0] avl;
always_comb begin
  vl_nxt    = vl;
  vtype_nxt = vtype;

  if (op.instr inside {VSETVLI, VSETIVLI}) begin
    vtype_nxt = op.imm[7:0];
  end
  else if (op.instr == VSETVL) begin
    vtype_nxt = x[op.src2][7:0];
  end

  // Set VLMAX value based on new lmul and sew values
  vlmax_nxt = VLEN / 8;
  case ({vtype_nxt.vlmul, vtype_nxt.vsew})
    {m1, e8}:  vlmax_nxt =     VLEN / 8;
    {m1, e16}: vlmax_nxt =     VLEN / 16;
    {m1, e32}: vlmax_nxt =     VLEN / 32;

    {m2, e8}:  vlmax_nxt = 2 * VLEN / 8;
    {m2, e16}: vlmax_nxt = 2 * VLEN / 16;
    {m2, e32}: vlmax_nxt = 2 * VLEN / 32;

    {m4, e8}:  vlmax_nxt = 4 * VLEN / 8;
    {m4, e16}: vlmax_nxt = 4 * VLEN / 16;
    {m4, e32}: vlmax_nxt = 4 * VLEN / 32;

    {m8, e8}:  vlmax_nxt = 8 * VLEN / 8;
    {m8, e16}: vlmax_nxt = 8 * VLEN / 16;
    {m8, e32}: vlmax_nxt = 8 * VLEN / 32;

    {mf2, e8}:  vlmax_nxt =    VLEN / ( 8 * 2);
    {mf2, e16}: vlmax_nxt =    VLEN / (16 * 2);
    {mf2, e32}: vlmax_nxt =    VLEN / (32 * 2);

    {mf4, e8}:  vlmax_nxt =    VLEN / ( 8 * 4);
    {mf4, e16}: vlmax_nxt =    VLEN / (16 * 4);
    {mf4, e32}: vlmax_nxt =    VLEN / (32 * 4);

    default: vtype_nxt.vill = 1'b1; // Error not supported setting
  endcase

  // Exract AVL from the instruction. It is either the value store in x[rs1] or rs1
  // itself
  if (op.instr inside {VSETVLI, VSETVL}) begin
    avl = x[op.src1];
  end else begin
    avl[XLEN-1:5] = '0;
    avl[4:0] = op.src1;
  end

  // Logic to set vl value
  // Reference Section 6.1 of Vector Extensions 1.0-draft-20210129
  if ((op.instr inside {VSETVLI, VSETVL}) && (op.src1 == 0) && (op.dest == 0)) begin
    vl_nxt = vl;
  end else if ((op.instr inside {VSETVLI, VSETVL}) && (op.src1 == 0) && |avl) begin
    vl_nxt = vlmax_nxt;
  end else begin
    // Reference Section 6.2 of Vector Extensions 1.0-draft-20210129
    if (avl <= vlmax_nxt)
      vl_nxt = avl;
    else if (avl < 2*vlmax_nxt)
      // vl_nxt = $ceil(avl/2);
       vl_nxt = (avl +1)/2; // workaround $ceil() at Xilinx tool, other Xilinx compile error.
    else
      vl_nxt = vlmax_nxt;
  end

  //TODO(visanand): Add assertions for conditions defined in 6.2 #5
end

always_ff @(posedge clk) begin
  if (rst) begin
    vtype <= '0;  // TODO(visanand): Check if default should be 0
    vl    <= '0;
  end
  else begin
    if (op.instr inside {VSETVLI, VSETVL, VSETIVLI}) begin
      if (vtype_nxt.vill) begin
        vtype <= '0;
        vl    <= '0;
      end
      else begin
        vtype <= vtype_nxt;
        vl    <= vl_nxt;
      end
    end
  end
end

// read ports (note that register x0 always returns 0)
// For load to a reg followed by a request for same reg, add a bypass from dmem
assign rs1_data = dmem_ld && (op_d.dest == op.src1) ? dmem : x[op.src1];
assign rs2_data = dmem_ld && (op_d.dest == op.src2) ? dmem : x[op.src2];

endmodule
