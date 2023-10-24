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


// smoke test vseq
class dma_smoke_vseq extends dma_base_vseq;
  `uvm_object_utils(dma_smoke_vseq)

  `uvm_object_new

  localparam uint DMA_READ_ADDR 	= 32'h10008000;
  localparam uint DMA_WRITE_ADDR 	= 32'h50020000;
  localparam uint DMA_LINE_WIDTH	= 1;
  localparam uint DMA_DATA_SIZE 	= 1;
  localparam uint DMA_LINE_STRIDE	= 0;

  tl_device_seq reader_device_seq;
  tl_device_seq writer_device_seq;

  // A set of bytes expected to be received on writer tl
  byte exp_writer_data_q[$];

  task process_reader_request();
    tl_seq_item item;

    forever begin
      p_sequencer.reader_tl_rx_fifo.get(item);

      `uvm_info(`gfn, $sformatf("Sending data from reader_tl:\n%0h", item.d_data), UVM_HIGH)
      exp_writer_data_q.push_back(item.d_data & 32'h000000FF);
    end
  endtask

  task start_reader_device_seq();
    // Create and start tl_device_seq on reader_tl
    reader_device_seq = tl_device_seq#()::type_id::create("reader_device_seq");
    reader_device_seq.start(p_sequencer.reader_tl_sequencer_h);

  endtask

  task start_writer_device_seq();
    // Create and start tl_device_seq on writer_tl
    writer_device_seq = tl_device_seq#()::type_id::create("writer_device_seq");
    writer_device_seq.start(p_sequencer.writer_tl_sequencer_h);
  endtask

  virtual task body();
    // super.body();

    fork start_reader_device_seq(); join_none
    fork start_writer_device_seq(); join_none

    #1000
    `uvm_info(`gfn, "Configuring DMA", UVM_HIGH)
    dma_setup(DMA_READ_ADDR, DMA_WRITE_ADDR, DMA_LINE_WIDTH, DMA_DATA_SIZE, DMA_LINE_STRIDE);

    #1000
    `uvm_info(`gfn, "Starting DMA", UVM_HIGH)
    dma_start();

    // Spawn off a thread to handle reader tl
    fork process_reader_request(); join_none

    // Spawn off a thread to handle writer tl
    fork get_writer_data_items(); join_none

    #100000
    foreach (exp_writer_data_q[i]) begin
      `DV_CHECK_EQ(writer_data_q[i], exp_writer_data_q[i], $sformatf("index: %0d", i))
    end
  endtask : body

endclass : dma_smoke_vseq
