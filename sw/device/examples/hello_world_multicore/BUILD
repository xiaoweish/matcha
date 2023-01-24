# Copyright Google LLC 2023
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

package(default_visibility = ["//visibility:public"])

load("//rules:matcha.bzl", "OPENTITAN_CPU", "sec_flash_binary", "smc_flash_binary", "device_deps", "matcha_extflash_tar")

# At the moment, this is only set up to run on the fpga_nexus target.
sec_flash_binary(
    name = "hello_world_multicore_sc_embedded",
    srcs = [
        "hello_world_multicore_sc.c",
        "hello_world_multicore_sc_loaders_embedded.c",
        "hello_world_multicore_sc_loaders.h",
        "hello_world_multicore_smc_fpga_nexus_bin.h",
        "kelvin_sim_verilator_bin.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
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

sec_flash_binary(
    name = "hello_world_multicore_sc_extflash",
    srcs = [
        "hello_world_multicore_sc.c",
        "hello_world_multicore_sc_loaders_extflash.c",
        "hello_world_multicore_sc_loaders.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//hw/top_matcha/ip/ml_top/data:ml_top_regs",
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/testing/test_framework:ottf_start",
        "//sw/device/lib:spi_flash",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:ottf_test_config",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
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
        "hello_world_multicore_smc_fpga_nexus_bin.h"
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
    sc_binary = ":hello_world_multicore_sc_embedded_fpga_nexus_bin",
    smc_binary = "//sw/device/examples/hello_world_multicore:hello_world_multicore_smc_fpga_nexus_bin",
    kelvin_binary = "//sw/device/tests/testdata:kelvin_sim_verilator.bin",
)
