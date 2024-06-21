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

/* verilator lint_off IMPORTSTAR */
import tl_package::*;
/* verilator lint_on IMPORTSTAR */

/**
 * Tile-Link Uncached Heavyweight adapter atomic operation ALU
 */
module tluh_mem_bridge_alu #(
    parameter Width = -1
) (
    input  logic                   [Width-1:0] a,
    input  logic                   [Width-1:0] b,
    input  combined_atomic_param_t             mode,
    input  logic                   [      3:0] size,
    output logic                   [Width-1:0] out
);
  logic               is64bit;
  logic [Width-1 : 0] result;

  assign is64bit = (Width > 32) && (size == 4'd3);

  if (Width > 32) begin
    always_comb begin
      for (int l = 0; l < Width / 64; l++) begin
        unique case (mode)
          CombinedAtomicParamMin: begin
            if (is64bit) begin
              result[l*64 +: 64] = (signed'(a[l*64 +: 64]) < signed'(b[l*64 +: 64])) ?
                                   a[l*64 +: 64] : b[l*64 +: 64];
            end else begin
              result[l*64+:64] = {
                (signed'(a[l*64+32 +: 32]) < signed'(b[l*64+32 +: 32])) ?
                                  a[l*64+32 +: 32] : b[l*64+32 +: 32],
                (signed'(a[l*64+0+:32]) < signed'(b[l*64+0+:32])) ? a[l*64+0+:32] : b[l*64+0+:32]
              };
            end
          end
          CombinedAtomicParamMax: begin
            if (is64bit) begin
              result[l*64 +: 64] = (signed'(a[l*64 +: 64]) < signed'(b[l*64 +: 64])) ?
                                   b[l*64 +: 64] : a[l*64 +: 64];
            end else begin
              result[l*64+:64] = {
                (signed'(a[l*64+32 +: 32]) < signed'(b[l*64+32 +: 32])) ?
                                  b[l*64+32 +: 32] : a[l*64+32 +: 32],
                (signed'(a[l*64+0+:32]) < signed'(b[l*64+0+:32])) ? b[l*64+0+:32] : a[l*64+0+:32]
              };
            end
          end
          CombinedAtomicParamMinU: begin
            if (is64bit) begin
              result[l*64+:64] = (a[l*64+:64] < b[l*64+:64]) ? a[l*64+:64] : b[l*64+:64];
            end else begin
              result[l*64+:64] = {
                (a[l*64+32+:32] < b[l*64+32+:32]) ? a[l*64+32+:32] : b[l*64+32+:32],
                (a[l*64+0+:32] < b[l*64+0+:32]) ? a[l*64+0+:32] : b[l*64+0+:32]
              };
            end
          end
          CombinedAtomicParamMaxU: begin
            if (is64bit) begin
              result[l*64+:64] = (a[l*64+:64] < b[l*64+:64]) ? b[l*64+:64] : a[l*64+:64];
            end else begin
              result[l*64+:64] = {
                (a[l*64+32+:32] < b[l*64+32+:32]) ? b[l*64+32+:32] : a[l*64+32+:32],
                (a[l*64+0+:32] < b[l*64+0+:32]) ? b[l*64+0+:32] : a[l*64+0+:32]
              };
            end
          end
          CombinedAtomicParamAdd: begin
            if (is64bit) begin
              result[l*64+:64] = a[l*64+:64] + b[l*64+:64];
            end else begin
              result[l*64+:64] = {a[l*64+32+:32] + b[l*64+32+:32], a[l*64+0+:32] + b[l*64+0+:32]};
            end
          end
          CombinedAtomicParamXor: begin
            result[l*64+:64] = a[l*64+:64] ^ b[l*64+:64];
          end
          CombinedAtomicParamOr: begin
            result[l*64+:64] = a[l*64+:64] | b[l*64+:64];
          end
          CombinedAtomicParamAnd: begin
            result[l*64+:64] = a[l*64+:64] & b[l*64+:64];
          end
          CombinedAtomicParamSwap: begin
            result[l*64+:64] = b[l*64+:64];
          end
          default: begin
            result[l*64+:64] = '0;
          end
        endcase
      end
    end
  end else begin
    always_comb begin
      unique case (mode)
        CombinedAtomicParamMin: result = (signed'(a) < signed'(b)) ? a : b;
        CombinedAtomicParamMax: result = (signed'(a) < signed'(b)) ? b : a;
        CombinedAtomicParamMinU: result = (a < b) ? a : b;
        CombinedAtomicParamMaxU: result = (a < b) ? b : a;
        CombinedAtomicParamAdd: result = a + b;
        CombinedAtomicParamXor: result = a ^ b;
        CombinedAtomicParamOr: result = a | b;
        CombinedAtomicParamAnd: result = a & b;
        CombinedAtomicParamSwap: result = b;
        default: result = '0;
      endcase
    end
    /* verilator lint_off UNUSED */
    logic dummy_is64bit = is64bit;
    /* verilator lint_on UNUSED */
  end

  assign out = result;
endmodule
