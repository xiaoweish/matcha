# Copyright 2022 Google contributors.

package(default_visibility = ["//visibility:public"])

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)

genrule(
    name = "kelvin_sim_verilator_bin_objcopy",
    srcs = ["//sw/device/tests/testdata:kelvin_sim_verilator_elf"],
    outs = [
        "kelvin_sim_verilator.bin",
    ],
    cmd = "$(location @com_lowrisc_toolchain_rv32imc_compiler//:bin/riscv32-unknown-elf-objcopy) -O binary -g $< $@",
    tools = [
        "@com_lowrisc_toolchain_rv32imc_compiler//:bin/riscv32-unknown-elf-objcopy",
    ]
)
