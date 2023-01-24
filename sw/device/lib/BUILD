# Copyright 2022 Google LLC.
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

package(default_visibility = ["//visibility:public"])
load("@lowrisc_opentitan//rules:opentitan.bzl", "OPENTITAN_CPU")

cc_library(
    name = "spi_flash",
    srcs = [
        "spi_flash.c",
    ],
    hdrs = [
        "spi_flash.h",
        "tar.h",
    ],
    target_compatible_with = [OPENTITAN_CPU],
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha",
        "@lowrisc_opentitan//sw/device/lib/dif:spi_host",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
    ],
)