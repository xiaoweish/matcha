# Copyright 2023 Google contributors.

package(default_visibility = ["//visibility:public"])

filegroup(
    name = "all_files",
    srcs = glob(["**"]),
)

# This is a binary running on Kelvin core. It is built from repo
# experimental-hw/kelvin/sw/checksum
genrule(
    name = "kelvin_checksum_ml_bin_xxd",
    srcs = ["kelvin_checksum.bin"],
    outs = [
        "kelvin_checksum_ml_fpga_nexus_bin.h",
    ],
    cmd = """
        xxd -n kelvin_bin -i $< > $@;
        sed -i -e 's/unsigned/const unsigned/g' $@
        """,
)
