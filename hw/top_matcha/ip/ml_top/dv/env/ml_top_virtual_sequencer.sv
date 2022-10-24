// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

class ml_top_virtual_sequencer extends cip_base_virtual_sequencer #(
    .CFG_T(ml_top_env_cfg),
    .COV_T(ml_top_env_cov)
  );
  `uvm_component_utils(ml_top_virtual_sequencer)


  `uvm_component_new

endclass
