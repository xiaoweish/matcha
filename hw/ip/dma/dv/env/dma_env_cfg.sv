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


class dma_env_cfg extends cip_base_env_cfg #(.RAL_T(dma_reg_block));

  // ext component cfgs
  rand tl_agent_cfg m_reader_tl_agent_cfg;
  rand tl_agent_cfg m_writer_tl_agent_cfg;

  `uvm_object_utils_begin(dma_env_cfg)
    `uvm_field_object(m_reader_tl_agent_cfg, UVM_DEFAULT)
    `uvm_field_object(m_writer_tl_agent_cfg, UVM_DEFAULT)
  `uvm_object_utils_end

  `uvm_object_new

  virtual function void initialize(bit [31:0] csr_base_addr = 32'h40200000);
    super.initialize(csr_base_addr);
    // create reader_tl agent config obj
    m_reader_tl_agent_cfg = tl_agent_cfg::type_id::create("m_reader_tl_agent_cfg");
    m_reader_tl_agent_cfg.if_mode = dv_utils_pkg::Device;
    m_reader_tl_agent_cfg.is_active = 1;
    m_reader_tl_agent_cfg.device_can_rsp_on_same_cycle = 1;

    // create writer_tl agent config obj
    m_writer_tl_agent_cfg = tl_agent_cfg::type_id::create("m_writer_tl_agent_cfg");
    m_writer_tl_agent_cfg.if_mode = dv_utils_pkg::Device;
    m_writer_tl_agent_cfg.is_active = 1;
    m_writer_tl_agent_cfg.device_can_rsp_on_same_cycle = 1;

    // only support 1 outstanding TL items in tlul_adapter
    m_tl_agent_cfg.max_outstanding_req = 1;
  endfunction

endclass
