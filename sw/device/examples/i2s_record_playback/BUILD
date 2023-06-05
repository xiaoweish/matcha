# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("//rules:matcha.bzl", "bin_to_c_file", "sec_flash_binary", "smc_flash_binary", "NEXUS_CORE_TARGETS")

sec_flash_binary(
    name = "i2s_record_playback",
    srcs = [
        "i2s_record_playback_sec.c",
        "i2s_record_playback_smc_bin.h",
        "i2s_record_playback.h",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("secure_core")],
    },
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib",
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/dif:tlul_mailbox",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
    ],
)

smc_flash_binary(
    name = "i2s_record_playback_smc",
    srcs = [
        "i2s_record_playback_smc.c",
        "i2s_record_playback.h",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("smc")],
    },
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
        "//sw/device/lib/dif:i2s",
        "//sw/device/lib/dif:tlul_mailbox",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
    ],
)

bin_to_c_file(
    name = "i2s_record_playback_smc_bin",
    srcs = ["i2s_record_playback_smc_fpga_nexus_bin"],
    var_name = "smc_bin",
)
