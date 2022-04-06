// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class mailbox_base_vseq extends cip_base_vseq #(
    .RAL_T               (mailbox_reg_block),
    .CFG_T               (mailbox_env_cfg),
    .COV_T               (mailbox_env_cov),
    .VIRTUAL_SEQUENCER_T (mailbox_virtual_sequencer)
  );
  `uvm_object_utils(mailbox_base_vseq)

  // various knobs to enable certain routines
  bit do_mailbox_init = 1'b1;

  `uvm_object_new

  virtual task dut_init(string reset_kind = "HARD");
    super.dut_init();
    if (do_mailbox_init) mailbox_init();
  endtask

  virtual task dut_shutdown();
    // check for pending mailbox operations and wait for them to complete
    // TODO
  endtask

  // setup basic mailbox features
  virtual task mailbox_init();
    `uvm_error(`gfn, "FIXME")
  endtask

endclass : mailbox_base_vseq
