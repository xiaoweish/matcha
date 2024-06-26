# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

load("@lowrisc_opentitan//rules:autogen.bzl", "autogen_hjson_header")

package(default_visibility = ["//visibility:public"])

autogen_hjson_header(
    name = "isp_wrapper_regs",
    srcs = [
        "isp_wrapper.hjson",
    ],
)

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)
