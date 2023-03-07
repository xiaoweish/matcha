# Copyright 2022 Google LLC.
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("//rules:matcha_test.bzl", "matcha_verilator_test")
load("//rules:matcha.bzl", "NEXUS_CORE_TARGETS", "smc_flash_binary")

package(default_visibility = ["//visibility:public"])

smc_flash_binary(
    name = "smc_tlul_mailbox_test",
    srcs = [
        "smc_tlul_mailbox_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/dif:tlul_mailbox",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "smc_cam_irq_test",
    srcs = [
        "smc_cam_irq_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/lib/dif:cam_ctrl",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib:irq",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "smc_cam_i2c_test",
    srcs = [
        "smc_cam_i2c_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("smc")],
    },
    deps = [
        "//sw/device/lib:camera_hm01b0",
        "//sw/device/lib/dif:cam_ctrl",
        "//sw/device/lib/dif:isp_wrapper",
        "//sw/device/lib/dif:rv_plic_sec",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib:irq",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "smc_ml_top_irq_test",
    srcs = [
        "smc_ml_top_irq_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/lib/dif:ml_top",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib:irq",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "simple_smc",
    srcs = [
        "simple_smc.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
    ],
)

smc_flash_binary(
    name = "smc_supervisor_mode_test",
    srcs = [
        "smc_supervisor_mode_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
    ],
)

smc_flash_binary(
    name = "smc_virtual_memory_test",
    srcs = [
        "smc_virtual_memory_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
    ],
)

smc_flash_binary(
    name = "smc_rv_timer_test",
    srcs = [
        "smc_rv_timer_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_timer",
    ],
)

smc_flash_binary(
    name = "smc_env_test",
    srcs = [
        "smc_env_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
    ],
)

smc_flash_binary(
    name = "smc_isp_wrapper_test",
    srcs = [
        "smc_isp_wrapper_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/lib/dif:isp_wrapper",
        "//sw/device/tests:test_lib_smc",
    ],
)

smc_flash_binary(
    name = "smc_isp_wrapper_tpg_64_64_test",
    srcs = [
        "smc_isp_wrapper_tpg_64_64_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/lib/dif:isp_wrapper",
        "//sw/device/tests:test_lib_smc",
    ],
)

smc_flash_binary(
    name = "smc_kelvin_hello_test",
    srcs = [
        "smc_kelvin_hello_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "smc_isp_wrapper_irq_test",
    srcs = [
        "smc_isp_wrapper_irq_test.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    deps = [
        "//sw/device/lib/dif:isp_wrapper",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib:irq",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "smc_ml_dmem_test",
    srcs = [
        "smc_ml_dmem_test.c",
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

matcha_verilator_test(
    name = "verilator_kelvin_hello_test",
    #TODO(b/259327675): support building kelvin binaries in matcha repo
    ml_flash_binary = "//sw/device/tests/testdata:kelvin",
    sec_flash_binary = "//sw/device/tests:simple_sec",
    smc_flash_binary = ":smc_kelvin_hello_test",
)

matcha_verilator_test(
    name = "verilator_ml_top_irq_test",
    #TODO(b/259327675): support building kelvin binaries in matcha repo
    ml_flash_binary = "//sw/device/tests/testdata:kelvin",
    sec_flash_binary = "//sw/device/tests:simple_sec",
    smc_flash_binary = ":smc_ml_top_irq_test",
)

matcha_verilator_test(
    name = "verilator_smc_isp_wrapper_test",
    sec_flash_binary = "//sw/device/tests:simple_sec",
    smc_flash_binary = ":smc_isp_wrapper_test",
)

matcha_verilator_test(
    name = "verilator_smc_isp_wrapper_irq_test",
    timeout = "long",
    sec_flash_binary = "//sw/device/tests:simple_sec",
    smc_flash_binary = ":smc_isp_wrapper_irq_test",
)

matcha_verilator_test(
    name = "verilator_smc_isp_wrapper_tpg_64_64_test",
    timeout = "long",
    sec_flash_binary = "//sw/device/tests:simple_sec",
    smc_flash_binary = ":smc_isp_wrapper_tpg_64_64_test",
)
