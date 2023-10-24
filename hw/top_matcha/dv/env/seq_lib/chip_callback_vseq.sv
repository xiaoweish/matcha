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

class chip_callback_vseq extends cip_base_vseq #(
    .CFG_T               (chip_env_cfg),
    .RAL_T               (chip_reg_block),
    .COV_T               (chip_env_cov),
    .VIRTUAL_SEQUENCER_T (chip_virtual_sequencer)
  );

  `uvm_object_utils(chip_callback_vseq)
  `uvm_object_new

  virtual task pre_apply_reset();
    // Do nothing but can be overridden in closed source environment.
  endtask

  virtual task post_apply_reset(string reset_kind = "HARD");
    // Do nothing but can be overridden in closed source environment.
  endtask

  virtual task pre_dut_init();
    // Do nothing but can be overridden in closed source environment.
  endtask

  virtual task post_dut_init();
    // Do nothing but can be overridden in closed source environment.
  endtask
endclass
