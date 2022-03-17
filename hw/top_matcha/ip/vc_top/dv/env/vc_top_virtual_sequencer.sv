// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class vc_top_virtual_sequencer extends cip_base_virtual_sequencer #(
    .CFG_T(vc_top_env_cfg),
    .COV_T(vc_top_env_cov)
  );
  `uvm_component_utils(vc_top_virtual_sequencer)


  `uvm_component_new

endclass
