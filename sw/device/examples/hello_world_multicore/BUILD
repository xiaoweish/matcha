# Copyright Google LLC 2023
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("//rules:matcha.bzl", "NEXUS_CORE_TARGETS", "OPENTITAN_CPU", "matcha_extflash_tar", "sec_flash_binary", "smc_flash_binary")

package(default_visibility = ["//visibility:public"])

# At the moment, this is only set up to run on the fpga_nexus target.

cc_library(
    name = "hello_world_multicore_sc_base",
    hdrs = [
        "hello_world_multicore_sc_loaders.h",
    ],
    target_compatible_with = [OPENTITAN_CPU],
    deps = [
        "//hw/top_matcha/ip/ml_top/data:ml_top_regs",
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/testing/test_framework:ottf_start",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:ottf_test_config",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

# The source code with _ottf_main() needs to be included in
# `opentitan_flash_binary` target.
sec_flash_binary(
    name = "hello_world_multicore_sc_embedded",
    srcs = [
        "hello_world_multicore_sc.c",
        "hello_world_multicore_sc_loaders_embedded.c",
        "hello_world_multicore_smc_fpga_nexus_bin.h",
        "kelvin_sim_verilator_bin.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("secure_core")],
    },
    deps = [
        ":hello_world_multicore_sc_base",
    ],
)

sec_flash_binary(
    name = "hello_world_multicore_sc_extflash",
    srcs = [
        "hello_world_multicore_sc.c",
        "hello_world_multicore_sc_loaders_extflash.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("secure_core")],
    },
    deps = [
        ":hello_world_multicore_sc_base",
        "//sw/device/lib:spi_flash",
    ],
)

smc_flash_binary(
    name = "hello_world_multicore_smc",
    srcs = [
        "hello_world_multicore_smc.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("smc")],
    },
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

genrule(
    name = "hello_world_multicore_smc_xxd",
    srcs = [
        ":hello_world_multicore_smc_fpga_nexus_bin",
    ],
    outs = [
        "hello_world_multicore_smc_fpga_nexus_bin.h",
    ],
    cmd = """
        xxd -n hello_world_multicore_smc_fpga_nexus_bin -i $< > $@;
        sed -i -e 's/unsigned/const unsigned/g' $@
        """,
)

genrule(
    name = "kelvin_sim_verilator_bin_xxd",
    srcs = ["//sw/device/tests/testdata:kelvin_sim_verilator.bin"],
    outs = [
        "kelvin_sim_verilator_bin.h",
    ],
    cmd = """
        xxd -n kelvin_sim_verilator_bin -i $< > $@;
        sed -i -e 's/unsigned/const unsigned/g' $@
        """,
)

matcha_extflash_tar(
    name = "hello_world_multicore_extflash",
    kelvin_binary = "//sw/device/tests/testdata:kelvin_sim_verilator.bin",
    sc_binary = ":hello_world_multicore_sc_embedded_fpga_nexus_bin",
    smc_binary = "//sw/device/examples/hello_world_multicore:hello_world_multicore_smc_fpga_nexus_bin",
)
