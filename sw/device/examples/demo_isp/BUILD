# Copyright Google LLC 2023
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("//rules:matcha.bzl", "bin_to_c_file", "sec_flash_binary")

# At the moment, this is only set up to run on the fpga_nexus target.
sec_flash_binary(
    name = "isp_simple_irq_test",
    srcs = [
        "isp_simple_irq_test_sc.c",
        "isp_simple_irq_test_smc_bin.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/testing/test_framework:ottf_start",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:ottf_test_config",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

sec_flash_binary(
    name = "isp_tpg_64_64_test",
    srcs = [
        "isp_tpg_64_64_test_sc.c",
        "isp_tpg_64_64_test_smc_bin.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/testing/test_framework:ottf_start",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:ottf_test_config",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

bin_to_c_file(
    name = "isp_simple_irq_test_smc_bin",
    srcs = [
        "//sw/device/tests/smc:smc_isp_wrapper_irq_test_fpga_nexus_bin",
    ],
    var_name = "smc_bin",
)

bin_to_c_file(
    name = "isp_tpg_64_64_test_smc_bin",
    srcs = [
        "//sw/device/tests/smc:smc_isp_wrapper_tpg_64_64_test_fpga_nexus_bin",
    ],
    var_name = "smc_bin",
)
