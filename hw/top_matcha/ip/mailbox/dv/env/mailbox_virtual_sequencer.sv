// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class mailbox_virtual_sequencer extends cip_base_virtual_sequencer #(
    .CFG_T(mailbox_env_cfg),
    .COV_T(mailbox_env_cov)
  );
  `uvm_component_utils(mailbox_virtual_sequencer)


  `uvm_component_new

endclass
