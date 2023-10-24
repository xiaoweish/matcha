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


class i2s_env_cfg extends cip_base_env_cfg #(.RAL_T(i2s_reg_block));

  // ext component cfgs
  rand i2s_agent_cfg   m_i2s_agent_cfg;
  // during break error, DUT will trigger additional frame/parity errors, which mon doesn't catch
  // disable parity/frame check in this period
  bit  disable_scb_rx_parity_check;
  bit  disable_scb_rx_frame_check;

  `uvm_object_utils_begin(i2s_env_cfg)
    `uvm_field_object(m_i2s_agent_cfg, UVM_DEFAULT)
  `uvm_object_utils_end

  `uvm_object_new

  virtual function void initialize(bit [TL_AW-1:0] csr_base_addr = '1);
    list_of_alerts = i2s_env_pkg::LIST_OF_ALERTS;
    super.initialize(csr_base_addr);
    // create i2s agent config obj
    m_i2s_agent_cfg = i2s_agent_cfg::type_id::create("m_i2s_agent_cfg");
    // set num_interrupts & num_alerts which will be used to create coverage and more
    num_interrupts = ral.intr_state.get_n_used_bits();
    // only support 1 outstanding TL item
    m_tl_agent_cfg.max_outstanding_req = 1;
  endfunction

  // i2s doesn't have reset pin. When reset occurs/clears,
  // need to call reset function in i2s_agent_cfg
  virtual function void reset_asserted();
    super.reset_asserted();
    m_i2s_agent_cfg.reset_asserted();
  endfunction

  virtual function void reset_deasserted();
    super.reset_deasserted();
    m_i2s_agent_cfg.reset_deasserted();
  endfunction
endclass
