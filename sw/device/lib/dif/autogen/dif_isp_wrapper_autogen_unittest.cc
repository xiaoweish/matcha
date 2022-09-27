// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

// THIS FILE HAS BEEN GENERATED, DO NOT EDIT MANUALLY. COMMAND:
// util/make_new_dif.py --mode=regen --only=autogen

#include "sw/device/lib/dif/autogen/dif_isp_wrapper_autogen.h"

#include "sw/device/lib/base/mmio.h"
#include "sw/device/lib/base/mock_mmio.h"
#include "sw/device/lib/dif/dif_test_base.h"
#include "gtest/gtest.h"

#include "isp_wrapper_regs.h" // Generated.

namespace dif_isp_wrapper_autogen_unittest {
namespace {
using ::mock_mmio::MmioTest;
using ::mock_mmio::MockDevice;
using ::testing::Eq;
using ::testing::Test;

class IspWrapperTest : public Test, public MmioTest {
protected:
  dif_isp_wrapper_t isp_wrapper_ = {.base_addr = dev().region()};
};

class InitTest : public IspWrapperTest {};

TEST_F(InitTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_isp_wrapper_init(dev().region(), nullptr));
}

TEST_F(InitTest, Success) {
  EXPECT_DIF_OK(dif_isp_wrapper_init(dev().region(), &isp_wrapper_));
}

class IrqGetStateTest : public IspWrapperTest {};

TEST_F(IrqGetStateTest, NullArgs) {
  dif_isp_wrapper_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_get_state(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_get_state(&isp_wrapper_, nullptr));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_get_state(nullptr, nullptr));
}

TEST_F(IrqGetStateTest, SuccessAllRaised) {
  dif_isp_wrapper_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ISP_WRAPPER_INTR_STATE_REG_OFFSET,
                std::numeric_limits<uint32_t>::max());
  EXPECT_DIF_OK(dif_isp_wrapper_irq_get_state(&isp_wrapper_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, std::numeric_limits<uint32_t>::max());
}

TEST_F(IrqGetStateTest, SuccessNoneRaised) {
  dif_isp_wrapper_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ISP_WRAPPER_INTR_STATE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_isp_wrapper_irq_get_state(&isp_wrapper_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, 0);
}

class IrqIsPendingTest : public IspWrapperTest {};

TEST_F(IrqIsPendingTest, NullArgs) {
  bool is_pending;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_is_pending(
      nullptr, kDifIspWrapperIrqIsp, &is_pending));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_is_pending(
      &isp_wrapper_, kDifIspWrapperIrqIsp, nullptr));

  EXPECT_DIF_BADARG(
      dif_isp_wrapper_irq_is_pending(nullptr, kDifIspWrapperIrqIsp, nullptr));
}

TEST_F(IrqIsPendingTest, BadIrq) {
  bool is_pending;
  // All interrupt CSRs are 32 bit so interrupt 32 will be invalid.
  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_is_pending(
      &isp_wrapper_, static_cast<dif_isp_wrapper_irq_t>(32), &is_pending));
}

