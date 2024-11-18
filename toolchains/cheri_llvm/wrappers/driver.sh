#!/bin/bash --norc

PROG=${0##*/}
TOOLCHAIN="cheriot-llvm"

ARGS=()
POSTARGS=()

exec "external/${TOOLCHAIN}/bin/${PROG}" \
    "${ARGS[@]}" \
    "$@"\
    "${POSTARGS[@]}"
