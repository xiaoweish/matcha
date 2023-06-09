#!/bin/bash
#
# Copyright 2023 Google LLC
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# Run verilator interactive simulation on sw/device/examples/hello_world.

function print_usage {
  echo "Usage: run_verilator_hello_world.sh <verilator testbench> <rom binary> <flash binary> <otp binary>"
}

if [[ $1 == "--help" ]]; then
  print_usage
  exit 0
fi

if [[ $# -ne 4 ]]; then
  print_usage
  exit 1
fi

if [[ -z ${TEST_UNDECLARED_OUTPUTS_DIR} ]]; then
  echo "The script only works under bazel test"
  exit 1
fi


TEST_CYCLES=650000

VCHIP_TB=$1
ROM_BIN=$2
FLASH_BIN=$3
OTP_BIN=$4

if [[ ! -f $(realpath ${VCHIP_TB}) ]]; then
  echo "Verilator testbench not found. Please make sure //hw:verilator is in data."
  exit 1
fi

if [[ ! -f $(realpath ${ROM_BIN}) ]] || [[ ! -f $(realpath ${FLASH_BIN}) ]] ||
  [[ ! -f $(realpath ${OTP_BIN}) ]]; then
  echo "Software binaries not found. Please make sure the targets are in data and args."
  exit 1
fi

# Run verilator testbench in the background
${VCHIP_TB} \
  "--meminit=rom,${ROM_BIN}" \
  "--meminit=flash,${FLASH_BIN}" \
  "--meminit=otp,${OTP_BIN}" -c "${TEST_CYCLES}" &

VERILATOR_PID=$!

# Pipe GPIO output to a log file
sleep 5
cat gpio0-read | tee "${TEST_UNDECLARED_OUTPUTS_DIR}/gpio0_read.log" &

# Wait for 300s to reach the end of the hello_world initialization.
sleep 300
echo 'led gpio test' > "${TEST_UNDECLARED_OUTPUTS_DIR}/uart0_device"

# Wait up to another 350s to complete the verilator simulation.
timeout 350 tail --pid=${VERILATOR_PID} -f /dev/null

# Check results in GPIO and UART logs.
cat "${TEST_UNDECLARED_OUTPUTS_DIR}/uart0.log" | grep -q "led gpio test" || exit 1

diff -q "${TEST_UNDECLARED_OUTPUTS_DIR}/gpio0_read.log" \
  "sw/device/examples/hello_world/hello_world_test_expected_gpio.txt" || exit 1
