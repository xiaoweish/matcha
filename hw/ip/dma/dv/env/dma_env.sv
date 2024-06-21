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


class dma_env extends cip_base_env #(
    .CFG_T              (dma_env_cfg),
    .COV_T              (dma_env_cov),
    .VIRTUAL_SEQUENCER_T(dma_virtual_sequencer),
    .SCOREBOARD_T       (dma_scoreboard)
  );
  `uvm_component_utils(dma_env)

  tl_agent m_reader_tl_agent;
  tl_agent m_writer_tl_agent;

  `uvm_component_new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    // create components
    m_reader_tl_agent = tl_agent::type_id::create("m_reader_tl_agent", this);
    uvm_config_db#(tl_agent_cfg)::set(this, "m_reader_tl_agent*", "cfg", cfg.m_reader_tl_agent_cfg);
    cfg.m_reader_tl_agent_cfg.en_cov = cfg.en_cov;
    // create components
    m_writer_tl_agent = tl_agent::type_id::create("m_writer_tl_agent", this);
    uvm_config_db#(tl_agent_cfg)::set(this, "m_writer_tl_agent*", "cfg", cfg.m_writer_tl_agent_cfg);
    cfg.m_writer_tl_agent_cfg.en_cov = cfg.en_cov;
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg.en_scb) begin
      m_reader_tl_agent.monitor.a_chan_port.connect(scoreboard.reader_tl_a_chan_fifo.analysis_export);
      m_reader_tl_agent.monitor.d_chan_port.connect(scoreboard.reader_tl_d_chan_fifo.analysis_export);
      m_writer_tl_agent.monitor.a_chan_port.connect(scoreboard.writer_tl_a_chan_fifo.analysis_export);
      m_writer_tl_agent.monitor.d_chan_port.connect(scoreboard.writer_tl_d_chan_fifo.analysis_export);
    end
    if (cfg.is_active && cfg.m_reader_tl_agent_cfg.is_active) begin
      virtual_sequencer.reader_tl_sequencer_h = m_reader_tl_agent.sequencer;
    end
    if (cfg.is_active && cfg.m_writer_tl_agent_cfg.is_active) begin
      virtual_sequencer.writer_tl_sequencer_h = m_writer_tl_agent.sequencer;
    end

    // Connect the DUT's reader tl to the sequencer
    m_reader_tl_agent.monitor.d_chan_port.connect(
	    virtual_sequencer.reader_tl_rx_fifo.analysis_export);

    // Connect the DUT's writer tl to the sequencer
    m_writer_tl_agent.monitor.a_chan_port.connect(
	    virtual_sequencer.writer_tl_rx_fifo.analysis_export);
  endfunction

endclass
