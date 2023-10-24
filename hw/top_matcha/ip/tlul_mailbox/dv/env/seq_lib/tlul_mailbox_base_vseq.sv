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

class tlul_mailbox_base_vseq extends cip_base_vseq #(
    .RAL_T               (tlul_mailbox_reg_block),
    .CFG_T               (tlul_mailbox_env_cfg),
    .COV_T               (tlul_mailbox_env_cov),
    .VIRTUAL_SEQUENCER_T (tlul_mailbox_virtual_sequencer)
  );
  `uvm_object_utils(tlul_mailbox_base_vseq)

  // various knobs to enable certain routines
  bit do_tlul_mailbox_init = 1'b1;

  `uvm_object_new

  virtual task dut_init(string reset_kind = "HARD");
    super.dut_init();
    if (do_tlul_mailbox_init) tlul_mailbox_init();
  endtask

  virtual task dut_shutdown();
    // check for pending tlul_mailbox operations and wait for them to complete
    // TODO
  endtask

  // setup basic tlul_mailbox features
  virtual task tlul_mailbox_init();
    `uvm_error(`gfn, "FIXME")
  endtask

endclass : tlul_mailbox_base_vseq
