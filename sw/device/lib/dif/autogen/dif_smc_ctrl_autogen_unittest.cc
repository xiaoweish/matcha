// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

// THIS FILE HAS BEEN GENERATED, DO NOT EDIT MANUALLY. COMMAND:
// util/make_new_dif.py --mode=regen --only=autogen

#include "sw/device/lib/dif/autogen/dif_smc_ctrl_autogen.h"

#include "sw/device/lib/base/mmio.h"
#include "sw/device/lib/base/mock_mmio.h"
#include "sw/device/lib/dif/dif_test_base.h"
#include "gtest/gtest.h"

#include "smc_ctrl_regs.h" // Generated.

namespace dif_smc_ctrl_autogen_unittest {
namespace {
using ::mock_mmio::MmioTest;
using ::mock_mmio::MockDevice;
using ::testing::Eq;
using ::testing::Test;

class SmcCtrlTest : public Test, public MmioTest {
protected:
  dif_smc_ctrl_t smc_ctrl_ = {.base_addr = dev().region()};
};

class InitTest : public SmcCtrlTest {};

TEST_F(InitTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_smc_ctrl_init(dev().region(), nullptr));
}

TEST_F(InitTest, Success) {
  EXPECT_DIF_OK(dif_smc_ctrl_init(dev().region(), &smc_ctrl_));
}

} // namespace
} // namespace dif_smc_ctrl_autogen_unittest
