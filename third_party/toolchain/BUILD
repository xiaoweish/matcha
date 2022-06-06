load("@//third_party/toolchain:cc_toolchain_config.bzl", "cc_toolchain_config")

package(default_visibility = ["//visibility:public"])

# The whole of the cross compilers for all configurations.
filegroup(
    name = "every-file",
    srcs = glob([
        "**/*",
        "**/**/*",
    ]),
)

filegroup(
    name = "compile",
    srcs = glob([
        "include/**/*",
        "riscv32-unknown-elf/include/*",
        "lib/gcc/riscv32-unknown-elf/10.2.0/include/*",
        "lib/gcc/riscv32-unknown-elf/10.2.0/plugin/include/*",
        "lib/gcc/riscv32-unknown-elf/10.2.0/install-tools/include/*",
        "lib/*",
        "bin/*",
        "riscv32-unknown-elf/lib/*",
        "riscv32-unknown-elf/bin/*",
        "libexec/gcc/riscv32-unknown-elf/10.2.0/*.so",
        "lib/gcc/riscv32-unknown-elf/10.2.0/plugin/*.so",
        "lib/bfd-plugins/*.so",
    ]),
)

cc_library(
    name = "include",
    hdrs = glob([
        "riscv32-unknown-elf/include/sys/*",
        "riscv32-unknown-elf/include/machine/*",
    ]),
    includes = [
        "lib/gcc/riscv32-unknown-elf/10.2.0/include",
        "riscv32-unknown-elf/include",
    ],
)

cc_toolchain_config(name = "riscv32-unknown-elf-config")

cc_toolchain_suite(
    name = "cc-compiler-suite",
    toolchains = {
        "riscv32": ":cc-compiler-riscv32",
    },
)

cc_toolchain(
    name = "cc-compiler-riscv32",
    all_files = ":every-file",
    ar_files = ":compile",
    as_files = ":compile",
    compiler_files = ":compile",
    dwp_files = ":dwp",
    linker_files = ":compile",
    objcopy_files = ":compile",
    static_runtime_lib = ":compile",
    strip_files = ":compile",
    supports_header_parsing = 1,
    toolchain_config = ":riscv32-unknown-elf-config",
)
