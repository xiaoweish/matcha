load("//rules:matcha.bzl", "NEXUS_CORE_TARGETS", "bin_to_c_file", "sec_flash_binary", "smc_flash_binary")

sec_flash_binary(
    name = "spi_to_host_sc",
    srcs = [
        "spi_to_host_sc.c",
        "spi_to_host_smc_bin.h",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("secure_core")],
    },
    deps = [
        "//sw/device/lib/dif:rv_plic_sec",
        "//sw/device/lib/dif:smc_ctrl",
        "//sw/device/lib/spi_to_host",
        "//sw/device/tests:test_lib",
        "@lowrisc_opentitan//sw/device/lib:irq",
        "@lowrisc_opentitan//sw/device/lib/base:mmio",
        "@lowrisc_opentitan//sw/device/lib/dif:pinmux",
        "@lowrisc_opentitan//sw/device/lib/dif:spi_device",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

smc_flash_binary(
    name = "spi_to_host_smc",
    srcs = [
        "spi_to_host_smc.c",
    ],
    copts = [
        "-nostdlib",
        "-ffreestanding",
    ],
    per_device_deps = {
        "fpga_nexus": [NEXUS_CORE_TARGETS.get("smc")],
    },
    deps = [
        "//sw/device/lib:camera_hm01b0",
        "//sw/device/lib/dif:cam_ctrl",
        "//sw/device/lib/dif:isp_wrapper",
        "//sw/device/tests:test_lib_smc",
        "@lowrisc_opentitan//sw/device/lib:irq",
        "@lowrisc_opentitan//sw/device/lib/dif:rv_plic",
        "@lowrisc_opentitan//sw/device/silicon_creator/lib:manifest_def",
    ],
)

bin_to_c_file(
    name = "spi_to_host_smc_bin",
    srcs = [
        ":spi_to_host_smc_fpga_nexus_bin",
    ],
    var_name = "smc_bin",
)
