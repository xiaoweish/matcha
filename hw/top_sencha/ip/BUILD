# Copyright 2024 Google LLC
# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

package(default_visibility = ["//visibility:public"])

exports_files(glob(["autogen/**"]))

filegroup(
    name = "all_files",
    srcs = glob(["**"]) + [
        "//hw/top_sencha/ip/ast:all_files",
        "//hw/top_sencha/ip/clkmgr:all_files",
        "//hw/top_sencha/ip/flash_ctrl:all_files",
        "//hw/top_sencha/ip/pinmux:all_files",
        "//hw/top_sencha/ip/pwrmgr:all_files",
        "//hw/top_sencha/ip/rstmgr:all_files",
        "//hw/top_sencha/ip/sensor_ctrl:all_files",
    ],
)

filegroup(
    name = "all_hjson_files",
    srcs = glob(["**/data/**/*.hjson"]) + [
        "//hw/top_sencha/ip/ast/data:ast.hjson",
        "//hw/top_sencha/ip/clkmgr/data/autogen:clkmgr.hjson",
        "//hw/top_sencha/ip/flash_ctrl/data/autogen:flash_ctrl.hjson",
        "//hw/top_sencha/ip/pwrmgr/data/autogen:pwrmgr.hjson",
        "//hw/top_sencha/ip/rstmgr/data/autogen:rstmgr.hjson",
        "//hw/top_sencha/ip/sensor_ctrl/data:sensor_ctrl.hjson",
    ],
)
