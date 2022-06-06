load(
    "@bazel_tools//tools/cpp:cc_toolchain_config_lib.bzl",
    "feature",
    "flag_group",
    "flag_set",
    "tool_path",
)
load("@bazel_tools//tools/build_defs/cc:action_names.bzl", "ACTION_NAMES")

def _impl(ctx):
    tool_paths = [
        tool_path(
            name = "gcc",
            path = "bin/riscv32-unknown-elf-gcc",
        ),
        tool_path(
            name = "cpp",
            path = "bin/riscv32-unknown-elf-cpp",
        ),
        tool_path(
            name = "g++",
            path = "bin/riscv32-unknown-elf-g++",
        ),
        tool_path(
            name = "ld",
            path = "bin/riscv32-unknown-elf-ld",
        ),
        tool_path(
            name = "gcov",
            path = "bin/riscv32-unknown-elf-gcov",
        ),
        tool_path(
            name = "nm",
            path = "bin/riscv32-unknown-elf-gcc-nm",
        ),
        tool_path(
            name = "objdump",
            path = "bin/riscv32-unknown-elf-objdump",
        ),
        tool_path(
            name = "strip",
            path = "bin/riscv32-unknown-elf-strip",
        ),
        tool_path(
            name = "ar",
            path = "bin/riscv32-unknown-elf-ar",
        ),
    ]

    return cc_common.create_cc_toolchain_config_info(
        ctx = ctx,
        toolchain_identifier = "riscv32-toolchain",
        host_system_name = "local",
        target_system_name = "local",
        target_cpu = "riscv32",
        target_libc = "unknown",
        compiler = "clang",
        abi_version = "unknown",
        abi_libc_version = "unknown",
        tool_paths = tool_paths,
        features = [],
    )

cc_toolchain_config = rule(
    implementation = _impl,
    attrs = {
        "cpu": attr.string(default = "riscv32"),
    },
    provides = [CcToolchainConfigInfo],
)
