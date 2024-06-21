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


class ml_top_env_cfg extends cip_base_env_cfg #(.RAL_T(ml_top_reg_block));

  // ext component cfgs

  `uvm_object_utils_begin(ml_top_env_cfg)
  `uvm_object_utils_end

  `uvm_object_new

  virtual function void initialize(bit [31:0] csr_base_addr = '1);
    super.initialize(csr_base_addr);

    num_interrupts = 0;
    // set num_interrupts & num_alerts
    //begin
    //uvm_reg rg = ral.get_reg_by_name("intr_state");
    //if (rg != null) begin
    //  num_interrupts = 0; //ral.intr_state.get_n_used_bits();
    //end
    //end
  endfunction

endclass
