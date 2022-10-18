# Copyright 2022 Google LLC.
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

package(default_visibility = ["//visibility:public"])

load("//rules:opentitan.bzl", "OPENTITAN_CPU", "opentitan_flash_binary")

# TODO: We could put all matcha realated tests into a separate directory.
# TODO: Integrate tests into CI.
opentitan_flash_binary(
    name = "smc_ctrl_test",
    srcs = [
        "smc_ctrl_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        ":test_lib",
        "//sw/device/lib/dif:smc_ctrl",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

opentitan_flash_binary(
    name = "cam_ctrl_test",
    srcs = [
        "cam_ctrl_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        ":test_lib",
        "//sw/device/lib/dif:cam_ctrl",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

opentitan_flash_binary(
    name = "isp_wrapper_test",
    srcs = [
        "isp_wrapper_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        ":test_lib",
        "//sw/device/lib/dif:isp_wrapper",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

opentitan_flash_binary(
    name = "mailbox_test",
    srcs = [
        "mailbox_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        ":test_lib",
        "//sw/device/lib/dif:mailbox",
        "//sw/device/lib/dif:rv_plic_sec",
        "//sw/device/lib/dif:smc_ctrl",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

# TODO(ykwang): Remove this test after we can terminate simulation by SMC.
opentitan_flash_binary(
    name = "epilogue_test",
    srcs = [
        "epilogue_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        ":test_lib",
        "//sw/device/lib/dif:mailbox",
        "//sw/device/lib/dif:rv_plic_sec",
        "//sw/device/lib/dif:smc_ctrl",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

cc_library(
    name = "test_lib",
    target_compatible_with = [OPENTITAN_CPU],
    deps = [
        ":test_lib_base",
        "//sw/device/lib/testing/test_framework:ottf_start",
        "@lowrisc_opentitan//sw/device/lib/dif:gpio",
        "@lowrisc_opentitan//sw/device/lib/dif:pinmux",
        "@lowrisc_opentitan//sw/device/lib/dif:spi_device",
        "@lowrisc_opentitan//sw/device/lib/testing:pinmux_testutils",
    ],
)

cc_library(
    name = "test_lib_smc",
    target_compatible_with = [OPENTITAN_CPU],
    deps = [
        ":test_lib_base",
        "//sw/device/lib/testing/test_framework:ottf_start_smc",
    ],
)

cc_library(
    name = "test_lib_base",
    target_compatible_with = [OPENTITAN_CPU],
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha",
        "@lowrisc_opentitan//sw/device/lib/arch:device",
        "@lowrisc_opentitan//sw/device/lib/crt",
        "@lowrisc_opentitan//sw/device/lib/dif:uart",
        "@lowrisc_opentitan//sw/device/lib/runtime:hart",
        "@lowrisc_opentitan//sw/device/lib/runtime:log",
        "@lowrisc_opentitan//sw/device/lib/runtime:print",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:ottf_test_config",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:status",
    ],
)
