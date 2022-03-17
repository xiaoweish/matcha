//-----------------------------------------------
// Open Source header goes here
//-----------------------------------------------
//
// A Simple behavioral memory model
// Should be replaced with the vendor physical macros
//

module ram_1rw # (
                  parameter DEPTH = 1024,
                  parameter WIDTH = 64
                ) (
  input logic                     clock,

  input logic [$clog2(DEPTH)-1:0] addr,
  input logic                     enable,
  input logic                     wr,
  input logic [(WIDTH/8)-1:0]     wen,

  input logic [WIDTH-1:0]         wdata,
  output logic [WIDTH-1:0]        rdata
);

bit [WIDTH-1:0] mem[DEPTH];

logic [WIDTH-1:0] bit_wen;

// Won't work if WIDTH is not multiple of 8
// WIDTH != 8 * (WIDTH/8)
//
always_comb begin
  bit_wen = '0;
  for (int i=0; i < WIDTH/8; i++) begin
    bit_wen[i*8 +: 8] = {8{wen[i]}};
  end
end

always_ff @ (posedge clock) begin
  // Write Operation
  if ( enable && wr ) begin
    mem[addr] <= ( bit_wen & wdata) |
                    (~bit_wen & mem[addr]);
  end

  // Read Operation
  if ( enable && !wr ) begin
    rdata <= mem[addr];
  end else begin
    rdata <= '0;
  end
end

// Debug Message
always_ff @ (posedge clock) begin
  if ( enable && !wr ) begin
    $fdisplay(0, "DBG: @%0t %m READ ADDR:0x%0h", $realtime, addr);
  end
  if ( enable && wr ) begin
    $fdisplay(0, "DBG: @%0t %m WRITE ADDR:0x%0h", $realtime, addr);
  end
end

// Initialize to help in debugging
//initial begin
//  for (int i=0; i < DEPTH; i++) begin
//    mem[i] = i;
//  end
//end

endmodule

