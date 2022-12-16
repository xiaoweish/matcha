// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

// THIS FILE HAS BEEN GENERATED, DO NOT EDIT MANUALLY. COMMAND:
// util/make_new_dif.py --mode=regen --only=autogen

#include "sw/device/lib/dif/autogen/dif_ml_top_autogen.h"

#include "sw/device/lib/base/mmio.h"
#include "sw/device/lib/base/mock_mmio.h"
#include "sw/device/lib/dif/dif_test_base.h"
#include "gtest/gtest.h"

#include "ml_top_regs.h" // Generated.

namespace dif_ml_top_autogen_unittest {
namespace {
using ::mock_mmio::MmioTest;
using ::mock_mmio::MockDevice;
using ::testing::Eq;
using ::testing::Test;

class MlTopTest : public Test, public MmioTest {
protected:
  dif_ml_top_t ml_top_ = {.base_addr = dev().region()};
};

class InitTest : public MlTopTest {};

TEST_F(InitTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_ml_top_init(dev().region(), nullptr));
}

TEST_F(InitTest, Success) {
  EXPECT_DIF_OK(dif_ml_top_init(dev().region(), &ml_top_));
}

class IrqGetStateTest : public MlTopTest {};

TEST_F(IrqGetStateTest, NullArgs) {
  dif_ml_top_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_ml_top_irq_get_state(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_ml_top_irq_get_state(&ml_top_, nullptr));

  EXPECT_DIF_BADARG(dif_ml_top_irq_get_state(nullptr, nullptr));
}

TEST_F(IrqGetStateTest, SuccessAllRaised) {
  dif_ml_top_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ML_TOP_INTR_STATE_REG_OFFSET,
                std::numeric_limits<uint32_t>::max());
  EXPECT_DIF_OK(dif_ml_top_irq_get_state(&ml_top_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, std::numeric_limits<uint32_t>::max());
}

TEST_F(IrqGetStateTest, SuccessNoneRaised) {
  dif_ml_top_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ML_TOP_INTR_STATE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_ml_top_irq_get_state(&ml_top_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, 0);
}

class IrqIsPendingTest : public MlTopTest {};

TEST_F(IrqIsPendingTest, NullArgs) {
  bool is_pending;

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_is_pending(nullptr, kDifMlTopIrqHostReq, &is_pending));

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_is_pending(&ml_top_, kDifMlTopIrqHostReq, nullptr));

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_is_pending(nullptr, kDifMlTopIrqHostReq, nullptr));
}

TEST_F(IrqIsPendingTest, BadIrq) {
  bool is_pending;
  // All interrupt CSRs are 32 bit so interrupt 32 will be invalid.
  EXPECT_DIF_BADARG(dif_ml_top_irq_is_pending(
      &ml_top_, static_cast<dif_ml_top_irq_t>(32), &is_pending));
}

TEST_F(IrqIsPendingTest, Success) {
  bool irq_state;

  // Get the first IRQ state.
  irq_state = false;
  EXPECT_READ32(ML_TOP_INTR_STATE_REG_OFFSET,
                {{ML_TOP_INTR_STATE_HOST_REQ_BIT, true}});
  EXPECT_DIF_OK(
      dif_ml_top_irq_is_pending(&ml_top_, kDifMlTopIrqHostReq, &irq_state));
  EXPECT_TRUE(irq_state);

  // Get the last IRQ state.
  irq_state = true;
  EXPECT_READ32(ML_TOP_INTR_STATE_REG_OFFSET,
                {{ML_TOP_INTR_STATE_DATA_FAULT_BIT, false}});
  EXPECT_DIF_OK(
      dif_ml_top_irq_is_pending(&ml_top_, kDifMlTopIrqDataFault, &irq_state));
  EXPECT_FALSE(irq_state);
}

class AcknowledgeAllTest : public MlTopTest {};

TEST_F(AcknowledgeAllTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_ml_top_irq_acknowledge_all(nullptr));
}

