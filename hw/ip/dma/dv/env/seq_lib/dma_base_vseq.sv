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


class dma_base_vseq extends cip_base_vseq #(
    .RAL_T               (dma_reg_block),
    .CFG_T               (dma_env_cfg),
    .COV_T               (dma_env_cov),
    .VIRTUAL_SEQUENCER_T (dma_virtual_sequencer)
  );
  `uvm_object_utils(dma_base_vseq)

  // various knobs to enable certain routines
  bit do_dma_init = 1'b1;

  // Local queue for holding received writer data
  byte writer_data_q[$];

  `uvm_object_new

  // Grab packets sent by the DUT over the writer tl
  virtual task get_writer_data_items();
    tl_seq_item item;

    forever begin
      p_sequencer.writer_tl_rx_fifo.get(item);
      `uvm_info(`gfn, $sformatf("Received data from DMA:\n%0h", item.a_data), UVM_HIGH)
      writer_data_q.push_back(item.a_data & 32'h000000FF);
    end
  endtask

  virtual task dut_init(string reset_kind = "HARD");
    super.dut_init();
    if (do_dma_init) dma_init();
  endtask

  virtual task dut_shutdown();
    // check for pending dma operations and wait for them to complete
    // TODO
  endtask

  // setup basic dma features
  virtual task dma_init();
  endtask

  virtual task dma_setup(int read_addr, int write_addr, int line_width, int line_count, int line_stride);
    ral.rdr_start_addr.set(read_addr);
    csr_update(.csr(ral.rdr_start_addr));
    ral.rdr_length.set(line_width);
    csr_update(.csr(ral.rdr_length));
    ral.rdr_line_cnt.set(line_count);
    csr_update(.csr(ral.rdr_line_cnt));
    ral.rdr_stride.set(line_stride);
    csr_update(.csr(ral.rdr_stride));

    ral.wtr_start_addr.set(write_addr);
    csr_update(.csr(ral.wtr_start_addr));
    ral.wtr_length.set(line_width);
    csr_update(.csr(ral.wtr_length));
    ral.wtr_line_cnt.set(line_count);
    csr_update(.csr(ral.wtr_line_cnt));
    ral.wtr_stride.set(line_stride);
    csr_update(.csr(ral.wtr_stride));
  endtask

  virtual task dma_start();
    ral.ctrl.rdr_start.set(1'b1);
    ral.ctrl.wtr_start.set(1'b1);
    ral.ctrl.rdr_sync_dis.set(1'b1);
    ral.ctrl.wtr_sync_dis.set(1'b1);
    csr_update(.csr(ral.ctrl));
  endtask

endclass : dma_base_vseq
