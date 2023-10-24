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


// combine all i2s seqs (except below seqs) in one seq to run sequentially
// 1. csr seq, which requires scb to be disabled
// 2. i2s_rx_oversample_vseq, which requires zero_delays as it's very timing sensitive
class i2s_stress_all_vseq extends i2s_base_vseq;
  `uvm_object_utils(i2s_stress_all_vseq)

  `uvm_object_new

  constraint num_trans_c {
    num_trans inside {[3:6]};
  }

  task body();
    string seq_names[] = {"i2s_smoke_vseq",
                          "i2s_tx_rx_vseq",
                          "i2s_fifo_full_vseq",
                          "i2s_fifo_overflow_vseq",
                          "i2s_fifo_reset_vseq",
                          "i2s_common_vseq", // for intr_test
                          "i2s_intr_vseq",
                          "i2s_noise_filter_vseq",
                          "i2s_rx_start_bit_filter_vseq",
                          "i2s_rx_parity_err_vseq",
                          "i2s_tx_ovrd_vseq",
                          "i2s_perf_vseq",
                          "i2s_long_xfer_wo_dly_vseq",
                          "i2s_loopback_vseq"};
    for (int i = 1; i <= num_trans; i++) begin
      uvm_sequence   seq;
      i2s_base_vseq i2s_vseq;
      uint           seq_idx = $urandom_range(0, seq_names.size - 1);

      seq = create_seq_by_name(seq_names[seq_idx]);
      `downcast(i2s_vseq, seq)

      // if upper seq disables do_apply_reset for this seq, then can't issue reset
      // as upper seq may drive reset
      if (do_apply_reset) i2s_vseq.do_apply_reset = $urandom_range(0, 1);
      else                i2s_vseq.do_apply_reset = 0;

      i2s_vseq.set_sequencer(p_sequencer);
      `DV_CHECK_RANDOMIZE_FATAL(i2s_vseq)
      if (seq_names[seq_idx] == "i2s_common_vseq") begin
        i2s_common_vseq common_vseq;
        `downcast(common_vseq, i2s_vseq);
        common_vseq.common_seq_type = "intr_test";
      end

      i2s_vseq.start(p_sequencer);
    end
  endtask : body

endclass
