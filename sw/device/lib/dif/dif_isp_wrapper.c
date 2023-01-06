// Copyright 2022 Google LLC.
// Copyright lowRISC contributors.
// Licensed under the Apache License, Version 2.0, see LICENSE for details.
// SPDX-License-Identifier: Apache-2.0

#include "sw/device/lib/dif/dif_isp_wrapper.h"

#include <stddef.h>

#include "sw/device/lib/base/bitfield.h"
#include "sw/device/lib/base/macros.h"
#include "sw/device/lib/dif/dif_base.h"

#include "isp_wrapper_regs.h"  // Generated.

dif_result_t dif_isp_wrapper_set_en(const dif_isp_wrapper_t *isp_wrapper) {
  if (isp_wrapper == NULL) {
    return kDifBadArg;
  }

  mmio_region_write32(isp_wrapper->base_addr, 0x000 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x010 , 0x00000049);
  mmio_region_write32(isp_wrapper->base_addr, 0x014 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x400 , 0x00206016);
  mmio_region_write32(isp_wrapper->base_addr, 0x404 , 0x00000011);
  mmio_region_write32(isp_wrapper->base_addr, 0x408 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x40c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x410 , 0x00000078);
  mmio_region_write32(isp_wrapper->base_addr, 0x414 , 0x00000040);
  mmio_region_write32(isp_wrapper->base_addr, 0x504 , 0x00d9c054);
  mmio_region_write32(isp_wrapper->base_addr, 0x508 , 0x001e0040);
  mmio_region_write32(isp_wrapper->base_addr, 0x50c , 0x002e400f);
  mmio_region_write32(isp_wrapper->base_addr, 0x510 , 0x00484004);
  mmio_region_write32(isp_wrapper->base_addr, 0x514 , 0x00454001);
  mmio_region_write32(isp_wrapper->base_addr, 0x518 , 0x000a0015);
  mmio_region_write32(isp_wrapper->base_addr, 0x51c , 0x0000000f);
  mmio_region_write32(isp_wrapper->base_addr, 0x520 , 0x4d777439);
  mmio_region_write32(isp_wrapper->base_addr, 0x524 , 0x00000003);
  mmio_region_write32(isp_wrapper->base_addr, 0x600 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x604 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x608 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x60c , 0x00000078);
  mmio_region_write32(isp_wrapper->base_addr, 0x610 , 0x00000040);
  mmio_region_write32(isp_wrapper->base_addr, 0x624 , 0x00010001);
  mmio_region_write32(isp_wrapper->base_addr, 0x628 , 0x01580393);
  mmio_region_write32(isp_wrapper->base_addr, 0x700 , 0x00000001);
  mmio_region_write32(isp_wrapper->base_addr, 0x704 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x708 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x70c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x710 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x720 , 0x80000001);
  mmio_region_write32(isp_wrapper->base_addr, 0x724 , 0x0000000c);
  mmio_region_write32(isp_wrapper->base_addr, 0x728 , 0x00000008);
  mmio_region_write32(isp_wrapper->base_addr, 0x72c , 0x00000015);
  mmio_region_write32(isp_wrapper->base_addr, 0x730 , 0x00000008);
  mmio_region_write32(isp_wrapper->base_addr, 0x800 , 0x011a0109);
  mmio_region_write32(isp_wrapper->base_addr, 0x804 , 0x01260109);
  mmio_region_write32(isp_wrapper->base_addr, 0x810 , 0x00000004);
  mmio_region_write32(isp_wrapper->base_addr, 0x814 , 0x000003f3);
  mmio_region_write32(isp_wrapper->base_addr, 0x818 , 0x0000001a);
  mmio_region_write32(isp_wrapper->base_addr, 0x81c , 0x0000000f);
  mmio_region_write32(isp_wrapper->base_addr, 0x820 , 0x00000029);
  mmio_region_write32(isp_wrapper->base_addr, 0x824 , 0x00000043);
  mmio_region_write32(isp_wrapper->base_addr, 0x828 , 0x00032040);
  mmio_region_write32(isp_wrapper->base_addr, 0x82c , 0x0000000c);
  mmio_region_write32(isp_wrapper->base_addr, 0x830 , 0x0000000a);
  mmio_region_write32(isp_wrapper->base_addr, 0x834 , 0x00000008);
  mmio_region_write32(isp_wrapper->base_addr, 0x838 , 0x00000004);
  mmio_region_write32(isp_wrapper->base_addr, 0x83c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x870 , 0x0000000c);
  mmio_region_write32(isp_wrapper->base_addr, 0x874 , 0x0020003c);
  mmio_region_write32(isp_wrapper->base_addr, 0x878 , 0x002b01e5);
  mmio_region_write32(isp_wrapper->base_addr, 0x87c , 0x01f10014);
  mmio_region_write32(isp_wrapper->base_addr, 0x880 , 0x01fa0000);
  mmio_region_write32(isp_wrapper->base_addr, 0x884 , 0x00050010);
  mmio_region_write32(isp_wrapper->base_addr, 0x888 , 0x00050010);
  mmio_region_write32(isp_wrapper->base_addr, 0x900 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0x904 , 0x000000f6);
  mmio_region_write32(isp_wrapper->base_addr, 0x908 , 0x00000252);
  mmio_region_write32(isp_wrapper->base_addr, 0x90c , 0x000000c9);
  mmio_region_write32(isp_wrapper->base_addr, 0x910 , 0x000000db);
  mmio_region_write32(isp_wrapper->base_addr, 0x914 , 0x00000036);
  mmio_region_write32(isp_wrapper->base_addr, 0x918 , 0x00000269);
  mmio_region_write32(isp_wrapper->base_addr, 0x91c , 0x0000008a);
  mmio_region_write32(isp_wrapper->base_addr, 0x920 , 0x00000299);
  mmio_region_write32(isp_wrapper->base_addr, 0x924 , 0x00000217);
  mmio_region_write32(isp_wrapper->base_addr, 0x928 , 0x00000118);
  mmio_region_write32(isp_wrapper->base_addr, 0x92c , 0x000001d1);
  mmio_region_write32(isp_wrapper->base_addr, 0x930 , 0x000003ed);
  mmio_region_write32(isp_wrapper->base_addr, 0x934 , 0x000001c1);
  mmio_region_write32(isp_wrapper->base_addr, 0x938 , 0x000000f8);
  mmio_region_write32(isp_wrapper->base_addr, 0x93c , 0x0000026a);
  mmio_region_write32(isp_wrapper->base_addr, 0x940 , 0x000002f4);
  mmio_region_write32(isp_wrapper->base_addr, 0x944 , 0x0000024e);
  mmio_region_write32(isp_wrapper->base_addr, 0x950 , 0x80000006);
  mmio_region_write32(isp_wrapper->base_addr, 0x954 , 0x00000060);
  mmio_region_write32(isp_wrapper->base_addr, 0x958 , 0x0000002f);
  mmio_region_write32(isp_wrapper->base_addr, 0x95c , 0x00000009);
  mmio_region_write32(isp_wrapper->base_addr, 0x960 , 0x0000000d);
  mmio_region_write32(isp_wrapper->base_addr, 0x964 , 0x00000002);
  mmio_region_write32(isp_wrapper->base_addr, 0x968 , 0x0000a504);
  mmio_region_write32(isp_wrapper->base_addr, 0x96c , 0x11b98318);
  mmio_region_write32(isp_wrapper->base_addr, 0xa00 , 0x00000026);
  mmio_region_write32(isp_wrapper->base_addr, 0xa04 , 0x0000004b);
  mmio_region_write32(isp_wrapper->base_addr, 0xa08 , 0x0000000f);
  mmio_region_write32(isp_wrapper->base_addr, 0xa0c , 0x000001ea);
  mmio_region_write32(isp_wrapper->base_addr, 0xa10 , 0x000001d6);
  mmio_region_write32(isp_wrapper->base_addr, 0xa14 , 0x00000040);
  mmio_region_write32(isp_wrapper->base_addr, 0xa18 , 0x00000040);
  mmio_region_write32(isp_wrapper->base_addr, 0xa1c , 0x000001ca);
  mmio_region_write32(isp_wrapper->base_addr, 0xa20 , 0x000001f6);
  mmio_region_write32(isp_wrapper->base_addr, 0xa24 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xa30 , 0x000000dd);
  mmio_region_write32(isp_wrapper->base_addr, 0xa34 , 0x000007c6);
  mmio_region_write32(isp_wrapper->base_addr, 0xa38 , 0x000007df);
  mmio_region_write32(isp_wrapper->base_addr, 0xa3c , 0x000007bf);
  mmio_region_write32(isp_wrapper->base_addr, 0xa40 , 0x000000ec);
  mmio_region_write32(isp_wrapper->base_addr, 0xa44 , 0x000007de);
  mmio_region_write32(isp_wrapper->base_addr, 0xa48 , 0x00000002);
  mmio_region_write32(isp_wrapper->base_addr, 0xa4c , 0x000007ae);
  mmio_region_write32(isp_wrapper->base_addr, 0xa50 , 0x000000e0);
  mmio_region_write32(isp_wrapper->base_addr, 0xa54 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xa58 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xa5c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xb00 , 0x0004007c);
  mmio_region_write32(isp_wrapper->base_addr, 0xb0c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xb10 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xb18 , 0x00000001);
  mmio_region_write32(isp_wrapper->base_addr, 0xc04 , 0x00008c10);
  mmio_region_write32(isp_wrapper->base_addr, 0xc08 , 0x000041f5);
  mmio_region_write32(isp_wrapper->base_addr, 0xc0c , 0x0000604f);
  mmio_region_write32(isp_wrapper->base_addr, 0xc10 , 0x0000bad1);
  mmio_region_write32(isp_wrapper->base_addr, 0xc14 , 0x0000d46c);
  mmio_region_write32(isp_wrapper->base_addr, 0xc18 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xc1c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xc20 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xc24 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xc6c , 0x0000006a);
  mmio_region_write32(isp_wrapper->base_addr, 0xe08 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe0c , 0x00001e00);
  mmio_region_write32(isp_wrapper->base_addr, 0xe10 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe18 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe1c , 0x00002000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe20 , 0x00001e00);
  mmio_region_write32(isp_wrapper->base_addr, 0xe24 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe2c , 0x00004000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe30 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xe34 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xef8 , 0x0000007d);
  mmio_region_write32(isp_wrapper->base_addr, 0xf04 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf08 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf10 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf30 , 0x00008000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf34 , 0x0000a000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf38 , 0x0000c000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf50 , 0x00000078);
  mmio_region_write32(isp_wrapper->base_addr, 0xf5c , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf60 , 0x00000000);
  mmio_region_write32(isp_wrapper->base_addr, 0xf64 , 0x00000078);
  mmio_region_write32(isp_wrapper->base_addr, 0xf68 , 0x00000040);
  mmio_region_write32(isp_wrapper->base_addr, 0xf6c , 0x00001e00);
  mmio_region_write32(isp_wrapper->base_addr, 0xe00 , 0x007a2801);
  mmio_region_write32(isp_wrapper->base_addr, 0x500 , 0x00000c63);
  mmio_region_write32(isp_wrapper->base_addr, 0x400 , 0x00207257);
  mmio_region_write32(isp_wrapper->base_addr, 0xc00 , 0x00000120);
  mmio_region_write32(isp_wrapper->base_addr, 0xe04 , 0x00000050);
  return kDifOk;
}

