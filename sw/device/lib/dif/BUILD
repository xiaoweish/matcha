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
        "@lowrisc_opentitan//sw/device/lib/dif:base",
        "@lowrisc_opentitan//sw/device/lib/base:macros",
        "@lowrisc_opentitan//sw/device/lib/base:memory",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/base:multibits",
    ],
)

#cc_test(
#    name = "adc_ctrl_unittest",
#    srcs = [
#        "autogen/dif_adc_ctrl_autogen_unittest.cc",
#        "dif_adc_ctrl_unittest.cc",
#    ],
#    deps = [
#        ":adc_ctrl",
#        ":test_base",
#        "@googletest//:gtest_main",
#    ],
#)

