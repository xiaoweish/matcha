# Copyright Google LLC 2023
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("//rules:matcha.bzl", "OPENTITAN_CPU", "device_deps", "sec_flash_binary", "smc_flash_binary")

# At the moment, this is only set up to run on the fpga_nexus target.
sec_flash_binary(
    name = "ml_sram_readiness",
    srcs = [
        "ml_sram_readiness_sc.c",
        "ml_sram_readiness_smc_fpga_nexus_bin.h",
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
    name = "kelvin_checksum",
    srcs = [
        "kelvin_checksum_sc.c",
        "kelvin_checksum_smc_fpga_nexus_bin.h",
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

smc_flash_binary(
    name = "ml_sram_readiness_smc",
    srcs = [
        "ml_sram_readiness_smc.c",
        "//sw/device/examples/testdata/hps_images:hps_images.h",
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

smc_flash_binary(
    name = "kelvin_checksum_smc",
    srcs = [
        "kelvin_checksum_smc.c",
        "//sw/device/examples/testdata:kelvin_checksum_ml_fpga_nexus_bin.h",
        "//sw/device/examples/testdata/hps_images:hps_images.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//hw/top_matcha/ip/ml_top/data:ml_top_regs",
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

# TODO(ykwang): move the intermediate process into helper functions.
genrule(
    name = "ml_sram_readiness_smc_xxd",
    srcs = [
        ":ml_sram_readiness_smc_fpga_nexus_bin",
    ],
    outs = [
        "ml_sram_readiness_smc_fpga_nexus_bin.h",
    ],
    cmd = """
        xxd -n smc_bin -i $< > $@;
        sed -i -e 's/unsigned/const unsigned/g' $@
        """,
)

genrule(
    name = "kelvin_checksum_smc_xxd",
    srcs = [
        ":kelvin_checksum_smc_fpga_nexus_bin",
    ],
    outs = [
        "kelvin_checksum_smc_fpga_nexus_bin.h",
    ],
    cmd = """
        xxd -n smc_bin -i $< > $@;
        sed -i -e 's/unsigned/const unsigned/g' $@
        """,
)