dif_result_t dif_isp_wrapper_clear_en(const dif_isp_wrapper_t *isp_wrapper) {
  if (isp_wrapper == NULL) {
    return kDifBadArg;
  }
  //TODO(Ray): not used currently, will update to real interrupt clear registers
  mmio_region_write32(isp_wrapper->base_addr, 0xb00, 0x00040000);
  return kDifOk;
}

dif_result_t dif_isp_wrapper_isp_irq_mask(const dif_isp_wrapper_t *isp_wrapper) {
  if (isp_wrapper == NULL) {
    return kDifBadArg;
  }
  //ISP_IMSC Interrupt mask, 0 active
  mmio_region_write32(isp_wrapper->base_addr, 0xb00, 0x00000000);
  return kDifOk;
}

dif_result_t dif_isp_wrapper_mi_irq_mask(const dif_isp_wrapper_t *isp_wrapper) {
  if (isp_wrapper == NULL) {
    return kDifBadArg;
  }
  //MI_IMSC Interrupt mask, 0 active
  mmio_region_write32(isp_wrapper->base_addr, 0xef8, 0x00000000);
  return kDifOk;
}

dif_result_t dif_isp_wrapper_read_en(const dif_isp_wrapper_t *isp_wrapper,
                                     uint32_t *result) {
  if (isp_wrapper == NULL) {
    return kDifBadArg;
  }
  //MI_MIS Masked Interrupt Status
  *result = mmio_region_read32(isp_wrapper->base_addr, 0xf00);
  return kDifOk;
}
