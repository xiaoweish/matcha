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


class tlul_mailbox_env extends cip_base_env #(
    .CFG_T              (tlul_mailbox_env_cfg),
    .COV_T              (tlul_mailbox_env_cov),
    .VIRTUAL_SEQUENCER_T(tlul_mailbox_virtual_sequencer),
    .SCOREBOARD_T       (tlul_mailbox_scoreboard)
  );
  `uvm_component_utils(tlul_mailbox_env)

  `uvm_component_new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
  endfunction

endclass
