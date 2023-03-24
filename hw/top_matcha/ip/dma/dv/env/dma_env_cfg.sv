// Copyright 2023 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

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
    m_reader_tl_agent_cfg.a_valid_delay_min = 0;
    m_reader_tl_agent_cfg.a_valid_delay_max = 0;
    m_reader_tl_agent_cfg.d_valid_delay_min = 0;
    m_reader_tl_agent_cfg.d_valid_delay_max = 0;
    m_reader_tl_agent_cfg.a_ready_delay_min = 0;
    m_reader_tl_agent_cfg.a_ready_delay_max = 0;
    m_reader_tl_agent_cfg.d_ready_delay_min = 0;
    m_reader_tl_agent_cfg.d_ready_delay_max = 0;

    // create writer_tl agent config obj
    m_writer_tl_agent_cfg = tl_agent_cfg::type_id::create("m_writer_tl_agent_cfg");
    m_writer_tl_agent_cfg.if_mode = dv_utils_pkg::Device;
    m_writer_tl_agent_cfg.is_active = 1;
    m_writer_tl_agent_cfg.device_can_rsp_on_same_cycle = 1;
    m_writer_tl_agent_cfg.a_valid_delay_min = 0;
    m_writer_tl_agent_cfg.a_valid_delay_max = 0;
    m_writer_tl_agent_cfg.d_valid_delay_min = 0;
    m_writer_tl_agent_cfg.d_valid_delay_max = 0;
    m_writer_tl_agent_cfg.a_ready_delay_min = 0;
    m_writer_tl_agent_cfg.a_ready_delay_max = 0;
    m_writer_tl_agent_cfg.d_ready_delay_min = 0;
    m_writer_tl_agent_cfg.d_ready_delay_max = 0;

    // only support 1 outstanding TL items in tlul_adapter
    m_tl_agent_cfg.max_outstanding_req = 1;
  endfunction

endclass
