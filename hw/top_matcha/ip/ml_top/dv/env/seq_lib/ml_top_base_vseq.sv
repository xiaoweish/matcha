// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class ml_top_base_vseq extends cip_base_vseq #(
    .RAL_T               (ml_top_reg_block),
    .CFG_T               (ml_top_env_cfg),
    .COV_T               (ml_top_env_cov),
    .VIRTUAL_SEQUENCER_T (ml_top_virtual_sequencer)
  );
  `uvm_object_utils(ml_top_base_vseq)

  // various knobs to enable certain routines
  bit do_ml_top_init = 1'b1;

  `uvm_object_new

  virtual task dut_init(string reset_kind = "HARD");
    super.dut_init();
    super.do_clear_all_interrupts = 1'b0;
    if (do_ml_top_init) ml_top_init();
  endtask

  virtual task dut_shutdown();
    // check for pending ml_top operations and wait for them to complete
    // TODO
  endtask

  // setup basic ml_top features
  virtual task ml_top_init();
    ral.ctrl.ml_reset.set(1'b0);
    csr_update(ral.ctrl);

    //`uvm_error(`gfn, "FIXME")
  endtask

endclass : ml_top_base_vseq
