# Copyright 2022 Google Inc. All Rights Reserved.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@lowrisc_opentitan//rules:linker.bzl", "ld_library")
load("@rules_cc//cc:defs.bzl", "cc_binary", "cc_library")

package(default_visibility = ["//visibility:public"])

ld_library(
    name = "linker_script",
    script = "flash_link.ld",
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha_memory",
        "@lowrisc_opentitan//sw/device:info_sections",
    ],
)

cc_library(
    name = "crt",
    srcs = ["@lowrisc_opentitan//sw/device/lib/crt:crt.S"],
    copts = [
        "-march=rv32imac",
        "-mabi=ilp32",
        "-g -c",
    ],
    toolchains = ["//third_party/toolchain:cc-compiler-suite"],
)

cc_library(
    name = "flash_crt",
    srcs = ["flash_crt.S"],
    copts = [
        "-march=rv32imac",
        "-mabi=ilp32",
        "-g -c",
    ],
    toolchains = ["@toolchain//:cc-compiler-suite"],
    deps = [
        ":crt",
    ],
)

cc_binary(
    name = "matcha_hw_test.elf",
    srcs = [
        "main.c",
    ],
    linkopts = [
        "-W",
        "-g -nostartfiles -static -nostdlib",
    ],
    toolchains = ["//third_party/toolchain:cc-compiler-suite"],
    deps = [
        ":flash_crt",
        ":linker_script",
        "@toolchain//:include",
    ],
)
