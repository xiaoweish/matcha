// Copyright 2023 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class dma_virtual_sequencer extends cip_base_virtual_sequencer #(
    .CFG_T(dma_env_cfg),
    .COV_T(dma_env_cov)
  );
  `uvm_component_utils(dma_virtual_sequencer)

  tl_sequencer reader_tl_sequencer_h;
  tl_sequencer writer_tl_sequencer_h;

  // Grab packets from reader_tl_if
  uvm_tlm_analysis_fifo #(tl_seq_item) reader_tl_rx_fifo;

  // Grab packets from writer_tl_if
  uvm_tlm_analysis_fifo #(tl_seq_item) writer_tl_rx_fifo;

  `uvm_component_new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    reader_tl_rx_fifo = new("reader_tl_rx_fifo", this);
    writer_tl_rx_fifo = new("writer_tl_rx_fifo", this);
  endfunction

endclass
