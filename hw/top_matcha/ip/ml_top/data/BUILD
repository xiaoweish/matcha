# Copyright 2023 Google LLC contributors.
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

# TODO(ykwang): revise the autogen to use matcha autogen.bzl
load("@lowrisc_opentitan//rules:autogen.bzl", "autogen_hjson_header")

package(default_visibility = ["//visibility:public"])

autogen_hjson_header(
    name = "ml_top_regs",
    srcs = [
        "ml_top.hjson",
    ],
)

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)
