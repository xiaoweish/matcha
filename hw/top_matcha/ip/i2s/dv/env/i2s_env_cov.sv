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


class i2s_env_cov extends cip_base_env_cov #(.CFG_T(i2s_env_cfg));
  `uvm_component_utils(i2s_env_cov)

  covergroup fifo_level_cg with function sample(i2s_dir_e dir, int lvl, bit rst);
    cp_dir: coverpoint dir;
    cp_lvl: coverpoint lvl {
      bins all_levels[] = {[0:I2S_FIFO_DEPTH]};
    }
    cp_rst: coverpoint rst;
    cross cp_dir, cp_lvl, cp_rst;
  endgroup

  // Cover all combinations of 2 different clocks
  covergroup baud_rate_w_core_clk_cg with function sample(baud_rate_e baud_rate,
                                                          int clk_freq);
    cp_baud_rate: coverpoint baud_rate;
    cp_clk_freq:  coverpoint clk_freq {
      bins freqs[] = {24, 25, 48, 50, 100};
    }
    cross cp_baud_rate, cp_clk_freq {
      ignore_bins unsupported = binsof(cp_baud_rate) intersect {BaudRate1p5Mbps} &&
                                binsof(cp_clk_freq)  intersect {24};
    }
  endgroup

  function new(string name, uvm_component parent);
    super.new(name, parent);
    fifo_level_cg = new();
    baud_rate_w_core_clk_cg = new();
  endfunction : new

endclass
