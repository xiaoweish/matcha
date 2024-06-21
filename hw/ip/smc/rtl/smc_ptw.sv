// Copyright 2023 Google LLC
// Copyright 2018 ETH Zurich and University of Bologna
//
// Copyright and related rights are licensed under the Solderpad Hardware
// License, Version 0.51 (the "License"); you may not use this file except in
// compliance with the License.  You may obtain a copy of the License at
// http://solderpad.org/licenses/SHL-0.51. Unless required by applicable law
// or agreed to in writing, software, hardware and materials distributed under
// this License is distributed on an "AS IS" BASIS, WITHOUT WARRANTIES OR
// CONDITIONS OF ANY KIND, either express or implied. See the License for the
// specific language governing permissions and limitations under the License.
//
//
// Description: Hardware PTW inspired from the CVA6 PTW.

`include "prim_assert.sv"

module smc_ptw import smc_pkg::*; #(
    parameter int unsigned ASID_WIDTH = 1
) (
    input logic              clk_i,
    input logic              rst_ni,


    // Interface signals
    input logic              mem_in_gnt_i,
    input logic              mem_in_rvalid_i,
    input [31:0]             mem_in_rdata_i,
    input logic              mem_in_err_i,
    output                   mem_out_t mem_o,

    // iTLB interface
    output                   tlb_update_t itlb_entry_o,
    input logic              itlb_hit_i,
    input [31:0]             itlb_vaddr_i,

    // dTLB interface
    output                   tlb_update_t dtlb_entry_o,
    input logic              dtlb_hit_i,
    input [31:0]             dtlb_vaddr_i,


    // General Control Signals
    input logic              translation_en_i,
    input logic              lsu_translation_en_i,
    output logic             ptw_active_o,
    output logic             instr_walk_o,
    output logic             ptw_finished_o,
    output logic             ptw_spec_walk_o,
    output logic             ptw_spec_iwalk_o,

    input logic              lsu_req_i,
    input logic              lsu_outstanding_req_i,
    input logic              is_write_i,

    // CSRs
    input logic              mstatus_mxr_i,
    input [21:0]             satp_root_ppn_i,
    input [ASID_WIDTH-1:0]   satp_asid_i,

    // Errors
    output                   ptw_error_o
);


  enum logic[1:0] {
    IDLE,
    WAIT_GRANT,
    PTE_LOOKUP,
    ERROR
  } state_q, state_d;

  logic [33:0] ptw_pptr_q, ptw_pptr_d;  // PTW physical address pointer
  enum logic {LVL1, LVL2} ptw_lvl_q, ptw_lvl_d;
  logic [31:0] vaddr_q, vaddr_d;
  logic [ASID_WIDTH-1:0] tlb_update_asid_q, tlb_update_asid_d;
  logic ptw_error;
  logic unused_err;

  assign unused_err = mem_in_err_i;

  logic instr_walk_q, instr_walk_d;

  pte_t pte;

  assign pte = pte_t'(mem_in_rdata_i);
  assign ptw_active_o = (state_q != IDLE);
  assign ptw_finished_o = (state_q!= IDLE) && (state_d == IDLE);
  assign ptw_spec_walk_o = (state_q == IDLE) && (state_d != IDLE);

  assign instr_walk_o = instr_walk_q;
  assign ptw_spec_iwalk_o = (instr_walk_d == 1'b1) && (instr_walk_q == 1'b0);

  assign mem_o.addr = ptw_pptr_q[31:0];

  assign ptw_error_o = ptw_error;

  always_comb begin: ptw
    ptw_lvl_d = ptw_lvl_q;
    state_d   = state_q;
    ptw_pptr_d = ptw_pptr_q;
    vaddr_d    = vaddr_q;
    ptw_error = 1'b0;
    instr_walk_d = instr_walk_q;
    tlb_update_asid_d = tlb_update_asid_q;

    itlb_entry_o.pte = '0;
    itlb_entry_o.valid = 1'b0;
    itlb_entry_o.vpn = '0;
    itlb_entry_o.asid = '0;
    itlb_entry_o.superpage = 1'b0;

    dtlb_entry_o.pte = '0;
    dtlb_entry_o.valid = 1'b0;
    dtlb_entry_o.vpn = '0;
    dtlb_entry_o.asid = '0;
    dtlb_entry_o.superpage = 1'b0;

    mem_o.req = 1'b0;
    mem_o.data_be = 4'hF;  // always read 32 bits
    mem_o.data_we = 1'b0;  // don't allow PTW to write to DMEM
    mem_o.data_wdata = 32'b0;


    // We prioritize iTLB misses
    case (state_q)
      IDLE: begin
       ptw_lvl_d     = LVL1;
       instr_walk_d  = 1'b0;

       // ITLB Miss. Begin PTW
       if (translation_en_i & ~itlb_hit_i & ~lsu_outstanding_req_i) begin
         ptw_pptr_d        = {satp_root_ppn_i, itlb_vaddr_i[31:22], 2'b0};
         vaddr_d           = itlb_vaddr_i;
         state_d           = WAIT_GRANT;
         instr_walk_d      = 1'b1;
         tlb_update_asid_d = satp_asid_i;
       // DTLB miss
       end else if (lsu_translation_en_i & ~dtlb_hit_i & lsu_req_i) begin
         ptw_pptr_d        = {satp_root_ppn_i, dtlb_vaddr_i[31:22], 2'b0};
         vaddr_d           = dtlb_vaddr_i;
         state_d           =  WAIT_GRANT;
         tlb_update_asid_d = satp_asid_i;
       end
      end

      WAIT_GRANT: begin
        // send out a request
        mem_o.req = 1'b1;

        // wait for a grant, then read in memory
        if (mem_in_gnt_i) begin
          state_d = PTE_LOOKUP;
        end
      end

      PTE_LOOKUP: begin
        // begin the lookup as soon as have the valid signal (grant doesn't
        // mean instruction from memory is ready yet)
        if (mem_in_rvalid_i) begin
          if (!pte.v || (!pte.r && pte.w)) begin
           state_d = ERROR;

          // PTE is valid and we continue
          end else begin
            // we set state to idle if we're already at a leaf and don't need to send
            // another request for next level
            state_d = IDLE;

            // if r or x is 1, a leaf has been found in lvl 1. otherwise, go to next level
            if (pte.r || pte.x) begin
              // ITLB
              if (instr_walk_q) begin
                if (!pte.x || !pte.a) begin
                  state_d = ERROR;
                end else begin
                  itlb_entry_o.vpn = vaddr_q[31:12];
                  itlb_entry_o.pte = pte;
                  itlb_entry_o.valid = 1'b1;
                  itlb_entry_o.asid[ASID_WIDTH-1:0] = tlb_update_asid_q;
                end
              // DTLB: when mxr=0, only loads from pages marked R succeed, while
              // mxr=1 allow for loads from pages marked either R or X
              end else begin
                if (pte.a && (pte.r || (pte.x && mstatus_mxr_i))) begin
                  dtlb_entry_o.vpn = vaddr_q[31:12];
                  dtlb_entry_o.pte = pte;
                  dtlb_entry_o.valid = 1'b1;
                  dtlb_entry_o.asid[ASID_WIDTH-1:0] = tlb_update_asid_q;
                end else begin
                  state_d = ERROR;
                end
                // Check if stores are allowed to write to memory
                if (is_write_i && (!pte.w || !pte.d)) begin
                  dtlb_entry_o.valid = 1'b0;
                  state_d = ERROR;
                end
              end

              // Check if there's a superpage
              if (ptw_lvl_q == LVL1) begin
                if (instr_walk_q)
                  itlb_entry_o.superpage = 1'b1;
                else
                  dtlb_entry_o.superpage = 1'b1;
                // Raise an error if it's misaligned
                if (pte.ppn[9:0] != '0) begin
                  itlb_entry_o.valid = 1'b0;
                  dtlb_entry_o.valid = 1'b0;
                  state_d = ERROR;
                end
              end
            end else begin
              // Look at next level of page tables
              if (ptw_lvl_q == LVL1) begin
                // we send out another request for the second level using ppn in
                // pte from memory
                ptw_lvl_d = LVL2;
                ptw_pptr_d = {pte.ppn, vaddr_q[21:12], 2'b0};
              end // LVL1

              state_d = WAIT_GRANT;

              if (ptw_lvl_q == LVL2) begin
                // Should already be in the last level page table
                // the state_d = IDLE in PTE_LOOKUP prevents this
                ptw_lvl_d = LVL2;
                state_d = ERROR;
              end
            end  // next lvl of page tables
          end  // pte permissions
        end  // instr_rvalid_i
      end  // PTE_LOOKUP

      ERROR: begin
        state_d = IDLE;
        ptw_error = 1;
      end
    endcase
  end //ptw


  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      ptw_lvl_q           <=  LVL1;
      state_q             <=  IDLE;
      vaddr_q             <=  '0;
      ptw_pptr_q          <=  '0;
      instr_walk_q        <=  1'b0;
      tlb_update_asid_q   <=  '0;
    end else begin
      ptw_lvl_q           <=  ptw_lvl_d;
      state_q             <=  state_d;
      vaddr_q             <=  vaddr_d;
      ptw_pptr_q          <=  ptw_pptr_d;
      instr_walk_q        <=  instr_walk_d;
      tlb_update_asid_q   <=  tlb_update_asid_d;
    end
  end

//
//  ////////////////
//  // Placeholder for assertions //
//  ////////////////
//
//  // Selectors must be known/valid.
endmodule
