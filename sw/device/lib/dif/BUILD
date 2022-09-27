# Copyright lowRISC contributors.
# Licensed under the Apache License, Version 2.0, see LICENSE for details.
# SPDX-License-Identifier: Apache-2.0

package(default_visibility = ["//visibility:public"])

cc_library(
    name = "smc_ctrl",
    srcs = [
        "autogen/dif_smc_ctrl_autogen.c",
        "autogen/dif_smc_ctrl_autogen.h",
        "dif_smc_ctrl.c",
    ],
    hdrs = [
        "dif_smc_ctrl.h",
    ],
    deps = [
        "//hw/top_matcha/ip/smc_ctrl/data:smc_ctrl_regs",
        "@lowrisc_opentitan//sw/device/lib/base:macros",
        "@lowrisc_opentitan//sw/device/lib/base:memory",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/base:multibits",
        "@lowrisc_opentitan//sw/device/lib/dif:base",
    ],
)

cc_library(
    name = "cam_ctrl",
    srcs = [
        "autogen/dif_cam_ctrl_autogen.c",
        "autogen/dif_cam_ctrl_autogen.h",
        "dif_cam_ctrl.c",
    ],
    hdrs = [
        "dif_cam_ctrl.h",
    ],
    deps = [
        "//hw/top_matcha/ip/cam_ctrl/data:cam_ctrl_regs",
        "@lowrisc_opentitan//sw/device/lib/base:macros",
        "@lowrisc_opentitan//sw/device/lib/base:memory",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/base:multibits",
        "@lowrisc_opentitan//sw/device/lib/dif:base",
    ],
)

cc_library(
    name = "isp_wrapper",
    srcs = [
        "autogen/dif_isp_wrapper_autogen.c",
        "autogen/dif_isp_wrapper_autogen.h",
        "dif_isp_wrapper.c",
    ],
    hdrs = [
        "dif_isp_wrapper.h",
    ],
    deps = [
        "//hw/top_matcha/ip/isp_wrapper/data:isp_wrapper_regs",
        "@lowrisc_opentitan//sw/device/lib/base:macros",
        "@lowrisc_opentitan//sw/device/lib/base:memory",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/base:multibits",
        "@lowrisc_opentitan//sw/device/lib/dif:base",
    ],
)

#TODO(b/249392661): Add unit test for each dif component.
