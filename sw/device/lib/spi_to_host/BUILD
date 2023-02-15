package(default_visibility = ["//visibility:public"])

cc_library(
    name = "spi_to_host",
    srcs = ["spi_to_host.c"],
    hdrs = ["spi_to_host.h"],
    deps = [
        "//hw/top_matcha/sw/autogen:top_matcha",
        "//sw/device/lib:util",
        "@lowrisc_opentitan//sw/device/lib/dif:gpio",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
        "@lowrisc_opentitan//sw/device/lib/dif:spi_device",
        "@lowrisc_opentitan//sw/device/lib/testing/test_framework:check",
    ],
)
