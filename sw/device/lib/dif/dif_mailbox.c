// Copyright 2022 Google LLC.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "sw/device/lib/dif/dif_mailbox.h"

#include <stddef.h>

#include "sw/device/lib/base/bitfield.h"
#include "sw/device/lib/base/macros.h"
#include "sw/device/lib/dif/dif_base.h"

#include "mailbox_regs.h"  // Generated.


dif_result_t dif_mailbox_send_message(const dif_mailbox_t *mailbox, uint32_t *buf) {

  if (mailbox == NULL) {
    return kDifBadArg;
  }

  mmio_region_write32(mailbox->base_addr, MAILBOX_MBOXW_REG_OFFSET, *buf);
  return kDifOk;
}

dif_result_t dif_mailbox_read_message(const dif_mailbox_t *mailbox, uint32_t *buf) {

  if (mailbox == NULL) {
    return kDifBadArg;
  }

  *buf = mmio_region_read32(mailbox->base_addr, MAILBOX_MBOXR_REG_OFFSET);
  return kDifOk;
}

// Configure the interrupt enable registers
dif_result_t dif_mailbox_configure(const dif_mailbox_t *mailbox, dif_mailbox_config_t config) {

  if (mailbox == NULL) {
    return kDifBadArg;
  }

  mmio_region_write32(mailbox->base_addr, MAILBOX_INTR_ENABLE_REG_OFFSET, 0x3);
  return kDifOk;

}

