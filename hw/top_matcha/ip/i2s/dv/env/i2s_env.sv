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


class i2s_env extends cip_base_env #(.CFG_T               (i2s_env_cfg),
                                      .COV_T               (i2s_env_cov),
                                      .VIRTUAL_SEQUENCER_T (i2s_virtual_sequencer),
                                      .SCOREBOARD_T        (i2s_scoreboard));
  `uvm_component_utils(i2s_env)

  i2s_agent              m_i2s_agent;

  `uvm_component_new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    m_i2s_agent = i2s_agent::type_id::create("m_i2s_agent", this);
    uvm_config_db#(i2s_agent_cfg)::set(this, "m_i2s_agent*", "cfg", cfg.m_i2s_agent_cfg);
    cfg.m_i2s_agent_cfg.en_cov = cfg.en_cov;
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    if (cfg.en_scb) begin
      m_i2s_agent.monitor.tx_analysis_port.connect(scoreboard.i2s_tx_fifo.analysis_export);
      m_i2s_agent.monitor.rx_analysis_port.connect(scoreboard.i2s_rx_fifo.analysis_export);
    end
    if (cfg.m_i2s_agent_cfg.is_active) begin
      virtual_sequencer.i2s_sequencer_h = m_i2s_agent.sequencer;
    end
  endfunction

endclass