TEST_F(AcknowledgeAllTest, Success) {
  EXPECT_WRITE32(ML_TOP_INTR_STATE_REG_OFFSET,
                 std::numeric_limits<uint32_t>::max());

  EXPECT_DIF_OK(dif_ml_top_irq_acknowledge_all(&ml_top_));
}

class IrqAcknowledgeTest : public MlTopTest {};

TEST_F(IrqAcknowledgeTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_ml_top_irq_acknowledge(nullptr, kDifMlTopIrqHostReq));
}

TEST_F(IrqAcknowledgeTest, BadIrq) {
  EXPECT_DIF_BADARG(
      dif_ml_top_irq_acknowledge(nullptr, static_cast<dif_ml_top_irq_t>(32)));
}

TEST_F(IrqAcknowledgeTest, Success) {
  // Clear the first IRQ state.
  EXPECT_WRITE32(ML_TOP_INTR_STATE_REG_OFFSET,
                 {{ML_TOP_INTR_STATE_HOST_REQ_BIT, true}});
  EXPECT_DIF_OK(dif_ml_top_irq_acknowledge(&ml_top_, kDifMlTopIrqHostReq));

  // Clear the last IRQ state.
  EXPECT_WRITE32(ML_TOP_INTR_STATE_REG_OFFSET,
                 {{ML_TOP_INTR_STATE_DATA_FAULT_BIT, true}});
  EXPECT_DIF_OK(dif_ml_top_irq_acknowledge(&ml_top_, kDifMlTopIrqDataFault));
}

class IrqForceTest : public MlTopTest {};

TEST_F(IrqForceTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_ml_top_irq_force(nullptr, kDifMlTopIrqHostReq));
}

TEST_F(IrqForceTest, BadIrq) {
  EXPECT_DIF_BADARG(
      dif_ml_top_irq_force(nullptr, static_cast<dif_ml_top_irq_t>(32)));
}

TEST_F(IrqForceTest, Success) {
  // Force first IRQ.
  EXPECT_WRITE32(ML_TOP_INTR_TEST_REG_OFFSET,
                 {{ML_TOP_INTR_TEST_HOST_REQ_BIT, true}});
  EXPECT_DIF_OK(dif_ml_top_irq_force(&ml_top_, kDifMlTopIrqHostReq));

  // Force last IRQ.
  EXPECT_WRITE32(ML_TOP_INTR_TEST_REG_OFFSET,
                 {{ML_TOP_INTR_TEST_DATA_FAULT_BIT, true}});
  EXPECT_DIF_OK(dif_ml_top_irq_force(&ml_top_, kDifMlTopIrqDataFault));
}

class IrqGetEnabledTest : public MlTopTest {};

TEST_F(IrqGetEnabledTest, NullArgs) {
  dif_toggle_t irq_state;

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_get_enabled(nullptr, kDifMlTopIrqHostReq, &irq_state));

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_get_enabled(&ml_top_, kDifMlTopIrqHostReq, nullptr));

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_get_enabled(nullptr, kDifMlTopIrqHostReq, nullptr));
}

TEST_F(IrqGetEnabledTest, BadIrq) {
  dif_toggle_t irq_state;

  EXPECT_DIF_BADARG(dif_ml_top_irq_get_enabled(
      &ml_top_, static_cast<dif_ml_top_irq_t>(32), &irq_state));
}

TEST_F(IrqGetEnabledTest, Success) {
  dif_toggle_t irq_state;

  // First IRQ is enabled.
  irq_state = kDifToggleDisabled;
  EXPECT_READ32(ML_TOP_INTR_ENABLE_REG_OFFSET,
                {{ML_TOP_INTR_ENABLE_HOST_REQ_BIT, true}});
  EXPECT_DIF_OK(
      dif_ml_top_irq_get_enabled(&ml_top_, kDifMlTopIrqHostReq, &irq_state));
  EXPECT_EQ(irq_state, kDifToggleEnabled);

  // Last IRQ is disabled.
  irq_state = kDifToggleEnabled;
  EXPECT_READ32(ML_TOP_INTR_ENABLE_REG_OFFSET,
                {{ML_TOP_INTR_ENABLE_DATA_FAULT_BIT, false}});
  EXPECT_DIF_OK(
      dif_ml_top_irq_get_enabled(&ml_top_, kDifMlTopIrqDataFault, &irq_state));
  EXPECT_EQ(irq_state, kDifToggleDisabled);
}

