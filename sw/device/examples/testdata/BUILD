# Copyright 2023 Google contributors.

load("//rules:matcha.bzl", "bin_to_c_file")

package(default_visibility = ["//visibility:public"])

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)

# This is a binary running on Kelvin core. It is built from repo
# experimental-hw/kelvin/sw/checksum
bin_to_c_file(
    name = "kelvin_checksum_ml_bin",
    srcs = ["kelvin_checksum.bin"],
    var_name = "kelvin_bin",
)
