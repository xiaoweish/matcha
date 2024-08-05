# Copyright 2023 Google LLC
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@bazel_skylib//rules:common_settings.bzl", "string_list_flag")
load("//rules:verilator.bzl", "target_fusesoc_build")

package(default_visibility = ["//visibility:public"])

# This configuration exposes fusesoc's "make_options" to enable parallel
# compilation of the verilated model.
string_list_flag(
    name = "make_options",
    build_setting_default = [
        "-j",
        "$(nproc)",
    ],
)

target_fusesoc_build(
    name = "matcha",
    output_groups = {
        "binary": ["sim-verilator/Vchip_sim_tb"],
    },
)

target_fusesoc_build(
    name = "sencha",
    output_groups = {
        "binary": ["sim-verilator/Vsencha_sim_tb"],
    },
)

filegroup(
    name = "matcha_verilator_bin",
    srcs = [":matcha_verilator_real"],
    output_group = "binary",
)

filegroup(
    name = "sencha_verilator_bin",
    srcs = [":sencha_verilator_real"],
    output_group = "binary",
)

# This is used in CI steps that do not want to run Verilator tests, and thus
# do not want to accidentally build the Verilator model. This causes the
# //hw:verilator target to not emit any files, which will break any tests that
# actually rely on this; builds will succeed, tests will fail.
config_setting(
    name = "disable_verilator_build",
    values = {"define": "DISABLE_VERILATOR_BUILD=true"},
)

genrule(
    name = "verilator_stub",
    outs = ["Vfake_sim_tb"],
    cmd = """
        script=$@
        echo '#!/bin/bash' > $$script
        echo 'echo "ERROR: sim_verilator tests cannot be run when --define DISABLE_VERILATOR_BUILD=true is set!"' >> $$script
        echo 'echo "This indicates an error in your Bazel invokation"' >> $$script
        echo 'exit 1' >> $$script
        chmod +x $@
    """,
)

alias(
    name = "matcha_verilator",
    actual = select({
        ":disable_verilator_build": ":verilator_stub",
        "//conditions:default": ":matcha_verilator_bin",
    }),
    tags = ["verilator"],
    visibility = ["//visibility:public"],
)

alias(
    name = "sencha_verilator",
    actual = select({
        ":disable_verilator_build": ":verilator_stub",
        "//conditions:default": ":sencha_verilator_bin",
    }),
    tags = ["verilator"],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "all_files",
    srcs = glob(["**"]) + [
        "//hw/ip:all_files",
        "@lowrisc_opentitan//hw/dv:all_files",
    ] + select({
        "//rules:airgapped_env": [
            "@fastvdma_core//:all_files",
            "@kelvin_core//:all_files",
        ],
        "//conditions:default": [
            "//hw/ip/dma/chisel:fastvdma_core",
            "@kelvin_hw//hdl/chisel:kelvin_core",
        ],
    }),
)
