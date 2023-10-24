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


// test TX override feature through i2s.OVRD and check the pin
class i2s_tx_ovrd_vseq extends i2s_smoke_vseq;
  `uvm_object_utils(i2s_tx_ovrd_vseq)

  `uvm_object_new

  // add orvd test on tx and make sure no side-effect on rx
  virtual task send_tx_byte(byte data);
    bit en_ovrd;
    bit txval;
    bit exp;

    // add 1 i2s clk to make sure previous i2s TX transfer is done completedly
    #(cfg.m_i2s_agent_cfg.vif.i2s_clk_period_ns * 1ns);

    // disable monitor as monitor can't handle this
    cfg.m_i2s_agent_cfg.en_tx_monitor = 0;
    repeat ($urandom_range(1, 5)) begin
      `DV_CHECK_STD_RANDOMIZE_FATAL(en_ovrd)
      `DV_CHECK_STD_RANDOMIZE_FATAL(txval)
      `DV_CHECK_MEMBER_RANDOMIZE_FATAL(dly_to_next_trans)

      if (en_ovrd) exp = txval;
      else         exp = 1;
      csr_wr(.ptr(ral.ovrd), .value({txval, en_ovrd}));
      cfg.clk_rst_vif.wait_clks(1);
      if (!cfg.under_reset) `DV_CHECK_EQ(cfg.m_i2s_agent_cfg.vif.i2s_tx, exp)
      cfg.clk_rst_vif.wait_clks(dly_to_next_trans);
    end
    // disable ovrd
    csr_wr(.ptr(ral.ovrd), .value(0));
    cfg.clk_rst_vif.wait_clks(1);
    cfg.m_i2s_agent_cfg.en_tx_monitor = 1;

    super.send_tx_byte(data);
  endtask

endclass : i2s_tx_ovrd_vseq
