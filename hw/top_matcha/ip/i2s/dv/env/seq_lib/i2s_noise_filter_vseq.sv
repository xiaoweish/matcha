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


// test small glitch that can be filtered when noise filter is enabled
class i2s_noise_filter_vseq extends i2s_tx_rx_vseq;
  `uvm_object_utils(i2s_noise_filter_vseq)

  `uvm_object_new

  // add noise before sending rx byte
  // check rxidle should be high after adding noise
  virtual task send_rx_byte(byte data);
    int core_clk_period_ps = cfg.clk_rst_vif.clk_period_ps;

    // monitor doesn't filter glitch less than 1 core cycle, need to disable it
    cfg.m_i2s_agent_cfg.en_rx_monitor = 0;
    if (en_noise_filter) begin
      // i2s clk is much slower than core clk
      // need large number to check if the glitch has no impact to i2s
      repeat ($urandom_range(1, 10_000)) begin
        cfg.m_i2s_agent_cfg.vif.drive_i2s_rx_glitch(
            .max_glitch_ps(core_clk_period_ps), // 1 core clk
            // need 3 core clk cycles to push out the glitch before next drive
            .stable_ps_after_glitch(core_clk_period_ps * 3));
      end
      csr_rd_check(.ptr(ral.status.rxidle), .compare_value(1));
    end
    cfg.m_i2s_agent_cfg.en_rx_monitor = 1;
    super.send_rx_byte(data);
  endtask

endclass : i2s_noise_filter_vseq
