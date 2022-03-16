// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class smc_ctrl_virtual_sequencer extends cip_base_virtual_sequencer #(
    .CFG_T(smc_ctrl_env_cfg),
    .COV_T(smc_ctrl_env_cov)
  );
  `uvm_component_utils(smc_ctrl_virtual_sequencer)


  `uvm_component_new

endclass
