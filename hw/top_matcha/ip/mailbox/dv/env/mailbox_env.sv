// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class mailbox_env extends cip_base_env #(
    .CFG_T              (mailbox_env_cfg),
    .COV_T              (mailbox_env_cov),
    .VIRTUAL_SEQUENCER_T(mailbox_virtual_sequencer),
    .SCOREBOARD_T       (mailbox_scoreboard)
  );
  `uvm_component_utils(mailbox_env)

  `uvm_component_new

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
  endfunction

endclass
