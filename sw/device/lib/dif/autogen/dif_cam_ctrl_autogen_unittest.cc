// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

// THIS FILE HAS BEEN GENERATED, DO NOT EDIT MANUALLY. COMMAND:
// util/make_new_dif.py --mode=regen --only=autogen

#include "sw/device/lib/dif/autogen/dif_cam_ctrl_autogen.h"

#include "sw/device/lib/base/mmio.h"
#include "sw/device/lib/base/mock_mmio.h"
#include "sw/device/lib/dif/dif_test_base.h"
#include "gtest/gtest.h"

#include "cam_ctrl_regs.h" // Generated.

namespace dif_cam_ctrl_autogen_unittest {
namespace {
using ::mock_mmio::MmioTest;
using ::mock_mmio::MockDevice;
using ::testing::Eq;
using ::testing::Test;

class CamCtrlTest : public Test, public MmioTest {
protected:
  dif_cam_ctrl_t cam_ctrl_ = {.base_addr = dev().region()};
};

class InitTest : public CamCtrlTest {};

TEST_F(InitTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_cam_ctrl_init(dev().region(), nullptr));
}

TEST_F(InitTest, Success) {
  EXPECT_DIF_OK(dif_cam_ctrl_init(dev().region(), &cam_ctrl_));
}

class IrqGetStateTest : public CamCtrlTest {};

TEST_F(IrqGetStateTest, NullArgs) {
  dif_cam_ctrl_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_state(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_state(&cam_ctrl_, nullptr));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_state(nullptr, nullptr));
}

TEST_F(IrqGetStateTest, SuccessAllRaised) {
  dif_cam_ctrl_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(CAM_CTRL_INTR_STATE_REG_OFFSET,
                std::numeric_limits<uint32_t>::max());
  EXPECT_DIF_OK(dif_cam_ctrl_irq_get_state(&cam_ctrl_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, std::numeric_limits<uint32_t>::max());
}

TEST_F(IrqGetStateTest, SuccessNoneRaised) {
  dif_cam_ctrl_irq_state_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(CAM_CTRL_INTR_STATE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_cam_ctrl_irq_get_state(&cam_ctrl_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, 0);
}

class IrqIsPendingTest : public CamCtrlTest {};

TEST_F(IrqIsPendingTest, NullArgs) {
  bool is_pending;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_is_pending(
      nullptr, kDifCamCtrlIrqCamMotionDetect, &is_pending));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_is_pending(
      &cam_ctrl_, kDifCamCtrlIrqCamMotionDetect, nullptr));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_is_pending(
      nullptr, kDifCamCtrlIrqCamMotionDetect, nullptr));
}

TEST_F(IrqIsPendingTest, BadIrq) {
  bool is_pending;
  // All interrupt CSRs are 32 bit so interrupt 32 will be invalid.
  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_is_pending(
      &cam_ctrl_, static_cast<dif_cam_ctrl_irq_t>(32), &is_pending));
}

TEST_F(IrqIsPendingTest, Success) {
  bool irq_state;

  // Get the first IRQ state.
  irq_state = false;
  EXPECT_READ32(CAM_CTRL_INTR_STATE_REG_OFFSET,
                {{CAM_CTRL_INTR_STATE_CAM_MOTION_DETECT_BIT, true}});
  EXPECT_DIF_OK(dif_cam_ctrl_irq_is_pending(
      &cam_ctrl_, kDifCamCtrlIrqCamMotionDetect, &irq_state));
  EXPECT_TRUE(irq_state);
}

class AcknowledgeAllTest : public CamCtrlTest {};

TEST_F(AcknowledgeAllTest, NullArgs) {
  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_acknowledge_all(nullptr));
}

TEST_F(AcknowledgeAllTest, Success) {
  EXPECT_WRITE32(CAM_CTRL_INTR_STATE_REG_OFFSET,
                 std::numeric_limits<uint32_t>::max());

  EXPECT_DIF_OK(dif_cam_ctrl_irq_acknowledge_all(&cam_ctrl_));
}

class IrqAcknowledgeTest : public CamCtrlTest {};

TEST_F(IrqAcknowledgeTest, NullArgs) {
  EXPECT_DIF_BADARG(
      dif_cam_ctrl_irq_acknowledge(nullptr, kDifCamCtrlIrqCamMotionDetect));
}

TEST_F(IrqAcknowledgeTest, BadIrq) {
  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_acknowledge(
      nullptr, static_cast<dif_cam_ctrl_irq_t>(32)));
}

TEST_F(IrqAcknowledgeTest, Success) {
  // Clear the first IRQ state.
  EXPECT_WRITE32(CAM_CTRL_INTR_STATE_REG_OFFSET,
                 {{CAM_CTRL_INTR_STATE_CAM_MOTION_DETECT_BIT, true}});
  EXPECT_DIF_OK(
      dif_cam_ctrl_irq_acknowledge(&cam_ctrl_, kDifCamCtrlIrqCamMotionDetect));
}

class IrqForceTest : public CamCtrlTest {};

TEST_F(IrqForceTest, NullArgs) {
  EXPECT_DIF_BADARG(
      dif_cam_ctrl_irq_force(nullptr, kDifCamCtrlIrqCamMotionDetect));
}

TEST_F(IrqForceTest, BadIrq) {
  EXPECT_DIF_BADARG(
      dif_cam_ctrl_irq_force(nullptr, static_cast<dif_cam_ctrl_irq_t>(32)));
}

