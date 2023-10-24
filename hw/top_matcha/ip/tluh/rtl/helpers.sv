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

// compressortree42_WxN_2      W-bit N-input compressor tree built from 4-2 compressors
// fifo_ar                     FIFO with ready / valid semantics
// fixed_latency_stall_adapter Adapter for fixed-latency modules to add stall backpressure

module compressortree42_WxN_2 #(
    parameter int W = -1,
    parameter int N = -1
) (
    input  logic [W-1:0] in [N],
    output logic [W-1:0] out[2]
);
  // TO-DO(jonathantate): Requires optimization
  localparam int subN = N / 2;
  if (N == 1) begin
    assign out[1] = '0;
    assign out[0] = in[0];
  end else if (N == 2) begin
    assign out = in;
  end else if (N == 3) begin
    assign out[1][0] = 1'd0;
    for (genvar i = 0; i < W - 1; i++) begin
      fa leaf (
          .in ({in[0][i], in[1][i], in[2][i]}),
          .out({out[1][i+1], out[0][i]})
      );
    end
    assign out[0][W-1] = in[0][W-1] ^ in[1][W-1] ^ in[2][W-1];
  end else if (N == 4) begin
    wire [W-2 : 0] carry;
    assign carry[0]  = 1'd0;
    assign out[1][0] = 1'd0;
    compressor4_2 leaf_0 (
        .cin (1'd0),
        .in  ({in[0][0], in[1][0], in[2][0], in[3][0]}),
        .cout(carry[0]),
        .out ({out[1][1], out[0][0]})
    );
    for (genvar i = 1; i < W - 1; i++) begin
      compressor4_2 leaf_i (
          .cin (carry[i-1]),
          .in  ({in[0][i], in[1][i], in[2][i], in[3][i]}),
          .cout(carry[i]),
          .out ({out[1][i+1], out[0][i]})
      );
    end
    assign out[0][W-1] = in[0][W-1] ^ in[1][W-1] ^ in[2][W-1] ^ in[3][W-1] ^ carry[W-2];
  end else if (N > 4) begin
    wire [W-1 : 0] partial[3:0];
    compressortree42_WxN_2 #(
        .W(W),
        .N(subN)
    ) leaf_0 (
        .in (in[0:subN-1]),
        .out(partial[1:0])
    );
    compressortree42_WxN_2 #(
        .W(W),
        .N(N - subN)
    ) leaf_1 (
        .in (in[subN:N-1]),
        .out(partial[3:2])
    );
    compressortree42_WxN_2 #(
        .W(W),
        .N(4)
    ) trunk (
        .in (partial),
        .out(out)
    );
  end else begin
    // ASSERT FAILURE GOES HERE
  end
endmodule

module fifo_ar #(
    parameter int Width = -1,
    parameter int Depth = -1,
    parameter int FullLevel = -1,
    parameter bit FeedThrough = 0,
    parameter bit ClearInvalid = 0
) (
    input logic clk,
    input logic arst,

    input  logic             dv,
    output logic             dr,
    input  logic [Width-1:0] d,
    output logic             f,

    output logic             qv,
    input  logic             qr,
    output logic [Width-1:0] q
);

  logic [Width-1:0] cq;
  logic w, r;
  assign w = dv && dr;
  assign r = qv && qr;

  if (Depth > 1) begin
    localparam IndexSize = $clog2(Depth);
    localparam CountSize = $clog2(Depth + 1);
    logic [CountSize-1 : 0] c, nc;
    logic [IndexSize-1 : 0] wi, nwi;
    logic [IndexSize-1 : 0] ri, nri;
    logic [Width-1 : 0] queue[Depth];

    assign dr  = (c < CountSize'(Depth));
    assign qv  = (c > CountSize'(0)) || (FeedThrough && dv);
    assign f   = (c >= CountSize'(FullLevel));

    assign nwi = (wi == IndexSize'(Depth - 1)) ? 0 : wi + 1;
    assign nri = (ri == IndexSize'(Depth - 1)) ? 0 : ri + 1;
    assign cq  = ((c > CountSize'(0)) || !FeedThrough) ? queue[ri] : d;
    assign nc  = w ? (r ? c : (c + 1)) : (r ? (c - 1) : c);

    always_ff @(posedge clk or posedge arst) begin
      if (arst) begin
        c  <= '0;
        wi <= '0;
        ri <= '0;
      end else begin
        c <= nc;
        if (w) queue[wi] <= d;
        if (w) wi <= nwi;
        if (r) ri <= nri;
      end
    end

  end else if (Depth == 1) begin
    localparam CountSize = $clog2(Depth + 1);
    logic c, nc;
    logic [Width-1 : 0] queue;

    assign cq = (c || !FeedThrough) ? queue : d;
    assign nc = w || (c && !r);
    assign dr = !c || (FeedThrough && qr);
    assign qv = c || (FeedThrough && dv);
    assign f  = c;

    always_ff @(posedge clk or posedge arst) begin
      if (arst) begin
        c <= '0;
      end else begin
        c <= nc;
        if (w) queue <= d;
      end
    end

  end else begin
    assign cq = d;
    assign qv = dv;
    assign dr = qr;
    assign f  = !qr;

  end

  if (ClearInvalid) begin
    assign q = {Width{qv}} & cq;
  end else begin
    assign q = cq;
  end

endmodule

module fixed_latency_stall_adapter #(
    parameter int Width   = -1,
    parameter int Latency = -1
) (
    input logic clk,
    input logic arst,

    input logic s,

    input  logic [Width-1:0] d,
    output logic [Width-1:0] q
);

  logic delayed_stall;

  shiftreg_ar #(
      .Width(1),
      .Depth(Latency)
  ) stall_shiftreg (
      .clk(clk),
      .arst(arst),
      .d(s),
      .q(delayed_stall),
      /* verilator lint_off PINCONNECTEMPTY */
      .r()
      /* verilator lint_on PINCONNECTEMPTY */
  );

  fifo_ar #(
      .Width(Width),
      .Depth(Latency + 1),
      .FeedThrough(0)
  ) stall_fifo (
      .clk(clk),
      .arst(arst),
      .dv(!delayed_stall),
      .d(d),
      .qr(!s),
      .q(q),
      /* verilator lint_off PINCONNECTEMPTY */
      .dr(),
      .f(),
      .qv()
      /* verilator lint_on PINCONNECTEMPTY */
  );

endmodule
