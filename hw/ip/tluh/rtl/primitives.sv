// Copyright 2023 Google LLC
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//      http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.


/* verilator lint_off DECLFILENAME */

// dff_ar         D-flip flop array with asynchronous reset
// dff_ar_ce      D-flip flop array with asynchronous reset, and clock enable
// dff_ar_sr      D-flip flop array with asynchronous reset, and synchronous reset
// dff_ar_sr_ce   D-flip flop array with asynchronous reset, synchronous reset, and clock enable
// dff_sr         D-flip flop array with synchronous reset
// dff_sr_ce      D-flip flop array with synchronous reset, and clock enable
// shiftreg_ar    Shift register array with asynchronous reset
// shiftreg_ar_ce Shift register array with asynchronous reset, and clock enable
// ha             Half-adder
// fa             Full-adder
// compressor4_2  4 to 2 compressor
// compressor5_2  5 to 2 compressor
// compressor6_2  6 to 2 compressor

module dff_ar #(
    parameter int Width = -1
) (
    input logic clk,
    input logic arst,
    input logic [Width-1:0] d,
    output logic [Width-1:0] q
);
  always_ff @(posedge clk or posedge arst)
    if (arst) q <= '0;
    else q <= d;
endmodule

module dff_ar_ce #(
    parameter int Width = -1
) (
    input logic clk,
    input logic arst,
    input logic clken,
    input logic [Width-1:0] d,
    output logic [Width-1:0] q
);
  always_ff @(posedge clk or posedge arst)
    if (arst) q <= '0;
    else if (clken) q <= d;
endmodule

module dff_ar_sr #(
    parameter int Width = -1
) (
    input logic clk,
    input logic arst,
    input logic rst,
    input logic [Width-1:0] d,
    output logic [Width-1:0] q
);
  always_ff @(posedge clk or posedge arst)
    if (arst) q <= '0;
    else if (rst) q <= '0;
    else q <= d;
endmodule

module dff_ar_sr_ce #(
    parameter int Width = -1
) (
    input logic clk,
    input logic arst,
    input logic rst,
    input logic clken,
    input logic [Width-1:0] d,
    output logic [Width-1:0] q
);
  always_ff @(posedge clk or posedge arst)
    if (arst) q <= '0;
    else if (rst) q <= '0;
    else if (clken) q <= d;
endmodule

module dff_sr #(
    parameter int Width = -1
) (
    input logic clk,
    input logic rst,
    input logic [Width-1:0] d,
    output logic [Width-1:0] q
);
  always_ff @(posedge clk)
    if (rst) q <= '0;
    else q <= d;
endmodule

module dff_sr_ce #(
    parameter int Width = -1
) (
    input logic clk,
    input logic rst,
    input logic clken,
    input logic [Width-1:0] d,
    output logic [Width-1:0] q
);
  always_ff @(posedge clk)
    if (rst) q <= '0;
    else if (clken) q <= d;
endmodule

module shiftreg_ar #(
    parameter int Width = -1,
    parameter int Depth = -1
) (
    input  logic             clk,
    input  logic             arst,
    input  logic [Width-1:0] d,
    output logic [Width-1:0] q,
    output logic [Width-1:0] r   [Depth]
);

  dff_ar #(
      .Width(Width)
  ) dff_i0 (
      .clk(clk),
      .arst(arst),
      .d(d),
      .q(r[0])
  );

  generate
    for (genvar ii = 1; ii < Depth; ii++)
    dff_ar #(
        .Width(Width)
    ) dff_ii (
        .clk(clk),
        .arst(arst),
        .d(r[ii-1]),
        .q(r[ii])
    );
  endgenerate

  assign q = r[Depth-1];

endmodule

module shiftreg_ar_ce #(
    parameter int Width = -1,
    parameter int Depth = -1
) (
    input  logic             clk,
    input  logic             arst,
    input  logic             clken,
    input  logic [Width-1:0] d,
    output logic [Width-1:0] q,
    output logic [Width-1:0] r    [Depth]
);

  dff_ar_ce #(
      .Width(Width)
  ) dff_i0 (
      .clk(clk),
      .arst(arst),
      .clken(clken),
      .d(d),
      .q(r[0])
  );

  generate
    for (genvar ii = 1; ii < Depth; ii++)
    dff_ar_ce #(
        .Width(Width)
    ) dff_ii (
        .clk(clk),
        .arst(arst),
        .clken(clken),
        .d(r[ii-1]),
        .q(r[ii])
    );
  endgenerate

  assign q = r[Depth-1];

endmodule

module ha (
    input  logic [1:0] in,
    output logic [1:0] out
);
  // TO-DO(jonathantate): Requires optimization
  assign out = {in[0] & in[1], in[0] ^ in[1]};
endmodule

module fa (
    input  logic [2:0] in,
    output logic [1:0] out
);
  // TO-DO(jonathantate): Requires optimization
  assign out = {in[0] & in[1] | in[0] & in[2] | in[1] & in[2], in[0] ^ in[1] ^ in[2]};
endmodule

module compressor4_2 (
    input  logic       cin,
    input  logic [3:0] in,
    output logic       cout,
    output logic [1:0] out
);
  logic s;
  // TO-DO(jonathantate): Requires optimization
  fa fa0 (
      .in (in[2:0]),
      .out({cout, s})
  );
  fa fa1 (
      .in ({cin, s, in[3]}),
      .out(out)
  );
endmodule

module compressor5_2 (
    input  logic [1:0] cin,
    input  logic [4:0] in,
    output logic [1:0] cout,
    output logic [1:0] out
);
  logic [1:0] s;
  // TO-DO(jonathantate): Requires optimization
  fa fa0 (
      .in (in[2:0]),
      .out({cout[1], s[1]})
  );
  fa fa1 (
      .in ({in[4:3], s[1]}),
      .out({cout[0], s[0]})
  );
  fa fa2 (
      .in ({s[0], cin}),
      .out(out)
  );
endmodule

module compressor6_2 (
    input  logic [2:0] cin,
    input  logic [5:0] in,
    output logic [2:0] cout,
    output logic [1:0] out
);
  logic [2:0] s;
  // TO-DO(jonathantate): Requires optimization
  fa fa0 (
      .in (in[5:3]),
      .out({cout[2], s[2]})
  );
  fa fa1 (
      .in (in[2:0]),
      .out({cout[1], s[1]})
  );
  fa fa2 (
      .in ({s[2:1], cin[2]}),
      .out({cout[0], s[0]})
  );
  fa fa3 (
      .in ({s[0], cin[1:0]}),
      .out(out)
  );
endmodule