TEST_F(IrqIsPendingTest, Success) {
  bool irq_state;

  // Get the first IRQ state.
  irq_state = false;
  EXPECT_READ32(ISP_WRAPPER_INTR_STATE_REG_OFFSET,
                {{ISP_WRAPPER_INTR_STATE_ISP_BIT, true}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_is_pending(
      &isp_wrapper_, kDifIspWrapperIrqIsp, &irq_state));
  EXPECT_TRUE(irq_state);

  // Get the last IRQ state.
  irq_state = true;
  EXPECT_READ32(ISP_WRAPPER_INTR_STATE_REG_OFFSET,
                {{ISP_WRAPPER_INTR_STATE_MI_BIT, false}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_is_pending(
      &isp_wrapper_, kDifIspWrapperIrqMi, &irq_state));
  EXPECT_FALSE(irq_state);
}

class AcknowledgeAllTest : public IspWrapperTest {};

TEST_F(AcknowledgeAllTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_acknowledge_all(nullptr));
}

TEST_F(AcknowledgeAllTest, Success) {
  EXPECT_WRITE32(ISP_WRAPPER_INTR_STATE_REG_OFFSET,
                 std::numeric_limits<uint32_t>::max());

  EXPECT_DIF_OK(dif_isp_wrapper_irq_acknowledge_all(&isp_wrapper_));
}

class IrqAcknowledgeTest : public IspWrapperTest {};

TEST_F(IrqAcknowledgeTest, NullArgs) {
  EXPECT_DIF_BADARG(
      dif_isp_wrapper_irq_acknowledge(nullptr, kDifIspWrapperIrqIsp));
}

TEST_F(IrqAcknowledgeTest, BadIrq) {
  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_acknowledge(
      nullptr, static_cast<dif_isp_wrapper_irq_t>(32)));
}

TEST_F(IrqAcknowledgeTest, Success) {
  // Clear the first IRQ state.
  EXPECT_WRITE32(ISP_WRAPPER_INTR_STATE_REG_OFFSET,
                 {{ISP_WRAPPER_INTR_STATE_ISP_BIT, true}});
  EXPECT_DIF_OK(
      dif_isp_wrapper_irq_acknowledge(&isp_wrapper_, kDifIspWrapperIrqIsp));

  // Clear the last IRQ state.
  EXPECT_WRITE32(ISP_WRAPPER_INTR_STATE_REG_OFFSET,
                 {{ISP_WRAPPER_INTR_STATE_MI_BIT, true}});
  EXPECT_DIF_OK(
      dif_isp_wrapper_irq_acknowledge(&isp_wrapper_, kDifIspWrapperIrqMi));
}

class IrqForceTest : public IspWrapperTest {};

TEST_F(IrqForceTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_force(nullptr, kDifIspWrapperIrqIsp));
}

TEST_F(IrqForceTest, BadIrq) {
  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_force(
      nullptr, static_cast<dif_isp_wrapper_irq_t>(32)));
}

TEST_F(IrqForceTest, Success) {
  // Force first IRQ.
  EXPECT_WRITE32(ISP_WRAPPER_INTR_TEST_REG_OFFSET,
                 {{ISP_WRAPPER_INTR_TEST_ISP_BIT, true}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_force(&isp_wrapper_, kDifIspWrapperIrqIsp));

  // Force last IRQ.
  EXPECT_WRITE32(ISP_WRAPPER_INTR_TEST_REG_OFFSET,
                 {{ISP_WRAPPER_INTR_TEST_MI_BIT, true}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_force(&isp_wrapper_, kDifIspWrapperIrqMi));
}

class IrqGetEnabledTest : public IspWrapperTest {};

TEST_F(IrqGetEnabledTest, NullArgs) {
  dif_toggle_t irq_state;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_get_enabled(
      nullptr, kDifIspWrapperIrqIsp, &irq_state));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_get_enabled(
      &isp_wrapper_, kDifIspWrapperIrqIsp, nullptr));

  EXPECT_DIF_BADARG(
      dif_isp_wrapper_irq_get_enabled(nullptr, kDifIspWrapperIrqIsp, nullptr));
}

TEST_F(IrqGetEnabledTest, BadIrq) {
  dif_toggle_t irq_state;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_get_enabled(
      &isp_wrapper_, static_cast<dif_isp_wrapper_irq_t>(32), &irq_state));
}

