CAPI=2:
# Copyright 2022 Google contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0
name: ${instance_vlnv("lowrisc:ip:rv_plic_smc")}
description: "RISC-V Platform Interrupt Controller (PLIC)"

filesets:
  files_rtl:
    depend:
      - lowrisc:ip:rv_plic_smc_component
      - lowrisc:ip:tlul
      - lowrisc:prim:subreg
    files:
      - rtl/rv_plic_smc_reg_pkg.sv
      - rtl/rv_plic_smc_reg_top.sv
      - rtl/rv_plic_smc.sv
    file_type: systemVerilogSource

parameters:
  SYNTHESIS:
    datatype: bool
    paramtype: vlogdefine

targets:
  default: &default_target
    filesets:
      - files_rtl
    toplevel: rv_plic_smc

  lint:
    <<: *default_target
    default_tool: verilator
    parameters:
      - SYNTHESIS=true
    tools:
      verilator:
        mode: lint-only
        verilator_options:
          - "-Wall"
