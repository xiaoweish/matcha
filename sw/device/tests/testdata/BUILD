# Copyright 2022 Google contributors.

load("//rules:matcha.bzl", "bin_to_c_file")

package(default_visibility = ["//visibility:public"])

# TODO(b/268228671): Remove binary kelvin_sim_verilator_elf.
genrule(
    name = "kelvin_sim_verilator_bin_objcopy",
    srcs = ["kelvin_sim_verilator.elf"],
    outs = [
        "kelvin_sim_verilator.bin",
    ],
    cmd = "$(location @lowrisc_rv32imcb_files//:bin/riscv32-unknown-elf-objcopy) -O binary -g $< $@",
    tools = [
        "@lowrisc_rv32imcb_files//:bin/riscv32-unknown-elf-objcopy",
    ],
)

bin_to_c_file(
    name = "kelvin_sim_verilator_bin",
    srcs = [":kelvin_sim_verilator.bin"],
    var_name = "kelvin_sim_verilator_bin",
)

bin_to_c_file(
    name = "i2s_440hz_audio_tx",
    srcs = [
        "//sw/device/tests/testdata:i2s_440hz_audio_tx.raw",
    ],
    var_name = "i2s_440hz_audio_tx",
)
