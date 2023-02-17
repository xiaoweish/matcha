// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class i2s_virtual_sequencer extends cip_base_virtual_sequencer #(.CFG_T(i2s_env_cfg),
                                                                  .COV_T(i2s_env_cov));
  `uvm_component_utils(i2s_virtual_sequencer)

  i2s_sequencer  i2s_sequencer_h;

  `uvm_component_new

endclass