class IrqSetEnabledTest : public MlTopTest {};

TEST_F(IrqSetEnabledTest, NullArgs) {
  dif_toggle_t irq_state = kDifToggleEnabled;

  EXPECT_DIF_BADARG(
      dif_ml_top_irq_set_enabled(nullptr, kDifMlTopIrqHostReq, irq_state));
}

TEST_F(IrqSetEnabledTest, BadIrq) {
  dif_toggle_t irq_state = kDifToggleEnabled;

  EXPECT_DIF_BADARG(dif_ml_top_irq_set_enabled(
      &ml_top_, static_cast<dif_ml_top_irq_t>(32), irq_state));
}

TEST_F(IrqSetEnabledTest, Success) {
  dif_toggle_t irq_state;

  // Enable first IRQ.
  irq_state = kDifToggleEnabled;
  EXPECT_MASK32(ML_TOP_INTR_ENABLE_REG_OFFSET,
                {{ML_TOP_INTR_ENABLE_HOST_REQ_BIT, 0x1, true}});
  EXPECT_DIF_OK(
      dif_ml_top_irq_set_enabled(&ml_top_, kDifMlTopIrqHostReq, irq_state));

  // Disable last IRQ.
  irq_state = kDifToggleDisabled;
  EXPECT_MASK32(ML_TOP_INTR_ENABLE_REG_OFFSET,
                {{ML_TOP_INTR_ENABLE_DATA_FAULT_BIT, 0x1, false}});
  EXPECT_DIF_OK(
      dif_ml_top_irq_set_enabled(&ml_top_, kDifMlTopIrqDataFault, irq_state));
}

class IrqDisableAllTest : public MlTopTest {};

TEST_F(IrqDisableAllTest, NullArgs) {
  dif_ml_top_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_ml_top_irq_disable_all(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_ml_top_irq_disable_all(nullptr, nullptr));
}

TEST_F(IrqDisableAllTest, SuccessNoSnapshot) {
  EXPECT_WRITE32(ML_TOP_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_ml_top_irq_disable_all(&ml_top_, nullptr));
}

TEST_F(IrqDisableAllTest, SuccessSnapshotAllDisabled) {
  dif_ml_top_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ML_TOP_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_WRITE32(ML_TOP_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_ml_top_irq_disable_all(&ml_top_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, 0);
}

TEST_F(IrqDisableAllTest, SuccessSnapshotAllEnabled) {
  dif_ml_top_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(ML_TOP_INTR_ENABLE_REG_OFFSET,
                std::numeric_limits<uint32_t>::max());
  EXPECT_WRITE32(ML_TOP_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_ml_top_irq_disable_all(&ml_top_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, std::numeric_limits<uint32_t>::max());
}

class IrqRestoreAllTest : public MlTopTest {};

TEST_F(IrqRestoreAllTest, NullArgs) {
  dif_ml_top_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_ml_top_irq_restore_all(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_ml_top_irq_restore_all(&ml_top_, nullptr));

  EXPECT_DIF_BADARG(dif_ml_top_irq_restore_all(nullptr, nullptr));
}

TEST_F(IrqRestoreAllTest, SuccessAllEnabled) {
  dif_ml_top_irq_enable_snapshot_t irq_snapshot =
      std::numeric_limits<uint32_t>::max();

  EXPECT_WRITE32(ML_TOP_INTR_ENABLE_REG_OFFSET,
                 std::numeric_limits<uint32_t>::max());
  EXPECT_DIF_OK(dif_ml_top_irq_restore_all(&ml_top_, &irq_snapshot));
}

TEST_F(IrqRestoreAllTest, SuccessAllDisabled) {
  dif_ml_top_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_WRITE32(ML_TOP_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_ml_top_irq_restore_all(&ml_top_, &irq_snapshot));
}

} // namespace
} // namespace dif_ml_top_autogen_unittest
