# Copyright 2023 Google LLC
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

package(default_visibility = ["//visibility:public"])

load("@lowrisc_opentitan//rules:autogen.bzl", "autogen_hjson_header")

autogen_hjson_header(
    name = "i2s_regs",
    srcs = [
        "i2s.hjson",
    ],
)

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)
