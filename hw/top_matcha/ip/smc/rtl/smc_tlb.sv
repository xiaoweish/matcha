// Copyright 2023 Google LLC
// Copyright lowRISC contributors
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

`include "prim_assert.sv"

module smc_tlb import smc_pkg::*; #(
    parameter int unsigned TLB_ENTRIES = 1,
    parameter int unsigned ASID_WIDTH  = 1
) (
    input  logic                clk_i,
    input  logic                rst_ni,

    input  [31:0]               vaddr_i,
    input  tlb_update_t         tlb_entry_update_i,
    input  logic                update_en_i,
    input  logic                ptw_active_i,

    input  logic                tlb_flush_i,
    input  [ASID_WIDTH-1:0]     satp_asid_i,
    input  [31:0]               vaddr_flush_i,
    input  [ASID_WIDTH-1:0]     asid_flush_i,

    output logic                tlb_hit_o,
    output pte_t                pte_content_o,
    output logic                is_superpage_o

);

  tlb_update_t [TLB_ENTRIES-1:0] tlb_entry_q, tlb_entry_d;
  logic        [TLB_ENTRIES-1:0] [$clog2(TLB_ENTRIES)-1:0] tlb_rank_q, tlb_rank_d;
  logic        [$clog2(TLB_ENTRIES)-1:0] hit_index;      // used to index which TLB is hit
  logic        [$clog2(TLB_ENTRIES)-1:0] hit_rank;
  logic        [$clog2(TLB_ENTRIES)-1:0] replace_index;  // used to specify which TLB to replace
  logic        [$clog2(TLB_ENTRIES)-1:0] replace_rank;
  logic        [9:0] vpn1, vpn0;
  logic        [11:0] unused_vpn;
  logic        tlb_hit;
  logic        is_superpage;

  logic        asid_flush_empty;
  logic        vaddr_flush_empty;
  logic        [TLB_ENTRIES-1:0] vpn1_match, vpn0_match;

  assign vpn1 = vaddr_i[31:22];
  assign vpn0 = vaddr_i[21:12];
  assign unused_vpn = vaddr_i[11:0];

  assign asid_flush_empty = ~(|asid_flush_i);
  assign vaddr_flush_empty = ~(|vaddr_flush_i);

  assign tlb_hit_o = tlb_hit && ~ptw_active_i;
  assign is_superpage_o = is_superpage && ~ptw_active_i;

  always_comb begin
    pte_content_o = '0;
    tlb_hit       = 1'b0;
    is_superpage  = 1'b0;
    hit_index     = '0;
    replace_index = '0;
    hit_rank      = '0;
    replace_rank  = tlb_rank_q[0];
    vpn1_match    = '0;
    vpn0_match    = '0;
    tlb_entry_d   = tlb_entry_q;

    if (tlb_flush_i) begin
      for (int unsigned i=0; i < TLB_ENTRIES; i++) begin
        vpn1_match[i] = (tlb_entry_q[i].vpn[19:10] == vaddr_flush_i[31:22]);
        vpn0_match[i] = (tlb_entry_q[i].vpn[9:0]   == vaddr_flush_i[21:12]);

        // If vaddr==x0 and asid==x0, flush everything
        if (vaddr_flush_empty && asid_flush_empty) begin
          tlb_entry_d[i].valid = 1'b0;

        // If only vaddr==x0, flush entries on any level with specified asid (ignore if pte.g==1)
        end else if (vaddr_flush_empty && ~asid_flush_empty && ~tlb_entry_q[i].pte.g &&
                    (tlb_entry_q[i].asid[ASID_WIDTH-1:0] == asid_flush_i)) begin
          tlb_entry_d[i].valid = 1'b0;

        // If only asid==x0, flush leaf entries with specified vaddr (all asid)
        end else if (asid_flush_empty && ~vaddr_flush_empty &&
             ((vpn1_match[i] && vpn0_match[i]) || (vpn1_match[i] && tlb_entry_q[i].superpage))) begin
          tlb_entry_d[i].valid = 1'b0;

        // If both vaddr and asid !=x0, flush leaf entries with specified
        // vaddr and asid (ignore if pte.g==1)
        end else if (~vaddr_flush_empty && ~asid_flush_empty && ~tlb_entry_q[i].pte.g &&
             (tlb_entry_q[i].asid[ASID_WIDTH-1:0] == asid_flush_i) &&
             ((vpn1_match[i] && vpn0_match[i]) || (vpn1_match[i] && tlb_entry_d[i].superpage))) begin
          tlb_entry_d[i].valid = 1'b0;
        end
      end
    end


      // On the first loop pass, we determine if there's a hit and always find
      // the index of the entry to replace to be used on a miss
      for (int unsigned i=0; i < TLB_ENTRIES; i++) begin
        tlb_rank_d[i] = tlb_rank_q[i];

        // TLB hit: check VPN, superpage bit, and ASID
        if (tlb_entry_q[i].valid && tlb_entry_q[i].vpn[19:10] == vpn1 &&
           (tlb_entry_q[i].asid[ASID_WIDTH-1:0] == satp_asid_i || tlb_entry_q[i].pte.g)) begin
          if (tlb_entry_q[i].vpn[9:0] == vpn0 || tlb_entry_q[i].superpage) begin
            pte_content_o = tlb_entry_q[i].pte;
            tlb_hit       = 1'b1;
            is_superpage  = tlb_entry_q[i].superpage;
            hit_index     = i[$clog2(TLB_ENTRIES)-1:0];
            hit_rank      = tlb_rank_q[i];
          end
        end

        // Find the TLB entry to replace. Prioritize empty table entries over
        // valid, higher ranked entries due to flushes.
        if ((replace_rank < tlb_rank_q[i])) begin
          replace_rank  = tlb_rank_q[i];
          replace_index = i[$clog2(TLB_ENTRIES)-1:0];
        end else if (~tlb_entry_q[i].valid) begin
          replace_rank  = tlb_rank_q[i];
          replace_index = i[$clog2(TLB_ENTRIES)-1:0];
        end
      end

      // Second loop
      for (int unsigned i=0; i < TLB_ENTRIES; i++) begin

        // TLB hit - set the hit entry's rank to 0 and increment all entries below it
        if (tlb_hit_o && hit_rank != '0) begin
          if (tlb_rank_q[i] == hit_rank) begin
            tlb_rank_d[hit_index] = '0;
          end else begin
            tlb_rank_d[i] = tlb_rank_q[i] + 1;
          end

        // TLB miss - either replace existing TLB entry or add entry to highest
        // rank if TLB isn't full
        end else if (~tlb_hit_o && ptw_active_i) begin
          if (tlb_rank_q[i] < replace_rank) begin
            tlb_rank_d[i] = tlb_rank_q[i] + 1;
          end
          if (tlb_rank_q[i] == replace_rank) begin
            tlb_rank_d[replace_index]  = '0;
            tlb_entry_d[replace_index] = tlb_entry_update_i;
          end
        end
      end
  end


  // The LSU always places an address on the DMEM bus, even if a load/store
  // isn't active. In order to update rank and an entry on a valid address, we
  // use the update_en_i signal
  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      tlb_entry_q <= '0;
      for (int unsigned i=0; i < TLB_ENTRIES; i++) begin
        tlb_rank_q[i] <= i[$clog2(TLB_ENTRIES)-1:0];
      end
    end else if (update_en_i) begin
      tlb_rank_q <= tlb_rank_d;
      if (~tlb_hit_o || tlb_flush_i) begin
        tlb_entry_q <= tlb_entry_d;
      end
    end
  end


  ////////////////
  // ASSERTIONS //
  ////////////////


  // TODO(hoangm)
  // Unique ranks only

endmodule
