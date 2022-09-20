# Copyright 2022 Google contributors.
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@lowrisc_opentitan//rules:fusesoc.bzl", "fusesoc_build")

fusesoc_build(
    name = "verilator",
    srcs = [
        ":all_files",
    ],
    cores = [
        "//:cores",
    ],
    data = ["@lowrisc_opentitan//hw/ip/otbn:all_files"],
    systems = ["lowrisc:dv:chip_verilator_sim"],
    tags = ["verilator"],
    target = "sim",
)

filegroup(
    name = "all_files",
    srcs = glob(["**"]) + [
        "//hw/top_matcha:all_files",
    ],
    visibility = ["//visibility:public"],
)