TEST_F(IrqForceTest, Success) {
  // Force first IRQ.
  EXPECT_WRITE32(CAM_CTRL_INTR_TEST_REG_OFFSET,
                 {{CAM_CTRL_INTR_TEST_CAM_MOTION_DETECT_BIT, true}});
  EXPECT_DIF_OK(
      dif_cam_ctrl_irq_force(&cam_ctrl_, kDifCamCtrlIrqCamMotionDetect));
}

class IrqGetEnabledTest : public CamCtrlTest {};

TEST_F(IrqGetEnabledTest, NullArgs) {
  dif_toggle_t irq_state;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_enabled(
      nullptr, kDifCamCtrlIrqCamMotionDetect, &irq_state));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_enabled(
      &cam_ctrl_, kDifCamCtrlIrqCamMotionDetect, nullptr));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_enabled(
      nullptr, kDifCamCtrlIrqCamMotionDetect, nullptr));
}

TEST_F(IrqGetEnabledTest, BadIrq) {
  dif_toggle_t irq_state;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_get_enabled(
      &cam_ctrl_, static_cast<dif_cam_ctrl_irq_t>(32), &irq_state));
}

TEST_F(IrqGetEnabledTest, Success) {
  dif_toggle_t irq_state;

  // First IRQ is enabled.
  irq_state = kDifToggleDisabled;
  EXPECT_READ32(CAM_CTRL_INTR_ENABLE_REG_OFFSET,
                {{CAM_CTRL_INTR_ENABLE_CAM_MOTION_DETECT_BIT, true}});
  EXPECT_DIF_OK(dif_cam_ctrl_irq_get_enabled(
      &cam_ctrl_, kDifCamCtrlIrqCamMotionDetect, &irq_state));
  EXPECT_EQ(irq_state, kDifToggleEnabled);
}

class IrqSetEnabledTest : public CamCtrlTest {};

TEST_F(IrqSetEnabledTest, NullArgs) {
  dif_toggle_t irq_state = kDifToggleEnabled;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_set_enabled(
      nullptr, kDifCamCtrlIrqCamMotionDetect, irq_state));
}

TEST_F(IrqSetEnabledTest, BadIrq) {
  dif_toggle_t irq_state = kDifToggleEnabled;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_set_enabled(
      &cam_ctrl_, static_cast<dif_cam_ctrl_irq_t>(32), irq_state));
}

TEST_F(IrqSetEnabledTest, Success) {
  dif_toggle_t irq_state;

  // Enable first IRQ.
  irq_state = kDifToggleEnabled;
  EXPECT_MASK32(CAM_CTRL_INTR_ENABLE_REG_OFFSET,
                {{CAM_CTRL_INTR_ENABLE_CAM_MOTION_DETECT_BIT, 0x1, true}});
  EXPECT_DIF_OK(dif_cam_ctrl_irq_set_enabled(
      &cam_ctrl_, kDifCamCtrlIrqCamMotionDetect, irq_state));
}

class IrqDisableAllTest : public CamCtrlTest {};

TEST_F(IrqDisableAllTest, NullArgs) {
  dif_cam_ctrl_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_disable_all(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_disable_all(nullptr, nullptr));
}

TEST_F(IrqDisableAllTest, SuccessNoSnapshot) {
  EXPECT_WRITE32(CAM_CTRL_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_cam_ctrl_irq_disable_all(&cam_ctrl_, nullptr));
}

TEST_F(IrqDisableAllTest, SuccessSnapshotAllDisabled) {
  dif_cam_ctrl_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(CAM_CTRL_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_WRITE32(CAM_CTRL_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_cam_ctrl_irq_disable_all(&cam_ctrl_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, 0);
}

TEST_F(IrqDisableAllTest, SuccessSnapshotAllEnabled) {
  dif_cam_ctrl_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_READ32(CAM_CTRL_INTR_ENABLE_REG_OFFSET,
                std::numeric_limits<uint32_t>::max());
  EXPECT_WRITE32(CAM_CTRL_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_cam_ctrl_irq_disable_all(&cam_ctrl_, &irq_snapshot));
  EXPECT_EQ(irq_snapshot, std::numeric_limits<uint32_t>::max());
}

class IrqRestoreAllTest : public CamCtrlTest {};

TEST_F(IrqRestoreAllTest, NullArgs) {
  dif_cam_ctrl_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_restore_all(nullptr, &irq_snapshot));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_restore_all(&cam_ctrl_, nullptr));

  EXPECT_DIF_BADARG(dif_cam_ctrl_irq_restore_all(nullptr, nullptr));
}

TEST_F(IrqRestoreAllTest, SuccessAllEnabled) {
  dif_cam_ctrl_irq_enable_snapshot_t irq_snapshot =
      std::numeric_limits<uint32_t>::max();

  EXPECT_WRITE32(CAM_CTRL_INTR_ENABLE_REG_OFFSET,
                 std::numeric_limits<uint32_t>::max());
  EXPECT_DIF_OK(dif_cam_ctrl_irq_restore_all(&cam_ctrl_, &irq_snapshot));
}

TEST_F(IrqRestoreAllTest, SuccessAllDisabled) {
  dif_cam_ctrl_irq_enable_snapshot_t irq_snapshot = 0;

  EXPECT_WRITE32(CAM_CTRL_INTR_ENABLE_REG_OFFSET, 0);
  EXPECT_DIF_OK(dif_cam_ctrl_irq_restore_all(&cam_ctrl_, &irq_snapshot));
}

} // namespace
} // namespace dif_cam_ctrl_autogen_unittest
