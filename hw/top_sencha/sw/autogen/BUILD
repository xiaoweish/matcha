# Copyright 2023 Google Inc. All Rights Reserved.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@lowrisc_opentitan//rules:linker.bzl", "ld_library")

package(default_visibility = ["//visibility:public"])

cc_library(
    name = "top_sencha",
    srcs = [
        "top_sencha.c",
    ],
    hdrs = [
        "top_sencha.h",
        "top_sencha_memory.h",
    ],
)

ld_library(
    name = "top_sencha_memory",
    includes = ["top_sencha_memory.ld"],
)

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)
