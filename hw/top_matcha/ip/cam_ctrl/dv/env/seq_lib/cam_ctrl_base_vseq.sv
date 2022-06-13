// Copyright 2022 Google LLC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class cam_ctrl_base_vseq extends cip_base_vseq #(
    .RAL_T               (cam_ctrl_reg_block),
    .CFG_T               (cam_ctrl_env_cfg),
    .COV_T               (cam_ctrl_env_cov),
    .VIRTUAL_SEQUENCER_T (cam_ctrl_virtual_sequencer)
  );
  `uvm_object_utils(cam_ctrl_base_vseq)

  // various knobs to enable certain routines
  bit do_cam_ctrl_init = 1'b1;

  `uvm_object_new

  virtual task dut_init(string reset_kind = "HARD");
    super.dut_init();
    if (do_cam_ctrl_init) cam_ctrl_init();
  endtask

  virtual task dut_shutdown();
    // check for pending cam_ctrl operations and wait for them to complete
    // TODO
  endtask

  // setup basic cam_ctrl features
  virtual task cam_ctrl_init();
    `uvm_error(`gfn, "FIXME")
  endtask

endclass : cam_ctrl_base_vseq
