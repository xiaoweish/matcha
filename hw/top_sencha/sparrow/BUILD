# Copyright 2024 Google Inc. All Rights Reserved.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@lowrisc_opentitan//rules:linker.bzl", "ld_library")

package(default_visibility = ["//visibility:public"])

# NOTE: All files in this directory were taken from the Sparrow implemention
# based off Matcha, as a placeholder. If/when a Sparrow V2 ASIC is fabbed based off
# Sencha, header files exported for that ASIC will need to replace the ones living here.
cc_library(
    name = "top_sencha",
    srcs = [
        "//hw/top_sencha/sparrow/hw/top_sencha/sw/autogen:top_sencha.c",
    ],
    hdrs = [
        "//hw/top_sencha/sparrow/hw/top_sencha/sw/autogen:top_sencha.h",
        "//hw/top_sencha/sparrow/hw/top_sencha/sw/autogen:top_sencha_memory.h",
    ],
    includes = ["."],
)
