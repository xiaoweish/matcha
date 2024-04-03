# Copyright 2024 Google Inc. All Rights Reserved.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@lowrisc_opentitan//rules:linker.bzl", "ld_library")

package(default_visibility = ["//visibility:public"])

cc_library(
    name = "top_matcha",
    srcs = [
        "//hw/top_matcha/sparrow/hw/top_matcha/sw/autogen:top_matcha.c",
    ],
    hdrs = [
        "//hw/top_matcha/sparrow/hw/top_matcha/sw/autogen:top_matcha.h",
        "//hw/top_matcha/sparrow/hw/top_matcha/sw/autogen:top_matcha_memory.h",
    ],
    includes = ["."],
)

