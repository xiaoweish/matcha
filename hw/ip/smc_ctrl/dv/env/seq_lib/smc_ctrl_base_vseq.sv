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


class smc_ctrl_base_vseq extends cip_base_vseq #(
    .RAL_T               (smc_ctrl_reg_block),
    .CFG_T               (smc_ctrl_env_cfg),
    .COV_T               (smc_ctrl_env_cov),
    .VIRTUAL_SEQUENCER_T (smc_ctrl_virtual_sequencer)
  );
  `uvm_object_utils(smc_ctrl_base_vseq)

  // various knobs to enable certain routines
  bit do_smc_ctrl_init = 1'b1;

  `uvm_object_new

  virtual task dut_init(string reset_kind = "HARD");
    super.dut_init();
    if (do_smc_ctrl_init) smc_ctrl_init();
  endtask

  virtual task dut_shutdown();
    // check for pending smc_ctrl operations and wait for them to complete
    // TODO
  endtask

  // setup basic smc_ctrl features
  virtual task smc_ctrl_init();
    `uvm_error(`gfn, "FIXME")
  endtask

endclass : smc_ctrl_base_vseq
