// testbench for rv32iv core

//-------------------------------------------------------------------------
// the verilator requires clk and rst inputs, which are driven by *.cpp
//-------------------------------------------------------------------------
`ifdef VERILATOR
  module rv32iv_tb (
    input logic clk, rst
  );

//-------------------------------------------------------------------------
// non-verilator sim needs to drive clock and reset in the testbench
//-------------------------------------------------------------------------
`else
  module rv32iv_tb;
  logic clk, rst;

  `ifndef HALF_CLK_PER
    `define HALF_CLK_PER 1
  `endif
  initial begin
    clk = '0;
    forever
      #`HALF_CLK_PER clk = !clk;
  end

  initial begin
    rst <= '0;
    repeat (2) @(posedge clk);
    rst <= 1'b1;
    repeat (5) @(posedge clk);
    rst <= '0;

    // timeout after 100000 cycles
    repeat (100000) @(posedge clk);
    $display("KILLING SIM TIMEOUT @%0t", $realtime);
    $finish;
  end
`endif

import rv32iv::*;

//-------------------------------------------------------------------------
// DUT
//-------------------------------------------------------------------------
`define DUT_PATH DUT.rv32iv_top

vc_top DUT (
  .rst_clk  ( rst ),
  .vc_clk   ( clk),
  .tl_csr_i ( '0 ),
  .tl_csr_o ( )
);

//-------------------------------------------------------------------------
// store hex file in I-MEM
//-------------------------------------------------------------------------
initial begin
  $readmemh("firmware.hex", DUT.IMEM.gen_rows[0].mem_inst.mem);
end

//-------------------------------------------------------------------------
// sim and waves
//-------------------------------------------------------------------------

// wait until we reach ebreak, then dump out state (pc, x[], v[], mem[])
// and end the sim
always @(negedge clk) begin
  if ((`DUT_PATH.op.instr == EBREAK) && (!rst)) begin
    $display("pc = %h", `DUT_PATH.rv32iv_pc.pc);
    for (int i = 1; i < 32; i++)
      $display("x[%2d] = %h", i, `DUT_PATH.rv32iv_rf.x[i]);
    for (int i = 0; i < 32; i++)
      $display("v[%2d] = %h", i, `DUT_PATH.rv32iv_vec_rf.rf[i]);

    $finish;
  end
end


`ifndef VERILATOR
  initial begin
    `ifdef DUMP_VCD
      // for synthesis and power analysis, dump VCD
      $dumpfile("waves_saif.vcd");
      $dumpvars(0, `DUT_PATH); // only dump DUT
    `else
      // dump waves
      $shm_open("waves");
      $shm_probe(rv32iv_tb, "AS");  // "AS" = "all signals"
    `endif
  end
`endif

int x;
int Width[9] = {63,  64,  65,
                127, 128, 129,
                255, 256, 257};

final begin
  $display ("\nXXXXXXXXXXXXXXXXXXXXXXXX");
  //for (int i=0; i < 9; i++) begin
  foreach(Width[i]) begin
    x = $clog2(Width[i]);
    if ( x < 6 ) begin
      x = 1;
    end else begin
      x = 2 ** (x - 6);
    end
    $display("XX Width=%0d, Mult=%0d", Width[i], x);
  end
  $display ("XXXXXXXXXXXXXXXXXXXXXXXX");
end

endmodule