TEST_F(IrqGetEnabledTest, Success) {
  dif_toggle_t irq_state;

  // First IRQ is enabled.
  irq_state = kDifToggleDisabled;
  EXPECT_READ32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET,
                {{ISP_WRAPPER_INTR_ENABLE_ISP_BIT, true}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_get_enabled(
      &isp_wrapper_, kDifIspWrapperIrqIsp, &irq_state));
  EXPECT_EQ(irq_state, kDifToggleEnabled);

  // Last IRQ is disabled.
  irq_state = kDifToggleEnabled;
  EXPECT_READ32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET,
                {{ISP_WRAPPER_INTR_ENABLE_MI_BIT, false}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_get_enabled(
      &isp_wrapper_, kDifIspWrapperIrqMi, &irq_state));
  EXPECT_EQ(irq_state, kDifToggleDisabled);
}

class IrqSetEnabledTest : public IspWrapperTest {};

TEST_F(IrqSetEnabledTest, NullArgs) {
  dif_toggle_t irq_state = kDifToggleEnabled;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_set_enabled(
      nullptr, kDifIspWrapperIrqIsp, irq_state));
}

TEST_F(IrqSetEnabledTest, BadIrq) {
  dif_toggle_t irq_state = kDifToggleEnabled;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_set_enabled(
      &isp_wrapper_, static_cast<dif_isp_wrapper_irq_t>(32), irq_state));
}

TEST_F(IrqSetEnabledTest, Success) {
  dif_toggle_t irq_state;

  // Enable first IRQ.
  irq_state = kDifToggleEnabled;
  EXPECT_MASK32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET,
                {{ISP_WRAPPER_INTR_ENABLE_ISP_BIT, 0x1, true}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_set_enabled(
      &isp_wrapper_, kDifIspWrapperIrqIsp, irq_state));

  // Disable last IRQ.
  irq_state = kDifToggleDisabled;
  EXPECT_MASK32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET,
                {{ISP_WRAPPER_INTR_ENABLE_MI_BIT, 0x1, false}});
  EXPECT_DIF_OK(dif_isp_wrapper_irq_set_enabled(
      &isp_wrapper_, kDifIspWrapperIrqMi, irq_state));
}

class IrqDisableAllTest : public IspWrapperTest {};

TEST_F(IrqDisableAllTest, NullArgs) {
  dif_isp_wrapper_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_disable_all(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_disable_all(nullptr, nullptr));
}

TEST_F(IrqDisableAllTest, SuccessNoSnapshot) {
  EXPECT_WRITE32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_isp_wrapper_irq_disable_all(&isp_wrapper_, nullptr));
}

TEST_F(IrqDisableAllTest, SuccessSnapshotAllDisabled) {
  dif_isp_wrapper_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_WRITE32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_isp_wrapper_irq_disable_all(&isp_wrapper_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, 0);
}

TEST_F(IrqDisableAllTest, SuccessSnapshotAllEnabled) {
  dif_isp_wrapper_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET,
                std::numeric_limits<uint32_t>::max());
  EXPECT_WRITE32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_isp_wrapper_irq_disable_all(&isp_wrapper_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, std::numeric_limits<uint32_t>::max());
}

class IrqRestoreAllTest : public IspWrapperTest {};

TEST_F(IrqRestoreAllTest, NullArgs) {
  dif_isp_wrapper_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_restore_all(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_restore_all(&isp_wrapper_, nullptr));

  EXPECT_DIF_BADARG(dif_isp_wrapper_irq_restore_all(nullptr, nullptr));
}

TEST_F(IrqRestoreAllTest, SuccessAllEnabled) {
  dif_isp_wrapper_irq_enable_snapshot_t irq_snapshot =
      std::numeric_limits<uint32_t>::max();

  EXPECT_WRITE32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET,
                 std::numeric_limits<uint32_t>::max());
  EXPECT_DIF_OK(dif_isp_wrapper_irq_restore_all(&isp_wrapper_, &irq_snapshot));
}

TEST_F(IrqRestoreAllTest, SuccessAllDisabled) {
  dif_isp_wrapper_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_WRITE32(ISP_WRAPPER_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_isp_wrapper_irq_restore_all(&isp_wrapper_, &irq_snapshot));
}

} // namespace
} // namespace dif_isp_wrapper_autogen_unittest
