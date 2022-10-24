// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

package ml_top_env_pkg;
  // dep packages
  import uvm_pkg::*;
  import top_pkg::*;
  import dv_utils_pkg::*;
  import dv_lib_pkg::*;
  import tl_agent_pkg::*;
  import cip_base_pkg::*;
  import dv_base_reg_pkg::*;
  import csr_utils_pkg::*;
  import ml_top_ral_pkg::*;

  // macro includes
  `include "uvm_macros.svh"
  `include "dv_macros.svh"

  // parameters

  // types

  // functions

  // package sources
  `include "ml_top_env_cfg.sv"
  `include "ml_top_env_cov.sv"
  `include "ml_top_virtual_sequencer.sv"
  `include "ml_top_scoreboard.sv"
  `include "ml_top_env.sv"
  `include "ml_top_vseq_list.sv"

endpackage
