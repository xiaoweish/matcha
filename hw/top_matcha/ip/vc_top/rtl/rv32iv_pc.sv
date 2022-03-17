// PC (program counter)

module rv32iv_pc import rv32iv::*; (
  input  logic    clk, rst,

  input u_word_t  pc_start,

  // inputs
  input  s_word_t alu,
  input  logic    jump,

  // outputs
  output u_word_t pc_nxt,
  output u_word_t pc, pc_plus4
);

logic rst_d;
// TODO: implement EBREAK correctly and interrupt handling

// the addition for PC is done by ALU, but an additional
// fixed adder for +4 is needed for JAL and JALR
assign pc_plus4 = pc + 32'd4;

always_comb begin
  if (rst_d) begin
    pc_nxt = pc_start;
  end else begin
    pc_nxt = jump ? alu : pc_plus4;
  end
end

always_ff @(posedge clk) begin
  rst_d <= rst;

  if (rst) begin
    pc <= '0;  // TODO: make this start-address a parameter
  end
  else begin
    //pc <= jump ? alu : pc_plus4;
    pc <= pc_nxt;
  end
end


endmodule
