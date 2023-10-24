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

module smc_mmu #(
    parameter int unsigned ITLBEntries = 2,
    parameter int unsigned DTLBEntries = 2,
    parameter int unsigned ASIDWidth   = 1
) (
    input  logic                 clk_i,
    input  logic                 rst_ni,

    // IMEM <-> MMU
    output logic                 instr_req_o,
    output logic [31:0]          instr_addr_o,
    input logic                  instr_gnt_i,
    input logic                  instr_rvalid_i,
    input logic [31:0]           instr_rdata_i,
    input logic                  instr_err_i,

    // MMU <-> IF_STAGE
    input logic                  mmu_instr_req_i, // IF is requesting a address, intercept
    input logic [31:0]           mmu_instr_addr_i, // this is a virtual address that we translate
    output logic                 mmu_instr_gnt_o, // instruction memory accepted the request
    output logic                 mmu_instr_rvalid_o, // raise this then we have a valid translation
    output logic [31:0]          mmu_instr_rdata_o,
    output logic                 mmu_instr_err_o,

    // DMEM <-> MMU
    output logic                 data_req_o,
    input logic                  data_gnt_i,
    input logic                  data_rvalid_i,
    input logic                  data_err_i,

    output logic [31:0]          data_addr_o,
    output smc_pkg::data_cmd_e   data_we_o,
    output logic [3:0]           data_be_o,
    output logic [31:0]          data_wdata_o,
    input logic [31:0]           data_rdata_i,

    // MMU <- > LSU
    input logic                  mmu_data_req_i,
    output logic                 mmu_data_gnt_o,
    output logic                 mmu_data_rvalid_o,
    output logic                 mmu_data_err_o,

    input logic [31:0]           mmu_data_addr_i,
    input smc_pkg::data_cmd_e    mmu_data_we_i,
    input logic [3:0]            mmu_data_be_i,
    input logic [31:0]           mmu_data_wdata_i,
    output logic [31:0]          mmu_data_rdata_o,

    input logic                  lsu_req_i,
    input logic                  lsu_req_in_dec_i,

    // General Control Signals
    input smc_pkg::priv_lvl_e    priv_lvl_if_i,
    input smc_pkg::priv_lvl_e    priv_lvl_lsu_i,
    input logic                  instr_valid_id_i,
    input logic                  pc_mod_instr_i,

    output logic                 ptw_active_o,
    output logic                 ptw_instr_walk_o,
    output logic                 ptw_finished_o,
    output logic                 ptw_spec_walk_o,
    output logic                 ptw_spec_iwalk_o,
    output logic                 ptw_if_flush_o,
    output logic                 ptw_legal_boundary_o,

    // CSRs
    input logic                  mstatus_mxr_i,
    input logic                  mstatus_sum_i,
    input smc_pkg::satp_t        satp_i,

    // SFENCE
    input logic                  tlb_flush_i,
    input logic [31:0]           vaddr_flush_i,
    input logic [ASIDWidth-1:0]  asid_flush_i,

    // Atomics
    input                        amo_sc_lsu_written_i,

    // Errors
    output logic                 instr_page_fault_o,
    output logic                 load_page_fault_o,
    output logic                 store_page_fault_o

    // TODO(hoangm): Determine if we want to extend tracer performance
    // counting to MMU ops
    // Performance Counters
);

  import smc_pkg::*;

  assign mmu_instr_err_o   = instr_err_i;
  assign mmu_data_err_o    = data_err_i;

  logic paging_en;
  logic paging_en_lsu;
  logic is_write;
  logic data_we;
  logic ptw_finish_lsu_dec_q, ptw_finish_lsu_dec_d;
  logic store_page_fault_q, store_page_fault_d;
  logic load_page_fault_q, load_page_fault_d;
  logic mmu_data_rvalid;
  logic instr_ptw;
  logic lsu_outstanding_req;

  mem_out_t mem_out;

  logic itlb_hit;
  logic dtlb_hit;
  logic dtlb_hit_lsu_op;
  logic itlb_ptw_active;
  logic dtlb_ptw_active;
  logic itlb_superpage;
  logic dtlb_superpage;

  logic [19:0] instr_addr_prev_upper;
  logic legal_boundary_q, legal_boundary_d;
  logic cross_page_boundary;

  logic mem_in_gnt;
  logic mem_in_rvalid;
  logic [31:0] mem_in_rdata;
  logic mem_in_err;

  logic [ASIDWidth-1:0] satp_asid;

  assign satp_asid = satp_i.asid[ASIDWidth-1:0];

  // Used to update the TLB rankings after every hit and
  // TLB entries after every miss. Otherwise, TLB rankings and entries would
  // update at incorrect times. Also update on a TLB flush.
  logic itlb_update_en;
  logic dtlb_update_en;

  assign itlb_update_en = tlb_flush_i || (paging_en &&
                        (itlb_hit || (ptw_finished_o && itlb_ptw_active)));

  assign dtlb_update_en = tlb_flush_i || (paging_en_lsu &&
                        (dtlb_hit || (ptw_finished_o && dtlb_ptw_active)));

  // We use lsu_req_in_dec_i to ensure that dtlb hits only occur during
  // load/stores since DMEM address always updates
  assign dtlb_hit_lsu_op = (dtlb_hit && lsu_req_in_dec_i);

  assign dtlb_ptw_active = ~itlb_ptw_active && ptw_active_o;
  assign ptw_instr_walk_o = itlb_ptw_active && ptw_active_o;

  // Faults can be raised either during the PTW or during a TLB hit.
  logic ptw_error;
  logic dmem_access_error;
  logic imem_access_error;

  tlb_update_t itlb_update, dtlb_update;
  pte_t        itlb_pte_content, dtlb_pte_content;

  logic [9:0] unused_itlb, unused_dtlb;
  assign unused_itlb = itlb_pte_content[9:0];
  assign unused_dtlb = dtlb_pte_content[9:0];

  smc_ptw #(
    .ASID_WIDTH             ( ASIDWidth                   )
  ) ptw (
    .clk_i                  ( clk_i                       ),
    .rst_ni                 ( rst_ni                      ),

    .mem_in_gnt_i           ( mem_in_gnt                  ),
    .mem_in_rvalid_i        ( mem_in_rvalid               ),
    .mem_in_rdata_i         ( mem_in_rdata                ),
    .mem_in_err_i           ( mem_in_err                  ),
    .mem_o                  ( mem_out                     ),

    .itlb_entry_o           ( itlb_update                 ),
    .itlb_hit_i             ( itlb_hit                    ),
    .itlb_vaddr_i           ( mmu_instr_addr_i            ),

    .dtlb_entry_o           ( dtlb_update                 ),
    .dtlb_hit_i             ( dtlb_hit                    ),
    .dtlb_vaddr_i           ( mmu_data_addr_i             ),

    .translation_en_i       ( paging_en                   ),
    .lsu_translation_en_i   ( paging_en_lsu               ),
    .ptw_active_o           ( ptw_active_o                ),
    .instr_walk_o           ( itlb_ptw_active             ),
    .ptw_finished_o         ( ptw_finished_o              ),
    .ptw_spec_walk_o        ( ptw_spec_walk_o             ),
    .ptw_spec_iwalk_o       ( ptw_spec_iwalk_o            ),

    .lsu_req_i              ( lsu_req_i                   ),
    .lsu_outstanding_req_i  ( lsu_outstanding_req         ),
    .is_write_i             ( is_write                    ),

    .mstatus_mxr_i          ( mstatus_mxr_i               ),
    .satp_root_ppn_i        ( satp_i.ppn                  ),
    .satp_asid_i            ( satp_asid                   ),

    .ptw_error_o            ( ptw_error                   )
  );

  smc_tlb #(
    .TLB_ENTRIES            ( ITLBEntries                 ),
    .ASID_WIDTH             ( ASIDWidth                   )
    ) itlb (
    .clk_i                  ( clk_i                       ),
    .rst_ni                 ( rst_ni                      ),

    .vaddr_i                ( mmu_instr_addr_i            ),
    .tlb_entry_update_i     ( itlb_update                 ),
    .update_en_i            ( itlb_update_en              ),
    .ptw_active_i           ( ptw_instr_walk_o            ),

    .tlb_flush_i            ( tlb_flush_i                 ),
    .satp_asid_i            ( satp_asid                   ),
    .vaddr_flush_i          ( vaddr_flush_i               ),
    .asid_flush_i           ( asid_flush_i[ASIDWidth-1:0] ),

    .tlb_hit_o              ( itlb_hit                    ),
    .pte_content_o          ( itlb_pte_content            ),
    .is_superpage_o         ( itlb_superpage              )
  );

  smc_tlb #(
    .TLB_ENTRIES            ( DTLBEntries                 ),
    .ASID_WIDTH             ( ASIDWidth                   )
    ) dtlb (
    .clk_i                  ( clk_i                       ),
    .rst_ni                 ( rst_ni                      ),

    .vaddr_i                ( mmu_data_addr_i             ),
    .tlb_entry_update_i     ( dtlb_update                 ),
    .update_en_i            ( dtlb_update_en              ),
    .ptw_active_i           ( dtlb_ptw_active             ),

    .tlb_flush_i            ( tlb_flush_i                 ),
    .satp_asid_i            ( satp_asid                   ),
    .vaddr_flush_i          ( vaddr_flush_i               ),
    .asid_flush_i           ( asid_flush_i[ASIDWidth-1:0] ),

    .tlb_hit_o              ( dtlb_hit                    ),
    .pte_content_o          ( dtlb_pte_content            ),
    .is_superpage_o         ( dtlb_superpage              )
  );


  // ID stage and LSU requests have different privilege levels based on mprv
  assign paging_en      = satp_i.mode & (priv_lvl_if_i  != PRIV_LVL_M);
  assign paging_en_lsu  = satp_i.mode & (priv_lvl_lsu_i != PRIV_LVL_M);

  // Categorize atomic RMW ops and stores as writes for pte permissions
  assign is_write = mmu_data_we_i != LOAD;

  // Check page access errors based on privilege mode and mstatus bits only
  assign dmem_access_error =
            (priv_lvl_lsu_i == PRIV_LVL_S && !mstatus_sum_i && dtlb_pte_content.u) ||
            (priv_lvl_lsu_i == PRIV_LVL_U && !dtlb_pte_content.u);

  assign imem_access_error =
            (priv_lvl_if_i == PRIV_LVL_S &&  itlb_pte_content.u) ||
            (priv_lvl_if_i == PRIV_LVL_U && !itlb_pte_content.u);


  // Don't flush the fifo for legal 4KiB boundary crossing. Immediately alert
  // the IF stage so only outstanding instr requests are accepted.
  assign cross_page_boundary = (mmu_instr_addr_i[11:0] == 12'b0) &&
                               (mmu_instr_addr_i[31:12] == (instr_addr_prev_upper + 20'b1));
  always_comb begin
    legal_boundary_d = 1'b0;
    if (paging_en) begin
      if ((~itlb_hit & lsu_outstanding_req) | instr_ptw) begin
        legal_boundary_d = cross_page_boundary & ~pc_mod_instr_i;
      end
    end
  end

  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      instr_addr_prev_upper  <= '0;
    end else if (mmu_instr_req_i) begin
      instr_addr_prev_upper  <= mmu_instr_addr_i[31:12];
    end
  end

  assign ptw_legal_boundary_o = legal_boundary_q;
  assign ptw_if_flush_o = ptw_spec_iwalk_o & !legal_boundary_d;


  // Both ITLB and DTLB misses cause a PTW into DMEM. We let outstanding
  // LSU requests finish.
  assign instr_ptw = ptw_spec_iwalk_o || ptw_instr_walk_o;

  always_comb begin
    lsu_outstanding_req = lsu_req_in_dec_i & ~lsu_req_i & instr_valid_id_i &
                            ~load_page_fault_q & ~store_page_fault_q;

    mem_in_gnt    = data_gnt_i;
    mem_in_rvalid = data_rvalid_i;
    mem_in_rdata  = data_rdata_i;
    mem_in_err    = data_err_i;
  end


  // IMEM Interface
  always_comb begin: imem_addr_translate
    instr_page_fault_o     = 1'b0;


    // ITLB hit
    if (paging_en && itlb_hit) begin
      instr_addr_o        = itlb_superpage ? {itlb_pte_content.ppn[19:10], mmu_instr_addr_i[21:0]} :
                                             {itlb_pte_content.ppn[19:0],  mmu_instr_addr_i[11:0]};
      instr_req_o         = mmu_instr_req_i;

      mmu_instr_rvalid_o  = instr_rvalid_i;
      mmu_instr_rdata_o   = instr_rdata_i;
      mmu_instr_gnt_o     = instr_gnt_i;

      instr_page_fault_o  = imem_access_error;

    // ITLB miss
    end else if (paging_en && (ptw_active_o | ~itlb_hit)) begin

      // Stall IF while PTW occurs through DMEM. Allow fetches that cross
      // page boundaries to complete.
      instr_addr_o        = mmu_instr_addr_i;
      instr_req_o         = '0;
      mmu_instr_rvalid_o  = legal_boundary_d ? instr_rvalid_i : 1'b1;
      mmu_instr_rdata_o   = instr_rdata_i;
      mmu_instr_gnt_o     = legal_boundary_d ? instr_gnt_i : 1'b1;

      instr_page_fault_o = ptw_error && ptw_instr_walk_o;

    // Paging disabled
    end else begin
      instr_addr_o        = mmu_instr_addr_i;
      instr_req_o         = mmu_instr_req_i && !instr_ptw;

      mmu_instr_rvalid_o  = instr_rvalid_i;
      mmu_instr_rdata_o   = instr_rdata_i;
      mmu_instr_gnt_o     = instr_gnt_i;
    end
  end

  // If we enter a multicycle state, we must pass rvalid to the LSU
  // immediately to perform ops reliant on instr_first_cycle
  assign mmu_data_rvalid = amo_sc_lsu_written_i || load_page_fault_q || store_page_fault_q;

  // DMEM Interface
  always_comb begin: dmem_addr_translate
    load_page_fault_d    = 1'b0;
    store_page_fault_d   = 1'b0;

    // DTLB hit
    if (paging_en_lsu & dtlb_hit_lsu_op & ~instr_ptw) begin

      // Check access permissions for current lsu requests which can come from:
      // 1. pte permissions for entries already in TLB
      // 2. core permissions from privilege mode & mstatus bits
      if (is_write) begin
        store_page_fault_d = instr_valid_id_i &
                              (!dtlb_pte_content.w || !dtlb_pte_content.d || dmem_access_error);
      end else begin
        load_page_fault_d  = instr_valid_id_i &
                              (!dtlb_pte_content.r || dmem_access_error);
      end

      // Construct outputs
      data_addr_o        = dtlb_superpage ? {dtlb_pte_content.ppn[19:10], mmu_data_addr_i[21:0]} :
                                            {dtlb_pte_content.ppn[19:0],  mmu_data_addr_i[11:0]};
      data_req_o         = mmu_data_req_i;
      data_we            = is_write;
      data_be_o          = mmu_data_be_i;
      data_wdata_o       = mmu_data_wdata_i;

      mmu_data_rvalid_o  = data_rvalid_i;
      mmu_data_rdata_o   = data_rdata_i;
      mmu_data_gnt_o     = data_gnt_i;

    // DTLB or ITLB miss
    end else if (paging_en || paging_en_lsu) begin

      if (ptw_error && dtlb_ptw_active) begin
        if (is_write) begin
          store_page_fault_d = instr_valid_id_i;
        end else begin
          load_page_fault_d = instr_valid_id_i;
        end
      end

      data_addr_o        = mem_out.addr;
      data_req_o         = mem_out.req;
      data_we            = mem_out.data_we;
      data_be_o          = mem_out.data_be;
      data_wdata_o       = mem_out.data_wdata;

      mmu_data_rvalid_o  = mmu_data_rvalid;
      mmu_data_rdata_o   = '0;
      mmu_data_gnt_o     = 1'b1;


    // Paging disabled
    end else begin
      data_addr_o        = mmu_data_addr_i;
      data_req_o         = mmu_data_req_i && !ptw_spec_walk_o;
      data_we            = is_write;
      data_be_o          = mmu_data_be_i;
      data_wdata_o       = mmu_data_wdata_i;

      mmu_data_rvalid_o  = data_rvalid_i;
      mmu_data_rdata_o   = data_rdata_i;
      mmu_data_gnt_o     = data_gnt_i;

      load_page_fault_d  = 1'b0;
      store_page_fault_d = 1'b0;
    end
  end

  // Pass along AMO op information and prevent accidental writes during
  // hardware exception requests as they trap to M mode and disable paging
  assign data_we_o = data_we & ~store_page_fault_o ? mmu_data_we_i : LOAD;

  // Send data requests originally suppressed due to a PTW
  assign ptw_finish_lsu_dec_d = ptw_finished_o & lsu_req_in_dec_i;

  assign store_page_fault_o = store_page_fault_q;
  assign load_page_fault_o = load_page_fault_q;



  always_ff @(posedge clk_i or negedge rst_ni) begin
    if (!rst_ni) begin
      ptw_finish_lsu_dec_q   <= 1'b0;
      legal_boundary_q       <= 1'b0;
      store_page_fault_q     <= 1'b0;
      load_page_fault_q      <= 1'b0;
    end else begin
      ptw_finish_lsu_dec_q   <= ptw_finish_lsu_dec_d;
      legal_boundary_q       <= legal_boundary_d;
      store_page_fault_q     <= store_page_fault_d;
      load_page_fault_q      <= load_page_fault_d;
    end
  end


  ////////////////
  // Assertions //
  ////////////////

  // TODO(hoangm): Determine if we need to move below assertion elsewhere
  // LSU request (regardless of Sv32) always takes more than one cycle
  `ASSERT(SmcDataAddressStable, lsu_req_i |=> $stable(data_addr_o));

  `ASSERT(SmcDataCmdValid, data_we_o inside {LOAD, STORE, AMO_RMW_SWAP,
          AMO_RMW_ADD, AMO_RMW_XOR, AMO_RMW_AND, AMO_RMW_OR, AMO_RMW_MIN,
          AMO_RMW_MAX, AMO_RMW_MINU, AMO_RMW_MAXU})
endmodule
