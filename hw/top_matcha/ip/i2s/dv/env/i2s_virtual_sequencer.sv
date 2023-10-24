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


class i2s_virtual_sequencer extends cip_base_virtual_sequencer #(.CFG_T(i2s_env_cfg),
                                                                  .COV_T(i2s_env_cov));
  `uvm_component_utils(i2s_virtual_sequencer)

  i2s_sequencer  i2s_sequencer_h;

  `uvm_component_new

endclass
